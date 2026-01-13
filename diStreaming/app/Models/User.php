<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Laravel\Sanctum\HasApiTokens;


class User extends Authenticatable
{
    use HasFactory, Notifiable, HasApiTokens;

    protected $table = 'users';
    protected $primaryKey = 'id_user';
    public $timestamps = false;

    protected $fillable = [
        'username',
        'email',
        'pass'
    ];

    protected $hidden = [
        'pass',
        'remember_token'
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'pass' => 'hashed'
    ];

    //Relasi many to many dengan Movie melalui tabel watch
    public function movies()
    {
        return $this->belongsToMany(
            Movie::class,
            'watch',
            'id_user',
            'id_movie',
            'id_user',
            'id_movie'
        );
    }
}