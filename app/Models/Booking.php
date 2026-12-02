<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Booking extends Model
{
    use HasFactory;

    /**
     * Kolom yang dapat diisi secara massal.
     */
    protected $fillable = [
        'user_id',
        'service_id',
        'date',
        'status',
    ];

    /**
     * Cast tipe data kolom.
     */
    protected $casts = [
        'date' => 'date',
    ];

    /**
     * Relasi ke model User (Many-to-One).
     * Setiap booking dimiliki oleh satu user.
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Relasi ke model Service (Many-to-One).
     * Setiap booking terkait dengan satu layanan.
     */
    public function service(): BelongsTo
    {
        return $this->belongsTo(Service::class);
    }
}
