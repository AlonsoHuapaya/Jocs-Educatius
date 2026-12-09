@extends('admin.plantilla')

@section('title', 'Editar jugador')

@section('content')

<form method="POST" action="{{ route('admin.usuaris.update', $usuari) }}" class="admin-form">
    @csrf
    @method('PUT')

    <div class="form-group">
        <label for="nom">Nom</label>
        <input type="text" id="nom" name="nom" value="{{ old('nom', $usuari->nom) }}" required maxlength="100">
    </div>

    <div class="form-group">
        <label for="correu">Correu electrònic</label>
        <input type="email" id="correu" name="correu" value="{{ old('correu', $usuari->correu) }}" required maxlength="150">
    </div>

    <div class="form-group">
        <label for="progresJoc">Progrés (joc on és el jugador)</label>
        <select id="progresJoc" name="progresJoc">
            @for ($i = 1; $i <= $totalJocs + 1; $i++)
                <option value="{{ $i }}" @selected((int) old('progresJoc', $usuari->progresJoc) === $i)>
                    {{ $i <= $totalJocs ? "Joc $i" : 'Tots els jocs acabats' }}
                </option>
            @endfor
        </select>
    </div>

    <div class="admin-form-botons">
        <button type="submit" class="btn admin-btn">Desar canvis</button>
        <a href="{{ route('admin.usuaris.index') }}" class="btn btn--secundari admin-btn">Cancel·lar</a>
    </div>
</form>

@endsection
