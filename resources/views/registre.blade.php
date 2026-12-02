@extends('plantillas.main')

@section('title')
    Registre | Jocs per aprendre
@endsection

@section('history-title')
    Aprendre<br>
    també és<br>
    <span>jugar.</span>
@endsection

@section('history-text')
    De l'esport als grans invents, passant pels plats
    més famosos: a cada país t'esperen tres reptes
    diferents. Crea el teu compte i comença el viatge
    per Europa.
@endsection

@section('content')
    <section class="register-panel">

        <div class="register-box">

            <div class="eyebrow">
                Accés al joc
            </div>

            <h2>Crea el teu compte</h2>

            <p class="subtitle">
                Registra't per jugar, guardar les teves
                puntuacions i desbloquejar nous països.
            </p>

            @if ($errors->any())
                <div class="missatge-error">
                    @foreach ($errors->all() as $error)
                        <p>{{ $error }}</p>
                    @endforeach
                </div>
            @endif

            <form action="{{ route('registre.store') }}" method="POST">

                @csrf

                <div class="form-group">
                    <label for="name">Nom complet</label>

                    <input
                        type="text"
                        id="name"
                        name="name"
                        value="{{ old('name') }}"
                        placeholder="El teu nom"
                        required
                        autocomplete="name"
                    >
                </div>

                <div class="form-group">
                    <label for="email">Correu electrònic</label>

                    <input
                        type="email"
                        id="email"
                        name="email"
                        value="{{ old('email') }}"
                        placeholder="nom@exemple.cat"
                        required
                        autocomplete="email"
                    >
                </div>

                <div class="form-group">
                    <label for="password">Contrasenya</label>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="••••••••••"
                        required
                        autocomplete="new-password"
                    >
                </div>

                <div class="form-group">
                    <label for="password_confirmation">Confirmació de la contrasenya</label>

                    <input
                        type="password"
                        id="password_confirmation"
                        name="password_confirmation"
                        placeholder="Repeteix la contrasenya"
                        required
                        autocomplete="new-password"
                    >
                </div>

                <button type="submit" class="btn btn-register">
                    Crear compte →
                </button>

            </form>

            <div class="login-link">
                Ja tens un compte?
                <a href="{{ route('login') }}">Inicia sessió</a>
            </div>

            <div class="footer">
                JOCS PER APRENDRE · CULTURA GENERAL
            </div>

        </div>

    </section>
@endsection
