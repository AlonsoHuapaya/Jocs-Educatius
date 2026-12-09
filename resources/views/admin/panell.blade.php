@extends('admin.plantilla')

@section('title', 'Estadístiques')
@section('eyebrow', 'Panell d\'administració')

@section('content')

<section class="admin-xifres">
    <div class="admin-xifra">
        <small>Jugadors registrats</small>
        <strong>{{ $totalJugadors }}</strong>
    </div>
    <div class="admin-xifra">
        <small>Partides jugades</small>
        <strong>{{ $totalPartides }}</strong>
    </div>
</section>

<h2 class="admin-subtitol">Per joc</h2>

@if ($estadistiquesPerJoc->isEmpty())
    <p class="admin-buit">Encara no hi ha cap partida desada.</p>
@else
    <table class="admin-taula">
        <thead>
            <tr>
                <th>Joc</th>
                <th>Partides</th>
                <th>Guanyades</th>
                <th>% èxit</th>
                <th>Puntuació mitjana</th>
                <th>Millor puntuació</th>
                <th>Durada mitjana</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($estadistiquesPerJoc as $joc)
                <tr>
                    <td>{{ $joc->nom }}</td>
                    <td>{{ $joc->partides }}</td>
                    <td>{{ $joc->guanyades }}</td>
                    <td>{{ $joc->partides > 0 ? round($joc->guanyades / $joc->partides * 100) : 0 }} %</td>
                    <td>{{ number_format((float) $joc->mitjanaPuntuacio, 1, ',', '.') }}</td>
                    <td>{{ $joc->millorPuntuacio }}</td>
                    <td>{{ gmdate('i:s', (int) round($joc->mitjanaDurada)) }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>
@endif

<h2 class="admin-subtitol">Rànquing de jugadors</h2>

@if ($millorsJugadors->isEmpty())
    <p class="admin-buit">Encara no hi ha cap jugador amb partides.</p>
@else
    <table class="admin-taula">
        <thead>
            <tr>
                <th>#</th>
                <th>Jugador</th>
                <th>Punts totals</th>
                <th>Partides</th>
                <th></th>
            </tr>
        </thead>
        <tbody>
            @foreach ($millorsJugadors as $posicio => $jugador)
                <tr>
                    <td>{{ $posicio + 1 }}</td>
                    <td>{{ $jugador->nom }}</td>
                    <td>{{ $jugador->puntsTotals }}</td>
                    <td>{{ $jugador->partides }}</td>
                    <td><a href="{{ route('admin.partides.index', ['usuari' => $jugador->id]) }}" class="btn-text">Veure partides</a></td>
                </tr>
            @endforeach
        </tbody>
    </table>
@endif

@endsection
