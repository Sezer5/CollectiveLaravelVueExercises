-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 21 Ara 2026, 11:34:32
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.5.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `backend1`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(2, 'Man', 'man', '2026-12-21 05:33:37', '2026-12-21 05:38:30'),
(3, 'Woman', 'woman', '2026-12-21 05:33:44', '2026-12-21 05:33:44'),
(4, 'Kid', 'kid', '2026-12-21 05:33:50', '2026-12-21 05:33:50'),
(5, 'Old', 'old', '2026-12-21 05:33:55', '2026-12-21 05:33:55');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `colors`
--

INSERT INTO `colors` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(4, 'Red', 'red', '2026-12-21 05:40:47', '2026-12-21 05:40:47'),
(5, 'Green', 'green', '2026-12-21 05:40:52', '2026-12-21 05:40:52'),
(6, 'Blue', 'blue', '2026-12-21 05:40:57', '2026-12-21 05:40:57');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `color_product`
--

CREATE TABLE `color_product` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `color_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `color_product`
--

INSERT INTO `color_product` (`id`, `color_id`, `product_id`, `created_at`, `updated_at`) VALUES
(2, 5, 1, NULL, NULL),
(3, 6, 1, NULL, NULL),
(4, 4, 2, NULL, NULL),
(5, 5, 2, NULL, NULL),
(6, 4, 3, NULL, NULL),
(7, 5, 3, NULL, NULL),
(8, 6, 3, NULL, NULL),
(9, 6, 4, NULL, NULL),
(10, 5, 5, NULL, NULL),
(11, 6, 5, NULL, NULL),
(12, 5, 6, NULL, NULL),
(13, 4, 7, NULL, NULL),
(14, 6, 7, NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_21_060721_create_roles_table', 1),
(5, '2026_12_21_060801_create_role_user_table', 1),
(6, '2026_12_21_060834_create_categories_table', 1),
(7, '2026_12_21_060841_create_colors_table', 1),
(8, '2026_12_21_060847_create_sizes_table', 1),
(9, '2026_12_21_060856_create_products_table', 1),
(10, '2026_12_21_060926_create_color_product_table', 1),
(11, '2026_12_21_060937_create_product_size_table', 1),
(12, '2026_12_21_061852_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `category_id`, `quantity`, `price`, `description`, `thumbnail`, `created_at`, `updated_at`) VALUES
(1, 'Man 1', 'man-1', 2, 12, 12.33, 'Porttitor elementum eiusmod elementum leo lorem aenean semper. Elementum nisi ipsum aenean. Lorem semper. Tellus vendor dolor aenean. Consectetur eiusmod. Semper vendor tellus elit lorem. Eiusmod semper aenean lorem tellus. Lorem vivamus sit consectetur sit eiusmod. Consectetur nisi eiusmod aenean lorem dolor. Leo semper sit sed tellus elementum aenean. Vivamus elit eiusmod aenean leo nisi sed. Leo elit sed lorem ipsum leo elementum dolor. Tellus dolor vivamus sit aenean lorem. Vendor aenean eiusmod semper vendor leo porttitor. Ipsum vendor sed consectetur elit nisi eiusmod. Vivamus semper vendor dolor. Aenean semper. Leo semper consectetur elit consectetur nisi. Tellus consectetur vendor eiusmod.', 'storage/images/products/N1TsBl1wLn8q52uc0nZjDDAnj7PcGLnZafZOsuKJ.jpg', '2026-12-21 07:32:23', '2026-12-21 07:52:01'),
(2, 'Man 2', 'man-2', 2, 13, 13.44, 'Ipsum elementum consectetur ipsum eiusmod. Sit elementum ipsum sit ipsum. Leo aenean tellus elementum sed sit vivamus eiusmod. Sed elit lorem dolor semper porttitor. Ipsum leo aenean elementum aenean ipsum leo dolor. Elit sed elementum consectetur elit nisi tellus sed. Elit dolor tellus leo consectetur. Porttitor vivamus nisi elementum elit. Porttitor elit consectetur tellus elit dolor. Nisi consectetur nisi aenean vendor elementum vivamus. Elementum leo dolor. Porttitor semper sit eiusmod. Consectetur vendor. Sit leo elementum. Consectetur vivamus. Dolor sit elit consectetur. Vendor elementum vendor. Lorem sit vivamus aenean sed consectetur. Vivamus sed nisi porttitor lorem sit. Nisi consectetur. Vivamus. Lorem.', 'storage/images/products/HB7WPSX96a14KNHhCVsUWIGMrG43EZ6vOlly8qc4.jpg', '2026-12-21 07:52:38', '2026-12-21 07:52:38'),
(3, 'Woman 1', 'woman-1', 3, 21, 12.45, 'Elementum dolor elementum vendor elit sed lorem vivamus leo. Elementum. Consectetur sit elementum lorem elit. Tellus leo sit eiusmod sed. Elit sit nisi elit porttitor. Sed consectetur lorem porttitor eiusmod. Sed leo porttitor sit lorem sed. Leo eiusmod lorem sed ipsum dolor porttitor ipsum elit. Tellus porttitor sed. Eiusmod sed nisi aenean consectetur lorem. Leo eiusmod tellus ipsum lorem leo dolor vendor elit. Vivamus ipsum sit vivamus tellus lorem porttitor dolor sit. Sed dolor nisi sit aenean vivamus tellus elit elementum. Semper lorem consectetur. Eiusmod lorem consectetur vivamus ipsum lorem ipsum. Sed porttitor dolor sed sit elit lorem. Dolor aenean.', 'storage/images/products/UpMpWPNLW8vdaUUHMSCUGMeCxRSvxWbOsAkzm8rZ.jpg', '2026-12-21 07:53:07', '2026-12-21 07:53:07'),
(4, 'Woman 2', 'woman-2', 3, 17, 15.43, 'Vendor aenean sed tellus consectetur eiusmod vivamus sit. Aenean vivamus consectetur vendor sed elementum. Sit eiusmod. Sed semper. Nisi ipsum semper elit lorem sed. Elit nisi ipsum sed elementum lorem eiusmod ipsum. Vendor eiusmod ipsum semper. Elit nisi vendor lorem. Elit consectetur ipsum tellus vivamus. Sed porttitor sit tellus elementum. Ipsum semper porttitor elit. Semper leo. Sit vivamus porttitor dolor eiusmod semper sed. Elit leo sed aenean sed lorem sit. Tellus sit sed elit leo vendor tellus. Porttitor tellus elit eiusmod. Sed porttitor aenean. Elit dolor elementum porttitor consectetur nisi. Consectetur nisi sit consectetur dolor sed vivamus leo sit. Eiusmod.', 'storage/images/products/biZW6zjKrrf6gRlgBwutIak802hTDNgd3X1pO0ln.jpg', '2026-12-21 07:53:36', '2026-12-21 07:53:36'),
(5, 'Kid 1', 'kid-1', 4, 22, 21.55, 'Ipsum eiusmod porttitor elementum elit. Tellus elementum tellus vivamus eiusmod. Tellus eiusmod vivamus semper tellus. Semper aenean ipsum vivamus dolor. Semper eiusmod aenean vivamus lorem. Sed nisi leo elit semper. Tellus vendor elementum sit consectetur. Sed semper aenean sit aenean elementum aenean. Ipsum sed lorem. Eiusmod leo elementum sit. Eiusmod vivamus elit vendor vivamus. Porttitor. Eiusmod vendor porttitor sit porttitor. Dolor aenean elementum eiusmod vivamus consectetur. Nisi porttitor sit vendor dolor semper. Sit lorem dolor sit leo eiusmod lorem sed. Vivamus lorem porttitor ipsum aenean. Tellus elementum lorem consectetur porttitor. Elementum sed dolor elementum eiusmod ipsum. Nisi semper consectetur. Porttitor.', 'storage/images/products/Mq19VuMpyRETveDGiOiHv8jmXkNGPWgG6jh7ugv2.jpg', '2026-12-21 07:54:18', '2026-12-21 07:54:18'),
(6, 'Old Men 1', 'old-men-1', 5, 22, 32.10, 'Elit semper sed porttitor sit nisi sed. Leo consectetur dolor ipsum vendor semper vendor. Aenean eiusmod nisi lorem. Ipsum leo. Consectetur leo semper eiusmod porttitor sit dolor. Elementum elit aenean. Nisi consectetur sit consectetur vivamus consectetur. Ipsum porttitor sed vivamus. Dolor consectetur semper consectetur sit. Sed aenean semper eiusmod aenean nisi porttitor aenean nisi. Vivamus nisi. Eiusmod aenean eiusmod lorem elementum vivamus vendor. Nisi leo eiusmod leo nisi aenean dolor. Semper nisi. Elit elementum ipsum nisi consectetur sit. Consectetur vendor eiusmod porttitor eiusmod vendor. Sit aenean tellus sit ipsum sed. Lorem leo sit vendor nisi. Vivamus lorem dolor. Vivamus consectetur.', 'storage/images/products/3qftoFRd9dnuYm0S7HW8AFtbSQXyW6eLwGTvOiDB.jpg', '2026-12-21 07:54:52', '2026-12-21 07:54:52'),
(7, 'Old Men 2', 'old-men-2', 5, 5, 22.30, 'Nisi sit aenean ipsum elementum vendor consectetur. Sed leo lorem aenean ipsum semper nisi. Elit consectetur elit sit. Vendor elementum elit elementum nisi aenean. Elit lorem tellus consectetur semper porttitor leo tellus. Semper dolor sed ipsum. Consectetur semper eiusmod dolor elit porttitor tellus aenean sit. Elit semper leo vivamus elementum elit elementum porttitor elementum. Sit porttitor consectetur elit vivamus leo sit aenean elit. Vivamus elit dolor sed tellus leo ipsum aenean porttitor. Vendor porttitor leo sed aenean lorem. Semper tellus. Vivamus. Nisi sit elementum consectetur ipsum dolor semper. Aenean semper eiusmod. Ipsum dolor eiusmod consectetur sit. Semper elementum sit nisi.', 'storage/images/products/p13jygJDKorKgSZz0ZiRoCtD82Ja6QQkH9BqMfAe.jpg', '2026-12-21 07:55:24', '2026-12-21 07:55:24');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `product_size`
--

CREATE TABLE `product_size` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `size_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `product_size`
--

