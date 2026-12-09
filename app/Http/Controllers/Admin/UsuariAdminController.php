<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Usuari;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

class UsuariAdminController extends Controller
{
    /**
     * Llistat de jugadors amb el nombre de partides i els punts totals.
     */
    public function index(Request $request): View
    {
        $cerca = trim((string) $request->query('cerca', ''));

        $usuaris = Usuari::jugadors()
            ->when($cerca !== '', function ($query) use ($cerca) {
                $query->where(function ($query) use ($cerca) {
                    $query->where('nom', 'like', "%{$cerca}%")->orWhere('correu', 'like', "%{$cerca}%");
                });
            })
            ->withCount('partides')
            ->withSum('partides', 'puntuacio')
            ->orderBy('nom')
            ->paginate(20)
            ->withQueryString();

        return view('admin.usuaris.index', ['usuaris' => $usuaris, 'cerca' => $cerca]);
    }

    /**
     * Formulari per editar un jugador.
     */
    public function edit(Usuari $usuari): View
    {
        $this->nomesJugadors($usuari);

        return view('admin.usuaris.edit', [
            'usuari' => $usuari,
            'totalJocs' => count(config('jocs')),
        ]);
    }

    /**
     * Desa els canvis d'un jugador. El rol no es pot canviar des d'aquí.
     */
    public function update(Request $request, Usuari $usuari): RedirectResponse
    {
        $this->nomesJugadors($usuari);

        $dades = $request->validate([
            'nom' => ['required', 'string', 'max:100'],
            'correu' => ['required', 'email', 'max:150', Rule::unique('USUARI', 'correu')->ignore($usuari->id)],
            'progresJoc' => ['required', 'integer', 'between:1,'.(count(config('jocs')) + 1)],
        ]);

        $usuari->nom = $dades['nom'];
        $usuari->correu = $dades['correu'];
        $usuari->progresJoc = $dades['progresJoc'];
        $usuari->save();

        return redirect()->route('admin.usuaris.index')->with('success', "S'ha actualitzat el jugador {$usuari->nom}.");
    }

    /**
     * Elimina un jugador i totes les seves partides, tot dins d'una transacció.
     */
    public function destroy(Usuari $usuari): RedirectResponse
    {
        $this->nomesJugadors($usuari);

        DB::transaction(function () use ($usuari) {
            $usuari->partides()->delete();
            $usuari->delete();
        });

        return redirect()->route('admin.usuaris.index')->with('success', "S'ha eliminat el jugador {$usuari->nom}.");
    }

    /**
     * Un administrador només pot gestionar jugadors, mai altres administradors.
     */
    private function nomesJugadors(Usuari $usuari): void
    {
        abort_if($usuari->esAdministrador(), 404);
    }
}
