<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Partida;
use App\Models\Usuari;
use Illuminate\Support\Facades\DB;
use Illuminate\View\View;

class PanellController extends Controller
{
    /**
     * Pàgina principal del panell: xifres generals i estadístiques per joc.
     */
    public function index(): View
    {
        $estadistiquesPerJoc = DB::table('PARTIDA')
            ->join('JOC', 'JOC.id', '=', 'PARTIDA.id_Joc')
            ->select('JOC.id', 'JOC.nom')
            ->selectRaw('COUNT(*) AS partides')
            ->selectRaw('SUM(CASE WHEN PARTIDA.guanyada = 1 THEN 1 ELSE 0 END) AS guanyades')
            ->selectRaw('AVG(CAST(PARTIDA.puntuacio AS FLOAT)) AS mitjanaPuntuacio')
            ->selectRaw('MAX(PARTIDA.puntuacio) AS millorPuntuacio')
            ->selectRaw('AVG(CAST(PARTIDA.durada AS FLOAT)) AS mitjanaDurada')
            ->groupBy('JOC.id', 'JOC.nom')
            ->orderBy('JOC.id')
            ->get();

        $millorsJugadors = DB::table('USUARI')
            ->join('PARTIDA', 'PARTIDA.id_Usuari', '=', 'USUARI.id')
            ->select('USUARI.id', 'USUARI.nom')
            ->selectRaw('SUM(PARTIDA.puntuacio) AS puntsTotals')
            ->selectRaw('COUNT(*) AS partides')
            ->groupBy('USUARI.id', 'USUARI.nom')
            ->orderByDesc('puntsTotals')
            ->limit(10)
            ->get();

        return view('admin.panell', [
            'totalJugadors' => Usuari::jugadors()->count(),
            'totalPartides' => Partida::count(),
            'estadistiquesPerJoc' => $estadistiquesPerJoc,
            'millorsJugadors' => $millorsJugadors,
        ]);
    }
}
