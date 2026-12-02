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

            <section class="history-panel">

                <div class="logo">
                    ARXIUS <span>HISTÒRICS</span>
                </div>

                <div class="history-content">

                    <div class="eyebrow">
                        Història · Memòria · Cultura
                    </div>

                    <h1>
                        @yield('history-title')
                    </h1>

                    <p>
                        @yield('history-text')
                    </p>

                </div>

                <div class="timeline">

                    <div class="timeline-item">
                        <small>GASTRONOMIA</small>
                        <span>Itàlia</span>
                    </div>

                    <div class="timeline-item">
                        <small>FUTBOL</small>
                        <span>Espanya</span>
                    </div>

                    <div class="timeline-item">
                        <small>INVENTS I CIÈNCIA</small>
                        <span>Alemanya</span>
                    </div>

                </div>

            </section>

            @yield('content')

        </div>

    </body>
</html>