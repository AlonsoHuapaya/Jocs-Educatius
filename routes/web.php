<?php

use App\Http\Controllers\Admin\AdministradorController;
use App\Http\Controllers\Admin\PanellController;
use App\Http\Controllers\Admin\PartidaAdminController;
use App\Http\Controllers\Admin\UsuariAdminController;
use App\Http\Controllers\IniciController;
use App\Http\Controllers\JocController;
use App\Http\Controllers\LoginController;
use App\Http\Controllers\MetriquesController;
use App\Http\Controllers\PartidaController;
use App\Http\Controllers\RegistreController;
use Illuminate\Support\Facades\Route;

Route::get('/', [RegistreController::class, 'index'])->name('vista_registre');
Route::get('/login', [LoginController::class, 'index'])->name('login');
Route::post('/registre', [RegistreController::class, 'store'])->name('registre.store');
Route::post('/login', [LoginController::class, 'login'])->name('login.dades');

Route::middleware('auth')->group(function () {
    Route::get('/inici', [IniciController::class, 'index'])->name('inici');
    Route::post('/logout', [LoginController::class, 'logout'])->name('logout');

    Route::get('/joc/{codi}', [JocController::class, 'show'])->name('joc.show');
    Route::post('/joc/{codi}/superat', [JocController::class, 'superat'])->name('joc.superat');

    // El joc hi envia cada partida acabada: nivell guanyat o perdut (de moment, només el d'Espanya)
    Route::post('/partides', [PartidaController::class, 'store'])->name('partides.store');

    // Vista de mètriques: Laravel dona les dades en JSON i Python (Pyodide) fa l'anàlisi al navegador
    Route::get('/metriques', [MetriquesController::class, 'index'])->name('metriques');
    Route::get('/metriques/dades', [MetriquesController::class, 'dades'])->name('metriques.dades');
});

// Panell d'administració: administradors i superadministradors
Route::middleware(['auth', 'rol:administrador,superadministrador'])
    ->prefix('admin')
    ->name('admin.')
    ->group(function () {
        Route::get('/', [PanellController::class, 'index'])->name('index');

        Route::resource('usuaris', UsuariAdminController::class)
            ->only(['index', 'edit', 'update', 'destroy'])
            ->parameters(['usuaris' => 'usuari']);

        Route::resource('partides', PartidaAdminController::class)
            ->only(['index', 'edit', 'update', 'destroy'])
            ->parameters(['partides' => 'partida']);
    });

// Manteniment dels administradors: només el superadministrador
Route::middleware(['auth', 'rol:superadministrador'])
    ->prefix('superadmin')
    ->name('superadmin.')
    ->group(function () {
        Route::resource('administradors', AdministradorController::class)
            ->except(['show'])
            ->parameters(['administradors' => 'administrador']);
    });
