<!DOCTYPE html>
<html lang="ca">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title') | Administració · Arxiu Històric</title>

    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('css/styles.css') }}">
    <link rel="stylesheet" href="{{ asset('css/admin.css') }}">
</head>

<body class="pagina-admin">

<header class="capcalera">
    <div class="logo">ARXIU <span>HISTÒRIC</span> · <small>Administració</small></div>

    <nav class="admin-nav" aria-label="Menú d'administració">
        <a href="{{ route('admin.index') }}" @class(['actiu' => request()->routeIs('admin.index')])>Estadístiques</a>
        <a href="{{ route('admin.usuaris.index') }}" @class(['actiu' => request()->routeIs('admin.usuaris.*')])>Jugadors</a>
        <a href="{{ route('admin.partides.index') }}" @class(['actiu' => request()->routeIs('admin.partides.*')])>Partides</a>
        @if (auth()->user()->esSuperadministrador())
            <a href="{{ route('superadmin.administradors.index') }}" @class(['actiu' => request()->routeIs('superadmin.*')])>Administradors</a>
        @endif
    </nav>

    <div class="usuari">
        <a href="{{ route('inici') }}" class="btn-text">Tornar al mapa</a>
        <span>{{ auth()->user()->nom }}</span>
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

<main class="admin-main">
    <div class="eyebrow">@yield('eyebrow', 'Administració')</div>
    <h1 class="admin-titol">@yield('title')</h1>

    @if ($errors->any())
        <div class="admin-errors" role="alert">
            @foreach ($errors->all() as $error)
                <p>{{ $error }}</p>
            @endforeach
        </div>
    @endif

    @yield('content')
</main>

</body>
</html>
