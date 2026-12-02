<?php 

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ServiceController extends Controller 
{
    public function index()
    {
        // mengambil semua data dari tabel services 
        $services = DB::table('services') -> get();

        // mengembaLikan respons dalam format JSON
        return response()->json([
            'success' => true,
            'message' => 'Daftar Layanan MS Glow Clinic',
            'data' => $services
        ], 200);
    }
}