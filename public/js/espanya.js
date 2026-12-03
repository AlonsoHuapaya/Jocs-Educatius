/* Jocs per aprendre · Espanya
   N1 situar plats típics al mapa · N2 triar l'esport de cada victòria · N3 formulari amb l'any.
   L'HTML és a les <template> de jocs/espanya.blade.php i l'aspecte a joc.css. */

/* ---------- Utilitats ---------- */

const clonar = (id) => document.getElementById(id).content.firstElementChild.cloneNode(true);

function omplir(element, textos) {
    Object.entries(textos).forEach(([selector, text]) => {
        element.querySelector(selector).textContent = text;
    });
    return element;
}

/** Errors: perd un intent i la Núria explica què ha fallat */
function fallar(motor, missatge) {
    motor.error();
    motor.diuNuria(missatge);
}

/* ---------- Tauler de fitxes: arrossegar o fer clic a la fitxa i després al lloc ----------
   Delegació: un sol listener a l'arrel per a totes les fitxes i llocs. */

class TaulerFitxes {
    #seleccionada = null;

    constructor(arrel) {
        this.arrel = arrel;
        this.safata = arrel.querySelector('.linia-safata');
        arrel.addEventListener('click', (e) => this.#clic(e.target));
        arrel.addEventListener('keydown', (e) => {
            if ((e.key === 'Enter' || e.key === ' ') && e.target.matches('[tabindex]')) {
                e.preventDefault();
                this.#clic(e.target);
            }
        });
        ferCasella(this.safata, (fitxa) => this.tornarASafata(fitxa));
    }

    afegirFitxa(fitxa) {
        fitxa.tabIndex = 0;
        ferArrossegable(fitxa);
        this.safata.appendChild(fitxa);
    }

    afegirLloc(lloc) {
        lloc.tabIndex = 0;
        ferCasella(lloc, (fitxa) => this.colocar(fitxa, lloc));
    }

    colocar(fitxa, lloc) {
        if (lloc.classList.contains('lloc--correcte')) {
            return;
        }
        const forat = lloc.querySelector('[data-forat]');
        const anterior = forat.querySelector('.fitxa');
        if (anterior && anterior !== fitxa) {
            this.tornarASafata(anterior);
        }
        forat.replaceChildren(fitxa);
        lloc.classList.remove('lloc--incorrecte');
        this.#seleccionar(null);
    }

    tornarASafata(fitxa) {
        const forat = fitxa.closest('[data-forat]');
        this.safata.appendChild(fitxa);
        if (forat) {
            forat.textContent = 'Deixa-hi un plat';
        }
        this.#seleccionar(null);
    }

    /** Corregeix els llocs pendents. Torna null si encara n'hi ha de buits. */
    comprovar() {
        const pendents = [...this.arrel.querySelectorAll('[data-resposta]:not(.lloc--correcte)')];
        if (!pendents.every((lloc) => lloc.querySelector('.fitxa'))) {
            return null;
        }
        return pendents.map((lloc) => {
            const fitxa = lloc.querySelector('.fitxa');
            const correcte = fitxa.dataset.id === lloc.dataset.resposta;
            lloc.classList.add(correcte ? 'lloc--correcte' : 'lloc--incorrecte');
            if (correcte) {
                fitxa.draggable = false;
                fitxa.tabIndex = -1;
            } else {
                this.tornarASafata(fitxa);
            }
            return { lloc, correcte };
        });
    }

    #clic(objectiu) {
        const fitxa = objectiu.closest('.fitxa');
        const lloc = objectiu.closest('[data-resposta]');

        if (fitxa && !fitxa.closest('.lloc--correcte')) {
            this.#seleccionar(this.#seleccionada === fitxa ? null : fitxa);
        } else if (lloc && this.#seleccionada) {
            this.colocar(this.#seleccionada, lloc);
        } else if (objectiu.closest('.linia-safata') && this.#seleccionada) {
            this.tornarASafata(this.#seleccionada);
        }
    }

    #seleccionar(fitxa) {
        this.#seleccionada?.classList.remove('fitxa--seleccionada');
        fitxa?.classList.add('fitxa--seleccionada');
        this.#seleccionada = fitxa;
        this.arrel.classList.toggle('amb-seleccio', fitxa !== null);
    }
}

/* ---------- Dades ---------- */

// costat: on va la informació respecte del punt (per defecte, a sota)
const PLATS_CIUTATS = [
    { id: 'madrid', ciutat: 'MADRID', titol: 'Entrepà de calamars arrebossats', costat: 'dreta' },
    { id: 'barcelona', ciutat: 'BARCELONA', titol: 'Pa amb tomàquet, oli i sal', costat: 'amunt' },
    { id: 'sevilla', ciutat: 'SEVILLA', titol: 'Ous a la flamenca, amb tomàquet, pernil i pèsols', costat: 'amunt' },
    { id: 'oviedo', ciutat: 'OVIEDO', titol: 'Cachopo: vedella arrebossada farcida de pernil i formatge' },
];

// Nivell 2: es descriu una gran victòria de la selecció i s'ha de triar de quin esport és
const VICTORIES = [
    {
        nom: 'Futbol', il: 'il-futbol',
        definicio: 'Mundial de Sud-àfrica 2010: Espanya guanya la final contra Holanda.',
        resposta: 'El 2010 Espanya va guanyar el seu primer Mundial de futbol.',
    },
    {
        nom: 'Bàsquet', il: 'il-basquet',
        definicio: 'Mundial del Japó 2006: Espanya guanya la final contra Grècia.',
        resposta: 'El 2006 Espanya va guanyar el seu primer Mundial de bàsquet.',
    },
    {
        nom: 'Waterpolo', il: 'il-waterpolo',
        definicio: 'Jocs Olímpics d\'Atlanta 1996: Espanya guanya la medalla d\'or contra Croàcia.',
        resposta: 'El 1996 Espanya va guanyar l\'or olímpic de waterpolo.',
    },
    {
        nom: 'Handbol', il: 'il-handbol',
        definicio: 'Mundial d\'Espanya 2013, a Barcelona: Espanya guanya la final contra Dinamarca.',
        resposta: 'El 2013 Espanya va guanyar el Mundial d\'handbol jugant a casa.',
    },
];

const FETS_FRANQUISME = [
    { any: 1939, text: 'Acaba la Guerra Civil i comença la dictadura del general Franco.' },
    { any: 1953, text: 'Espanya signa els Pactes de Madrid amb els Estats Units.' },
    { any: 1955, text: 'Espanya és admesa a l\'Organització de les Nacions Unides (ONU).' },
    { any: 1959, text: 'El Pla d\'Estabilització obre l\'economia i comença el «desarrollisme».' },
    { any: 1975, text: 'Mor Franco i Joan Carles I és proclamat rei.' },
];

const FORMAT_ANY = /^\d{4}$/; // exactament quatre xifres
const [INICI, FI] = [1939, 1975];

/* ---------- Nivells ---------- */

const NIVELLS = [
    {
        titol: 'Ruta gastronòmica',
        instruccio: 'Situa cada plat a la seva ciutat: arrossega\'l, o fes clic al plat i després a la ciutat. Quan acabis, prem «Comprova».',
        nuria: 'Arribem a Espanya! Cada ciutat té el seu plat típic. Saps on es menja cadascun?',
        pistes: [
            'A Catalunya, el pa amb tomàquet acompanya gairebé tots els àpats.',
            'El cachopo és un plat d\'Astúries, al nord, i Oviedo n\'és la capital.',
            'A la Plaza Mayor de Madrid hi ha bars que fan entrepans de calamars des de fa molts anys.',
        ],
        reptes: PLATS_CIUTATS.length,

        preparar(zona) {
            // Tauler nou a cada partida: així el listener delegat no es duplica en reiniciar
            const arrel = clonar('plantilla-tauler');
            zona.appendChild(arrel);
            this.tauler = new TaulerFitxes(arrel);

            PLATS_CIUTATS.forEach(({ id, ciutat, costat }) => {
                const agulla = omplir(clonar('plantilla-agulla'), { '.agulla-nom': ciutat });
                Object.assign(agulla.dataset, { resposta: id, nom: ciutat });
                agulla.classList.add(`agulla--${id}`, ...(costat ? [`agulla--${costat}`] : []));
                arrel.querySelector('.mapa-joc').appendChild(agulla);
                this.tauler.afegirLloc(agulla);
            });

            barrejar(PLATS_CIUTATS).forEach(({ id, titol }) => {
                const fitxa = omplir(clonar('plantilla-fitxa'), { '.fitxa-etiqueta': 'PLAT', '.fitxa-titol': titol });
                fitxa.id = `fet-${id}`;
                fitxa.dataset.id = id;
                this.tauler.afegirFitxa(fitxa);
            });
        },

        comprovar(zona, motor) {
            const resultats = this.tauler.comprovar();
            if (!resultats) {
                motor.diuNuria('Primer situa un plat a cada ciutat del mapa.');
                return;
            }
            const encerts = resultats.filter(({ correcte }) => correcte);
            encerts.forEach(({ lloc }) => {
                motor.encert();
                motor.repteSuperat();
            });

            if (encerts.length < resultats.length) {
                fallar(motor, `${encerts.length} de ${resultats.length} ben situats. T'he tornat els altres a la safata.`);
            }
        },
    },

    {
        titol: 'Campions!',
        instruccio: 'Llegeix quina victòria va aconseguir Espanya i tria de quin esport és.',
        nuria: 'Espanya ha guanyat títols en molts esports. Endevines a quin esport pertany cada victòria?',
        pistes: [
            'Al futbol es marquen pocs gols: la final del 2010 va acabar 1 a 0.',
            'Al bàsquet es fan molts punts: la final del 2006 va acabar 70 a 47.',
            'L\'únic d\'aquests títols que és una medalla olímpica és el del waterpolo.',
        ],
        reptes: VICTORIES.length,

        preparar(zona, motor) {
            const preguntes = barrejar(VICTORIES);
            let actual = 0;

            const documentArxiu = clonar('plantilla-document');
            const mostrarDocument = () => omplir(documentArxiu, {
                '.targeta-definicio-etiqueta': `VICTÒRIA ${actual + 1} DE ${preguntes.length} · DE QUIN ESPORT ÉS?`,
                '.targeta-definicio-text': preguntes[actual].definicio,
            });

            const targetes = document.createElement('div');
            targetes.className = 'targetes';
            targetes.append(...barrejar(VICTORIES).map(({ nom, il }) => {
                const targeta = omplir(clonar('plantilla-targeta'), { '.fitxa-etiqueta': 'ESPORT', '.fitxa-titol': nom });
                targeta.dataset.nom = nom;
                targeta.querySelector('.targeta-imatge').appendChild(clonar(il));
                return targeta;
            }));

            // Delegació: un sol listener per a totes les targetes
            targetes.addEventListener('click', (e) => {
                const targeta = e.target.closest('.targeta');
                if (!targeta || actual >= preguntes.length) {
                    return;
                }
                if (targeta.dataset.nom !== preguntes[actual].nom) {
                    targeta.classList.remove('targeta--error');
                    void targeta.offsetWidth; // reinicia l'animació
                    targeta.classList.add('targeta--error');
                    fallar(motor, 'No és aquest esport. Torna a llegir la victòria.');
                    return;
                }
                targeta.disabled = true;
                targeta.classList.add('targeta--correcta');
                const { resposta } = preguntes[actual++];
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
        titol: 'El franquisme',
        instruccio: 'Escriu l\'any de cada fet i arxiva l\'expedient abans que s\'acabi el temps.',
        nuria: 'L\'arxiu del règim està desordenat. Posa l\'any a cada expedient: et diré si és abans o després.',
        pistes: ['Els Pactes amb els Estats Units i l\'entrada a l\'ONU van ser a mitjans dels anys cinquanta, amb dos anys de diferència.'],
        reptes: FETS_FRANQUISME.length,

        preparar(zona, motor) {
            const fets = barrejar(FETS_FRANQUISME);
            let actual = 0;

            const resultats = document.createElement('ol');
            resultats.className = 'punts-resultat';
            resultats.append(...fets.map(() => document.createElement('li')));

            const dossier = clonar('plantilla-dossier');
            const camp = dossier.querySelector('.dossier-any');
            const boto = dossier.querySelector('button');

            const avisar = (text = '') => {
                dossier.querySelector('.dossier-error').textContent = text;
                camp.classList.toggle('dossier-any--error', text !== '');
                camp.setAttribute('aria-invalid', String(text !== ''));
            };

            const mostrarFet = (enfocar = true) => {
                omplir(dossier, {
                    '.dossier-numero': `Nº ${String(actual + 1).padStart(2, '0')} / ${String(fets.length).padStart(2, '0')}`,
                    '.dossier-text': fets[actual].text,
                });
                camp.value = '';
                camp.disabled = boto.disabled = false;
                dossier.classList.remove('dossier--arxivat');
                avisar();
                if (enfocar) {
                    camp.focus();
                }
            };

            camp.addEventListener('input', () => avisar());

            dossier.addEventListener('submit', (e) => {
                e.preventDefault();
                const valor = camp.value.trim();
                const any = Number(valor);
                const fet = fets[actual];

                // Format i rang: només avisen, no resten intents
                if (!FORMAT_ANY.test(valor)) {
                    return avisar('Escriu l\'any amb quatre xifres, per exemple 1960.');
                }
                if (any < INICI || any > FI) {
                    return avisar(`El franquisme va de ${INICI} a ${FI}.`);
                }
                if (any !== fet.any) {
                    avisar(any < fet.any ? 'Massa aviat: va passar més tard.' : 'Massa tard: va passar abans.');
                    return fallar(motor, 'Aquest any no és correcte.');
                }

                dossier.classList.add('dossier--arxivat');
                camp.disabled = boto.disabled = true;
                resultats.children[actual++].className = 'punt--correcte';
                motor.encert();
                motor.diuNuria(`Correcte: ${fet.any}. Expedient arxivat.`);
                motor.repteSuperat();
                if (actual < fets.length) {
                    setTimeout(mostrarFet, 900);
                }
            });

            zona.append(resultats, dossier);
            mostrarFet(false);
        },
    },
];

const motor = new MotorJoc({ nivells: NIVELLS });