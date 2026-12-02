-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.39 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;




-- Dumping structure for table smart_clinic_db.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.cache: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.cache_locks: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.jobs: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.job_batches: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.migrations: ~9 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(15, '0001_01_01_000000_create_users_table', 1),
	(16, '0001_01_01_000001_create_cache_table', 1),
	(17, '0001_01_01_000002_create_jobs_table', 1),
	(18, '2026_04_17_143107_create_services_table', 1),
	(19, '2026_04_17_195821_create_personal_access_tokens_table', 1),
	(20, '2026_04_20_000001_create_bookings_table', 1),
	(21, '2026_04_21_095529_create_product_table', 1),
	(22, '2026_04_21_133007_create_orders_table', 2),
	(23, '2026_04_21_154405_create_order_product_table', 3),
	(24, '2026_12_03_000001_drop_bookings_table', 4);

-- Dumping structure for table smart_clinic_db.orders
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `order_date` date NOT NULL,
  `total_harga` decimal(8,2) NOT NULL,
  `status` enum('pending','paid','shipped','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `quantity` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.orders: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.order_product
CREATE TABLE IF NOT EXISTS `order_product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  `quantity` int NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_product_order_id_foreign` (`order_id`),
  KEY `order_product_product_id_foreign` (`product_id`),
  CONSTRAINT `order_product_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.order_product: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table smart_clinic_db.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.personal_access_tokens: ~8 rows (approximately)
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
	(1, 'App\\Models\\User', 2, 'auth_token', '2c271e56919d3840fc66d8ddc1077641742068260975d57577e087806155c02e', '["*"]', NULL, NULL, '2026-04-21 09:18:42', '2026-04-21 09:18:42'),
	(2, 'App\\Models\\User', 2, 'auth_token', '66b18e2d7379f4cfc9096568d8dc06713a6974b9d0c817874621b200560d4660', '["*"]', '2026-04-21 09:19:12', NULL, '2026-04-21 09:19:01', '2026-04-21 09:19:12'),
	(3, 'App\\Models\\User', 2, 'auth_token', '056d9a74cb5d72f2742eb233eeae22cd3a64c45a1d4610377bbb9311a700a19f', '["*"]', '2026-04-21 09:34:39', NULL, '2026-04-21 09:34:05', '2026-04-21 09:34:39'),
	(4, 'App\\Models\\User', 2, 'auth_token', 'b9a951fb9aa507eac9ca6b5ef24436e82f9f5b7a76b36e791a49dba11f22c3b4', '["*"]', '2026-04-21 12:28:16', NULL, '2026-04-21 12:28:15', '2026-04-21 12:28:16'),
	(5, 'App\\Models\\User', 2, 'auth_token', '30e398d3fae05dc54036f6cbb7d7a97462b0a55b685e0ea896b010ddf88f3ae6', '["*"]', '2026-04-21 13:53:17', NULL, '2026-04-21 13:53:12', '2026-04-21 13:53:17'),
	(6, 'App\\Models\\User', 2, 'auth_token', '3e61348825b66f7df2c226df2bc6d9cf5b42a92447eace65c9f112e63b5fd82c', '["*"]', '2026-04-21 14:49:13', NULL, '2026-04-21 14:49:09', '2026-04-21 14:49:13'),
	(7, 'App\\Models\\User', 3, 'auth_token', 'bdf8585760d94afb480f963735110b0a3f4c9f3b281991567f30951e1ce04223', '["*"]', NULL, NULL, '2026-11-27 04:37:11', '2026-11-27 04:37:11'),
	(8, 'App\\Models\\User', 3, 'auth_token', 'c3454835bb42d74fc011e3ceac7b09be7a8c0d058bde41776a7d073781475eec', '["*"]', '2026-11-27 04:40:30', NULL, '2026-11-27 04:40:28', '2026-11-27 04:40:30');

-- Dumping structure for table smart_clinic_db.product
CREATE TABLE IF NOT EXISTS `product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_produk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `volume` int NOT NULL,
  `stok` int NOT NULL DEFAULT '0',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gambar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.product: ~5 rows (approximately)
INSERT INTO `product` (`id`, `nama_produk`, `slug`, `deskripsi`, `harga`, `volume`, `stok`, `status`, `gambar_url`, `created_at`, `updated_at`) VALUES
	(1, 'Golden Glow Facial Wash', 'golden-glow-facial-wash', 'Pembersih wajah dengan papain enzyme untuk mencerahkan kulit secara optimal.', 75000.00, 100, 50, 'tersedia', 'https://example.com/wash.jpg', '2026-04-21 06:45:42', '2026-04-21 06:45:42'),
	(2, 'Luminous Glowing Seru', 'luminous-glowing-seru', 'Serum konsentrat tinggi untuk menyamarkan noda hitam dan meratakan warna kulit.', 150000.00, 30, 25, 'tersedia', 'https://example.com/serum.jpg', '2026-04-21 06:45:42', '2026-04-21 06:45:42'),
	(3, 'Whitening Day Cream', 'whitening-day-cream', 'Krim siang dengan SPF 30 untuk melindungi kulit dari sinar UV dan melembapkan.', 85000.00, 15, 40, 'tersedia', 'https://example.com/daycream.jpg', '2026-04-21 06:45:42', '2026-04-21 06:45:42'),
	(4, 'Ultimate Night Cream', 'ultimate-night-cream', 'Krim malam dengan kolagen untuk regenerasi kulit dan melawan tanda penuaan.', 95000.00, 15, 30, 'tersedia', 'https://example.com/nightcream.jpg', '2026-04-21 06:45:42', '2026-04-21 06:45:42'),
	(5, 'Deep Treatment Essence', 'deep-treatment-essence', 'Menenangkan kulit yang iritasi, kemerahan, atau sedang berjerawat.', 175000.00, 100, 20, 'tersedia', 'https://example.com/essence.jpg', '2026-04-21 06:45:42', '2026-04-21 06:45:42');

-- Dumping structure for table smart_clinic_db.services
CREATE TABLE IF NOT EXISTS `services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_layanan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` int NOT NULL,
  `durasi_menit` int NOT NULL,
  `gambar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.services: ~2 rows (approximately)
INSERT INTO `services` (`id`, `nama_layanan`, `deskripsi`, `harga`, `durasi_menit`, `gambar_url`, `created_at`, `updated_at`) VALUES
	(1, 'Facial Glow Silk', 'Perawatan wajah untuk mencerahkan dan menghaluskan tekstur kulit', 35000, 60, 'https://example.com/facial.jpg', '2026-04-21 07:13:27', '2026-04-21 07:13:27'),
	(2, 'Laser Whitening', 'Teknologi laser untuk menyamarkan noda hitam dan meratakan warna kulit.', 750000, 45, 'https://example.com/laser.jpg', '2026-04-21 07:13:27', '2026-04-21 07:13:27'),
	(3, 'Peeling Acne Care', 'Eksfoliasi khusus untuk kulit berjerawat dan mengontrol minyak berlebih.', 400000, 30, 'https://example.com/peeling.jpg', '2026-04-21 07:13:27', '2026-04-21 07:13:27');

-- Dumping structure for table smart_clinic_db.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.sessions: ~3 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('APThrTbb5QTZ92qlsOv8MdKChnLI0erdraJ2tfxe', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36 Edg/150.0.0.0', 'eyJfdG9rZW4iOiJIQVFVTWVNeGJsUDU1WlltTHZoTzFhOUNQZkp4T1oxWWl6dXpMYTRwIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1784601666),
	('FnIiP0oDqqNK07T6qSvnsgXlqMoNYV9k5lTjDRJk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.147.0 Chrome/150.0.7871.250 Electron/43.8.9 Safari/537.36', 'eyJfdG9rZW4iOiJUVlNsUk1uclF1OTNYOUJoSFFwcnpMejZHQUpwVHNhdnpNaVNFM21VIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1795778901),
	('M7RumHS6lEnv5YWTeOlkG9FIMFsq4Dp8wJ1VhkeE', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'eyJfdG9rZW4iOiJSUmVtNGxFRHZlRjVhQ1hzeEd6YXBLc1Y2OE44WnZucUNvZlROODFxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1795778984);

-- Dumping structure for table smart_clinic_db.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table smart_clinic_db.users: ~3 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Test User', 'test@example.com', '2026-04-21 06:37:16', '$2y$12$8hJbHn3HpSbvPh8q/ZRROeEbjgzo9uRojIOiv.uY3HgwZe5YAUT0e', 'iJ7g91qJbT', '2026-04-21 06:37:17', '2026-04-21 06:37:17'),
	(2, 'rafly', 'raflyalaraaf@gmail.com', NULL, '$2y$12$HQEB/Slm1.NGYWPXCUjoUeBY4lIRABqRDmJw0uQVcG/.H28HSavsa', NULL, '2026-04-21 09:18:41', '2026-04-21 09:18:41'),
	(3, 'Diana Anda', 'indahrafly@gmail.com', NULL, '$2y$12$I62r83iKx3kAQNDKbcawqO1CpcaTZxXlRkepk3LArTAY.W3IBEz2.', NULL, '2026-11-27 04:37:11', '2026-11-27 04:37:11');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
