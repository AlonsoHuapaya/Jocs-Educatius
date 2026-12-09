<!DOCTYPE html>
<html lang="ca">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-yEPZ7jP9S0QKiUQ0m3jjsO4ProIW7wvR9gXkI7JOGa2XVsw53Yke2bsdkBbjmmiX" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js" integrity="sha384-WyOxWvTyr1QaMPfiPJSv76iReVthorl5uWlFtZPyK0IEB0hGzo9y5Bp9mYanr8Bu" crossorigin="anonymous"></script>

        <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">

        <link rel="stylesheet" href="{{ asset('css/styles.css') }}">

        <title>@yield('title')</title>
    </head>
    <body>
        <div class="container">

            {{-- Panell esquerre: és igual a totes les pàgines que fan servir aquesta plantilla --}}
            <section class="history-panel">

                <div class="logo">
                    JOCS <span>PER APRENDRE</span>
                </div>

                <div class="history-content">

                    <div class="eyebrow">
                        Esport · Ciència · Gastronomia
                    </div>

                    <h1>
                        Tres països,<br>
                        nou reptes,<br>
                        <span>un viatge.</span>
                    </h1>

                    <p>
                        Viatja per Itàlia, Alemanya i Espanya i posa a prova
                        el que saps d'esport, ciència i gastronomia.
                        Supera els reptes de cada país per desbloquejar
                        la parada següent.
                    </p>

                </div>

                {{-- Les parades del viatge surten de config/jocs.php, en l'ordre en què es desbloquegen --}}
                <div class="timeline">

                    @foreach (config('jocs') as $joc)
                        <div class="timeline-item">
                            <small>Parada {{ ['I', 'II', 'III', 'IV', 'V'][$joc['numero'] - 1] ?? $joc['numero'] }}</small>
                            <span>{{ $joc['nom'] }}</span>
                        </div>
                    @endforeach

                </div>

            </section>

            {{-- Panell dret: cada pàgina hi posa el seu contingut (login, registre…) --}}
            @yield('content')

        </div>

    </body>
</html>