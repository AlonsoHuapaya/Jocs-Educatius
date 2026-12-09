@extends('admin.plantilla')

@section('title', 'Administradors')
@section('eyebrow', 'Superadministració')

@section('content')

<p class="admin-context">
    <a href="{{ route('superadmin.administradors.create') }}" class="btn admin-btn admin-btn--inline">Nou administrador</a>
</p>

@if ($administradors->isEmpty())
    <p class="admin-buit">Encara no hi ha cap administrador.</p>
@else
    <table class="admin-taula">
        <thead>
            <tr>
                <th>Nom</th>
                <th>Correu</th>
                <th>Accions</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($administradors as $administrador)
                <tr>
                    <td>{{ $administrador->nom }}</td>
                    <td>{{ $administrador->correu }}</td>
                    <td class="admin-accions">
                        <a href="{{ route('superadmin.administradors.edit', $administrador) }}" class="btn-text">Editar</a>
                        <form method="POST" action="{{ route('superadmin.administradors.destroy', $administrador) }}"
                              onsubmit="return confirm('Segur que vols donar de baixa aquest administrador?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn-text btn-text--perill">Donar de baixa</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
@endif

@endsection
