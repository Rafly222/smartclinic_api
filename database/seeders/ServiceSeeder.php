<?php

namespace Database\Seeders;

use Illuminate\Support\Facades\DB;
use Illuminate\Database\Seeder;

class ServiceSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        DB::table('services')->insert([
        [
            'nama_layanan' => 'Facial Glow Silk',
            'deskripsi' => 'Perawatan wajah untuk mencerahkan dan menghaluskan tekstur kulit',
            'harga' => 35000,
            'durasi_menit' => 60,
            'gambar_url'=> 'https://example.com/facial.jpg',
            'created_at' => now(),
            'updated_at' => now(),
        ],
        [
            'nama_layanan' => 'Laser Whitening',
            'deskripsi' => 'Teknologi laser untuk menyamarkan noda hitam dan meratakan warna kulit.',
            'harga' => 750000,
            'durasi_menit' => 45,
            'gambar_url' => 'https://example.com/laser.jpg',
            'created_at' => now(),
            'updated_at' => now(),
        ],
        [
            'nama_layanan' => 'Peeling Acne Care',
            'deskripsi' => 'Eksfoliasi khusus untuk kulit berjerawat dan mengontrol minyak berlebih.',
            'harga' => 400000,
            'durasi_menit' => 30,
            'gambar_url' => 'https://example.com/peeling.jpg',
            'created_at' => now(),
            'updated_at' => now(),
        ],

        ]);
    }
}
