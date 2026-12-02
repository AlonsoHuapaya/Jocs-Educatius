<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Foundation\Auth\User as Authenticatable;

class Usuari extends Authenticatable
{
    public const ROL_USUARI = 'usuari';

    public const ROL_ADMINISTRADOR = 'administrador';

    public const ROL_SUPERADMINISTRADOR = 'superadministrador';

    protected $table = 'USUARI';

    public $timestamps = false;

    /**
     * La contrasenya es desa a la columna "contrasenya" i no ha de sortir mai en JSON.
     *
     * @var list<string>
     */
    protected $hidden = ['contrasenya'];

    /**
     * Pot entrar al panell d'administració (administradors i superadministradors).
     */
    public function esAdministrador(): bool
    {
        return in_array($this->rol, [self::ROL_ADMINISTRADOR, self::ROL_SUPERADMINISTRADOR], true);
    }

    /**
     * Pot gestionar els comptes dels administradors.
     */
    public function esSuperadministrador(): bool
    {
        return $this->rol === self::ROL_SUPERADMINISTRADOR;
    }

    /**
     * Només els jugadors (rol "usuari"). Els comptes amb rol NULL antics també compten com a jugadors.
     */
    public function scopeJugadors(Builder $query): Builder
    {
        return $query->where(function (Builder $query) {
            $query->where('rol', self::ROL_USUARI)->orWhereNull('rol');
        });
    }

    /**
     * Només els administradors (sense els superadministradors).
     */
    public function scopeAdministradors(Builder $query): Builder
    {
        return $query->where('rol', self::ROL_ADMINISTRADOR);
    }

    /**
     * Laravel fa servir aquesta columna per comprovar la contrasenya.
     */
    public function getAuthPassword(): string
    {
        return (string) $this->contrasenya;
    }

    public function partides(): HasMany
    {
        return $this->hasMany(Partida::class, 'id_Usuari');
    }

    public function estatJoc(int $numero): string
    {
        $progres = max(1, (int) $this->progresJoc);

        if ($numero < $progres) {
            return 'completat';
        }

        return $numero === $progres ? 'disponible' : 'bloquejat';
    }

    public function superarJoc(int $numero): void
    {
        if ($this->estatJoc($numero) === 'disponible') {
            $this->progresJoc = $numero + 1;
            $this->save();
        }
    }
}
