<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Joc;
use App\Models\Partida;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PartidaAdminController extends Controller
{
    /**
     * Llistat de partides (les més noves primer), filtrable per joc i per jugador.
     */
    public function index(Request $request): View
    {
        $idJoc = $request->integer('joc') ?: null;
        $idUsuari = $request->integer('usuari') ?: null;

        $partides = Partida::with(['usuari', 'joc', 'nivell'])
            ->when($idJoc, fn ($query) => $query->where('id_Joc', $idJoc))
            ->when($idUsuari, fn ($query) => $query->where('id_Usuari', $idUsuari))
            ->orderByDesc('data')
            ->orderByDesc('id')
            ->paginate(25)
            ->withQueryString();

        return view('admin.partides.index', [
            'partides' => $partides,
            'jocs' => Joc::orderBy('id')->get(),
            'idJoc' => $idJoc,
            'idUsuari' => $idUsuari,
        ]);
    }

    /**
     * Formulari per corregir una partida.
     */
    public function edit(Partida $partida): View
    {
        $partida->load(['usuari', 'joc', 'nivell']);

        return view('admin.partides.edit', ['partida' => $partida]);
    }

    /**
     * Desa la correcció. Fa servir els mateixos límits que PartidaController@store.
     */
    public function update(Request $request, Partida $partida): RedirectResponse
    {
        $dades = $request->validate([
            'puntuacio' => ['required', 'integer', 'min:0', 'max:1000'],
            'numErrors' => ['required', 'integer', 'min:0', 'max:100'],
            'durada' => ['required', 'integer', 'min:0', 'max:36000'],
            'guanyada' => ['required', 'boolean'],
        ]);

        $partida->puntuacio = $dades['guanyada'] ? $dades['puntuacio'] : 0;
        $partida->numErrors = $dades['numErrors'];
        $partida->durada = $dades['durada'];
        $partida->guanyada = $dades['guanyada'];
        $partida->save();

        return redirect()->route('admin.partides.index')->with('success', "S'ha actualitzat la partida #{$partida->id}.");
    }

    /**
     * Elimina una partida.
     */
    public function destroy(Partida $partida): RedirectResponse
    {
        $partida->delete();

        return redirect()->route('admin.partides.index')->with('success', "S'ha eliminat la partida #{$partida->id}.");
    }
}
