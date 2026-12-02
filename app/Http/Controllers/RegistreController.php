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

        $usuari = new Usuari;
        $usuari->nom = $request->input('name');
        $usuari->correu = $request->input('email');
        $usuari->contrasenya = bcrypt($request->input('password'));
        $usuari->progresJoc = 1;
        // El rol no es llegeix mai del formulari: tothom que es registra és "usuari".
        $usuari->rol = Usuari::ROL_USUARI;
        $usuari->rol = 'usuari';

        $usuari->save();

        return redirect()->route('login')->with('success', 'Registro exitoso. Ahora puedes iniciar sesión.');
    }
}
