<?php

use App\Models\Partida;
use App\Models\Usuari;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;

/**
 * Les taules del joc es creen a mà a SQL Server (no hi ha migracions),
 * així que per als tests es recreen a la BD SQLite en memòria.
 */
beforeEach(function () {
    Schema::create('USUARI', function (Blueprint $table) {
        $table->id();
        $table->string('nom');
        $table->string('correu')->unique();
        $table->string('contrasenya');
        $table->integer('progresJoc')->default(1);
        $table->string('rol', 20)->nullable();
        $table->string('remember_token')->nullable();
    });

    Schema::create('JOC', function (Blueprint $table) {
        $table->id();
        $table->string('nom');
    });

    Schema::create('NIVELL', function (Blueprint $table) {
        $table->id();
        $table->string('nom');
        $table->integer('ordreDesbloqueig');
        $table->foreignId('id_joc');
    });

    Schema::create('PARTIDA', function (Blueprint $table) {
        $table->id();
        $table->dateTime('data');
        $table->integer('durada');
        $table->integer('numErrors');
        $table->integer('puntuacio');
        $table->boolean('guanyada');
        $table->foreignId('id_Usuari');
        $table->foreignId('id_Joc');
        $table->foreignId('id_Nivell');
    });

    DB::table('JOC')->insert(['id' => 1, 'nom' => 'Itàlia']);
    DB::table('NIVELL')->insert(['id' => 1, 'nom' => 'La marxa sobre Roma', 'ordreDesbloqueig' => 1, 'id_joc' => 1]);
});

function crearUsuari(string $rol = Usuari::ROL_USUARI, array $dades = []): Usuari
{
    $usuari = new Usuari;
    $usuari->nom = $dades['nom'] ?? fake()->name();
    $usuari->correu = $dades['correu'] ?? fake()->unique()->safeEmail();
    $usuari->contrasenya = Hash::make('contrasenya');
    $usuari->progresJoc = 1;
    $usuari->rol = $rol;
    $usuari->save();

    return $usuari;
}

function crearPartida(Usuari $usuari, int $puntuacio = 500): Partida
{
    $partida = new Partida;
    $partida->data = now()->format('Y-m-d H:i:s');
    $partida->durada = 120;
    $partida->numErrors = 1;
    $partida->puntuacio = $puntuacio;
    $partida->guanyada = true;
    $partida->id_Usuari = $usuari->id;
    $partida->id_Joc = 1;
    $partida->id_Nivell = 1;
    $partida->save();

    return $partida;
}

test('un jugador no pot entrar al panell ni a la gestió d\'administradors', function () {
    $jugador = crearUsuari();

    $this->actingAs($jugador)->get(route('admin.index'))->assertForbidden();
    $this->actingAs($jugador)->get(route('admin.usuaris.index'))->assertForbidden();
    $this->actingAs($jugador)->get(route('superadmin.administradors.index'))->assertForbidden();
});

test('un visitant sense sessió va al login', function () {
    $this->get(route('admin.index'))->assertRedirect(route('login'));
});

test('un administrador veu les estadístiques però no la gestió d\'administradors', function () {
    $administrador = crearUsuari(Usuari::ROL_ADMINISTRADOR);
    crearPartida(crearUsuari(dades: ['nom' => 'Anna Jugadora']), 800);

    $this->actingAs($administrador)->get(route('admin.index'))
        ->assertOk()
        ->assertSee('Itàlia')
        ->assertSee('Anna Jugadora');

    $this->actingAs($administrador)->get(route('superadmin.administradors.index'))->assertForbidden();
});

test('el superadministrador entra a tot', function () {
    $superadministrador = crearUsuari(Usuari::ROL_SUPERADMINISTRADOR);

    $this->actingAs($superadministrador)->get(route('admin.index'))->assertOk();
    $this->actingAs($superadministrador)->get(route('superadmin.administradors.index'))->assertOk();
});

test('la landing només mostra l\'enllaç d\'administració a qui té permisos', function () {
    $this->actingAs(crearUsuari())->get(route('inici'))->assertDontSee('Administració');
    $this->actingAs(crearUsuari(Usuari::ROL_ADMINISTRADOR))->get(route('inici'))->assertSee('Administració');
});

test('un administrador modifica un jugador però no en pot canviar el rol', function () {
    $administrador = crearUsuari(Usuari::ROL_ADMINISTRADOR);
    $jugador = crearUsuari();

    $this->actingAs($administrador)->get(route('admin.usuaris.index'))->assertOk()->assertSee($jugador->correu);
    $this->actingAs($administrador)->get(route('admin.usuaris.edit', $jugador))->assertOk();

    $this->actingAs($administrador)->put(route('admin.usuaris.update', $jugador), [
        'nom' => 'Nom nou',
        'correu' => 'nou@exemple.cat',
        'progresJoc' => 2,
        'rol' => Usuari::ROL_SUPERADMINISTRADOR,
    ])->assertRedirect(route('admin.usuaris.index'));

    $jugador->refresh();
    expect($jugador->nom)->toBe('Nom nou')
        ->and($jugador->correu)->toBe('nou@exemple.cat')
        ->and((int) $jugador->progresJoc)->toBe(2)
        ->and($jugador->rol)->toBe(Usuari::ROL_USUARI);
});

