<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\MovieCategory;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class MovieCategoryController extends Controller
{
    //Menampilkan semua kategori (GET)
    public function index()
    {
        try {
            $categories = MovieCategory::all();

            $data = $categories->map(function ($category) {
                return [
                    'id' => $category->id_category,
                    'name' => $category->category_name
                ];
            });

            return response()->json([
                'success' => true,
                'message' => 'Data kategori berhasil diambil',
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




    //Menampilkan detail kategori beserta daftar filmnya (GET)
    public function show($id)
    {
        try {
            $category = MovieCategory::with('movies')->find($id);

            if (!$category) {
                return response()->json([
                    'success' => false,
                    'message' => 'Data tidak ditemukan'
                ], 404);
            }

            $data = [
                'id' => $category->id_category,
                'name' => $category->category_name,
                'movies' => $category->movies->map(function ($movie) {
                    return [
                        'id' => $movie->id_movie,
                        'title' => $movie->title,
                        'release_year' => $movie->release_year,
                        'duration_minutes' => $movie->duration_minutes,
                        'director' => $movie->director,
                        'rating' => (float) $movie->rating,
                        'rating_class' => $movie->rating_class
                    ];
                })
            ];

            return response()->json([
                'success' => true,
                'message' => 'Detail kategori berhasil diambil',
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



    //Menambahkan kategori baru (POST)
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:50|unique:movie_category,category_name'
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $category = MovieCategory::create([
                'category_name' => $request->name
            ]);

            $data = [
                'id' => $category->id_category,
                'name' => $category->category_name
            ];

            return response()->json([
                'success' => true,
                'message' => 'Kategori berhasil ditambahkan',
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



    //Mengupdate kategori (PUT)
    public function update(Request $request, $id)
    {
        $category = MovieCategory::find($id);

        if (!$category) {
            return response()->json([
                'success' => false,
                'message' => 'Data tidak ditemukan'
            ], 404);
        }

        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:50|unique:movie_category,category_name,' . $id . ',id_category'
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $category->update([
                'category_name' => $request->name
            ]);

            $data = [
                'id' => $category->id_category,
                'name' => $category->category_name
            ];

            return response()->json([
                'success' => true,
                'message' => 'Kategori berhasil diupdate',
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



    //Menghapus kategori (DELETE)
    public function destroy($id)
    {
        try {
            $category = MovieCategory::find($id);

            if (!$category) {
                return response()->json([
                    'success' => false,
                    'message' => 'Data tidak ditemukan'
                ], 404);
            }

            $category->delete();

            return response()->json([
                'success' => true,
                'message' => 'Kategori berhasil dihapus'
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