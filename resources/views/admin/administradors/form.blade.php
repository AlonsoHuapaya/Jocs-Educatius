@extends('admin.plantilla')

@section('title', $administrador->exists ? 'Editar administrador' : 'Nou administrador')
@section('eyebrow', 'Superadministració')

@section('content')

<form method="POST"
      action="{{ $administrador->exists ? route('superadmin.administradors.update', $administrador) : route('superadmin.administradors.store') }}"
      class="admin-form">
    @csrf
    @if ($administrador->exists)
        @method('PUT')
    @endif

    <div class="form-group">
        <label for="nom">Nom</label>
        <input type="text" id="nom" name="nom" value="{{ old('nom', $administrador->nom) }}" required maxlength="100">
    </div>

    <div class="form-group">
        <label for="correu">Correu electrònic</label>
        <input type="email" id="correu" name="correu" value="{{ old('correu', $administrador->correu) }}" required maxlength="150" autocomplete="off">
    </div>

    <div class="form-group">
        <label for="password">
            Contrasenya{{ $administrador->exists ? ' (deixa-la buida per no canviar-la)' : '' }}
        </label>
        <input type="password" id="password" name="password" minlength="8" autocomplete="new-password" @required(! $administrador->exists)>
    </div>

    <div class="form-group">
        <label for="password_confirmation">Repeteix la contrasenya</label>
        <input type="password" id="password_confirmation" name="password_confirmation" minlength="8" autocomplete="new-password" @required(! $administrador->exists)>
    </div>

    <div class="admin-form-botons">
        <button type="submit" class="btn admin-btn">{{ $administrador->exists ? 'Desar canvis' : 'Crear administrador' }}</button>
        <a href="{{ route('superadmin.administradors.index') }}" class="btn btn--secundari admin-btn">Cancel·lar</a>
    </div>
</form>

@endsection
