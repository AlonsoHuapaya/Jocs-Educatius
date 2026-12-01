/* =========================================================
   Arxiu Històric · Motor comú dels jocs (motor-joc.js)

   Gestiona tot el que és igual als tres jocs: nivells, temps,
   intents, pistes de la Núria, puntuació, rècords, modals,
   mètriques i desar cada partida a la base de dades.
   Cada joc només programa la mecànica dels seus nivells i avisa
   el motor quan l'usuari encerta o falla.

   Fitxers del motor, a public/js/comu (la plantilla els carrega en aquest ordre):
       magatzem-joc.js   classe MagatzemJoc: rècords i nivell desats (localStorage)
       arrossegar.js     ferArrossegable() i ferCasella(): Drag and Drop
       motor-joc.js      aquest fitxer: regles, barrejar() i classe MotorJoc

   Estructura que segueixen els tres jocs ({codi} = italia, alemanya, espanya):
       resources/views/jocs/{codi}.blade.php
           @extends('plantillas.joc'). L'HTML de les peces del joc va dins
           de <template id="..."> a la secció 'scripts', abans del <script>.
       public/js/{codi}.js
           Les dades i els nivells. Clona les <template> i les omple amb
           textContent: sense innerHTML ni atributs style="...".
       public/css/joc.css
           L'aspecte: les variables del bloc .joc-{codi} i, si cal, un
           apartat propi del joc al final de la secció 6.
       Codi amb 4 espais, cometes simples i noms en català.

   El rècord, el nivell on s'havia quedat i les partides (POST /partides)
   ja els desa el motor: els jocs no han de fer servir localStorage ni fetch.

   Ús des del JS de cada joc (per exemple, public/js/italia.js):

       const motor = new MotorJoc({
           nivells: [
               {
                   titol: 'Ordena els fets que van portar Mussolini al poder',
                   instruccio: 'Arrossega cada fitxa al seu any i prem «Comprova».',
                   nuria: 'Comença pel final de la Gran Guerra.',
                   pistes: ['Primera pista…', 'Segona pista…'],
                   reptes: 4,
                   preparar(zona, motor) {
                       // Crea els elements del nivell dins de `zona`
                   },
                   comprovar(zona, motor) {
                       // Opcional: s'executa en prémer «Comprova».
                       // Crida motor.encert(), motor.error() o motor.repteSuperat()
                   },
               },
               // nivell 2, nivell 3…
           ],
       });

   El que poden fer servir els jocs:
       motor.encert()               → una resposta correcta (estadística)
       motor.error()                → resta un intent i punts
       motor.repteSuperat()         → avança el progrés; en acabar els reptes, supera el nivell
       motor.diuNuria(text)         → canvia el text de la bafarada de la Núria
       barrejar(llista)             → còpia de la llista en ordre aleatori
       ferArrossegable(fitxa)       → (arrossegar.js) la fitxa es pot arrossegar
       ferCasella(casella, funcio)  → (arrossegar.js) s'hi poden deixar fitxes
       INTENTS                      → intents de cada nivell
   ========================================================= */

/* ---------- Regles comunes als tres jocs ---------- */

// Proposta de puntuació (encara per acordar amb l'equip): es canvia només aquí
const PUNTS_INICIALS = 1000;
const PUNTS_PER_PISTA = 50;
const PUNTS_PER_ERROR = 100;
const PUNTS_PER_SEGON = 1;
const INTENTS = 3;

// Dificultat de cada nivell: pistes màximes i límit de temps (en segons, null = sense límit)
const DIFICULTAT = {
    1: { pistes: Infinity, temps: null, text: 'Pistes il·limitades, sense límit de temps.' },
    2: { pistes: 3, temps: null, text: 'Màxim 3 pistes.' },
    3: { pistes: 1, temps: 180, text: 'Només 1 pista i temporitzador.' },
};

/**
 * Torna una còpia de la llista en ordre aleatori (algorisme de Fisher-Yates).
 * Recorre la llista del final al principi i canvia cada element per un
 * de les posicions anteriors triat a l'atzar. No modifica l'original.
 * @param {Array} llista
 * @returns {Array}
 */
