/* Jocs per aprendre · Alemanya
   Registre d'entrada (formulari) → N1 línia cronològica de títols mundials · N2 menjars i ciutats · N3 telegrames de vertader o fals.
   L'HTML és a les <template> de jocs/alemanya.blade.php i l'aspecte a joc.css.
   El rècord i el nivell on s'havia quedat el jugador els porta el motor (motor-joc.js). */

/* ---------- Utilitats ---------- */

const clonar = (id) => document.getElementById(id).content.firstElementChild.cloneNode(true);

function posarText(element, textos) {
    for (const [selector, text] of Object.entries(textos)) {
        element.querySelector(selector).textContent = text;
    }
    return element;
}

/** Error del jugador: perd un intent i la Núria ho explica */
function equivocat(missatge) {
    motor.error();
    motor.diuNuria(missatge);
}

/* ---------- Memòria local del nom d'agent ----------
   Només desa el nom d'agent del registre d'entrada (el rècord i el nivell els desa el motor).
   localStorage (i no sessionStorage ni cookies): el nom ha de durar entre visites
   i no cal enviar-lo al servidor. La clau porta l'usuari (data-usuari), com fa el motor,
   perquè dos usuaris del mateix navegador no es barregin. */

class MemoriaLocal {
    constructor(prefix) {
        this.prefix = prefix;
    }

    llegir(clau, perDefecte = null) {
        try {
            return JSON.parse(localStorage.getItem(`${this.prefix}.${clau}`)) ?? perDefecte;
        } catch {
            return perDefecte;
        }
    }

    desar(clau, valor) {
        try {
            localStorage.setItem(`${this.prefix}.${clau}`, JSON.stringify(valor));
        } catch {
            // Navegació privada: el joc funciona igual, però sense desar
        }
    }
}

/* ---------- Línia cronològica ----------
   Component per col·locar fitxes en caselles arrossegant-les o fent clic
   primer a la fitxa i després a la casella (també amb el teclat). Fa servir delegació: un sol
   listener a l'arrel per a tots els clics i tecles. */

class LiniaCronologica {
    #triada = null;

