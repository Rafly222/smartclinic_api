# Smart Clinic & Product Catalog RESTful API (Laravel)

[![Laravel](https://img.shields.io/badge/Laravel-11.x-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)](https://laravel.com)
[![Sanctum](https://img.shields.io/badge/Auth-Laravel_Sanctum-red?style=for-the-badge)](https://laravel.com/docs/sanctum)
[![PHP](https://img.shields.io/badge/PHP-8.2%2B-777BB4?style=for-the-badge&logo=php&logoColor=white)](https://php.net)
[![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)

Backend RESTful API performa tinggi berbasis **Laravel** dan **Laravel Sanctum** yang dirancang sebagai penyedia data katalog digital (*Headless Catalog Provider*) untuk aplikasi mobile **MS Glow Aesthetic Clinic Malang**. Sistem ini melayani data katalog produk perawatan kulit (*skincare*), daftar layanan perawatan medis klinik (*treatments*), serta manajemen janji temu konsultasi dokter secara terpusat.

---

## 📌 Endpoint Layanan REST API

| Method | Endpoint | Hak Akses | Deskripsi |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/products` | **Publik** | Mengambil seluruh katalog produk skincare |
| `GET` | `/api/products/{id}`| **Publik** | Mengambil detail spesifikasi dan khasiat produk |
| `GET` | `/api/services` | **Publik** | Mengambil daftar katalog layanan treatment klinik |
| `GET` | `/api/services/{id}`| **Publik** | Mengambil detail prosedur dan durasi treatment |
| `POST` | `/api/register` | Publik | Registrasi akun pengguna baru |
| `POST` | `/api/login` | Publik | Autentikasi dan penerbitan Sanctum Token |
| `GET` | `/api/bookings` | Bearer Token | Mengambil riwayat janji temu konsultasi pengguna |
| `POST` | `/api/bookings` | Bearer Token | Mengajukan janji temu konsultasi dokter klinik |
| `PATCH`| `/api/bookings/{id}/cancel` | Bearer Token | Membatalkan jadwal konsultasi klinik |

---

## ⚙️ Panduan Menjalankan API Secara Lokal

```bash
cd smart-clinic-api
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate --seed
php artisan serve
```
Akses API di: `http://127.0.0.1:8000/api`

---

## 👨‍💻 Pengembang
- **Nama:** Moch. Rafly Ramadhani A. ([@Rafly222](https://github.com/Rafly222))
- **Arsitektur:** Headless Digital Catalog API, Laravel Sanctum Token Security