INSERT INTO `product_size` (`id`, `product_id`, `size_id`, `created_at`, `updated_at`) VALUES
(3, 1, 3, NULL, NULL),
(4, 1, 4, NULL, NULL),
(5, 2, 1, NULL, NULL),
(6, 2, 2, NULL, NULL),
(7, 2, 4, NULL, NULL),
(8, 3, 2, NULL, NULL),
(9, 3, 4, NULL, NULL),
(10, 4, 2, NULL, NULL),
(11, 4, 3, NULL, NULL),
(12, 5, 3, NULL, NULL),
(13, 5, 4, NULL, NULL),
(14, 6, 2, NULL, NULL),
(15, 6, 3, NULL, NULL),
(16, 7, 1, NULL, NULL),
(17, 7, 3, NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `roles`
--

INSERT INTO `roles` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'admin', NULL, NULL),
(2, 'content creator', NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `role_user`
--

CREATE TABLE `role_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `role_user`
--

INSERT INTO `role_user` (`id`, `role_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('XGK0fyDeETetzrnlTCNFlSIzO08YRVa9hFerZH30', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJJR3dqcWNvUFZ3TGNLU1VjdWNKTmQyWTRMVE5kR1JVbWxuMnpQSVNEIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJwYXNzd29yZF9oYXNoX3dlYiI6ImJhYzg1MmIxZDBiZTA5YjhlNGY0MWI4YWM1YWM2ZDcxZmRhMWEzYWZmYjQ5YjdlZmUwMTI0YjNiY2Y2YzcyMmEiLCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9pbmRleCIsInJvdXRlIjoiYWRtaW4uaW5kZXgifSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjF9', 1797850637);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `sizes`
--

INSERT INTO `sizes` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'S', 's', '2026-12-21 05:44:32', '2026-12-21 05:44:32'),
(2, 'M', 'm', '2026-12-21 05:44:37', '2026-12-21 05:44:37'),
(3, 'L', 'l', '2026-12-21 05:44:41', '2026-12-21 05:44:41'),
(4, 'XL', 'xl', '2026-12-21 05:44:47', '2026-12-21 05:44:47');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `zip_code` varchar(255) DEFAULT NULL,
  `profile_completed` varchar(255) NOT NULL DEFAULT '0',
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `users`
--

INSERT INTO `users` (`id`, `name`, `profile_image`, `address`, `country`, `zip_code`, `profile_completed`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'John Doe', NULL, NULL, NULL, NULL, '0', 'admin@email.com', NULL, '$2y$12$eKYuCOQq8VglP7JUH7k53.Db3sZINswknXo6PtIg2iXwV3hFy7kSS', NULL, NULL, '2026-12-21 03:36:09');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Tablo için indeksler `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Tablo için indeksler `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `color_product`
--
ALTER TABLE `color_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `color_product_color_id_foreign` (`color_id`),
  ADD KEY `color_product_product_id_foreign` (`product_id`);

--
-- Tablo için indeksler `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Tablo için indeksler `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Tablo için indeksler `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Tablo için indeksler `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Tablo için indeksler `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `product_size`
--
ALTER TABLE `product_size`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_size_product_id_foreign` (`product_id`),
  ADD KEY `product_size_size_id_foreign` (`size_id`);

--
-- Tablo için indeksler `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `role_user`
--
ALTER TABLE `role_user`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Tablo için indeksler `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Tablo için AUTO_INCREMENT değeri `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Tablo için AUTO_INCREMENT değeri `color_product`
--
ALTER TABLE `color_product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Tablo için AUTO_INCREMENT değeri `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Tablo için AUTO_INCREMENT değeri `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Tablo için AUTO_INCREMENT değeri `product_size`
--
ALTER TABLE `product_size`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Tablo için AUTO_INCREMENT değeri `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `color_product`
--
ALTER TABLE `color_product`
  ADD CONSTRAINT `color_product_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `color_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `product_size`
--
ALTER TABLE `product_size`
  ADD CONSTRAINT `product_size_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_size_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