    constructor(arrel) {
        this.arrel = arrel;
        this.safata = arrel.querySelector('.linia-safata');
        arrel.addEventListener('click', (e) => this.#clicar(e.target));
        arrel.addEventListener('keydown', (e) => {
            if (['Enter', ' '].includes(e.key) && e.target.matches('[tabindex]')) {
                e.preventDefault();
                this.#clicar(e.target);
            }
        });
        ferCasella(this.safata, (fitxa) => this.retornar(fitxa));
    }

    afegirAny(any) {
        const punt = clonar('plantilla-punt');
        const casella = punt.querySelector('.casella');
        punt.querySelector('.linia-temps-any').textContent = any;
        casella.dataset.any = any;
        casella.tabIndex = 0;
        ferCasella(casella, (fitxa) => this.deixar(fitxa, casella));
        this.arrel.querySelector('.linia-temps').appendChild(punt);
    }

    afegirFet({ any, text }) {
        const fitxa = posarText(clonar('plantilla-fitxa'), { '.fitxa-titol': text });
        fitxa.id = `fet-${any}`;
        fitxa.dataset.any = any;
        fitxa.tabIndex = 0;
        ferArrossegable(fitxa);
        this.safata.appendChild(fitxa);
    }

    deixar(fitxa, casella) {
        if (casella.classList.contains('casella--correcta')) {
            return;
        }
        const anterior = casella.querySelector('.fitxa');
        if (anterior && anterior !== fitxa) {
            this.retornar(anterior);
        }
        casella.replaceChildren(fitxa);
        casella.classList.remove('casella--incorrecta');
        this.#triar(null);
    }

    retornar(fitxa) {
        const casella = fitxa.closest('.casella');
        this.safata.appendChild(fitxa);
        if (casella) {
            casella.textContent = '?';
        }
        this.#triar(null);
    }

    /** Corregeix les caselles pendents. Torna null si en queda alguna de buida. */
    corregir() {
        const pendents = [...this.arrel.querySelectorAll('.casella:not(.casella--correcta)')];
        if (pendents.some((casella) => !casella.querySelector('.fitxa'))) {
            return null;
        }
        return pendents.map((casella) => {
            const fitxa = casella.querySelector('.fitxa');
            const correcte = fitxa.dataset.any === casella.dataset.any;
            casella.classList.add(correcte ? 'casella--correcta' : 'casella--incorrecta');
            if (correcte) {
                fitxa.draggable = false;
                fitxa.tabIndex = -1;
            } else {
                this.retornar(fitxa);
            }
            return { any: casella.dataset.any, correcte };
        });
    }

    #clicar(objectiu) {
        const fitxa = objectiu.closest('.fitxa');
        const casella = objectiu.closest('.casella');

        if (fitxa && !fitxa.closest('.casella--correcta')) {
            this.#triar(this.#triada === fitxa ? null : fitxa);
        } else if (casella && this.#triada) {
            this.deixar(this.#triada, casella);
        } else if (objectiu.closest('.linia-safata') && this.#triada) {
            this.retornar(this.#triada);
        }
    }

    #triar(fitxa) {
        this.#triada?.classList.remove('fitxa--seleccionada');
        fitxa?.classList.add('fitxa--seleccionada');
        this.#triada = fitxa;
        this.arrel.classList.toggle('amb-seleccio', fitxa !== null);
    }
}

/* ---------- Dades ---------- */

// Nivell 1: títols mundials de l'esport alemany, en ordre cronològic (el joc els barreja)
const FETS_ESPORT = [
    { any: 1938, text: 'Alemanya guanya el primer Mundial d\'handbol de la història' },
    { any: 1994, text: 'Michael Schumacher guanya el seu primer títol mundial de Fórmula 1' },
    { any: 2014, text: 'Alemanya guanya el Mundial de futbol del Brasil' },
    { any: 2023, text: 'Alemanya guanya per primer cop el Mundial de bàsquet' },
];

// Nivell 2: es llegeix la descripció del menjar (sense el nom) i es tria d'on és
const MENJARS = [
    {
        nom: 'Frankfurt', tipus: 'CIUTAT', il: 'il-frankfurt',
        definicio: 'Salsitxa llarga i prima, de color rosat, que es menja calenta dins d\'un panet allargat amb mostassa.',
        resposta: 'El frankfurt porta el nom de la ciutat de Frankfurt.',
    },
    {
        nom: 'Hamburg', tipus: 'CIUTAT', il: 'il-hamburg',
        definicio: 'Carn picada aixafada en forma de disc, feta a la planxa i servida entre les dues meitats d\'un panet rodó.',
        resposta: 'L\'hamburguesa porta el nom de la ciutat d\'Hamburg.',
    },
    {
        nom: 'Baviera', tipus: 'REGIÓ', il: 'il-baviera',
        definicio: 'Pa en forma de llaç, amb la crosta marró i brillant i grans de sal gruixuda per sobre.',
        resposta: 'El pretzel (Brezel) és el pa típic de Baviera.',
    },
    {
        nom: 'Berlín', tipus: 'CIUTAT', il: 'il-berlin',
        definicio: 'Salsitxa tallada a trossets i coberta de salsa de tomàquet amb curri en pols. Es va inventar el 1949.',
        resposta: 'La currywurst es va inventar a Berlín el 1949.',
    },
];

// Nivell 3: fets senzills de la història d'Alemanya (5 vertaders i 3 falsos)
const TELEGRAMES = [
    { text: 'Gutenberg va inventar la impremta a Alemanya cap a l\'any 1450.', vertader: true },
    { text: 'Karl Benz, que va construir el primer cotxe de la història, era francès.', vertader: false },
    { text: 'El músic Ludwig van Beethoven va néixer a Alemanya.', vertader: true },
    { text: 'Albert Einstein va néixer a Itàlia.', vertader: false },
    { text: 'El Mur de Berlín va caure l\'any 1989.', vertader: true },
    { text: 'El Mur de Berlín separava Alemanya de França.', vertader: false },
    { text: 'L\'any 1990 Alemanya es va tornar a unir en un sol país.', vertader: true },
    { text: 'Alemanya és un dels països que van fundar la Unió Europea.', vertader: true },
];

/** Nom d'agent: comença per lletra i té de 3 a 20 lletres, espais, guions, apòstrofs o punts volats */
const FORMAT_AGENT = /^\p{L}[\p{L} '·-]{2,19}$/u;

/* ---------- Nom d'agent ---------- */

const memoria = new MemoriaLocal(`arxiu-historic.${document.body.dataset.usuari || 'convidat'}.alemanya`);
let motor; // es crea quan l'agent s'ha registrat

/* ---------- Nivells ---------- */

const NIVELLS = [
    {
        titol: 'Campions del món',
        instruccio: 'Posa cada fet al seu any: arrossega\'l, o fes clic al fet i després a l\'any. Quan acabis, prem «Comprova».',
        nuria: 'Alemanya és un país de campions. Posa cada títol mundial al seu any.',
        pistes: [
            'El títol d\'handbol és el més antic: es va guanyar abans de la Segona Guerra Mundial.',
            'Schumacher va guanyar el seu primer títol de Fórmula 1 vint anys abans del Mundial de futbol del Brasil.',
            'El Mundial de bàsquet és el títol més recent de tots.',
        ],
        reptes: FETS_ESPORT.length,

        preparar(zona, motor) {
            motor.diuNuria(`Hola, ${memoria.llegir('agent')}! Alemanya és un país de campions. Sabries dir quan va guanyar cada títol mundial?`);
            // Component nou a cada partida: el listener delegat no es duplica en reiniciar
            this.linia = new LiniaCronologica(clonar('plantilla-linia'));
            FETS_ESPORT.forEach(({ any }) => this.linia.afegirAny(any));
            barrejar(FETS_ESPORT).forEach((fet) => this.linia.afegirFet(fet));
            zona.appendChild(this.linia.arrel);
        },

        comprovar(zona, motor) {
            const resultats = this.linia.corregir();
            if (!resultats) {
                motor.diuNuria('Primer col·loca un fet a cada any de la línia.');
                return;
            }
            const encerts = resultats.filter(({ correcte }) => correcte);
            encerts.forEach(() => {
                motor.encert();
                motor.repteSuperat();
            });

            if (encerts.length < resultats.length) {
                equivocat(`${encerts.length} de ${resultats.length} ben col·locats. T'he tornat els altres a la safata.`);
            }
        },
    },

    {
        titol: 'Sabors d\'Alemanya',
        instruccio: 'Llegeix la descripció del menjar i tria la ciutat o la regió d\'on és.',
        nuria: 'Alemanya té menjars molt famosos arreu del món. Saps d\'on ve cadascun?',
        pistes: [
            'Fixa\'t en el nom del menjar: de vegades s\'assembla molt al de la ciutat.',
            'Berlín és la capital d\'Alemanya: allà van posar curri per primer cop a una salsitxa.',
            'A les festes de Baviera, el pa en forma de llaç no hi falta mai.',
        ],
        reptes: MENJARS.length,

        preparar(zona, motor) {
            const preguntes = barrejar(MENJARS);
            let actual = 0;

            const documentArxiu = clonar('plantilla-document');
            const mostrarDocument = () => posarText(documentArxiu, {
                '.targeta-definicio-etiqueta': `MENJAR ${actual + 1} DE ${preguntes.length} · D'ON ÉS?`,
                '.targeta-definicio-text': preguntes[actual].definicio,
            });

            const targetes = document.createElement('div');
            targetes.className = 'targetes';
            targetes.append(...barrejar(MENJARS).map(({ nom, tipus, il }) => {
                const targeta = posarText(clonar('plantilla-targeta'), { '.fitxa-etiqueta': tipus, '.fitxa-titol': nom });
                targeta.dataset.nom = nom;
                targeta.querySelector('.targeta-imatge').appendChild(clonar(il));
                return targeta;
            }));

            // Delegació: un sol listener per a les quatre targetes
            targetes.addEventListener('click', (e) => {
                const targeta = e.target.closest('.targeta');
                if (!targeta || actual >= preguntes.length) {
                    return;
                }
                if (targeta.dataset.nom !== preguntes[actual].nom) {
                    targeta.classList.remove('targeta--error');
                    void targeta.offsetWidth; // reinicia l'animació
                    targeta.classList.add('targeta--error');
                    equivocat('Aquest menjar no és d\'aquí. Torna a llegir la descripció.');
                    return;
                }
                const { resposta } = preguntes[actual++];
                targeta.disabled = true;
                targeta.classList.add('targeta--correcta');
                motor.encert();
                motor.diuNuria(`Correcte! ${resposta}`);
                motor.repteSuperat();
                if (actual < preguntes.length) {
                    mostrarDocument();
                }
            });

            mostrarDocument();
            zona.append(documentArxiu, targetes);
        },
    },

    {
        titol: 'Història d\'Alemanya',
        instruccio: 'Arrossega cada telegrama a la safata VERTADER o FALS (o fes clic a la safata) abans que s\'acabi el temps.',
        nuria: 'Han arribat telegrames sobre la història d\'Alemanya. Alguns diuen mentides: arxiva\'ls bé. Necessites 5 encerts.',
        pistes: ['El Mur de Berlín dividia la ciutat de Berlín en dues parts: l\'est i l\'oest.'],
        reptes: 5,

        preparar(zona, motor) {
            const telegrames = barrejar(TELEGRAMES);
            const historial = []; // { correcte } de cada telegrama arxivat

            const punts = document.createElement('ol');
            punts.className = 'punts-resultat';
            punts.append(...telegrames.map(() => document.createElement('li')));

            const origen = document.createElement('div');
            origen.className = 'telegrama-origen';
            const safates = clonar('plantilla-safates');

            const encerts = () => historial.reduce((total, { correcte }) => total + (correcte ? 1 : 0), 0);
            const errors = () => historial.length - encerts();

            const mostrarTelegrama = () => {
                const num = historial.length;
                const telegrama = posarText(clonar('plantilla-telegrama'), {
                    '.telegrama-num': `Nº ${String(num + 1).padStart(2, '0')} / ${String(telegrames.length).padStart(2, '0')}`,
                    '.telegrama-text': telegrames[num].text,
                });
                telegrama.id = `telegrama-${num}`;
                ferArrossegable(telegrama);
                origen.replaceChildren(telegrama);
            };

            // Nivell acabat (superat, sense intents o sense telegrames): no s'arxiva res més
            const acabat = () => encerts() >= this.reptes || errors() >= INTENTS
                || historial.length >= telegrames.length;

            const arxivar = (safata) => {
                if (acabat()) {
                    return;
                }
                const telegrama = telegrames[historial.length];
                const correcte = (safata.dataset.resposta === 'true') === telegrama.vertader;

                const tira = document.createElement('span');
                tira.className = `tira ${correcte ? 'tira--correcta' : 'tira--incorrecta'}`;
                tira.textContent = telegrama.text;
                safata.querySelector('.safata-vf-llista').appendChild(tira);
                punts.children[historial.length].className = correcte ? 'punt--correcte' : 'punt--incorrecte';
                safata.classList.add(correcte ? 'safata-vf--encert' : 'safata-vf--error');
                setTimeout(() => safata.classList.remove('safata-vf--encert', 'safata-vf--error'), 500);

                historial.push({ correcte });
                if (acabat()) {
                    origen.replaceChildren();
                } else {
                    mostrarTelegrama();
                }

                if (!correcte) {
                    equivocat(`Compte! Aquell telegrama era ${telegrama.vertader ? 'vertader' : 'fals'}.`);
                    return;
                }
                motor.encert();
                motor.diuNuria('Correcte! Telegrama arxivat.');
                motor.repteSuperat();
                if (encerts() === this.reptes) {
                    motor.diuNuria(`Has arxivat bé ${encerts()} de ${historial.length} telegrames.`);
                }
            };

            // Delegació: un sol listener per a les dues safates; arrossegar també hi deixa el telegrama
            safates.addEventListener('click', (e) => {
                const safata = e.target.closest('.safata-vf');
                if (safata) {
                    arxivar(safata);
                }
            });
            safates.querySelectorAll('.safata-vf').forEach((safata) => ferCasella(safata, () => arxivar(safata)));

            mostrarTelegrama();
            zona.append(punts, origen, safates);
        },
    },
];

/* ---------- Registre d'entrada i inici ---------- */

/** Durant el registre s'amaguen la botonera, els botons del panell i el progrés, que encara no fan res */
function mostrarControls(visibles) {
    document.querySelectorAll('.botonera, .panell-accions, .progres-nivell').forEach((element) => {
        element.classList.toggle('ocult', !visibles);
    });
}

function iniciar() {
    mostrarControls(true);
    motor = new MotorJoc({ nivells: NIVELLS });
}

/** Formulari previ: valida el nom d'agent i, si és correcte, arrenca el joc */
function demanarRegistre() {
    const formulari = clonar('plantilla-registre');
    const camp = formulari.querySelector('#agent-nom');
    const error = formulari.querySelector('.dossier-error');

    const avisar = (text = '') => {
        error.textContent = text;
        camp.classList.toggle('dossier-any--error', text !== '');
        camp.setAttribute('aria-invalid', String(text !== ''));
    };

    camp.addEventListener('input', () => avisar());

    formulari.addEventListener('submit', (e) => {
        e.preventDefault();
        const nom = camp.value.trim().replace(/\s+/g, ' ');

        if (nom === '') {
            return avisar('Escriu el teu nom d\'agent.');
        }
        if (nom.length < 3 || nom.length > 20) {
            return avisar('El nom ha de tenir entre 3 i 20 caràcters.');
        }
        if (!FORMAT_AGENT.test(nom)) {
            return avisar('Fes servir només lletres i espais, i comença per una lletra.');
        }
        memoria.desar('agent', nom);
        iniciar();
    });

    mostrarControls(false);
    posarText(document, {
        '#repte-eyebrow': 'REGISTRE D\'ENTRADA',
        '#repte-titol': 'Identifica\'t, agent',
        '#repte-instruccio': 'Escriu el teu nom d\'agent per obrir l\'expedient d\'Alemanya.',
        '#nuria-text': 'Hola! Soc la Núria, l\'arxivera. Abans d\'entrar a l\'arxiu, digue\'m el teu nom d\'agent.',
    });
    document.getElementById('zona-joc').replaceChildren(formulari);
    camp.focus();
}

if (memoria.llegir('agent')) {
    iniciar();
} else {
    demanarRegistre();
}
