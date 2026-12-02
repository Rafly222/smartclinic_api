<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::dropIfExists('bookings');
    }

    public function down(): void
    {
        // Tabel booking dihapus karena aplikasi difokuskan menjadi katalog digital
    }
};