function barrejar(llista) {
    const copia = llista.slice();

    for (let i = copia.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        const temporal = copia[i];
        copia[i] = copia[j];
        copia[j] = temporal;
    }
    return copia;
}

class MotorJoc {
    /* ---------- Estat privat ---------- */

    #nivells;
    #el = {};           // referències als elements del DOM de la carcassa
    #codi;
    #magatzem;          // rècords i nivell on s'ha quedat (magatzem-joc.js)

    #nivellActual = 1;
    #segons = 0;
    #idInterval = null;
    #intents = INTENTS;
    #errors = 0;
    #encerts = 0;
    #pistesUsades = 0;
    #reptesSuperats = 0;
    #puntsTotals = 0;   // suma dels punts dels nivells superats
    #nivellEnCurs = false; // false quan el nivell ja s'ha superat o fallat

    #sessionId;
    #iniciSessio;
    #metriques = [];

    /**
     * @param {{ nivells: Array<object> }} config Nivells del joc (vegeu l'exemple de dalt)
     */
    constructor(config) {
        if (!config || !config.nivells || config.nivells.length === 0) {
            throw new Error('MotorJoc: cal passar un array de nivells.');
        }

        this.#nivells = config.nivells;
        this.#codi = document.body.dataset.codi;
        this.#magatzem = new MagatzemJoc(document.body.dataset.usuari || 'convidat', this.#codi);

        // Dades de la sessió per a les mètriques
        this.#iniciSessio = new Date();
        this.#sessionId = `${this.#codi}-${this.#iniciSessio.getTime()}`;

        this.#agafarElements();
        this.#registrarEsdeveniments();

        // Nivell on comença l'usuari: el més alt entre el del servidor
        // (data-nivell-inicial) i el que es va desar l'última vegada
        const nivellServidor = Number(document.body.dataset.nivellInicial) || 1;
        const nivellDesat = this.#magatzem.llegir('nivell') || 1;
        const nivellInicial = Math.max(nivellServidor, nivellDesat);
        this.#carregarNivell(Math.min(Math.max(1, nivellInicial), this.#nivells.length));
    }

    /* =========================================================
       MÈTODES PÚBLICS (els fan servir els jocs)
       ========================================================= */

    /** L'usuari ha encertat una resposta o una peça */
    encert() {
        if (!this.#nivellEnCurs) {
            return;
        }
        this.#encerts++;
        this.#actualitzarEstadistiques();
    }

    /** L'usuari s'ha equivocat: perd un intent i punts */
    error() {
        if (!this.#nivellEnCurs) {
            return;
        }
        this.#errors++;
        this.#intents--;
        this.#actualitzarIntents();
        this.#actualitzarEstadistiques();
        this.#actualitzarPunts();

        if (this.#intents <= 0) {
            this.#nivellFallat('Has esgotat els intents d\'aquest nivell.');
        }
    }

