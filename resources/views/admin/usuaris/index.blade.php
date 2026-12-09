@extends('admin.plantilla')

@section('title', 'Jugadors')

@section('content')

<form method="GET" action="{{ route('admin.usuaris.index') }}" class="admin-filtres">
    <input type="search" name="cerca" value="{{ $cerca }}" placeholder="Cerca per nom o correu" aria-label="Cerca per nom o correu">
    <button type="submit" class="btn admin-btn">Cerca</button>
</form>

@if ($usuaris->isEmpty())
    <p class="admin-buit">No hi ha cap jugador{{ $cerca !== '' ? ' que coincideixi amb la cerca' : '' }}.</p>
@else
    <table class="admin-taula">
        <thead>
            <tr>
                <th>Nom</th>
                <th>Correu</th>
                <th>Progrés</th>
                <th>Partides</th>
                <th>Punts</th>
                <th>Accions</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($usuaris as $usuari)
                <tr>
                    <td>{{ $usuari->nom }}</td>
                    <td>{{ $usuari->correu }}</td>
                    <td>Joc {{ $usuari->progresJoc }}</td>
                    <td>{{ $usuari->partides_count }}</td>
                    <td>{{ $usuari->partides_sum_puntuacio ?? 0 }}</td>
                    <td class="admin-accions">
                        <a href="{{ route('admin.partides.index', ['usuari' => $usuari->id]) }}" class="btn-text">Partides</a>
                        <a href="{{ route('admin.usuaris.edit', $usuari) }}" class="btn-text">Editar</a>
                        <form method="POST" action="{{ route('admin.usuaris.destroy', $usuari) }}"
                              onsubmit="return confirm('Segur que vols eliminar aquest jugador i totes les seves partides?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn-text btn-text--perill">Eliminar</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>

    {{ $usuaris->links('pagination::simple-default') }}
@endif

@endsection
