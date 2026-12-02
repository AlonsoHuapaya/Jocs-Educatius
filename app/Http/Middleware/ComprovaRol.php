<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class ComprovaRol
{
    /**
     * Deixa passar només els usuaris que tenen un dels rols indicats a la ruta.
     *
     * Ús: ->middleware('rol:administrador,superadministrador')
     */
    public function handle(Request $request, Closure $next, string ...$rols): Response
    {
        $usuari = $request->user();

        if ($usuari === null || ! in_array($usuari->rol, $rols, true)) {
            abort(403, 'No tens permisos per accedir a aquesta secció.');
        }

        return $next($request);
    }
}
