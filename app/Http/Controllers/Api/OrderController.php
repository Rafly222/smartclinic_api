<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Order;
use App\Models\Product;
use App\Http\Resources\OrderResource;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class OrderController extends Controller
{
    /**
     * Store a newly created order in storage.
     */
    public function store(Request $request)
    {
        // Validasi input: berupa list produk beserta jumlahnya
        $request->validate([
            'products' => 'required|array',
            'products.*.product_id' => 'required|exists:product,id',
            'products.*.quantity' => 'required|integer|min:1'
        ]);

        try {
            DB::beginTransaction();

            $total_harga = 0;
            $total_quantity = 0;
            $pivot_data = [];

            // Proses setiap produk di keranjang
            foreach ($request->products as $item) {
                // Gunakan lockForUpdate untuk menghindari race condition saat stok dikurangi
                $product = Product::where('id', $item['product_id'])->lockForUpdate()->first();

                // PENTING: Cek apakah stok cukup
                if ($product->stok < $item['quantity']) {
                    return response()->json([
                        'status' => 'error',
                        'message' => 'Stok produk ' . $product->nama_produk . ' tidak mencukupi. Sisa stok: ' . $product->stok
                    ], 400);
                }

                $harga_satuan = $product->harga;
                $qty = $item['quantity'];

                $total_harga += ($harga_satuan * $qty);
                $total_quantity += $qty;

                // Siapkan data untuk tabel pivot order_product
                $pivot_data[$product->id] = [
                    'quantity' => $qty,
                    'harga' => $harga_satuan
                ];

                // Kurangi stok di tabel product
                $product->decrement('stok', $qty);
            }

            // Simpan ke tabel orders
            $order = Order::create([
                'user_id' => $request->user()->id ?? 1, // Pastikan route diproteksi auth:sanctum
                'order_date' => now(),
                'total_harga' => $total_harga,
                'status' => 'pending', // Status awal
                'quantity' => $total_quantity
            ]);

            // Simpan relasi banyak produk ke tabel pivot
            $order->products()->attach($pivot_data);

            DB::commit();

            return response()->json([
                'status' => 'success',
                'message' => 'Order berhasil dibuat',
                // Kembalikan response menggunakan Resource
                'data' => new OrderResource($order->load('products'))
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();
            Log::error('Transaction Error: ' . $e->getMessage());

            return response()->json([
                'status' => 'error',
                'message' => 'Gagal memproses transaksi: ' . $e->getMessage()
            ], 500);
        }
    }
}
