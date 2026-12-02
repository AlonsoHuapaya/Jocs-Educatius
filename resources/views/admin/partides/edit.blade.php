@extends('admin.plantilla')

@section('title', "Editar partida #{$partida->id}")

@section('content')

<p class="admin-context">
    {{ $partida->usuari?->nom ?? '—' }} · {{ $partida->joc?->nom ?? '—' }} · {{ $partida->nivell?->nom ?? '—' }} · {{ $partida->data }}
</p>

<form method="POST" action="{{ route('admin.partides.update', $partida) }}" class="admin-form">
    @csrf
    @method('PUT')

    <div class="form-group">
        <label for="guanyada">Resultat</label>
        <select id="guanyada" name="guanyada">
            <option value="1" @selected((bool) old('guanyada', $partida->guanyada))>Guanyada</option>
            <option value="0" @selected(! (bool) old('guanyada', $partida->guanyada))>Perduda (la puntuació passa a 0)</option>
        </select>
    </div>

    <div class="form-group">
        <label for="puntuacio">Puntuació (0 – 1000)</label>
        <input type="number" id="puntuacio" name="puntuacio" min="0" max="1000" value="{{ old('puntuacio', $partida->puntuacio) }}" required>
    </div>

    <div class="form-group">
        <label for="numErrors">Errors</label>
        <input type="number" id="numErrors" name="numErrors" min="0" max="100" value="{{ old('numErrors', $partida->numErrors) }}" required>
    </div>

    <div class="form-group">
        <label for="durada">Durada (segons)</label>
        <input type="number" id="durada" name="durada" min="0" max="36000" value="{{ old('durada', $partida->durada) }}" required>
    </div>

    <div class="admin-form-botons">
        <button type="submit" class="btn admin-btn">Desar canvis</button>
        <a href="{{ route('admin.partides.index') }}" class="btn btn--secundari admin-btn">Cancel·lar</a>
    </div>
</form>

@endsection
