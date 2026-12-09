@extends('plantillas.joc')

@section('title', $joc['nom'] . ' | Jocs per aprendre')

@section('content')
    {{-- La mecànica de cada nivell la crea public/js/alemanya.js --}}
@endsection

@section('scripts')
    {{--
        Plantilles HTML del joc. Van fora de la zona de joc perquè el motor
        la buida a cada nivell. El JS només les clona i les omple.
    --}}

    {{-- Passaport de viatger: formulari abans de començar --}}
    <template id="plantilla-registre">
        <form class="dossier" novalidate>
            <p class="dossier-cap">
                <span>PASSAPORT · CONTROL D'ENTRADA</span>
                <span>PARADA ALEMANYA</span>
            </p>
            <p class="dossier-text">Abans d'entrar a Alemanya, escriu el teu nom al passaport.</p>
            <div class="dossier-camp">
                <label class="dossier-etiqueta" for="agent-nom">NOM DEL VIATGER</label>
                <input class="dossier-any dossier-nom" id="agent-nom" name="agent" type="text"
                       maxlength="20" autocomplete="nickname" placeholder="El teu nom"
                       aria-describedby="agent-error">
                <button class="btn-joc btn-joc--principal" type="submit">ENTRA A ALEMANYA</button>
            </div>
            <p class="dossier-error" id="agent-error" role="alert"></p>
        </form>
    </template>

    {{-- Nivell 1: línia cronològica --}}
    <template id="plantilla-linia">
        <div class="tauler">
            <div class="linia-temps"></div>
            <div class="linia-safata" tabindex="0" aria-label="Fets per col·locar"></div>
        </div>
    </template>

    <template id="plantilla-punt">
        <div class="linia-temps-punt">
            <span class="linia-temps-any"></span>
            <div class="casella" role="button" data-forat>?</div>
        </div>
    </template>

    <template id="plantilla-fitxa">
        <div class="fitxa" role="button">
            <span class="fitxa-etiqueta">FET</span>
            <span class="fitxa-titol"></span>
        </div>
    </template>

    {{-- Nivell 2: descripció d'un menjar i targetes il·lustrades de ciutats i regions --}}
    <template id="plantilla-document">
        <div class="targeta-definicio">
            <p class="targeta-definicio-etiqueta"></p>
            <p class="targeta-definicio-text" aria-live="polite"></p>
        </div>
    </template>

    <template id="plantilla-targeta">
        <button type="button" class="targeta">
            <span class="targeta-imatge"></span>
            <span class="targeta-cos">
                <span class="fitxa-etiqueta"></span>
                <span class="fitxa-titol"></span>
            </span>
        </button>
    </template>

    {{-- Il·lustracions de les ciutats i regions (els colors van per classe a joc.css) --}}
    <template id="il-frankfurt">
        <svg viewBox="0 0 120 90" aria-hidden="true">
            <rect class="il-paper-fosc" x="16" y="42" width="15" height="38"/>
            <rect class="il-paper" x="33" y="24" width="17" height="56"/>
            <path class="il-paper" d="M52 80 V18 L60 9 L68 18 V80 Z"/>
            <rect class="il-accent" x="59" y="2" width="2" height="8"/>
            <rect class="il-paper-fosc" x="70" y="32" width="15" height="48"/>
            <rect class="il-tinta" x="87" y="48" width="16" height="32"/>
            <path class="il-tinta" d="M37 30 h9 v3 h-9 Z M37 38 h9 v3 h-9 Z M37 46 h9 v3 h-9 Z M37 54 h9 v3 h-9 Z M56 24 h8 v3 h-8 Z M56 32 h8 v3 h-8 Z M56 40 h8 v3 h-8 Z M56 48 h8 v3 h-8 Z"/>
            <path class="il-aigua" d="M8 80 H112 V87 H8 Z"/>
        </svg>
    </template>

    <template id="il-hamburg">
        <svg viewBox="0 0 120 90" aria-hidden="true">
            <rect class="il-paper-fosc" x="64" y="26" width="8" height="16"/>
            <rect class="il-accent" x="64" y="30" width="8" height="4"/>
            <rect class="il-paper" x="44" y="40" width="34" height="16"/>
            <path class="il-tinta" d="M49 45 h5 v4 h-5 Z M58 45 h5 v4 h-5 Z M67 45 h5 v4 h-5 Z"/>
            <rect class="il-gris" x="24" y="46" width="18" height="10"/>
            <rect class="il-paper-fosc" x="80" y="46" width="16" height="10"/>
            <path class="il-accent" d="M16 56 H104 L94 70 H26 Z"/>
            <path class="il-aigua" d="M6 72 Q16 66 26 72 T46 72 T66 72 T86 72 T106 72 L114 72 V86 H6 Z"/>
        </svg>
    </template>

    <template id="il-baviera">
        <svg viewBox="0 0 120 90" aria-hidden="true">
            <path class="il-tinta" d="M4 82 L32 34 L50 58 L74 22 L116 82 Z"/>
            <path class="il-paper" d="M32 34 L26 44 L32 41 L38 45 Z M74 22 L66 34 L74 31 L81 36 Z"/>
            <rect class="il-paper" x="46" y="52" width="30" height="30"/>
            <rect class="il-paper" x="40" y="42" width="9" height="40"/>
            <path class="il-accent" d="M38 42 L44.5 30 L51 42 Z"/>
            <rect class="il-paper" x="73" y="38" width="9" height="44"/>
            <path class="il-accent" d="M71 38 L77.5 26 L84 38 Z"/>
            <path class="il-tinta" d="M43 50 h3 v5 h-3 Z M76 46 h3 v5 h-3 Z M52 58 h4 v5 h-4 Z M66 58 h4 v5 h-4 Z"/>
            <path class="il-marro-fosc" d="M56 82 V72 Q61 66 66 72 V82 Z"/>
        </svg>
    </template>

    <template id="il-berlin">
        <svg viewBox="0 0 120 90" aria-hidden="true">
            <path class="il-accent" d="M50 28 L52 20 L58 14 L64 14 L68 20 L70 28 Z"/>
            <rect class="il-paper" x="30" y="28" width="60" height="6"/>
            <rect class="il-paper" x="16" y="34" width="88" height="10"/>
            <path class="il-paper-fosc" d="M20 44 h7 v32 h-7 Z M35 44 h7 v32 h-7 Z M50 44 h7 v32 h-7 Z M63 44 h7 v32 h-7 Z M78 44 h7 v32 h-7 Z M93 44 h7 v32 h-7 Z"/>
            <rect class="il-paper" x="12" y="76" width="96" height="6"/>
        </svg>
    </template>

    {{-- Nivell 3: telegrames i safates --}}
    <template id="plantilla-telegrama">
        <div class="telegrama">
            <span class="telegrama-cap">
                <span>TELEGRAMA · HISTÒRIA</span>
                <span class="telegrama-num"></span>
            </span>
            <span class="telegrama-text"></span>
        </div>
    </template>

    <template id="plantilla-safates">
        <div class="safates-vf">
            <button type="button" class="safata-vf safata-vf--vertader" data-resposta="true">
                <span class="safata-vf-icona" aria-hidden="true">
                    <svg viewBox="0 0 24 24"><path d="M4 12.5l5 5L20 6.5" fill="none" stroke="currentColor" stroke-width="3"/></svg>
                </span>
                <span class="safata-vf-nom">VERTADER</span>
                <span class="safata-vf-llista"></span>
            </button>
            <button type="button" class="safata-vf safata-vf--fals" data-resposta="false">
                <span class="safata-vf-icona" aria-hidden="true">
                    <svg viewBox="0 0 24 24"><path d="M5 5l14 14M19 5L5 19" fill="none" stroke="currentColor" stroke-width="3"/></svg>
                </span>
                <span class="safata-vf-nom">FALS</span>
                <span class="safata-vf-llista"></span>
            </button>
        </div>
    </template>

    <script src="{{ asset('js/alemanya.js') }}"></script>
@endsection