    /** S'ha resolt un dels reptes del nivell */
    repteSuperat() {
        if (!this.#nivellEnCurs) {
            return;
        }
        this.#reptesSuperats++;
        this.#actualitzarProgres();

        if (this.#reptesSuperats >= this.#reptesDelNivell()) {
            this.#nivellEnCurs = false;
            this.#aturarTemps();
            // Petita espera perquè l'usuari vegi l'últim moviment abans del modal
            setTimeout(() => this.#nivellSuperat(), 400);
        }
    }

    /**
     * Canvia el missatge de la Núria
     * @param {string} text
     */
    diuNuria(text) {
        this.#el.nuria.textContent = text;
        this.#el.nuria.classList.remove('pista');
    }

    /* =========================================================
       PREPARACIÓ
       ========================================================= */

    /** Guarda les referències als elements de la carcassa */
    #agafarElements() {
        this.#el = {
            temps: document.querySelector('#marcador-temps'),
            intents: document.querySelector('#marcador-intents'),
            punts: document.querySelector('#marcador-punts'),
            indicadors: document.querySelectorAll('.indicador-nivell'),

            eyebrow: document.querySelector('#repte-eyebrow'),
            titol: document.querySelector('#repte-titol'),
            instruccio: document.querySelector('#repte-instruccio'),
            progresText: document.querySelector('#progres-text'),
            progresBarra: document.querySelector('#progres-barra'),
            progresPle: document.querySelector('#progres-ple'),
            zona: document.querySelector('#zona-joc'),

            botoPausa: document.querySelector('#boto-pausa'),
            botoReinicia: document.querySelector('#boto-reinicia'),
            botoPista: document.querySelector('#boto-pista'),
            botoComprova: document.querySelector('#boto-comprova'),

            nuria: document.querySelector('#nuria-text'),
            pistesValor: document.querySelector('#pistes-valor'),
            estatEncerts: document.querySelector('#estat-encerts'),
            estatErrors: document.querySelector('#estat-errors'),
            estatPistes: document.querySelector('#estat-pistes'),
            estatRecord: document.querySelector('#estat-record'),

            modal: document.querySelector('#modal'),
            modalCaixa: document.querySelector('.modal-caixa'),
            modalEyebrow: document.querySelector('#modal-eyebrow'),
            modalTitol: document.querySelector('#modal-titol'),
            modalText: document.querySelector('#modal-text'),
            modalBotons: document.querySelector('#modal-botons'),
            formSuperat: document.querySelector('#form-superat'),
        };
    }

    /** Listeners dels botons comuns (amb bind perquè `this` sigui el motor) */
    #registrarEsdeveniments() {
        this.#el.botoPausa.addEventListener('click', this.#pausar.bind(this));
        this.#el.botoReinicia.addEventListener('click', this.#demanarReiniciar.bind(this));
        this.#el.botoPista.addEventListener('click', this.#demanarPista.bind(this));
        this.#el.botoComprova.addEventListener('click', this.#comprovar.bind(this));
    }

    /* =========================================================
       NIVELLS
       ========================================================= */

    /** Posa a zero el nivell indicat, el pinta i mostra el briefing */
    #carregarNivell(numero) {
        this.#aturarTemps();

        this.#nivellActual = numero;
        this.#segons = 0;
        this.#intents = INTENTS;
        this.#errors = 0;
        this.#encerts = 0;
        this.#pistesUsades = 0;
        this.#reptesSuperats = 0;
        this.#nivellEnCurs = true;

        // Si surt del joc ara, la propera vegada tornarà a aquest nivell
        this.#magatzem.desar('nivell', numero);

        const nivell = this.#dadesNivell();

        // Textos del repte
        this.#el.titol.textContent = nivell.titol;
        this.#el.instruccio.textContent = nivell.instruccio;
        this.diuNuria(nivell.nuria || 'Quan vulguis una pista, demana-me-la.');

        // Botó «Comprova» només si el nivell el fa servir
        if (typeof nivell.comprovar === 'function') {
            this.#el.botoComprova.classList.remove('ocult');
        } else {
            this.#el.botoComprova.classList.add('ocult');
        }

        // Mecànica del joc: buidem la zona i el joc hi posa les peces del nivell
        this.#el.zona.replaceChildren();
        nivell.preparar(this.#el.zona, this);

        this.#actualitzarIndicadorNivells();
        this.#actualitzarProgres();
        this.#actualitzarIntents();
        this.#actualitzarPistes();
        this.#actualitzarEstadistiques();
        this.#actualitzarRellotge();
        this.#actualitzarPunts();
        this.#actualitzarRecord();

        this.#mostrarBriefing();
    }

    #mostrarBriefing() {
        const nivell = this.#dadesNivell();
        const dificultat = DIFICULTAT[this.#nivellActual];

        this.#obrirModal({
            eyebrow: `NIVELL ${this.#nivellActual} · ${this.#nomNivell()}`,
            titol: nivell.titol,
            text: `${nivell.instruccio} ${dificultat ? dificultat.text : ''}`,
            botons: [
                { text: 'COMENÇA', classe: 'btn-joc--principal', accio: () => this.#reprendre() },
            ],
        });
    }

    #nivellSuperat() {
        this.#nivellEnCurs = false;
        this.#aturarTemps();

        const punts = this.#puntsNivell();
        this.#puntsTotals += punts;
        this.#registrarMetrica(true, punts);
        this.#desarPartida(true, punts);

        // Marca el nivell com a resolt a l'indicador
        const indicador = this.#indicador(this.#nivellActual);
        if (indicador !== null) {
            indicador.dataset.estat = 'resolt';
        }

        const esUltim = this.#nivellActual >= this.#nivells.length;
        const nouRecord = this.#desarRecord(punts);

        // La propera vegada comença pel nivell següent (o pel primer si ja l'ha acabat)
        this.#magatzem.desar('nivell', esUltim ? 1 : this.#nivellActual + 1);

        this.#obrirModal({
            eyebrow: `NIVELL ${this.#nivellActual} · SUPERAT`,
            titol: esUltim ? 'Has resolt l\'últim nivell' : 'Nivell superat',
            text: nouRecord ? `Nou rècord en aquest nivell: ${punts} punts!` : '',
            resum: [
                { etiqueta: 'TEMPS', valor: this.#formatTemps(this.#segons) },
                { etiqueta: 'ERRORS', valor: this.#errors },
                { etiqueta: 'PISTES', valor: this.#pistesUsades },
                { etiqueta: 'PUNTS', valor: punts },
            ],
            botons: [
                esUltim
                    ? { text: 'TANCA L\'EXPEDIENT', classe: 'btn-joc--principal', accio: () => this.#expedientResolt() }
                    : { text: 'SEGÜENT NIVELL', classe: 'btn-joc--principal', accio: () => this.#carregarNivell(this.#nivellActual + 1) },
            ],
        });
    }

    /** S'han acabat els intents o el temps: es torna a començar el nivell */
    #nivellFallat(motiu) {
        this.#nivellEnCurs = false;
        this.#aturarTemps();
        this.#registrarMetrica(false, 0);
        this.#desarPartida(false, 0);

        this.#obrirModal({
            eyebrow: `NIVELL ${this.#nivellActual} · ${this.#nomNivell()}`,
            titol: 'L\'expedient s\'ha de tornar a revisar',
            text: `${motiu} Torna-ho a provar: la Núria t'ajudarà si li demanes una pista.`,
            botons: [
                { text: 'TORNA AL MAPA', classe: 'btn-joc--fantasma', accio: () => this.#tornarAlMapa() },
                { text: 'TORNA-HO A PROVAR', classe: 'btn-joc--principal', accio: () => this.#carregarNivell(this.#nivellActual) },
            ],
        });
    }

    #expedientResolt() {
        this.#obrirModal({
            eyebrow: 'EXPEDIENT RESOLT',
            titol: `Has resolt l'expedient de ${document.querySelector('.joc-pais-nom').textContent}`,
            text: `Has aconseguit ${this.#puntsTotals} punts en total. La Núria ja té una peça més del patró.`,
            botons: [
                { text: 'CONTINUA', classe: 'btn-joc--principal', accio: () => this.#enviarSuperat() },
            ],
        });
    }

    /* =========================================================
       BOTONS COMUNS
       ========================================================= */

    #pausar() {
        if (!this.#nivellEnCurs) {
            return;
        }
        this.#aturarTemps();

        this.#obrirModal({
            eyebrow: 'PAUSA',
            titol: 'Investigació en pausa',
            text: 'El temps s\'ha aturat. Pots continuar quan vulguis.',
            botons: [
                { text: 'TORNA AL MAPA', classe: 'btn-joc--fantasma', accio: () => this.#tornarAlMapa() },
                { text: 'CONTINUA', classe: 'btn-joc--principal', accio: () => this.#reprendre() },
            ],
        });
    }

    #demanarReiniciar() {
        this.#aturarTemps();

        this.#obrirModal({
            eyebrow: `NIVELL ${this.#nivellActual} · ${this.#nomNivell()}`,
            titol: 'Vols reiniciar el nivell?',
            text: 'Es tornaran a posar a zero el temps, els intents i les pistes d\'aquest nivell.',
            botons: [
                { text: 'CANCEL·LA', classe: 'btn-joc--fantasma', accio: () => this.#reprendre() },
                { text: 'REINICIA', classe: 'btn-joc--principal', accio: () => this.#carregarNivell(this.#nivellActual) },
            ],
        });
    }

    #demanarPista() {
        if (!this.#nivellEnCurs) {
            return;
        }
        const pistes = this.#pistesDelNivell();

        if (this.#pistesUsades >= this.#pistesMaximes() || this.#pistesUsades >= pistes.length) {
            this.diuNuria('Ja no et puc donar més pistes en aquest nivell.');
            this.#actualitzarPistes();
            return;
        }

        this.#el.nuria.textContent = pistes[this.#pistesUsades];
        this.#el.nuria.classList.add('pista');
        this.#pistesUsades++;

        this.#actualitzarPistes();
        this.#actualitzarEstadistiques();
        this.#actualitzarPunts();
    }

    #comprovar() {
        if (!this.#nivellEnCurs) {
            return;
        }

        const nivell = this.#dadesNivell();
        if (typeof nivell.comprovar === 'function') {
            nivell.comprovar(this.#el.zona, this);
        }
    }

    /* =========================================================
       TEMPS
       ========================================================= */

    #reprendre() {
        this.#tancarModal();

        // Només un rellotge alhora: si ja n'hi ha un en marxa, no se'n crea un altre
        if (this.#idInterval === null) {
            this.#idInterval = setInterval(() => this.#tic(), 1000);
        }
    }

    #aturarTemps() {
        clearInterval(this.#idInterval);
        this.#idInterval = null;
    }

    /** S'executa cada segon mentre es juga */
    #tic() {
        this.#segons++;
        this.#actualitzarRellotge();
        this.#actualitzarPunts();

        const limit = this.#tempsLimit();
        if (limit !== null && this.#segons >= limit) {
            this.#nivellFallat('S\'ha acabat el temps.');
        }
    }

    /** En els nivells amb límit, el rellotge compta enrere */
    #actualitzarRellotge() {
        const limit = this.#tempsLimit();

        if (limit === null) {
            this.#el.temps.textContent = this.#formatTemps(this.#segons);
            this.#el.temps.classList.remove('compte-enrere');
        } else {
            this.#el.temps.textContent = this.#formatTemps(Math.max(0, limit - this.#segons));
            this.#el.temps.classList.add('compte-enrere');
        }
    }

    /** 84 → "01:24" */
    #formatTemps(segons) {
        const minuts = String(Math.floor(segons / 60)).padStart(2, '0');
        const resta = String(segons % 60).padStart(2, '0');
        return `${minuts}:${resta}`;
    }

    /* =========================================================
       PUNTUACIÓ I MARCADORS
       ========================================================= */

    /** Punts que porta el nivell actual (mai negatius) */
    #puntsNivell() {
        const punts = PUNTS_INICIALS
            - this.#errors * PUNTS_PER_ERROR
            - this.#pistesUsades * PUNTS_PER_PISTA
            - this.#segons * PUNTS_PER_SEGON;

        return Math.max(0, punts);
    }

    /** El marcador mostra els punts del nivell actual (els totals surten en acabar l'expedient) */
    #actualitzarPunts() {
        if (this.#nivellEnCurs) {
            this.#el.punts.textContent = this.#puntsNivell();
        }
    }

    /** Mostra el nombre d'intents que queden */
    #actualitzarIntents() {
        this.#el.intents.textContent = Math.max(0, this.#intents);
    }

    #actualitzarPistes() {
        const maxim = this.#pistesMaximes();
        const queden = Math.min(maxim, this.#pistesDelNivell().length) - this.#pistesUsades;

        if (maxim === Infinity) {
            this.#el.pistesValor.textContent = 'Il·limitades';
        } else {
            this.#el.pistesValor.textContent = `${Math.max(0, queden)} de ${maxim}`;
        }
        this.#el.botoPista.disabled = queden <= 0;
    }

    #actualitzarEstadistiques() {
        this.#el.estatEncerts.textContent = this.#encerts;
        this.#el.estatErrors.textContent = this.#errors;
        this.#el.estatPistes.textContent = this.#pistesUsades;
    }

    /** Mostra el rècord del nivell actual a les estadístiques */
    #actualitzarRecord() {
        const record = this.#magatzem.llegir(`record-${this.#nivellActual}`);

        if (record === null) {
            this.#el.estatRecord.textContent = '—';
        } else {
            this.#el.estatRecord.textContent = record;
        }
    }

    /**
     * Desa els punts si superen el rècord del nivell actual
     * @param {number} punts
     * @returns {boolean} true si és un rècord nou
     */
    #desarRecord(punts) {
        const record = this.#magatzem.llegir(`record-${this.#nivellActual}`);
        if (record !== null && record >= punts) {
            return false;
        }

        this.#magatzem.desar(`record-${this.#nivellActual}`, punts);
        this.#actualitzarRecord();
        return true;
    }

    #actualitzarProgres() {
        const total = this.#reptesDelNivell();
        const fets = Math.min(this.#reptesSuperats, total);
        const repteActual = Math.min(fets + 1, total);

        this.#el.eyebrow.textContent = `NIVELL ${this.#nivellActual} · ${this.#nomNivell()} · REPTE ${repteActual} DE ${total}`;
        this.#el.progresText.textContent = `${fets}/${total}`;
        this.#el.progresPle.style.width = `${(fets / total) * 100}%`;
        this.#el.progresBarra.setAttribute('aria-valuemax', total);
        this.#el.progresBarra.setAttribute('aria-valuenow', fets);
    }

    /** Nivells anteriors: resolt · actual: actual · següents: bloquejat */
    #actualitzarIndicadorNivells() {
        this.#el.indicadors.forEach((indicador) => {
            const numero = Number(indicador.dataset.nivell);

            if (numero < this.#nivellActual) {
                indicador.dataset.estat = 'resolt';
                indicador.removeAttribute('aria-current');
            } else if (numero === this.#nivellActual) {
                indicador.dataset.estat = 'actual';
                indicador.setAttribute('aria-current', 'step');
            } else {
                indicador.dataset.estat = 'bloquejat';
                indicador.removeAttribute('aria-current');
            }
        });
    }

    /* =========================================================
       MODAL
       ========================================================= */

    /**
     * Omple el modal comú i l'obre
     * @param {{ eyebrow: string, titol: string, text: string, resum?: Array<{etiqueta: string, valor: *}>, botons: Array<{text: string, classe: string, accio: Function}> }} opcions
     */
    #obrirModal({ eyebrow, titol, text, resum, botons }) {
        this.#el.modalEyebrow.textContent = eyebrow;
        this.#el.modalTitol.textContent = titol;
        this.#el.modalText.textContent = text;
        if (text) {
            this.#el.modalText.classList.remove('ocult');
        } else {
            this.#el.modalText.classList.add('ocult');
        }

        // Resum de punts (només al modal de nivell superat): es treu l'anterior i, si cal, se'n posa un de nou
        const resumAnterior = this.#el.modal.querySelector('.modal-resum');
        if (resumAnterior !== null) {
            resumAnterior.remove();
        }
        if (resum) {
            this.#el.modalCaixa.insertBefore(this.#crearResum(resum), this.#el.modalBotons);
        }

        // Botons
        this.#el.modalBotons.replaceChildren();
        for (const boto of botons) {
            const element = document.createElement('button');
            element.type = 'button';
            element.classList.add('btn-joc', boto.classe);
            element.textContent = boto.text;
            element.addEventListener('click', boto.accio);
            this.#el.modalBotons.appendChild(element);
        }

        this.#el.modal.classList.remove('ocult');
        document.body.classList.add('amb-modal');

        // El focus va a l'últim botó (l'acció principal) per poder jugar amb el teclat
        const ultimBoto = this.#el.modalBotons.lastElementChild;
        if (ultimBoto !== null) {
            ultimBoto.focus();
        }
    }

    #tancarModal() {
        this.#el.modal.classList.add('ocult');
        document.body.classList.remove('amb-modal');
    }

    /** Crea la llista <dl> del resum: una parella <dt>/<dd> per cada dada */
    #crearResum(dades) {
        const dl = document.createElement('dl');
        dl.classList.add('modal-resum');

        for (const dada of dades) {
            const div = document.createElement('div');
            const dt = document.createElement('dt');
            const dd = document.createElement('dd');
            dt.textContent = dada.etiqueta;
            dd.textContent = dada.valor;
            div.appendChild(dt);
            div.appendChild(dd);
            dl.appendChild(div);
        }

        return dl;
    }

    /* =========================================================
       MÈTRIQUES I SORTIDA DEL JOC
       ========================================================= */

    /** Guarda les dades de l'intent de nivell (mètriques comunes del projecte) */
    #registrarMetrica(completat, punts) {
        this.#metriques.push({
            session_id: this.#sessionId,
            date_time: this.#iniciSessio.toISOString(),
            game: this.#codi,
            level_reached: this.#nivellActual,
            level_time: this.#segons,
            errors_made: this.#errors,
            help_clicks: this.#pistesUsades,
            score: punts,
            completed: completat,
        });
    }

    /**
     * Desa la partida a la base de dades amb un POST a PartidaController@store.
     * Una fila per intent de nivell: guanyada en superar-lo, o perduda si
     * s'acaben els intents o el temps (llavors la puntuació és 0).
     * La URL la posa la plantilla a data-url-partides.
     * @param {boolean} guanyada
     * @param {number} punts
     */
    #desarPartida(guanyada, punts) {
        const url = document.body.dataset.urlPartides;
        if (!url) {
            return;
        }

        const dades = {
            codi: this.#codi,
            nivell: this.#nivellActual,
            guanyada: guanyada,
            durada: this.#segons,
            errors: this.#errors,
            punts: guanyada ? punts : 0,
        };
        const token = document.querySelector('meta[name="csrf-token"]').content;

        // fetch és asíncron, com setTimeout: envia la petició i el joc continua sense esperar.
        // Quan arriba la resposta s'executa el callback de then; si no hi ha connexió, el de catch.
        // Si falla, el joc continua igualment: només es perd aquesta fila.
        fetch(url, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
                'X-CSRF-TOKEN': token,
            },
            body: JSON.stringify(dades),
        })
            .then((resposta) => {
                if (!resposta.ok) {
                    console.warn(`No s'ha pogut desar la partida (HTTP ${resposta.status})`);
                }
            })
            .catch((error) => {
                console.warn('No s\'ha pogut desar la partida:', error);
            });
    }

    /**
     * Les mètriques de la sessió encara no tenen ruta al servidor:
     * de moment es mostren a la consola (F12).
     */
    #enviarMetriques() {
        const sessionLength = Math.round((Date.now() - this.#iniciSessio.getTime()) / 1000);
        console.log(`Sessió ${this.#sessionId} · session_length: ${sessionLength} s`);
        console.table(this.#metriques);
    }

    /** Envia el formulari que desbloqueja el següent expedient */
    #enviarSuperat() {
        this.#enviarMetriques();
        this.#el.formSuperat.submit();
    }

    #tornarAlMapa() {
        this.#enviarMetriques();
        location.href = document.body.dataset.urlMapa;
    }

    /* =========================================================
       AJUDES INTERNES
       ========================================================= */

    #dadesNivell() {
        return this.#nivells[this.#nivellActual - 1];
    }

    #reptesDelNivell() {
        return this.#dadesNivell().reptes || 1;
    }

    #pistesDelNivell() {
        return this.#dadesNivell().pistes || [];
    }

    #pistesMaximes() {
        const dificultat = DIFICULTAT[this.#nivellActual];
        if (dificultat) {
            return dificultat.pistes;
        }
        return Infinity;
    }

    /** Límit de temps del nivell en segons, o null si no en té */
    #tempsLimit() {
        const dificultat = DIFICULTAT[this.#nivellActual];
        if (dificultat) {
            return dificultat.temps;
        }
        return null;
    }

    #indicador(numero) {
        return document.querySelector(`.indicador-nivell[data-nivell="${numero}"]`);
    }

    #nomNivell() {
        const indicador = this.#indicador(this.#nivellActual);
        if (indicador === null) {
            return '';
        }
        return indicador.querySelector('.indicador-nom').textContent.toUpperCase();
    }
}
