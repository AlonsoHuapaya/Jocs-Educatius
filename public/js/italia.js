/* Jocs per aprendre · Itàlia
   N1 ordenar fets de la història d'Itàlia · N2 classificar aliments en caixes · N3 unir cada jugador amb el seu equip.
   L'HTML és a les <template> de jocs/italia.blade.php i l'aspecte a joc.css. */

/* ---------- Utilitats ---------- */

/** Clona el primer element d'una <template> de la vista */
const clonar = (id) => document.getElementById(id).content.firstElementChild.cloneNode(true);

/**
 * Omple els textos d'un element clonat
 * @param {HTMLElement} element
 * @param {Object<string, string>} textos { selector: text }
 */
function omplir(element, textos) {
    Object.entries(textos).forEach(([selector, text]) => {
        element.querySelector(selector).textContent = text;
    });
    return element;
}

/**
 * Resposta equivocada: la peça tremola, es perd un intent i la Núria ho explica
 * @param {MotorJoc} motor
 * @param {HTMLElement} peca Element que ha de tremolar
 * @param {string} classe Classe d'error de la peça
 * @param {string} missatge
 */
function fallar(motor, peca, classe, missatge) {
    peca.classList.remove(classe);
    void peca.offsetWidth; // reinicia l'animació si ja hi era
    peca.classList.add(classe);
    peca.addEventListener('animationend', () => peca.classList.remove(classe), { once: true });
    motor.diuNuria(missatge);
    motor.error();
}

/* ---------- Tauler: col·locar fitxes arrossegant-les o amb dos clics ----------
   El fan servir els nivells 1 i 2. Delegació: un sol listener per a tot el tauler,
   sigui quina sigui la fitxa o la casella on es clica. */

class Tauler {
    #safata;
    #quanColoca;
    #seleccionada = null;

