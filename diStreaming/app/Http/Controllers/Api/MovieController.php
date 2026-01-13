<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Movie;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class MovieController extends Controller
{
    //Menampilkan semua film dengan fitur search, filter, dan sorting (GET)
    public function index(Request $request)
    {
        try {
            $query = Movie::with('categories');

            //Filter pencarian judul
            if ($request->has('search')) {
                $query->search($request->search);
            }

            //Filter kategori
            if ($request->has('category_id')) {
                $query->byCategory($request->category_id);
            }

            //Sorting
            if ($request->has('sort_by')) {
                $sortBy = $request->sort_by;
                $order = $request->get('order', 'asc');
                $query->sortBy($sortBy, $order);
            }

            $movies = $query->get();

            $data = $movies->map(function ($movie) {
                return [
                    'id' => $movie->id_movie,
                    'title' => $movie->title,
                    'release_year' => $movie->release_year,
                    'duration_minutes' => $movie->duration_minutes,
                    'director' => $movie->director,
                    'rating' => (float) $movie->rating,
                    'rating_class' => $movie->rating_class,
                    'categories' => $movie->categories->map(function ($category) {
                        return [
                            'id' => $category->id_category,
                            'name' => $category->category_name
                        ];
                    })
                ];
            });

            return response()->json([
                'success' => true,
                'message' => 'Data film berhasil diambil',
                'data' => $data
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat mengambil data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }



    //Menampilkan detail film berdasarkan id_movienya (GET)
    public function show($id)
    {
        try {
            $movie = Movie::with('categories')->find($id);

            if (!$movie) {
                return response()->json([
                    'success' => false,
                    'message' => 'Data tidak ditemukan'
                ], 404);
            }

            $data = [
                'id' => $movie->id_movie,
                'title' => $movie->title,
                'release_year' => $movie->release_year,
                'duration_minutes' => $movie->duration_minutes,
                'director' => $movie->director,
                'rating' => (float) $movie->rating,
                'rating_class' => $movie->rating_class,
                'categories' => $movie->categories->map(function ($category) {
                    return [
                        'id' => $category->id_category,
                        'name' => $category->category_name
                    ];
                })
            ];

            return response()->json([
                'success' => true,
                'message' => 'Detail film berhasil diambil',
                'data' => $data
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat mengambil data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }



    //Menambahkan film baru (POST)
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:100',
            'release_year' => 'required|integer|min:2009|max:2027',
            'duration_minutes' => 'required|integer|min:1',
            'director' => 'required|string|max:100',
            'rating' => 'required|numeric|min:0|max:10',
            'category_ids' => 'required|array',
            'category_ids.*' => 'exists:movie_category,id_category'
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $movie = Movie::create([
                'title' => $request->title,
                'release_year' => $request->release_year,
                'duration_minutes' => $request->duration_minutes,
                'director' => $request->director,
                'rating' => $request->rating
            ]);

            //Attach categories
            if ($request->has('category_ids')) {
                $movie->categories()->attach($request->category_ids);
            }

            $movie->load('categories');

            $data = [
                'id' => $movie->id_movie,
                'title' => $movie->title,
                'release_year' => $movie->release_year,
                'duration_minutes' => $movie->duration_minutes,
                'director' => $movie->director,
                'rating' => (float) $movie->rating,
                'rating_class' => $movie->rating_class,
                'categories' => $movie->categories->map(function ($category) {
                    return [
                        'id' => $category->id_category,
                        'name' => $category->category_name
                    ];
                })
            ];

            return response()->json([
                'success' => true,
                'message' => 'Film berhasil ditambahkan',
                'data' => $data
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat menambahkan data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }



    //Mengupdate data film (PUT)
    public function update(Request $request, $id)
    {
        $movie = Movie::find($id);

        if (!$movie) {
            return response()->json([
                'success' => false,
                'message' => 'Data tidak ditemukan'
            ], 404);
        }

        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:100',
            'release_year' => 'required|integer|min:1900|max:2030',
            'duration_minutes' => 'required|integer|min:1',
            'director' => 'required|string|max:100',
            'rating' => 'required|numeric|min:0|max:10',
            'category_ids' => 'required|array',
            'category_ids.*' => 'exists:movie_category,id_category'
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $movie->update([
                'title' => $request->title,
                'release_year' => $request->release_year,
                'duration_minutes' => $request->duration_minutes,
                'director' => $request->director,
                'rating' => $request->rating
            ]);

            // Sync categories
            if ($request->has('category_ids')) {
                $movie->categories()->sync($request->category_ids);
            }

            $movie->load('categories');

            $data = [
                'id' => $movie->id_movie,
                'title' => $movie->title,
                'release_year' => $movie->release_year,
                'duration_minutes' => $movie->duration_minutes,
                'director' => $movie->director,
                'rating' => (float) $movie->rating,
                'rating_class' => $movie->rating_class,
                'categories' => $movie->categories->map(function ($category) {
                    return [
                        'id' => $category->id_category,
                        'name' => $category->category_name
                    ];
                })
            ];

            return response()->json([
                'success' => true,
                'message' => 'Film berhasil diupdate',
                'data' => $data
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat mengupdate data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }



    //Menghapus film (DELETE)
    public function destroy($id)
    {
        try {
            $movie = Movie::find($id);

            if (!$movie) {
                return response()->json([
                    'success' => false,
                    'message' => 'Data tidak ditemukan'
                ], 404);
            }

            $movie->delete();

            return response()->json([
                'success' => true,
                'message' => 'Film berhasil dihapus'
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat menghapus data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }
}