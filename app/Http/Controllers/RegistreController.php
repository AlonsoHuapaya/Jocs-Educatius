<?php

namespace App\Http\Controllers;

use App\Models\Usuari;
use Illuminate\Http\Request;

class RegistreController extends Controller
{
    public function index()
    {
        return view('registre');
    }

    public function store(Request $request)
    {
        $dades = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'email', 'max:255', 'unique:USUARI,correu'],
            'password' => ['required', 'string', 'confirmed'],
        ]);

        $usuari = new Usuari;
        $usuari->nom = $dades['name'];
        $usuari->correu = $dades['email'];
        $usuari->contrasenya = bcrypt($dades['password']);
        $usuari->progresJoc = 1;
        // El rol no es llegeix mai del formulari: tothom que es registra és "usuari".
        $usuari->rol = Usuari::ROL_USUARI;

        $usuari->save();

        return redirect()->route('login')->with('success', 'Registro exitoso. Ahora puedes iniciar sesión.');
    }
}
