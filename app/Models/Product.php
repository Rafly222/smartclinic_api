<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Symfony\Component\Console\Helper\Table;

class Product extends Model
{

    protected $table = 'product';
    protected $fillable = [
        'nama_produk',
        'slug',
        'deskripsi',
        'harga',
        'volume',
        'stok',
        'status',
        'gambar_url'
    ];

    // relasi ke model booking (one to many) 
    public function bookings(): HasMany {
        return $this->hasMany(Booking::class);
    }

    // relasi ke model orders (many to many)
    public function orders(): BelongsToMany {
        return $this->belongsToMany(Order::class)->withPivot('quantity', 'harga');
    }
}
