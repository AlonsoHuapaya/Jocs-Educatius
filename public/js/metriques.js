/* =========================================================
   VISTA "MÈTRIQUES"
   1. Carrega Pyodide i les llibreries de Python.
   2. Demana les partides a Laravel (GET /metriques/dades).
   3. Executa public/python/metriques.py → analitzar(json).
   4. Pinta els indicadors, les taules i els gràfics (imatges base64).
   ========================================================= */

const estatText = document.querySelector('#estat-text');

function posarEstat(text) {
    estatText.textContent = text;
}

/** Crea un indicador: número gran + etiqueta */
function indicador(valor, etiqueta, nomMetrica = '') {
    const div = document.createElement('div');
    div.className = 'indicador';
    div.innerHTML = `<strong></strong><span></span><small></small>`;
    div.querySelector('strong').textContent = valor;
    div.querySelector('span').textContent = etiqueta;
    div.querySelector('small').textContent = nomMetrica;
    return div;
}

/** Omple una <table> a partir d'una llista d'objectes (una fila per objecte) */
function omplirTaula(taula, files, columnes) {
    const cap = columnes.map(c => `<th>${c.titol}</th>`).join('');
    taula.innerHTML = `<thead><tr>${cap}</tr></thead><tbody></tbody>`;
    const cos = taula.querySelector('tbody');
    for (const fila of files) {
        const tr = document.createElement('tr');
        for (const c of columnes) {
            const td = document.createElement('td');
            const valor = fila[c.camp];
            td.textContent = (valor === null || valor === undefined) ? '—' : valor;
            tr.appendChild(td);
        }
        cos.appendChild(tr);
    }
}

function pintarIndicadors(m) {
    const caixa = document.querySelector('#indicadors');
    caixa.append(
        indicador(m.player_count, 'Jugadors únics', 'player_count'),
        indicador(m.total_sessions, 'Sessions', 'total_sessions'),
        indicador(`${m.retention_rate}%`, 'Tornen a jugar', 'retention_rate'),
        indicador(`${m.churn_rate}%`, 'Abandonen', 'churn_rate'),
        indicador(`${m.average_session_length} s`, `Durada mitjana (${m.average_session_length_min} min)`, 'average_session_length'),
        indicador(m.sessions_per_player, 'Sessions per jugador', 'sessions / player_count'),
        indicador(`${m.win_rate}%`, 'Partides guanyades', 'win_rate'),
        indicador(m.average_errors, 'Errors per partida', 'mean(errors_made)'),
        indicador(m.dau_mitja, 'Jugadors actius per dia', 'DAU mitjà'),
        indicador(m.mau_mitja, 'Jugadors actius per mes', 'MAU mitjà'),
        indicador(m.dau_mau, 'DAU / MAU', 'stickiness'),
    );
}

function pintarNeteja(inspeccio, neteja) {
    document.querySelector('#neteja').append(
        indicador(neteja.files_inicials, 'Files carregades'),
        indicador(neteja.nuls_eliminats, 'Amb valors buits'),
        indicador(neteja.duplicats_eliminats, 'Duplicades'),
        indicador(neteja.anomalies_eliminades, 'Anòmales'),
        indicador(neteja.valors_corregits, 'Valors corregits'),
        indicador(neteja.files_finals, 'Files finals'),
    );

    omplirTaula(document.querySelector('#taula-columnes'), inspeccio.columnes, [
        { camp: 'columna', titol: 'Columna' },
        { camp: 'tipus', titol: 'Tipus' },
        { camp: 'no_nuls', titol: 'No nuls' },
        { camp: 'nuls', titol: 'Nuls' },
    ]);

    omplirTaula(document.querySelector('#taula-describe'), inspeccio.describe, [
        { camp: 'variable', titol: 'Variable' },
        { camp: 'count', titol: 'count' },
        { camp: 'mean', titol: 'mean' },
        { camp: 'std', titol: 'std' },
        { camp: 'min', titol: 'min' },
        { camp: '50%', titol: '50%' },
        { camp: 'max', titol: 'max' },
    ]);
}

function pintarNivells(nivells) {
    omplirTaula(document.querySelector('#taula-nivells'), nivells, [
        { camp: 'etapa', titol: 'Nivell' },
        { camp: 'partides', titol: 'Partides' },
        { camp: 'jugadors', titol: 'Jugadors' },
        { camp: 'taxa_victoria', titol: '% guanyades' },
        { camp: 'errors_mitjans', titol: 'Errors mitjans' },
        { camp: 'durada_mitjana', titol: 'Durada mitjana (s)' },
        { camp: 'abandonaments', titol: 'Hi fan l\'última partida' },
    ]);
}

function pintarModel(model) {
    const info = document.querySelector('#model-info');
    if (model.error) {
        info.textContent = model.error;
        return;
    }
    info.textContent = `${model.algorisme} · objectiu: returning_player · variables de la primera partida: `
        + `${model.variables.join(', ')} · entrenament ${model.n_train} jugadors, test ${model.n_test}`;

    document.querySelector('#model-indicadors').append(
        indicador(model.accuracy, 'Accuracy'),
        indicador(model.precision, 'Precision'),
        indicador(model.recall, 'Recall'),
        indicador(model.roc_auc, 'ROC-AUC'),
    );
}

function pintarGrafics(grafics) {
    for (const img of document.querySelectorAll('img[data-grafic]')) {
        const src = grafics[img.dataset.grafic];
        if (src) {
            img.src = src;
        } else {
            img.closest('figure').hidden = true;   // p. ex. el model sense prou dades
        }
    }
}

async function iniciar() {
    const { urlDades, urlPython } = document.body.dataset;

    try {
        posarEstat('Carregant Python (Pyodide)…');
        const pyodide = await loadPyodide();

        posarEstat('Carregant pandas, matplotlib i scikit-learn…');
        await pyodide.loadPackage(['pandas', 'matplotlib', 'scikit-learn']);

        posarEstat('Carregant les partides…');
        // Les dues peticions es fan alhora
        const [respostaDades, respostaCodi] = await Promise.all([
            fetch(urlDades, { headers: { Accept: 'application/json' } }),
            fetch(urlPython),
        ]);
        if (!respostaDades.ok || !respostaCodi.ok) {
            throw new Error('No s\'han pogut carregar les dades o el codi de Python.');
        }
        const textDades = await respostaDades.text();
        const codiPython = await respostaCodi.text();

        posarEstat('Analitzant les dades i entrenant el model…');
        await pyodide.runPythonAsync(codiPython);
        const analitzar = pyodide.globals.get('analitzar');
        const resultat = JSON.parse(analitzar(textDades));
        analitzar.destroy();

        if (resultat.error) {
            throw new Error(resultat.error);
        }

        pintarIndicadors(resultat.metriques);
        pintarNeteja(resultat.inspeccio, resultat.neteja);
        pintarNivells(resultat.nivells);
        pintarModel(resultat.model);
        pintarGrafics(resultat.grafics);

        document.querySelector('#estat').hidden = true;
        document.querySelector('#contingut').hidden = false;
    } catch (error) {
        console.error(error);
        document.querySelector('#estat').classList.add('estat--error');
        posarEstat(`Error: ${error.message}`);
    }
}

iniciar();
