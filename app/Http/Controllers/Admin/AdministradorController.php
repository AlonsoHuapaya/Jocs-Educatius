<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Usuari;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

/**
 * Manteniment dels administradors (altes, baixes i modificacions). Només per al superadministrador.
 *
 * Un compte creat aquí neix directament amb rol "administrador".
 * Promocionar un jugador existent no es fa des de la web: ho fa un desenvolupador amb un UPDATE.
 */
class AdministradorController extends Controller
{
    public function index(): View
    {
        return view('admin.administradors.index', [
            'administradors' => Usuari::administradors()->orderBy('nom')->get(),
        ]);
    }

    public function create(): View
    {
        return view('admin.administradors.form', ['administrador' => new Usuari]);
    }

    public function store(Request $request): RedirectResponse
    {
        $dades = $request->validate([
            'nom' => ['required', 'string', 'max:100'],
            'correu' => ['required', 'email', 'max:150', Rule::unique('USUARI', 'correu')],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
        ]);

        $administrador = new Usuari;
        $administrador->nom = $dades['nom'];
        $administrador->correu = $dades['correu'];
        $administrador->contrasenya = Hash::make($dades['password']);
        $administrador->progresJoc = 1;
        $administrador->rol = Usuari::ROL_ADMINISTRADOR;
        $administrador->save();

        return redirect()->route('superadmin.administradors.index')->with('success', "S'ha creat l'administrador {$administrador->nom}.");
    }

    public function edit(Usuari $administrador): View
    {
        $this->nomesAdministradors($administrador);

        return view('admin.administradors.form', ['administrador' => $administrador]);
    }

    /**
     * Modifica nom, correu i, si s'omple, la contrasenya. El rol no es toca.
     */
    public function update(Request $request, Usuari $administrador): RedirectResponse
    {
        $this->nomesAdministradors($administrador);

        $dades = $request->validate([
            'nom' => ['required', 'string', 'max:100'],
            'correu' => ['required', 'email', 'max:150', Rule::unique('USUARI', 'correu')->ignore($administrador->id)],
            'password' => ['nullable', 'string', 'min:8', 'confirmed'],
        ]);

        $administrador->nom = $dades['nom'];
        $administrador->correu = $dades['correu'];

        if (! empty($dades['password'])) {
            $administrador->contrasenya = Hash::make($dades['password']);
        }

        $administrador->save();

        return redirect()->route('superadmin.administradors.index')->with('success', "S'ha actualitzat l'administrador {$administrador->nom}.");
    }

    /**
     * Dona de baixa un administrador eliminant el compte i les seves partides.
     */
    public function destroy(Usuari $administrador): RedirectResponse
    {
        $this->nomesAdministradors($administrador);

        DB::transaction(function () use ($administrador) {
            $administrador->partides()->delete();
            $administrador->delete();
        });

        return redirect()->route('superadmin.administradors.index')->with('success', "S'ha eliminat l'administrador {$administrador->nom}.");
    }

    /**
     * Aquest controlador només toca comptes amb rol "administrador" (ni jugadors ni superadministradors).
     */
    private function nomesAdministradors(Usuari $usuari): void
    {
        abort_unless($usuari->rol === Usuari::ROL_ADMINISTRADOR, 404);
    }
}