    /**
     * @param {HTMLElement} arrel Element que conté la safata i les caselles
     * @param {(fitxa: HTMLElement, casella: HTMLElement) => void} quanColoca
     */
    constructor(arrel, quanColoca) {
        this.#safata = arrel.querySelector('.linia-safata');
        this.#quanColoca = quanColoca;

        arrel.addEventListener('click', (e) => this.#clic(e.target));
        arrel.addEventListener('keydown', (e) => {
            if ((e.key === 'Enter' || e.key === ' ') && e.target.tabIndex === 0) {
                e.preventDefault();
                this.#clic(e.target);
            }
        });
        ferCasella(this.#safata, (fitxa) => this.tornarASafata(fitxa));
    }

    afegirFitxa(fitxa) {
        fitxa.tabIndex = 0;
        ferArrossegable(fitxa);
        this.#safata.appendChild(fitxa);
    }

    afegirCasella(casella) {
        casella.tabIndex = 0;
        ferCasella(casella, (fitxa) => this.#colocar(fitxa, casella));
    }

    tornarASafata(fitxa) {
        this.#safata.appendChild(fitxa);
        this.#seleccionar(null);
    }

    /** La fitxa ja està resolta: no es pot tornar a moure */
    fixar(fitxa) {
        fitxa.draggable = false;
        fitxa.tabIndex = -1;
    }

    #colocar(fitxa, casella) {
        this.#seleccionar(null);
        this.#quanColoca(fitxa, casella);
    }

    #clic(objectiu) {
        const fitxa = objectiu.closest('.fitxa');
        const casella = objectiu.closest('[data-casella]');

        if (fitxa?.draggable && fitxa !== this.#seleccionada) {
            this.#seleccionar(fitxa);
        } else if (fitxa === this.#seleccionada && fitxa !== null) {
            this.#seleccionar(null);
        } else if (casella && this.#seleccionada) {
            this.#colocar(this.#seleccionada, casella);
        } else if (objectiu.closest('.linia-safata') && this.#seleccionada) {
            this.tornarASafata(this.#seleccionada);
        }
    }

    #seleccionar(fitxa) {
        this.#seleccionada?.classList.remove('fitxa--seleccionada');
        fitxa?.classList.add('fitxa--seleccionada');
        this.#seleccionada = fitxa;
    }
}

/* ---------- Dades ---------- */

const ORDINALS = ['1r', '2n', '3r', '4t', '5è'];

// Nivell 1: fets de la història d'Itàlia. Els anys abans de Crist van en negatiu
const FETS_HISTORIA = [
    { id: 'roma', any: -753, titol: 'Segons la llegenda, els germans Ròmul i Rem funden la ciutat de Roma' },
    { id: 'pompeia', any: 79, titol: 'El volcà Vesuvi entra en erupció i la cendra cobreix la ciutat de Pompeia' },
    { id: 'gioconda', any: 1503, titol: 'Leonardo da Vinci comença a pintar la Gioconda' },
    { id: 'galileu', any: 1610, titol: 'Galileu Galilei descobreix les llunes de Júpiter amb el seu telescopi' },
    { id: 'unificacio', any: 1861, titol: 'Neix el Regne d\'Itàlia: tots els territoris s\'uneixen en un sol país' },
];

// L'ordre correcte surt dels anys, no de l'ordre en què s'escriuen els fets a la llista
const ORDRE_HISTORIA = [...FETS_HISTORIA].sort((a, b) => a.any - b.any);

/**
 * Any per mostrar: aC abans de Crist, dC fins a l'any 1000 i la xifra sola a partir d'aquí
 * @param {number} any
 */
function formatarAny(any) {
    if (any < 0) {
        return `${-any} aC`;
    }
    return any < 1000 ? `${any} dC` : String(any);
}

// Nivell 2: a les fitxes només hi surt el nom de l'aliment
const CARPETES = [
    { id: 'seca', nom: 'Pasta seca', descripcio: 'Farina i aigua, assecada per guardar-la molt temps' },
    { id: 'farcida', nom: 'Pasta farcida', descripcio: 'Amaga carn, formatge o verdura a dins' },
    { id: 'altres', nom: 'Altres aliments', descripcio: 'Productes típics d\'Itàlia que no són pasta' },
];

const ALIMENTS = [
    { id: 'espaguetis', carpeta: 'seca', nom: 'Espaguetis' },
    { id: 'penne', carpeta: 'seca', nom: 'Penne' },
    { id: 'fusilli', carpeta: 'seca', nom: 'Fusilli' },
    { id: 'raviolis', carpeta: 'farcida', nom: 'Raviolis' },
    { id: 'tortellini', carpeta: 'farcida', nom: 'Tortel·linis' },
    { id: 'prosciutto', carpeta: 'altres', nom: 'Prosciutto' },
    { id: 'mozzarella', carpeta: 'altres', nom: 'Mozzarella' },
    { id: 'parmesa', carpeta: 'altres', nom: 'Parmesà' },
];

// Nivell 3: cada llegenda del futbol italià amb el seu equip. En unir-los, tots dos mostren el número de la parella
const PARELLES = [
    { id: 'juventus', jugador: 'Alessandro Del Piero', equip: 'Juventus' },
    { id: 'inter', jugador: 'Javier Zanetti', equip: 'Inter de Milà' },
    { id: 'milan', jugador: 'Paolo Maldini', equip: 'Milan' },
    { id: 'napols', jugador: 'Diego Armando Maradona', equip: 'Nàpols' },
    { id: 'roma', jugador: 'Francesco Totti', equip: 'Roma' },
];

/* ---------- Nivells ---------- */

const NIVELLS = [
    {
        titol: 'Viatge en el temps',
        instruccio: 'Ordena els fets del primer a l\'últim: arrossega cada fet a la seva posició (o fes clic al fet i després a la casella) i prem «Comprova».',
        nuria: 'Itàlia té gairebé tres mil anys d\'història. Ordena aquests moments del més antic al més recent!',
        pistes: [
            'Tot comença amb una llegenda: dos germans que, de petits, va cuidar una lloba.',
            'Quan el Vesuvi va entrar en erupció, Roma ja era un gran imperi.',
            'Leonardo va néixer més de cent anys abans que Galileu, i Itàlia no va ser un sol país fins al segle XIX.',
        ],
        reptes: FETS_HISTORIA.length,

        preparar(zona) {
            const arrel = clonar('plantilla-ordre');
            const linia = arrel.querySelector('.linia-ordre');

            this.tauler = new Tauler(arrel, (fitxa, casella) => {
                if (casella.classList.contains('casella--correcta')) {
                    return;
                }
                const anterior = casella.querySelector('.fitxa');
                if (anterior && anterior !== fitxa) {
                    this.tauler.tornarASafata(anterior);
                }
                casella.replaceChildren(fitxa);
                casella.classList.remove('casella--incorrecta');
            });

            ORDRE_HISTORIA.forEach(({ id }, posicio) => {
                const punt = clonar('plantilla-posicio');
                const casella = punt.querySelector('.casella');
                punt.querySelector('.linia-temps-any').textContent = ORDINALS[posicio];
                casella.dataset.resposta = id;
                casella.setAttribute('aria-label', `Posició ${ORDINALS[posicio]}`);
                this.tauler.afegirCasella(casella);
                linia.appendChild(punt);
            });

            barrejar(FETS_HISTORIA).forEach(({ id, titol }) => {
                const fitxa = omplir(clonar('plantilla-fitxa'), { '.fitxa-etiqueta': 'FET', '.fitxa-titol': titol });
                fitxa.id = `fet-${id}`;
                fitxa.dataset.id = id;
                this.tauler.afegirFitxa(fitxa);
            });

            zona.appendChild(arrel);
        },

        comprovar(zona, motor) {
            const pendents = [...zona.querySelectorAll('.casella:not(.casella--correcta)')];
            if (!pendents.every((casella) => casella.querySelector('.fitxa'))) {
                motor.diuNuria('Primer posa un fet a cada posició de la línia.');
                return;
            }

            const resultats = pendents.map((casella) => {
                const fitxa = casella.querySelector('.fitxa');
                const correcte = fitxa.dataset.id === casella.dataset.resposta;
                casella.classList.add(correcte ? 'casella--correcta' : 'casella--incorrecta');

                if (correcte) {
                    // El fet ben col·locat mostra el seu any a la fitxa i a la línia
                    const { any } = FETS_HISTORIA.find(({ id }) => id === fitxa.dataset.id);
                    fitxa.querySelector('.fitxa-etiqueta').textContent = formatarAny(any);
                    casella.previousElementSibling.textContent = formatarAny(any);
                    this.tauler.fixar(fitxa);
                } else {
                    this.tauler.tornarASafata(fitxa);
                }
                return correcte;
            });

            const encerts = resultats.filter(Boolean).length;
            const totsResolts = zona.querySelectorAll('.casella--correcta').length === FETS_HISTORIA.length;

            if (totsResolts) {
                motor.diuNuria('Molt bé! De la fundació de Roma a la Itàlia unida van passar més de 2.600 anys.');
            }
            for (let i = 0; i < encerts; i++) {
                motor.encert();
                motor.repteSuperat();
            }
            if (encerts < resultats.length) {
                motor.diuNuria(`${encerts} de ${resultats.length} ben ordenats. T'he tornat els altres a la safata.`);
                motor.error();
            }
        },
    },

    {
        titol: 'El rebost italià',
        instruccio: 'Posa cada aliment a la seva caixa: arrossega\'l (o fes clic a l\'aliment i després a la caixa).',
        nuria: 'Al rebost hi ha de tot barrejat! Classifica cada aliment: pasta seca, pasta farcida o altres aliments.',
        pistes: [
            'La pasta seca no porta res a dins: són fils, tubs o espirals.',
            'Si la pasta amaga carn, formatge o verdura a dins, és pasta farcida.',
            'El pernil i els formatges no són pasta: van a «Altres aliments».',
        ],
        reptes: ALIMENTS.length,

        preparar(zona, motor) {
            const arrel = clonar('plantilla-classificacio');
            const carpetes = arrel.querySelector('.carpetes');
            let classificats = 0;

            const tauler = new Tauler(arrel, (fitxa, carpeta) => {
                const aliment = ALIMENTS.find(({ id }) => id === fitxa.dataset.id);

                if (aliment.carpeta !== carpeta.dataset.carpeta) {
                    tauler.tornarASafata(fitxa);
                    fallar(motor, carpeta, 'carpeta--error', `Aquest aliment no va a «${carpeta.dataset.nom}». Torna-ho a provar.`);
                    return;
                }

                // Encert: la fitxa es converteix en una tira dins de la caixa
                const tira = clonar('plantilla-tira');
                tira.textContent = aliment.nom;
                tira.title = aliment.nom;
                carpeta.querySelector('.carpeta-contingut').appendChild(tira);
                fitxa.remove();
                classificats++;

                motor.encert();
                motor.diuNuria(`Correcte: ${carpeta.dataset.nom}.`);
                if (classificats === ALIMENTS.length) {
                    motor.diuNuria('Rebost endreçat! Ja saps distingir la pasta seca, la pasta farcida i altres tresors de la cuina italiana.');
                }
                motor.repteSuperat();
            });

            CARPETES.forEach(({ id, nom, descripcio }) => {
                const carpeta = omplir(clonar('plantilla-carpeta'), { '.carpeta-nom': nom, '.carpeta-descripcio': descripcio });
                carpeta.dataset.carpeta = id;
                carpeta.dataset.nom = nom;
                carpeta.setAttribute('aria-label', `Caixa ${nom}`);
                tauler.afegirCasella(carpeta);
                carpetes.appendChild(carpeta);
            });

            barrejar(ALIMENTS).forEach(({ id, nom }) => {
                const fitxa = omplir(clonar('plantilla-fitxa'), { '.fitxa-etiqueta': 'ALIMENT', '.fitxa-titol': nom });
                fitxa.id = `aliment-${id}`;
                fitxa.dataset.id = id;
                tauler.afegirFitxa(fitxa);
            });

            zona.appendChild(arrel);
        },
    },

    {
        titol: 'Llegendes del futbol',
        instruccio: 'Uneix cada jugador amb el seu equip: fes clic al jugador i després a l\'equip (o arrossega\'l a sobre).',
        nuria: 'Itàlia és terra de grans futbolistes! Uneix cada llegenda amb el seu equip abans que s\'acabi el temps.',
        pistes: [
            'Maradona va fer guanyar la primera lliga de la història al Nàpols, i Totti era el capità de l\'equip de la seva ciutat.',
        ],
        reptes: PARELLES.length,

        preparar(zona, motor) {
            const arrel = clonar('plantilla-parelles');
            const causes = arrel.querySelector('[data-tipus="causa"]');
            const consequencies = arrel.querySelector('[data-tipus="consequencia"]');
            let seleccionada = null;
            let unides = 0;

            const seleccionar = (causa) => {
                seleccionada?.classList.remove('parella--seleccionada');
                causa?.classList.add('parella--seleccionada');
                seleccionada = causa;
            };

            const unir = (causa, consequencia) => {
                seleccionar(null);
                if (consequencia.disabled) {
                    return;
                }
                if (causa.dataset.id !== consequencia.dataset.id) {
                    fallar(motor, consequencia, 'parella--error', 'Aquest no és el seu equip. Torna-ho a provar.');
                    return;
                }

                // Les dues peces queden unides amb el mateix número
                const numero = String(PARELLES.findIndex(({ id }) => id === causa.dataset.id) + 1);
                [causa, consequencia].forEach((parella) => {
                    parella.classList.add('parella--unida');
                    parella.querySelector('.parella-numero').textContent = numero;
                    parella.disabled = true;
                    parella.draggable = false;
                });
                unides++;

                motor.encert();
                motor.diuNuria(`Correcte! ${causa.querySelector('.parella-text').textContent} – ${consequencia.querySelector('.parella-text').textContent}.`);
                if (unides === PARELLES.length) {
                    motor.diuNuria('Golàs! Ja coneixes cinc llegendes del futbol italià. La pròxima parada és Alemanya.');
                }
                motor.repteSuperat();
            };

            barrejar(PARELLES).forEach(({ id, jugador }) => {
                const boto = omplir(clonar('plantilla-parella'), { '.fitxa-etiqueta': 'JUGADOR', '.parella-text': jugador });
                boto.id = `causa-${id}`;
                boto.dataset.id = id;
                ferArrossegable(boto);
                causes.appendChild(boto);
            });

            barrejar(PARELLES).forEach(({ id, equip }) => {
                const boto = omplir(clonar('plantilla-parella'), { '.fitxa-etiqueta': 'EQUIP', '.parella-text': equip });
                boto.dataset.id = id;
                ferCasella(boto, (causa) => unir(causa, boto));
                consequencies.appendChild(boto);
            });

            // Delegació: un sol listener per a tots els jugadors i equips
            arrel.addEventListener('click', (e) => {
                const parella = e.target.closest('.parella');
                if (!parella || parella.disabled) {
                    return;
                }
                if (parella.parentElement === causes) {
                    seleccionar(parella === seleccionada ? null : parella);
                } else if (seleccionada) {
                    unir(seleccionada, parella);
                } else {
                    motor.diuNuria('Primer tria un jugador de la columna de l\'esquerra.');
                }
            });

            zona.appendChild(arrel);
        },
    },
];

const motor = new MotorJoc({ nivells: NIVELLS });
