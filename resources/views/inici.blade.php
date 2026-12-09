<!DOCTYPE html>
<html lang="ca">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>El teu recorregut | Jocs per aprendre</title>

    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;0,700;1,500&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('css/styles.css') }}">
</head>

<body class="pagina-mapa">

{{-- ===================== CAPÇALERA ===================== --}}
<header class="capcalera">
    <div class="logo">CULTURA <span>EUROPEA</span></div>

    <div class="progres" aria-label="Parades completades: {{ $completats }} de {{ $jocs->count() }}">
        <span class="progres-text">Parades completades</span>
        <span class="progres-barres">
            @foreach ($jocs as $joc)
                <i class="progres-barra progres-barra--{{ $joc['estat'] }}"></i>
            @endforeach
        </span>
        <strong>{{ $completats }}/{{ $jocs->count() }}</strong>
    </div>

    <div class="usuari">
        <span>{{ $usuari->nom }}</span>
        <a href="{{ route('metriques') }}" class="btn-text">Mètriques</a>
        @if ($usuari->esAdministrador())
            <a href="{{ route('admin.index') }}" class="btn-text">Administració</a>
        @endif
        @if ($usuari->esSuperadministrador())
            <a href="{{ route('superadmin.administradors.index') }}" class="btn-text">Administradors</a>
        @endif
        <form method="POST" action="{{ route('logout') }}">
            @csrf
            <button type="submit" class="btn-text">Tanca la sessió</button>
        </form>
    </div>
</header>

@if (session('success') || session('error'))
    <div class="avis {{ session('error') ? 'avis--error' : '' }}" role="status">
        {{ session('success') ?? session('error') }}
    </div>
@endif

<main class="layout">

    {{-- ===================== MAPA ===================== --}}
    <section class="mapa-zona">
        <div class="mapa-cap">
            <div class="eyebrow">El teu recorregut</div>
            <h1>Europa</h1>
            <p>Tria un país al mapa. Supera els seus reptes per desbloquejar la parada següent.</p>
        </div>

        <div class="mapa-marc">
            <svg class="mapa" viewBox="110 140 720 590" role="group" aria-label="Mapa d'Europa amb les parades del joc">
                <rect class="mapa-mar" width="1000" height="760"/>

                @include('partials.mapa-europa')

                {{-- Ruta entre els països, en ordre de desbloqueig --}}
                @foreach ($jocs->values() as $i => $joc)
                    @php $seguent = $jocs->values()->get($i + 1); @endphp
                    @if ($seguent)
                        @php
                            [$x1, $y1] = $joc['marcador'];
                            [$x2, $y2] = $seguent['marcador'];
                        @endphp
                        <path class="ruta {{ $joc['estat'] === 'completat' ? 'ruta--feta' : '' }}"
                              d="M{{ $x1 }},{{ $y1 }} Q{{ ($x1 + $x2) / 2 - 40 }},{{ min($y1, $y2) - 30 }} {{ $x2 }},{{ $y2 }}"/>
                    @endif
                @endforeach

                {{-- Segells sobre cada país --}}
                @foreach ($jocs as $codi => $joc)
                    @php [$x, $y] = $joc['marcador']; @endphp
                    <g class="segell segell--{{ $joc['estat'] }}" data-pais="{{ $codi }}"
                       transform="translate({{ $x }} {{ $y }})"
                       tabindex="0" role="button"
                       aria-label="Parada {{ $joc['numero'] }}: {{ $joc['nom'] }} ({{ $joc['estat'] }})">
                        @if ($joc['estat'] === 'disponible')
                            <circle class="segell-pols" r="30"/>
                        @endif
                        <circle class="segell-cercle" r="24"/>
                        <circle class="segell-vora" r="19"/>
                        @if ($joc['estat'] === 'bloquejat')
                            {{-- Candau --}}
                            <path class="segell-icona" d="M-6,-1 v-4 a6,6 0 0 1 12,0 v4 M-8,-1 h16 v11 h-16 z"/>
                        @elseif ($joc['estat'] === 'completat')
                            <path class="segell-icona" d="M-8,0 l5,6 l11,-12"/>
                        @else
                            <text class="segell-num" y="7">{{ ['I', 'II', 'III', 'IV', 'V'][$joc['numero'] - 1] ?? $joc['numero'] }}</text>
                        @endif
                        <text class="segell-nom" y="46">{{ $joc['nom'] }}</text>
                    </g>
                @endforeach
            </svg>
        </div>
    </section>

    {{-- ===================== PARADES ===================== --}}
    <aside class="expedients">
        @if ($jocActual)
            <div class="continua">
                <div class="eyebrow">{{ $completats === 0 ? 'Comença aquí' : 'On ho vas deixar' }}</div>
                <h2>Parada {{ $jocActual['numero'] }} · {{ $jocActual['nom'] }}</h2>
                <a class="btn" href="{{ route('joc.show', $jocs->search($jocActual)) }}">
                    {{ $completats === 0 ? 'Comença el viatge' : 'Continua el viatge' }}
                </a>
            </div>
        @else
            <div class="continua continua--fet">
                <div class="eyebrow">Viatge completat</div>
                <h2>Has completat totes les parades</h2>
                <p>Pots tornar a jugar a qualsevol per millorar la teva puntuació.</p>
            </div>
        @endif

        <ol class="llista-expedients">
            @foreach ($jocs as $codi => $joc)
                <li class="expedient expedient--{{ $joc['estat'] }}" id="expedient-{{ $codi }}" data-pais="{{ $codi }}">
                    <div class="expedient-cap">
                        <span class="expedient-num">Parada {{ ['I', 'II', 'III', 'IV', 'V'][$joc['numero'] - 1] ?? $joc['numero'] }}</span>
                        <span class="etiqueta etiqueta--{{ $joc['estat'] }}">
                            @switch($joc['estat'])
                                @case('completat') Completada @break
                                @case('disponible') Oberta @break
                                @default Amb candau
                            @endswitch
                        </span>
                    </div>

                    <h3>{{ $joc['nom'] }} <small>{{ $joc['periode'] }}</small></h3>
                    <p class="expedient-titol">{{ $joc['titol'] }}</p>
                    <p class="expedient-desc">{{ $joc['descripcio'] }}</p>

                    <ul class="nivells">
                        @foreach ($joc['nivells'] as $n => $nivell)
                            <li><span>{{ $n + 1 }}</span>{{ $nivell }}</li>
                        @endforeach
                    </ul>

                    @if ($joc['estat'] === 'bloquejat')
                        <span class="btn btn--bloquejat" aria-disabled="true">
                            Completa la parada anterior
                        </span>
                    @else
                        <a class="btn {{ $joc['estat'] === 'completat' ? 'btn--secundari' : '' }}"
                           href="{{ route('joc.show', $codi) }}">
                            {{ $joc['estat'] === 'completat' ? 'Torna a jugar' : 'Juga' }}
                        </a>
                    @endif
                </li>
            @endforeach
        </ol>
    </aside>

</main>

<script>
    // En clicar un país (o el seu segell), es destaca la seva parada a la llista.
    document.querySelectorAll('.mapa [data-pais]').forEach((el) => {
        const seleccionar = () => {
            const codi = el.dataset.pais;
            document.querySelectorAll('[data-pais]').forEach((e) =>
                e.classList.toggle('seleccionat', e.dataset.pais === codi));
            document.getElementById('expedient-' + codi)
                ?.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        };
        el.addEventListener('click', seleccionar);
        el.addEventListener('keydown', (e) => {
            if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); seleccionar(); }
        });
    });
</script>

</body>
</html>
