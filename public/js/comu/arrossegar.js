/* =========================================================
   Jocs per aprendre · Arrossegar i deixar anar (arrossegar.js)

   Dues funcions per fer servir l'API Drag and Drop als jocs:
       ferArrossegable(fitxa)            → la fitxa es pot arrossegar
       ferCasella(casella, quanDeixen)   → s'hi poden deixar fitxes

   Funciona com l'exemple dels apunts (unitat 05): la fitxa guarda
   el seu id a dataTransfer en començar, i la casella el recupera
   en el drop per trobar-la amb getElementById.
   ========================================================= */

/**
 * Fa arrossegable una fitxa. Cal que tingui un id únic.
 * @param {HTMLElement} fitxa
 */
function ferArrossegable(fitxa) {
    fitxa.draggable = true;
    fitxa.addEventListener('dragstart', iniciArrossegar);
    fitxa.addEventListener('dragend', acabarArrossegar);
}

/**
 * Converteix un element en una casella on es poden deixar fitxes
 * @param {HTMLElement} casella
 * @param {(fitxa: HTMLElement, casella: HTMLElement) => void} quanDeixen Funció que s'executa en deixar-hi una fitxa
 */
function ferCasella(casella, quanDeixen) {
    casella.addEventListener('dragenter', permetreDeixar);
    casella.addEventListener('dragover', permetreDeixar);
    casella.addEventListener('dragleave', sortirCasella);

    // Cada casella fa una cosa diferent en rebre una fitxa (la funció quanDeixen),
    // per això aquest listener és una funció fletxa que la recorda
    casella.addEventListener('drop', (e) => {
        e.preventDefault();
        e.currentTarget.classList.remove('drag-over');

        const id = e.dataTransfer.getData('text/plain');
        const fitxa = document.getElementById(id);
        if (fitxa !== null) {
            quanDeixen(fitxa, e.currentTarget);
        }
    });
}

/* ---------- Listeners amb nom: una sola funció per a totes les fitxes i caselles ---------- */

function iniciArrossegar(e) {
    e.dataTransfer.setData('text/plain', e.currentTarget.id);
    e.currentTarget.classList.add('arrossegant');
}

function acabarArrossegar(e) {
    e.currentTarget.classList.remove('arrossegant');
}

function permetreDeixar(e) {
    e.preventDefault(); // obligatori a dragenter i dragover perquè salti el drop
    e.currentTarget.classList.add('drag-over');
}

function sortirCasella(e) {
    e.currentTarget.classList.remove('drag-over');
}
