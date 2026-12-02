<?php

namespace App\Http\Controllers;

use App\Models\Partida;
use Illuminate\Http\JsonResponse;
use Illuminate\View\View;

class MetriquesController extends Controller
{
    /**
     * Vista "Mètriques". Els gràfics i el model els calcula Python (Pyodide) al navegador.
     */
    public function index(): View
    {
        return view('metriques');
    }

    /**
     * Totes les partides en JSON perquè les carregui el script de Python.
     * Cada partida és una sessió. Els noms dels camps són els de l'enunciat.
     */
    public function dades(): JsonResponse
    {
        $partides = Partida::query()
            ->join('USUARI', 'USUARI.id', '=', 'PARTIDA.id_Usuari')
            ->join('NIVELL', 'NIVELL.id', '=', 'PARTIDA.id_Nivell')
            ->select([
                'PARTIDA.id as session_id',
                'USUARI.nom as username',
                'PARTIDA.data as date_time',
                'PARTIDA.durada as session_length',
                'PARTIDA.numErrors as errors_made',
                'PARTIDA.puntuacio as score',
                'PARTIDA.id_Joc as game',
                'NIVELL.ordreDesbloqueig as level_reached',
            ])
            ->selectRaw('CAST(PARTIDA.guanyada AS INT) as completed')
            ->orderBy('PARTIDA.id')
            ->get();

        return response()->json($partides);
    }
}