test('un administrador no pot editar ni eliminar un altre administrador', function () {
    $administrador = crearUsuari(Usuari::ROL_ADMINISTRADOR);
    $altreAdministrador = crearUsuari(Usuari::ROL_ADMINISTRADOR);

    $this->actingAs($administrador)->get(route('admin.usuaris.edit', $altreAdministrador))->assertNotFound();
    $this->actingAs($administrador)->delete(route('admin.usuaris.destroy', $altreAdministrador))->assertNotFound();

    expect(Usuari::find($altreAdministrador->id))->not->toBeNull();
});

test('eliminar un jugador també elimina les seves partides', function () {
    $administrador = crearUsuari(Usuari::ROL_ADMINISTRADOR);
    $jugador = crearUsuari();
    crearPartida($jugador);

    $this->actingAs($administrador)->delete(route('admin.usuaris.destroy', $jugador))
        ->assertRedirect(route('admin.usuaris.index'));

    expect(Usuari::find($jugador->id))->toBeNull()
        ->and(Partida::where('id_Usuari', $jugador->id)->count())->toBe(0);
});

test('un administrador corregeix i elimina partides', function () {
    $administrador = crearUsuari(Usuari::ROL_ADMINISTRADOR);
    $partida = crearPartida(crearUsuari(), 500);

    $this->actingAs($administrador)->get(route('admin.partides.index'))->assertOk();
    $this->actingAs($administrador)->get(route('admin.partides.edit', $partida))->assertOk();

    $this->actingAs($administrador)->put(route('admin.partides.update', $partida), [
        'puntuacio' => 900,
        'numErrors' => 0,
        'durada' => 60,
        'guanyada' => 1,
    ])->assertRedirect(route('admin.partides.index'));

    expect((int) $partida->fresh()->puntuacio)->toBe(900);

    $this->actingAs($administrador)->put(route('admin.partides.update', $partida), [
        'puntuacio' => 5000,
        'numErrors' => 0,
        'durada' => 60,
        'guanyada' => 1,
    ])->assertSessionHasErrors('puntuacio');

    $this->actingAs($administrador)->delete(route('admin.partides.destroy', $partida));

    expect(Partida::find($partida->id))->toBeNull();
});

test('el superadministrador fa altes, modificacions i baixes d\'administradors', function () {
    $superadministrador = crearUsuari(Usuari::ROL_SUPERADMINISTRADOR);

    $this->actingAs($superadministrador)->get(route('superadmin.administradors.create'))->assertOk();

    $this->actingAs($superadministrador)->post(route('superadmin.administradors.store'), [
        'nom' => 'Admin Nou',
        'correu' => 'admin@exemple.cat',
        'password' => 'contrasenya-segura',
        'password_confirmation' => 'contrasenya-segura',
    ])->assertRedirect(route('superadmin.administradors.index'));

    $administrador = Usuari::where('correu', 'admin@exemple.cat')->firstOrFail();
    $this->actingAs($superadministrador)->get(route('superadmin.administradors.edit', $administrador))->assertOk();

    expect($administrador->rol)->toBe(Usuari::ROL_ADMINISTRADOR)
        ->and(Hash::check('contrasenya-segura', $administrador->contrasenya))->toBeTrue();

    $this->actingAs($superadministrador)->put(route('superadmin.administradors.update', $administrador), [
        'nom' => 'Admin Canviat',
        'correu' => 'admin@exemple.cat',
    ])->assertRedirect(route('superadmin.administradors.index'));

    expect($administrador->fresh()->nom)->toBe('Admin Canviat');

    $this->actingAs($superadministrador)->delete(route('superadmin.administradors.destroy', $administrador));

    expect(Usuari::find($administrador->id))->toBeNull();
});

test('el superadministrador no pot tocar jugadors ni superadministradors des de la gestió d\'administradors', function () {
    $superadministrador = crearUsuari(Usuari::ROL_SUPERADMINISTRADOR);
    $jugador = crearUsuari();

    $this->actingAs($superadministrador)->get(route('superadmin.administradors.edit', $jugador))->assertNotFound();
    $this->actingAs($superadministrador)->delete(route('superadmin.administradors.destroy', $superadministrador))->assertNotFound();
});

test('el registre sempre crea comptes amb rol usuari', function () {
    $this->post(route('registre.store'), [
        'name' => 'Nou Jugador',
        'email' => 'jugador@exemple.cat',
        'password' => 'contrasenya',
        'password_confirmation' => 'contrasenya',
        'rol' => Usuari::ROL_SUPERADMINISTRADOR,
    ]);

    expect(Usuari::where('correu', 'jugador@exemple.cat')->value('rol'))->toBe(Usuari::ROL_USUARI);
});
