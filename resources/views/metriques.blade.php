<!DOCTYPE html>
<html lang="ca">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mètriques | Arxiu Històric</title>

    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('css/styles.css') }}">
    <link rel="stylesheet" href="{{ asset('css/metriques.css') }}">

    {{-- Pyodide: Python (amb pandas, matplotlib i scikit-learn) dins del navegador --}}
    <script src="https://cdn.jsdelivr.net/pyodide/v0.29.5/full/pyodide.js"></script>
    <script src="{{ asset('js/metriques.js') }}" defer></script>
</head>

<body class="pagina-metriques"
      data-url-dades="{{ route('metriques.dades') }}"
      data-url-python="{{ asset('python/metriques.py') }}">

{{-- ===================== CAPÇALERA ===================== --}}
<header class="capcalera">
    <div class="logo">ARXIU <span>HISTÒRIC</span></div>
    <div class="usuari">
        <a href="{{ route('inici') }}" class="btn-text">← Tornar al mapa</a>
        <span>{{ Auth::user()->nom }}</span>
        <form method="POST" action="{{ route('logout') }}">
            @csrf
            <button type="submit" class="btn-text">Tanca la sessió</button>
        </form>
    </div>
</header>

<main class="metriques">

    <div class="metriques-cap">
        <div class="eyebrow">Analítica del joc</div>
        <h1>Mètriques</h1>
    </div>

    {{-- Missatge mentre es carrega Python (tarda uns segons la primera vegada) --}}
    <div id="estat" class="estat" role="status">
        <span class="estat-punt"></span>
        <span id="estat-text">Carregant Python…</span>
    </div>

    <div id="contingut" hidden>

        {{-- ===================== 1. INDICADORS ===================== --}}
        <section class="bloc">
            <h2>Indicadors principals</h2>
            <div class="indicadors" id="indicadors"></div>
        </section>

        {{-- ===================== 2. DETALL DE LES MÈTRIQUES ===================== --}}
        <section class="bloc">
            <h2>Mètriques capturades</h2>
            <table class="taula">
                <thead><tr><th>Mètrica</th><th>Columna a PARTIDA</th><th>Descripció</th></tr></thead>
                <tbody>
                    <tr><td>username</td><td>USUARI.nom</td><td>Nom del jugador.</td></tr>
                    <tr><td>session_id</td><td>id</td><td>Identificador de la sessió (cada partida és una sessió).</td></tr>
                    <tr><td>date_time</td><td>data</td><td>Data i hora de la partida.</td></tr>
                    <tr><td>session_length</td><td>durada</td><td>Durada de la sessió en segons.</td></tr>
                    <tr><td>level_reached</td><td>id_Nivell → ordreDesbloqueig</td><td>Nivell jugat (1, 2 o 3). Als gràfics, J1-N2 = joc 1, nivell 2.</td></tr>
                    <tr><td>game</td><td>id_Joc</td><td>Joc (país) de la partida.</td></tr>
                    <tr><td>errors_made</td><td>numErrors</td><td>Errors comesos (al 3r es perd el nivell).</td></tr>
                    <tr><td>score</td><td>puntuacio</td><td>Punts: 1000 − segons − 100 × errors (0 si es perd).</td></tr>
                    <tr><td>completed</td><td>guanyada</td><td>1 si supera el nivell, 0 si perd per errors o per temps.</td></tr>
                </tbody>
            </table>

            <h2 class="subtitol">Mètriques derivades</h2>
            <table class="taula">
                <thead><tr><th>Mètrica</th><th>Descripció</th></tr></thead>
                <tbody>
                    <tr><td>player_count</td><td>Nombre de jugadors únics.</td></tr>
                    <tr><td>returning_player</td><td>1 si el jugador té 2 o més sessions, 0 si només en té una.</td></tr>
                    <tr><td>retention_rate</td><td>% de jugadors amb 2 o més sessions.</td></tr>
                    <tr><td>churn_rate</td><td>% de jugadors amb una sola sessió.</td></tr>
                    <tr><td>average_session_length</td><td>Durada mitjana de les sessions.</td></tr>
                    <tr><td>DAU / MAU</td><td>Jugadors actius diaris / mensuals (mitjana) i la seva ràtio.</td></tr>
                    <tr><td>win_rate</td><td>% de partides guanyades.</td></tr>
                </tbody>
            </table>
        </section>

        {{-- ===================== 3. INSPECCIÓ I NETEJA ===================== --}}
        <section class="bloc">
            <h2>Inspecció i neteja de les dades</h2>
            <div class="indicadors indicadors--petits" id="neteja"></div>
            <div class="dues-columnes">
                <div>
                    <h3>Columnes (df.info)</h3>
                    <table class="taula" id="taula-columnes"></table>
                </div>
                <div>
                    <h3>Estadístiques (df.describe)</h3>
                    <div class="taula-scroll"><table class="taula" id="taula-describe"></table></div>
                </div>
            </div>
        </section>

        {{-- ===================== 4. VISUALITZACIÓ ===================== --}}
        <section class="bloc">
            <h2>Distribucions</h2>
            <div class="grafics">
                <figure><img data-grafic="retencio" alt="Retenció vs abandonament"></figure>
                <figure><img data-grafic="sessions_jugador" alt="Sessions per jugador"></figure>
                <figure><img data-grafic="durada" alt="Distribució de la durada de sessió"></figure>
                <figure><img data-grafic="puntuacio" alt="Distribució de la puntuació"></figure>
            </div>
        </section>

        <section class="bloc">
            <h2>Correlacions</h2>
            <div class="grafics">
                <figure><img data-grafic="correlacio" alt="Matriu de correlació"></figure>
                <figure><img data-grafic="dispersio" alt="Durada vs puntuació"></figure>
            </div>
        </section>

        <section class="bloc">
            <h2>Activitat en el temps</h2>
            <div class="grafics grafics--una">
                <figure><img data-grafic="activitat" alt="Activitat diària"></figure>
            </div>
        </section>

        <section class="bloc">
            <h2>Nivells i abandonament</h2>
            <div class="grafics">
                <figure><img data-grafic="errors_nivell" alt="Errors mitjans per nivell"></figure>
                <figure><img data-grafic="victories_nivell" alt="Partides guanyades per nivell"></figure>
                <figure><img data-grafic="abandonament" alt="Nivell on els jugadors deixen de jugar"></figure>
            </div>
            <h3>Resum per nivell</h3>
            <div class="taula-scroll"><table class="taula" id="taula-nivells"></table></div>
        </section>

        {{-- ===================== 5. MODEL DE PREDICCIÓ ===================== --}}
        <section class="bloc">
            <h2>Model de predicció: el jugador tornarà?</h2>
            <p class="nota" id="model-info"></p>
            <div class="indicadors" id="model-indicadors"></div>
            <div class="grafics">
                <figure><img data-grafic="model_matriu" alt="Matriu de confusió"></figure>
                <figure><img data-grafic="model_roc" alt="Corba ROC"></figure>
                <figure><img data-grafic="model_importancies" alt="Importància de les variables"></figure>
                <figure class="figura-ampla"><img data-grafic="model_arbre" alt="Arbre de decisió"></figure>
            </div>
        </section>

    </div>
</main>

</body>
</html>
