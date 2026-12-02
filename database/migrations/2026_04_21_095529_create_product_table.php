<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('product', function (Blueprint $table) {
            $table->id();
            $table->string ('nama_produk');
            $table->string ('slug') -> unique();
            $table->text ('deskripsi');
            $table->decimal ('harga',12,2);// 12 digit, 2 desimal
            $table->integer ('volume');
            $table->integer ('stok')->default(0);
            $table->string ('status');
            $table->string ('gambar_url')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('product');
    }
};
