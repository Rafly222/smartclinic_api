<?php

namespace Database\Seeders;

use App\Models\Product;
use Illuminate\Support\Str;
use Illuminate\Database\Seeder;


class ProductSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $product= [
            [
            'nama_produk' => 'Golden Glow Facial Wash',
            'deskripsi' => 'Pembersih wajah dengan papain enzyme untuk mencerahkan kulit secara optimal.',
            'harga' => '75000.00',
            'volume' => '100',
            'stok' => '50',
            'gambar_url' => 'https://example.com/wash.jpg',
           
        ],
        [
            'nama_produk' => 'Luminous Glowing Seru',
            'deskripsi' => 'Serum konsentrat tinggi untuk menyamarkan noda hitam dan meratakan warna kulit.',
            'harga' => '150000.00',
            'volume' => '30',
            'stok' => '25',
            'gambar_url' => 'https://example.com/serum.jpg',
            
        ],
        [
            'nama_produk' => 'Whitening Day Cream',
            'deskripsi' => 'Krim siang dengan SPF 30 untuk melindungi kulit dari sinar UV dan melembapkan.',
            'harga' => '85000.00',
            'volume' => '15',
            'stok' => '40',
            'gambar_url' => 'https://example.com/daycream.jpg',
          
        ],
        [
            'nama_produk' => 'Ultimate Night Cream',
            'deskripsi' => 'Krim malam dengan kolagen untuk regenerasi kulit dan melawan tanda penuaan.',
            'harga' => '95000.00',
            'volume' => '15',
            'stok' => '30',
            'gambar_url' => 'https://example.com/nightcream.jpg',
            
        ],
        [
            'nama_produk' => 'Deep Treatment Essence',
            'deskripsi' => 'Menenangkan kulit yang iritasi, kemerahan, atau sedang berjerawat.',
            'harga' => '175000.00',
            'volume' => '100',
            'stok' => '20',
            'gambar_url' => 'https://example.com/essence.jpg',
  
        ] 
        ];

        foreach ($product as $p) {
            if ($p['stock'] == 0) {
                $status ='kosong';
            } else {
                $status = "tersedia";
            }
            Product::create([
                'nama_produk' => $p['nama_produk'],
                'slug' => Str::slug($p['nama_produk']),
                'deskripsi' => $p['deskripsi'],
                'harga' => $p['harga'],
                'volume' => $p['volume'],
                'stok' => $p['stok'],
                'status' => $status,
                'gambar_url' => $p['gambar_url']
            ]);
        }
    }
}
