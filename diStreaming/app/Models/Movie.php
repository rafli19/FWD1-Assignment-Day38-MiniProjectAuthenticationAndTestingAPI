<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Movie extends Model
{
    use HasFactory;

    protected $table = 'movies';
    protected $primaryKey = 'id_movie';
    public $timestamps = false;

    protected $fillable = [
        'title',
        'release_year',
        'duration_minutes',
        'director',
        'rating'
    ];

    protected $appends = ['rating_class'];



    //Relasi many to many dengan MovieCategory melalui tabel has_category
    public function categories()
    {
        return $this->belongsToMany(
            MovieCategory::class,
            'has_category',
            'id_movie',
            'id_category',
            'id_movie',
            'id_category'
        );
    }



    //Relasi many to many dengan User melalui tabel watch
    public function users()
    {
        return $this->belongsToMany(
            User::class,
            'watch',
            'id_movie',
            'id_user',
            'id_movie',
            'id_user'
        );
    }



    //Accessor untuk rating classification
    public function getRatingClassAttribute()
    {
        if ($this->rating >= 8.5) {
            return 'Top Rated';
        } elseif ($this->rating >= 7.0) {
            return 'Popular';
        } else {
            return 'Regular';
        }
    }



    //Scope untuk pencarian berdasarkan judul
    public function scopeSearch($query, $search)
    {
        if ($search) {
            return $query->where('title', 'like', '%' . $search . '%');
        }
        return $query;
    }



    //Scope untuk filter berdasarkan kategori
    public function scopeByCategory($query, $categoryId)
    {
        if ($categoryId) {
            return $query->whereHas('categories', function ($q) use ($categoryId) {
                $q->where('id_category', $categoryId);
            });
        }
        return $query;
    }



    //Scope untuk sorting
    public function scopeSortBy($query, $sortBy, $order = 'asc')
    {
        if ($sortBy) {
            return $query->orderBy($sortBy, $order);
        }
        return $query;
    }
}