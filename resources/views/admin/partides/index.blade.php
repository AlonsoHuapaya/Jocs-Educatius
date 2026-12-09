@extends('admin.plantilla')

@section('title', 'Partides')

@section('content')

<form method="GET" action="{{ route('admin.partides.index') }}" class="admin-filtres">
    <select name="joc" aria-label="Filtra per joc">
        <option value="">Tots els jocs</option>
        @foreach ($jocs as $joc)
            <option value="{{ $joc->id }}" @selected($idJoc === $joc->id)>{{ $joc->nom }}</option>
        @endforeach
    </select>
    @if ($idUsuari)
        <input type="hidden" name="usuari" value="{{ $idUsuari }}">
    @endif
    <button type="submit" class="btn admin-btn">Filtra</button>
    @if ($idJoc || $idUsuari)
        <a href="{{ route('admin.partides.index') }}" class="btn-text">Treure filtres</a>
    @endif
</form>

@if ($partides->isEmpty())
    <p class="admin-buit">No hi ha cap partida.</p>
@else
    <table class="admin-taula">
        <thead>
            <tr>
                <th>#</th>
                <th>Data</th>
                <th>Jugador</th>
                <th>Joc</th>
                <th>Nivell</th>
                <th>Resultat</th>
                <th>Punts</th>
                <th>Errors</th>
                <th>Durada</th>
                <th>Accions</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($partides as $partida)
                <tr>
                    <td>{{ $partida->id }}</td>
                    <td>{{ $partida->data }}</td>
                    <td>{{ $partida->usuari?->nom ?? '—' }}</td>
                    <td>{{ $partida->joc?->nom ?? '—' }}</td>
                    <td>{{ $partida->nivell?->nom ?? '—' }}</td>
                    <td>{{ $partida->guanyada ? 'Guanyada' : 'Perduda' }}</td>
                    <td>{{ $partida->puntuacio }}</td>
                    <td>{{ $partida->numErrors }}</td>
                    <td>{{ gmdate('i:s', (int) $partida->durada) }}</td>
                    <td class="admin-accions">
                        <a href="{{ route('admin.partides.edit', $partida) }}" class="btn-text">Editar</a>
                        <form method="POST" action="{{ route('admin.partides.destroy', $partida) }}"
                              onsubmit="return confirm('Segur que vols eliminar la partida #{{ $partida->id }}?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn-text btn-text--perill">Eliminar</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>

    {{ $partides->links('pagination::simple-default') }}
@endif

@endsection
