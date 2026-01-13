<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MovieCategory extends Model
{
    use HasFactory;

    protected $table = 'movie_category';
    protected $primaryKey = 'id_category';
    public $timestamps = false;

    protected $fillable = [
        'category_name'
    ];

    //Relasi many to many dengan Movie melalui tabel has_category
    public function movies()
    {
        return $this->belongsToMany(
            Movie::class,
            'has_category',
            'id_category',
            'id_movie',
            'id_category',
            'id_movie'
        );
    }
}