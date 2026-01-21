-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20251006.967007883e
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 21, 2026 at 05:32 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ngekos_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `boarding_houses`
--

CREATE TABLE `boarding_houses` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `thumbnail` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `boarding_houses`
--

INSERT INTO `boarding_houses` (`id`, `name`, `slug`, `thumbnail`, `city_id`, `category_id`, `description`, `price`, `address`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Amara Residence', 'amara-residence', 'boarding-houses/01KCMXYDM6ZFFD28TWNSJ5WS89.jfif', 1, 1, '<p>Amara Residence adalah hunian khusus putri yang mengutamakan kenyamanan, keamanan, dan kebersihan. Kos ini cocok untuk mahasiswi maupun karyawati yang membutuhkan tempat tinggal tenang di tengah kota Jakarta.</p><p>Berlokasi di area strategis, Bonos Residence memiliki akses mudah ke kampus, perkantoran, transportasi umum, serta berbagai fasilitas penunjang seperti minimarket dan tempat makan. Lingkungan sekitar aman dan nyaman untuk aktivitas sehari-hari.</p><p>Setiap kamar dirancang dengan tata ruang yang rapi dan fungsional, dilengkapi fasilitas dasar untuk menunjang kenyamanan penghuni. Dengan suasana yang tertib dan eksklusif, Bonos Residence Putri menjadi pilihan tepat bagi Anda yang mencari kos putri berkualitas di Jakarta.</p>', 1500000, 'Jl. Tebet Barat Dalam Raya No. 15, Kecamatan Tebbet, Jakarta Selatan, DKI Jakarta', NULL, '2025-12-16 17:14:13', '2025-12-16 17:14:13'),
(2, 'Wisma Kirana Residance', 'wisma-kirana-residance', 'boarding-houses/01KEB87B55RA3ZGZEJF8X4ZDZB.png', 1, 1, '<p><strong>Kos Putri Wisma Kirana Residance </strong> merupakan hunian khusus perempuan yang mengutamakan kenyamanan, ketenangan, dan keamanan penghuni. Lingkungan kos bersih dan tertib, cocok untuk mahasiswi maupun pekerja wanita.</p><p>Berlokasi di kawasan strategis dengan akses mudah ke kampus, pusat perbelanjaan, dan transportasi umum. Setiap kamar dirancang nyaman dengan sirkulasi udara yang baik sehingga mendukung aktivitas harian dan waktu istirahat yang berkualitas.</p>', 1200000, 'Jl. Melati Raya No. 12, Kelurahan Sukamaju, Kecamatan Coblong,Kota Jakarta', NULL, '2026-01-06 19:32:53', '2026-01-06 19:36:01'),
(3, 'Kos Putra Griya Mandala', 'kos-putra-griya-mandala', 'boarding-houses/01KF5MY905WV9TH0Q9585MDRQF.jpg', 2, 2, '<p><strong>Kos Putra Griya Mandala</strong> merupakan hunian khusus laki-laki yang mengutamakan kenyamanan, ketertiban, dan keamanan penghuni. Lingkungan kos dirancang rapi dan kondusif, cocok untuk mahasiswa maupun pekerja yang membutuhkan tempat tinggal fungsional dan nyaman.</p><p>Berlokasi di kawasan strategis dengan akses mudah ke pusat aktivitas, transportasi umum, dan fasilitas harian. Suasana tenang serta pengelolaan yang tertib menjadikan Kos Putra Griya Mandala sebagai pilihan tepat untuk tempat tinggal jangka panjang.</p>', 1, 'Jl. Gegerkalong Hilir No. 45, Kelurahan Sukarasa, Kecamatan Sukasari, Kota Bandung, Jawa Barat', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20');

-- --------------------------------------------------------

--
-- Table structure for table `bonuses`
--

CREATE TABLE `bonuses` (
  `id` bigint UNSIGNED NOT NULL,
  `boarding_house_id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bonuses`
--

INSERT INTO `bonuses` (`id`, `boarding_house_id`, `image`, `name`, `description`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'bonuses/01KCMXYDQ7T092WRFZ5MKAA427.jfif', 'wifi', 'Internet WiFi tersedia 24 jam untuk menunjang aktivitas kuliah, kerja, dan hiburan penghuni kos.', NULL, '2025-12-16 17:14:13', '2025-12-16 17:14:13'),
(2, 2, 'bonuses/01KEB87BW5ZPAGZ5J1ZVDA9CVB.jfif', 'Internet Tanpa Batas', 'Akses internet stabil dan tanpa batas untuk mendukung kegiatan belajar, bekerja, dan hiburan sehari-hari.', NULL, '2026-01-06 19:32:53', '2026-01-06 19:32:53'),
(3, 2, 'bonuses/01KEB87C2S9HZHH5MJBFYE3GHY.jpg', 'Keamanan Lingkungan', 'Lingkungan kos diawasi dengan sistem keamanan yang baik demi kenyamanan dan ketenangan penghuni.', NULL, '2026-01-06 19:32:53', '2026-01-06 19:32:53'),
(4, 3, 'bonuses/01KF5MY946D6AY5A8GSNXN8ZK5.jpg', 'wifi', 'Tersedia akses internet untuk mendukung aktivitas belajar, bekerja, dan hiburan sehari-hari.', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(5, 3, 'bonuses/01KF5MY94X42NANQTKJFX7EV2E.jpg', 'Listrik Termasuk Biaya', 'Biaya listrik sudah termasuk dalam harga sewa bulanan tanpa biaya tambahan.', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(6, 3, 'bonuses/01KF5MY95TKJJN9N7TK0RREGQ0.jpg', 'Akses 24 Jam', 'Penghuni memiliki akses keluar masuk kos selama 24 jam dengan tetap menjaga ketertiban lingkungan.', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0', 'i:1;', 1768643959),
('laravel-cache-da4b9237bacccdf19c0760cab7aec4a8359010b0:timer', 'i:1768643959;', 1768643959),
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6', 'i:1;', 1768640969),
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6:timer', 'i:1768640969;', 1768640969);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `image`, `name`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'cities/01KCMX2HKMVR5SFKNVGR00Z79B.jfif', 'Kos Putri', 'kos-putri', NULL, '2025-12-16 16:53:51', '2025-12-16 16:58:59'),
(2, 'cities/01KEB6S098MBFBV3499V458G7N.jpg', 'kos putra', 'kos-putra', NULL, '2026-01-06 19:07:32', '2026-01-06 19:07:32'),
(3, 'cities/01KEB6XATXPAV9SPP89MVJX30R.jpg', 'Kos Eksklusif', 'kos-eksklusif', NULL, '2026-01-06 19:09:53', '2026-01-06 19:09:53'),
(4, 'cities/01KEB72SFP2KC94HYQ1CB31T74.jpg', 'room penginapan', 'room-penginapan', NULL, '2026-01-06 19:12:52', '2026-01-06 19:12:52');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `image`, `name`, `slug`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'cities/01KCMWH2ZB2KQEXRB9ERK2G0MJ.jfif', 'jakarta', 'jakarta', NULL, '2025-12-16 16:49:27', '2025-12-16 16:49:27'),
(2, 'cities/01KF5KKDWGKCZPN3H3P4J4QYWE.jpg', 'Bandung', 'bandung', NULL, '2026-01-17 01:11:56', '2026-01-17 01:11:56'),
(3, 'cities/01KF5KNEKY8C86JMD924BZB9Z0.jpg', 'Yogyakarta', 'yogyakarta', NULL, '2026-01-17 01:13:02', '2026-01-17 01:13:02'),
(4, 'cities/01KF5KRARKWVE61F7K8TPJBD18.jpg', 'Banjarmasin', 'banjarmasin', NULL, '2026-01-17 01:14:36', '2026-01-17 01:14:36');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_10_013650_create_cities_table', 1),
(5, '2025_12_10_013701_create_categories_table', 1),
(6, '2025_12_10_013719_create_boarding_houses_table', 1),
(7, '2025_12_10_013741_create_rooms_table', 1),
(8, '2025_12_10_013754_create_room_images_table', 1),
(9, '2025_12_10_013807_create_bonuses_table', 1),
(10, '2025_12_10_013820_create_testimonials_table', 1),
(11, '2025_12_10_013835_create_transactions_table', 1),
(12, '2025_12_10_032711_add_name_column_to_testimonials_table', 2),
(13, '2026_01_14_034503_create_personal_access_tokens_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint UNSIGNED NOT NULL,
  `boarding_house_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `room_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `square_feet` int NOT NULL,
  `capacity` int NOT NULL,
  `price_per_month` int NOT NULL,
  `is_available` tinyint(1) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `boarding_house_id`, `name`, `room_type`, `square_feet`, `capacity`, `price_per_month`, `is_available`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Kamar Standard Putri', 'Standard', 120, 1, 1500000, 1, NULL, '2025-12-16 17:14:13', '2025-12-16 17:14:13'),
(2, 2, 'Kamar Standard', 'Standard', 120, 1, 1200000, 1, NULL, '2026-01-06 19:32:53', '2026-01-06 19:36:34'),
(3, 3, 'ROOM 1 Mandala', 'Standar', 130, 1, 1, 1, NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(4, 3, 'ROOM 2 Mandala', 'nyaman', 160, 1, 1, 1, NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(5, 3, 'ROOM 3 Mandala', 'Premium', 190, 2, 3, 1, NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20');

-- --------------------------------------------------------

--
-- Table structure for table `room_images`
--

CREATE TABLE `room_images` (
  `id` bigint UNSIGNED NOT NULL,
  `room_id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `room_images`
--

INSERT INTO `room_images` (`id`, `room_id`, `image`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'room-images/01KCMXYDQXXB2CPZRHXBANXQP7.jfif', NULL, '2025-12-16 17:14:13', '2025-12-16 17:14:13'),
(2, 2, 'room-images/01KEB87CY62N6T4W56JZ1FTZ46.jpg', NULL, '2026-01-06 19:32:53', '2026-01-06 19:32:53'),
(3, 2, 'room-images/01KEB87D59AQNXKPE1BJ6FE8YJ.jpg', NULL, '2026-01-06 19:32:53', '2026-01-06 19:32:53'),
(4, 3, 'room-images/01KF5MY96DR6DZEYB88SHQ42T7.jpg', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(5, 3, 'room-images/01KF5MY97CRZ4SHWWXFAE49EH6.jpg', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(6, 4, 'room-images/01KF5MY981G7REH85RVQPB58NK.jpg', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(7, 4, 'room-images/01KF5MY98XTTN2JP86TR1P87TD.jpg', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(8, 5, 'room-images/01KF5MY9A0EPSVGQKF0BXB85R4.jpg', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20'),
(9, 5, 'room-images/01KF5MY9AKNBMQMP7R0PESDK1G.jpg', NULL, '2026-01-17 01:35:20', '2026-01-17 01:35:20');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('3uTMD1qfqFqBo3Argx6nd2yqsSteKDAP5SHjSyOI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.6261.95 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUlPQ0tIRTRsajRaVDNtbUloc0lzU1IzMld4VElna1M4czBKYk9aTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzc6Imh0dHA6Ly9uZ2Vrb3NfbmV3LnRlc3Qvc3RvcmFnZS9wcml2YXRlL2NpdGllcy8wMUtDTVdIMlpCMktRRVhSQjlFUksyRzBNSi5qZmlmIjtzOjU6InJvdXRlIjtzOjE1OiJwcml2YXRlLnN0b3JhZ2UiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768638029),
('ABuku75MdUdS3KNVIYtcelMfYTCpjw1bG8tZ3vPS', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoiN296alZ4Y3J6SlpIWWlYbERwME9OSEg0YmVmaHVkVXBuVDhkcHZHTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9ib2FyZGluZy1ob3VzZXMvY3JlYXRlIjtzOjU6InJvdXRlIjtzOjQ3OiJmaWxhbWVudC5hZG1pbi5yZXNvdXJjZXMuYm9hcmRpbmctaG91c2VzLmNyZWF0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MTE6InRyYW5zYWN0aW9uIjthOjQ6e3M6NjoiX3Rva2VuIjtzOjQwOiJEVEltQ0RUNjdLVWlRZGl3ejMyNndibDZWbExmVmZsZDlSZ0tSTTdMIjtzOjE0OiJwYXltZW50X21ldGhvZCI7czoxMjoiZnVsbF9wYXltZW50IjtzOjE3OiJib2FyZGluZ19ob3VzZV9pZCI7czoxOiIyIjtzOjc6InJvb21faWQiO3M6MToiMiI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjI7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjA6IiQyeSQxMiRicnRCVE4uUXRkY1k5TmhDcDFwVjYuU2dTaE1TdXdXY3RuMW9YYU9xVGx2dmROWHBwRFJqcSI7czo2OiJ0YWJsZXMiO2E6Mzp7czo0MDoiZGRjMWQwOGViZWZhNjUyMjkwM2FiMWYzN2MzY2I4YWNfY29sdW1ucyI7YTo0OntpOjA7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NToiaW1hZ2UiO3M6NToibGFiZWwiO3M6NToiSW1hZ2UiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToxO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjQ6Im5hbWUiO3M6NToibGFiZWwiO3M6NDoiTmFtZSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjI7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NDoic2x1ZyI7czo1OiJsYWJlbCI7czo0OiJTbHVnIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MzthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMDoiY3JlYXRlZF9hdCI7czo1OiJsYWJlbCI7czoxMDoiQ3JlYXRlZCBhdCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjA7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjE7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtiOjE7fX1zOjQwOiJhZTk2ZjBkM2NiNTRhZWRlNDE5NTZlYzZkODFlY2FjYV9jb2x1bW5zIjthOjQ6e2k6MDthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo1OiJpbWFnZSI7czo1OiJsYWJlbCI7czo1OiJJbWFnZSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjE7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6NDoibmFtZSI7czo1OiJsYWJlbCI7czo0OiJOYW1lIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6MjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czo0OiJzbHVnIjtzOjU6ImxhYmVsIjtzOjQ6IlNsdWciO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTozO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjEwOiJjcmVhdGVkX2F0IjtzOjU6ImxhYmVsIjtzOjEwOiJDcmVhdGVkIGF0IjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MDtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MTtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO2I6MTt9fXM6NDA6Ijk2YmU2YzE1NzRhY2M1M2FjNjAzNzU5NjkwMGQxYjM1X2NvbHVtbnMiO2E6MDp7fX1zOjg6ImZpbGFtZW50IjthOjA6e319', 1768643913),
('HulTa3rAekq21Ppztudburae2GRa5wTyJF1vcCpW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1J4RDN3NlhoVTdKMWRPb1kweDAyV2pqYXI2alhaOE9uRDFFRjV5bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoyNToiZmlsYW1lbnQuYWRtaW4uYXV0aC5sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768926456),
('iwlb3etUlSO8MiZAZM8OMiO6vG8RgpZYuzVNZkoP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieWhjMEtYbHp1TEdNcmRDV0QwWFhwbTJTWUFMa0JxbjRVbGhVNHFyTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6ODY6Imh0dHA6Ly9uZ2Vrb3NfbmV3LnRlc3Qvc3RvcmFnZS9wcml2YXRlL2JvYXJkaW5nLWhvdXNlcy8wMUtDTVhZRE02WkZGRDI4VFdOU0o1V1M4OS5qZmlmIjtzOjU6InJvdXRlIjtzOjE1OiJwcml2YXRlLnN0b3JhZ2UiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768637478),
('p4J6JpARdDt5eIulw4DkVJiV3wFH9QCxyubAxtnV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0k5VzJhRkZpYmU0MUF0UjN6aUhoaTN3aVZrT3Znb1lDazFZcFl6eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTI3OiJodHRwOi8vbmdla29zX25ldy50ZXN0L2JvYXJkaW5nLWhvdXNlL2Jvb2tpbmcvc3VjY2Vzcz9hY3Rpb249YmFjayZvcmRlcl9pZD1UUlgxNzc5Mzkmc3RhdHVzX2NvZGU9MjAxJnRyYW5zYWN0aW9uX3N0YXR1cz1wZW5kaW5nIjtzOjU6InJvdXRlIjtzOjE1OiJib29raW5nLnN1Y2Nlc3MiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768637466);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint UNSIGNED NOT NULL,
  `boarding_house_id` bigint UNSIGNED NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `boarding_house_id`, `photo`, `name`, `content`, `rating`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'testimonials/01KCMY68APR4T2VH3PTBQ9HY95.jpg', 'nabila', 'Tempatnya nyaman dan bersih. Lokasinya strategis, dekat kampus dan minimarket. Cocok banget buat kos putri.', 5, NULL, '2025-12-16 17:18:29', '2025-12-16 17:18:29');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `boarding_house_id` bigint UNSIGNED NOT NULL,
  `room_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_method` enum('down_payment','full_payment') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` date NOT NULL,
  `duration` int NOT NULL,
  `total_amount` int DEFAULT NULL,
  `transaction_date` date DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `code`, `boarding_house_id`, `room_id`, `name`, `email`, `phone_number`, `payment_method`, `payment_status`, `start_date`, `duration`, `total_amount`, `transaction_date`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'TRX176629', 1, 1, 'reiza', 'reiza@gmail.com', '0828726635', 'down_payment', 'pending', '2026-01-08', 1, 504000, '2026-01-07', NULL, '2026-01-06 18:17:43', '2026-01-06 18:17:43'),
(2, 'TRX919429', 1, 1, 'naila', 'naila@gmail.com', '0897657894', 'down_payment', 'pending', '2026-01-14', 1, 504000, '2026-01-14', NULL, '2026-01-13 18:05:13', '2026-01-13 18:05:13'),
(3, 'TRX468370', 1, 1, 'naila', 'naila@gmail.com', '0897655798', 'down_payment', 'pending', '2026-01-14', 1, 504000, '2026-01-14', NULL, '2026-01-13 18:08:12', '2026-01-13 18:08:12'),
(4, 'TRX590620', 2, 2, 'raisa', 'raisa@gmail.com', '0897643257', 'full_payment', 'pending', '2026-01-14', 1, 1344000, '2026-01-14', NULL, '2026-01-13 18:10:46', '2026-01-13 18:10:46'),
(5, 'TRX646609', 1, 1, 'tia', 'tiia@gmail.com', '08971526719', 'down_payment', 'pending', '2026-01-14', 1, 504000, '2026-01-14', NULL, '2026-01-13 18:18:54', '2026-01-13 18:18:54'),
(6, 'TRX717197', 2, 2, 'sadira', 'sadira@gmail.com', '081758197378', 'down_payment', 'pending', '2026-01-16', 1, 403200, '2026-01-14', NULL, '2026-01-13 18:28:56', '2026-01-13 18:28:56'),
(7, 'TRX-9606F0', 2, 2, 'daira', 'daira@gmail.com', '08765423187', 'down_payment', 'pending', '2026-01-18', 1, 403200, '2026-01-14', NULL, '2026-01-13 18:39:52', '2026-01-13 18:39:52'),
(8, 'TRX-2592FC', 2, 2, 'neira', 'neira@gmail.com', '087625117', NULL, 'pending', '2026-01-14', 1, 1344000, '2026-01-14', NULL, '2026-01-13 18:40:45', '2026-01-13 18:40:45'),
(9, 'TRX-9A5EFC', 1, 1, 'dayah', 'dayah@gmail.com', '081526182098', NULL, 'pending', '2026-01-15', 1, 1680000, '2026-01-14', NULL, '2026-01-13 18:44:00', '2026-01-13 18:44:00'),
(10, 'TRX881701', 1, 1, 'seira', 'sitiaisyahxxx4@gmail.com', '08976425678', 'down_payment', 'pending', '2026-01-14', 1, 504000, '2026-01-14', NULL, '2026-01-13 18:54:32', '2026-01-13 18:54:32'),
(11, 'TRX950916', 1, 1, 'aira', 'aira@gmail.com', '085678241356', 'down_payment', 'pending', '2026-01-15', 1, 504000, '2026-01-14', NULL, '2026-01-13 21:03:33', '2026-01-13 21:03:33'),
(12, 'TRX472075', 1, 1, 'reiya', 'reiya@gmail.com', '087536181', 'down_payment', 'pending', '2026-01-15', 1, 504000, '2026-01-14', NULL, '2026-01-13 21:21:25', '2026-01-13 21:21:25'),
(13, 'TRX526043', 1, 1, 'aya', 'aya@gmail.com', '0867352819', 'down_payment', 'pending', '2026-01-14', 1, 504000, '2026-01-14', NULL, '2026-01-13 21:29:47', '2026-01-13 21:29:47'),
(14, 'TRX783012', 1, 1, 'ya', 'ya@gmail.com', '0876252719', 'full_payment', 'pending', '2026-01-14', 2, 3360000, '2026-01-14', NULL, '2026-01-13 21:42:55', '2026-01-13 21:42:55'),
(15, 'TRX908618', 2, 2, 'aisy', 'aisy@gmail.com', '08272671528', 'down_payment', 'pending', '2026-01-16', 2, 806400, '2026-01-14', NULL, '2026-01-13 21:45:31', '2026-01-13 21:45:31'),
(16, 'TRX177939', 1, 1, 'yera', 'yera@gmail.com', '08976261726', 'full_payment', 'pending', '2026-01-19', 3, 5040000, '2026-01-17', NULL, '2026-01-17 00:10:34', '2026-01-17 00:10:34'),
(17, 'TRX126002', 2, 2, 'tiara', 'tiara@gmail.com', '08261827912', 'down_payment', 'pending', '2026-01-17', 2, 806400, '2026-01-17', NULL, '2026-01-17 00:29:56', '2026-01-17 00:29:56');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2025-12-09 18:42:15', '$2y$12$Bvk6rW4VlKxJUmVkmS4zLOa1JCvyTh4tXxsHXosB04pz2hyo1T9zy', 'du7RCRNvOS', '2025-12-09 18:42:15', '2025-12-09 18:42:15'),
(2, 'aisyah', 'aisyah@gmail.com', NULL, '$2y$12$brtBTN.QtdcY9NhCp1pV6.SgShMSuwWctn1oXaOqTlvvdNXppDRjq', 'v7AGWck2eJpSEWj95rw6NfIM3TclzIpEzFUjzZF5QhVQDYm4LuK8RlZg1ykC', '2025-12-09 18:42:42', '2025-12-09 18:42:42');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `boarding_houses`
--
ALTER TABLE `boarding_houses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `boarding_houses_city_id_foreign` (`city_id`),
  ADD KEY `boarding_houses_category_id_foreign` (`category_id`);

--
-- Indexes for table `bonuses`
--
ALTER TABLE `bonuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bonuses_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rooms_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indexes for table `room_images`
--
ALTER TABLE `room_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `room_images_room_id_foreign` (`room_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `testimonials_boarding_house_id_foreign` (`boarding_house_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_boarding_house_id_foreign` (`boarding_house_id`),
  ADD KEY `transactions_room_id_foreign` (`room_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `boarding_houses`
--
ALTER TABLE `boarding_houses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bonuses`
--
ALTER TABLE `bonuses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `room_images`
--
ALTER TABLE `room_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `boarding_houses`
--
ALTER TABLE `boarding_houses`
  ADD CONSTRAINT `boarding_houses_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `boarding_houses_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bonuses`
--
ALTER TABLE `bonuses`
  ADD CONSTRAINT `bonuses_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `room_images`
--
ALTER TABLE `room_images`
  ADD CONSTRAINT `room_images_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_boarding_house_id_foreign` FOREIGN KEY (`boarding_house_id`) REFERENCES `boarding_houses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
