<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Booking;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class BookingController extends Controller
{
    /**
     * Simpan booking baru.
     * User yang sedang login akan otomatis dijadikan user_id.
     */
    public function store(Request $request): JsonResponse
    {
        // Validasi input dari request
        $validator = Validator::make($request->all(), [
            'service_id' => 'required|exists:services,id',
            'booking_date'       => 'required|date|after_or_equal:today',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors'  => $validator->errors(),
            ], 422);
        }

        // Buat booking baru, user_id diambil dari token sanctum yang sedang aktif
        $booking = Booking::create([
            'user_id'    => $request->user()->id,
            'service_id' => $request->service_id,
            'date' => $request->booking_date,
            'status'     => 'pending',
        ]);

        // Load relasi user dan service untuk dikembalikan di response
        $booking->load(['user:id,name,email', 'service:id,nama_layanan,harga,durasi_menit']);

        return response()->json([
            'success' => true,
            'message' => 'Booking berhasil dibuat',
            'data'    => $booking,
        ], 201);
    }

    /**
     * Tampilkan semua booking milik user yang sedang login.
     */
    public function index(Request $request): JsonResponse
    {
        $bookings = Booking::with(['service:id,nama_layanan,harga,durasi_menit'])
            ->where('user_id', $request->user()->id)
            ->orderBy('date', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'message' => 'Daftar booking Anda',
            'data'    => $bookings,
        ], 200);
    }

    /**
     * Tampilkan detail satu booking milik user yang sedang login.
     */
    public function show(Request $request, int $id): JsonResponse
    {
        $booking = Booking::with(['user:id,name,email', 'service:id,nama_layanan,harga,durasi_menit'])
            ->where('user_id', $request->user()->id)
            ->find($id);

        if (!$booking) {
            return response()->json([
                'success' => false,
                'message' => 'Booking tidak ditemukan',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'message' => 'Detail booking',
            'data'    => $booking,
        ], 200);
    }

    /**
     * Batalkan booking (ubah status menjadi cancelled).
     */
    public function cancel(Request $request, int $id): JsonResponse
    {
        $booking = Booking::where('user_id', $request->user()->id)->find($id);

        if (!$booking) {
            return response()->json([
                'success' => false,
                'message' => 'Booking tidak ditemukan',
            ], 404);
        }

        if ($booking->status !== 'pending') {
            return response()->json([
                'success' => false,
                'message' => 'Hanya booking dengan status pending yang dapat dibatalkan',
            ], 400);
        }

        $booking->update(['status' => 'cancelled']);

        return response()->json([
            'success' => true,
            'message' => 'Booking berhasil dibatalkan',
            'data'    => $booking,
        ], 200);
    }
}
