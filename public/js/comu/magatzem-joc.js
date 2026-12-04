/* =========================================================
   Jocs per aprendre · Magatzem del joc (magatzem-joc.js)

   Desa al navegador (localStorage) dues dades de cada joc:
       - el nivell on s'ha quedat l'usuari;
       - el rècord de punts de cada nivell.

   Les claus porten l'usuari i el joc perquè dos usuaris del
   mateix navegador, o dos jocs diferents, no es barregin:
       arxiu-historic.{usuari}.{codi}.nivell      → 2
       arxiu-historic.{usuari}.{codi}.record-1    → 848

   localStorage només guarda text: en llegir, el passem a número.
   El fa servir el motor (motor-joc.js); els jocs no el toquen.
   ========================================================= */

class MagatzemJoc {
    #prefix;

    /**
     * @param {string} usuari Id de l'usuari (data-usuari de la plantilla)
     * @param {string} codi Codi del joc (data-codi de la plantilla)
     */
    constructor(usuari, codi) {
        this.#prefix = `arxiu-historic.${usuari}.${codi}`;
    }

    /**
     * Llegeix un número desat
     * @param {string} clau Per exemple 'nivell' o 'record-1'
     * @returns {number|null} El número, o null si no hi ha res desat
     */
    llegir(clau) {
        const text = localStorage.getItem(`${this.#prefix}.${clau}`);
        if (text === null) {
            return null;
        }

        const numero = Number(text);
        // Si no és un enter (una dada antiga o malmesa), fem com si no hi hagués res
        if (!Number.isInteger(numero)) {
            return null;
        }
        return numero;
    }

    /**
     * Desa un número
     * @param {string} clau Per exemple 'nivell' o 'record-1'
     * @param {number} valor
     */
    desar(clau, valor) {
        localStorage.setItem(`${this.#prefix}.${clau}`, valor);
    }
}
