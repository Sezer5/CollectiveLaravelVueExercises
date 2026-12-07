-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 07 Ara 2026, 14:39:54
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
-- Veritabanı: `backend18`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Nike', 'nike', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(2, 'Koton', 'koton', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(3, 'Adidas', 'adidas', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(4, 'LC Waikiki', 'lc-waikiki', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(5, 'Puma', 'puma', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(6, 'Zara', 'zara', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(7, 'Pull&Bear', 'pullbear', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(8, 'Defacto', 'defacto', '2026-12-07 10:14:21', '2026-12-07 10:14:21');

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
(1, 'Aksesuar', 'aksesuar', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(2, 'Pantolon', 'pantolon', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(3, 'Kazak', 'kazak', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(4, 'Ayakkabı', 'ayakkabi', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(5, 'Elbise', 'elbise', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(6, 'Tişört', 'tisort', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(7, 'Etek', 'etek', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(8, 'Ceket', 'ceket', '2026-12-07 10:14:21', '2026-12-07 10:14:21');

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
(1, 'Siyah', 'siyah', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(2, 'Sarı', 'sari', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(3, 'Gri', 'gri', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(4, 'Mavi', 'mavi', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(5, 'Lacivert', 'lacivert', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(6, 'Turuncu', 'turuncu', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(7, 'Mor', 'mor', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(8, 'Beyaz', 'beyaz', '2026-12-07 10:14:21', '2026-12-07 10:14:21');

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
(4, 6, 2, NULL, NULL),
(5, 2, 3, NULL, NULL),
(6, 4, 4, NULL, NULL),
(7, 5, 5, NULL, NULL),
(8, 4, 6, NULL, NULL),
(9, 5, 7, NULL, NULL),
(10, 6, 7, NULL, NULL),
(11, 7, 7, NULL, NULL),
(12, 7, 8, NULL, NULL),
(13, 4, 8, NULL, NULL),
(14, 5, 8, NULL, NULL),
(15, 4, 9, NULL, NULL),
(16, 2, 9, NULL, NULL),
(17, 8, 10, NULL, NULL),
(18, 2, 11, NULL, NULL),
(19, 8, 12, NULL, NULL),
(20, 3, 12, NULL, NULL),
(21, 5, 12, NULL, NULL),
(22, 7, 13, NULL, NULL),
(23, 8, 14, NULL, NULL),
(24, 4, 2, NULL, NULL),
(25, 5, 2, NULL, NULL),
(26, 3, 3, NULL, NULL),
(27, 2, 4, NULL, NULL),
(28, 3, 5, NULL, NULL),
(29, 4, 5, NULL, NULL),
(30, 3, 7, NULL, NULL),
(31, 4, 7, NULL, NULL),
(32, 2, 8, NULL, NULL),
(33, 3, 8, NULL, NULL),
(34, 6, 10, NULL, NULL),
(35, 5, 13, NULL, NULL),
(36, 5, 14, NULL, NULL),
(37, 6, 14, NULL, NULL);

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
(4, '2026_12_07_060545_create_roles_table', 1),
(5, '2026_12_07_060652_create_role_user_table', 1),
(6, '2026_12_07_080740_create_colors_table', 1),
(7, '2026_12_07_080747_create_categories_table', 1),
(8, '2026_12_07_080758_create_sizes_table', 1),
(9, '2026_12_07_080835_create_brands_table', 1),
(10, '2026_12_07_082250_create_products_table', 1),
(11, '2026_12_07_082446_create_color_product_table', 1),
(12, '2026_12_07_082453_create_product_size_table', 1),
(13, '2026_12_07_141707_create_personal_access_tokens_table', 2);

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
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `price`, `quantity`, `description`, `thumbnail`, `category_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(2, 'Oversize Pamuklu Tişört 2', 'oversize-pamuklu-tisort-2', 3333.47, 862, 'Omnis ratione quia id nihil et cum. Sunt voluptate est reiciendis itaque distinctio qui.', 'storage/images/products/ceqMjnkcK0Qf2KflQOZiY6QaDRpDwtKmPklQbqiq.jpg', 2, 4, '2026-12-07 10:22:10', '2026-12-07 10:35:03'),
(3, 'Slim Fit Keten Gömlek2', 'slim-fit-keten-gomlek2', 3009.58, 122, 'Quaerat sed explicabo consequatur quis sint. Qui labore dolor ex aperiam voluptatum porro. Labore optio dolores nihil rerum accusantium ex impedit tempore.', 'storage/images/products/QeYXM2OiE9dREeuI9C5fN50C5wR84Z0TeAzdSFhP.jpg', 2, 8, '2026-12-07 10:22:10', '2026-12-07 11:07:21'),
(4, 'Minimalist Sırt Çantası2', 'minimalist-sirt-cantasi2', 2171.89, 64, 'Ab nulla officiis repellat sequi impedit nulla. Laboriosam dolores fuga reiciendis. Aliquam ea tempore et et. Voluptatum rem molestiae excepturi reiciendis magnam labore corrupti reiciendis.', 'storage/images/products/nqHfI3rzZF950MeJ125gm47jQu84m5t1D212ejQk.jpg', 8, 7, '2026-12-07 10:22:10', '2026-12-07 11:07:34'),
(5, 'Yüksek Bel Jean Pantolon2', 'yuksek-bel-jean-pantolon2', 2097.97, 87, 'Rerum enim sunt non officiis molestiae. Enim itaque similique ex quas temporibus.', 'storage/images/products/e3dd4MIWA5sltBtrsQv6r1blDAzwPqrlo6wgq8MH.jpg', 5, 3, '2026-12-07 10:22:10', '2026-12-07 11:07:47'),
(6, 'Slim Fit Keten Gömlek23', 'slim-fit-keten-gomlek23', 123.00, 123, 'Modi optio possimus aut perferendis distinctio quasi. Dicta nemo voluptate impedit perferendis eum. Voluptatem perspiciatis earum maxime et. Et harum et minima.', 'storage/images/products/tiYY9cQyoEOluFDbhaOSzskIXRLI7nQH3tl0aMn9.jpg', 4, 7, '2026-12-07 10:22:10', '2026-12-07 11:08:38'),
(7, 'Yüksek Bel Jean Pantolon 1', 'yuksek-bel-jean-pantolon-1', 2353.43, 94, 'Aut similique dolorum itaque illum nesciunt. Modi sapiente accusantium ipsam est. Ab ipsum ut et voluptatem sint.', 'storage/images/products/k4DAWkEC7gbQ3Ki4qOtltUjMOatkNU3xNnZ6Srnd.jpg', 7, 8, '2026-12-07 10:22:10', '2026-12-07 11:10:00'),
(8, 'Yüksek Bel Jean Pantolon 3', 'yuksek-bel-jean-pantolon-3', 4073.26, 81, 'Ipsam esse facere accusantium ipsa excepturi et consectetur nihil. Dolorem repellendus recusandae qui sunt aut delectus quae. Eveniet id sit doloribus voluptatem dolor libero dolores.', 'storage/images/products/IPXdXucnBtwiAJIZvloHRKjuYmLE26Rt1kxlbaw6.jpg', 6, 3, '2026-12-07 10:22:10', '2026-12-07 11:10:18'),
(9, 'Su İtici Mevsimlik Ceket2', 'su-itici-mevsimlik-ceket2', 243.70, 41, 'Et quisquam sed quam occaecati dolore quia. Eius optio odit labore facilis ut quo voluptas. Nam in magni veniam. Dolorem voluptates ratione porro totam doloribus nemo.', 'storage/images/products/8zcjnFRudlowr1tuOijkmciiMYRC3znivby6X0r9.jpg', 4, 3, '2026-12-07 10:22:10', '2026-12-07 11:10:33'),
(10, 'Slim Fit Keten Gömlek3', 'slim-fit-keten-gomlek3', 3078.11, 53, 'Exercitationem voluptas soluta rerum corporis. Ut nobis ut deserunt velit.', 'storage/images/products/yJppWtFbF9XOmyJ3hEH5Jd6N9qCtzXdHfUEMaiLT.jpg', 4, 3, '2026-12-07 10:22:10', '2026-12-07 11:10:47'),
(11, 'Minimalist Sırt Çantası 2', 'minimalist-sirt-cantasi-2', 826.55, 32, 'Quia sed iste sed accusamus qui. Quibusdam expedita totam eum. Debitis tenetur voluptate et in quia expedita. Quod quam nihil laboriosam dolorem est nobis.', 'storage/images/products/QgLDNF7DhRk7zVM09wDgZtYPmZCwIKh7TSlZSrN0.jpg', 8, 1, '2026-12-07 10:22:10', '2026-12-07 11:11:13'),
(12, 'Su İtici Mevsimlik Ceket 4', 'su-itici-mevsimlik-ceket-4', 3215.51, 3, 'Adipisci doloremque quo inventore. Voluptates quis consequatur hic ut tenetur asperiores. Et et a cumque necessitatibus distinctio velit. Tempore qui maxime in est beatae atque qui. Incidunt quaerat cupiditate harum iste.', 'storage/images/products/YhgMNafYfImtXjVnusKqkgKAXeQa6whZ43OvszY9.jpg', 2, 7, '2026-12-07 10:22:10', '2026-12-07 11:11:35'),
(13, 'Oversize Pamuklu Tişört 4', 'oversize-pamuklu-tisort-4', 2327.00, 20, 'Expedita numquam recusandae reiciendis eum sed eaque dicta. Libero quos consequuntur aspernatur sit in. Quod maiores quasi similique repudiandae aut nihil aperiam. Voluptatibus et minus exercitationem non aut dolore. Quaerat quis sit dolores.', 'storage/images/products/27pfA3hDaX9cJpw94yj8jDLAZ6d48Aehebqey61D.jpg', 6, 4, '2026-12-07 10:22:10', '2026-12-07 11:11:52'),
(14, 'Triko Bisiklet Yaka Kazak 33', 'triko-bisiklet-yaka-kazak-33', 2259.61, 44, 'Quibusdam non sint sit fuga. Suscipit enim ea animi repudiandae voluptatibus. Sit quae nemo earum nihil occaecati natus et.', 'storage/images/products/YbeD4w1l1xDpJim8jATk0a4b04wCfcmZCugI0Zwx.jpg', 1, 7, '2026-12-07 10:22:10', '2026-12-07 11:12:06');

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
(4, 2, 7, NULL, NULL),
(5, 2, 3, NULL, NULL),
(6, 3, 3, NULL, NULL),
(7, 3, 2, NULL, NULL),
(8, 4, 4, NULL, NULL),
(9, 5, 4, NULL, NULL),
(10, 6, 6, NULL, NULL),
(11, 6, 2, NULL, NULL),
(12, 6, 8, NULL, NULL),
(13, 7, 2, NULL, NULL),
(14, 7, 3, NULL, NULL),
(15, 7, 4, NULL, NULL),
(16, 7, 8, NULL, NULL),
(17, 8, 1, NULL, NULL),
(18, 8, 5, NULL, NULL),
(19, 9, 2, NULL, NULL),
(20, 9, 7, NULL, NULL),
(21, 10, 2, NULL, NULL),
(22, 11, 2, NULL, NULL),
(23, 12, 2, NULL, NULL),
(24, 12, 1, NULL, NULL),
(25, 12, 3, NULL, NULL),
(26, 13, 7, NULL, NULL),
(27, 13, 6, NULL, NULL),
(28, 13, 2, NULL, NULL),
(29, 14, 4, NULL, NULL),
(30, 2, 1, NULL, NULL),
(31, 3, 7, NULL, NULL),
(32, 4, 2, NULL, NULL),
(33, 5, 2, NULL, NULL),
(34, 5, 3, NULL, NULL),
(35, 8, 3, NULL, NULL),
(36, 10, 4, NULL, NULL),
(37, 13, 3, NULL, NULL),
(38, 14, 1, NULL, NULL),
(39, 14, 3, NULL, NULL);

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
(1, 'admin', '2026-12-07 10:14:20', '2026-12-07 10:14:20'),
(2, 'editor', '2026-12-07 10:14:20', '2026-12-07 10:14:20'),
(3, 'content creator', '2026-12-07 10:14:20', '2026-12-07 10:14:20');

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
('ben2DKUHXq0wbaAPjZZVHvIN4tPBKttqMIoBc3Uq', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ4Q1RoT3dUQWpxa2d0cVVKYUJBT09oeHdjcGFac292UUY0Vm1jeUhNIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9pbmRleCIsInJvdXRlIjoiYWRtaW4uaW5kZXgifSwicGFzc3dvcmRfaGFzaF93ZWIiOiIwMWE5ZGFlZjk4ZGU2OTlkY2ZmNDE2ZDc3MDM0ZjEzMmNkNGRlNDYwNDgwNjY4ZmE2OGNiZWI4MzQ3MDQzNzBmIiwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjF9', 1796654105);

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
(1, 'M', 'm', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(2, 'XS', 'xs', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(3, '36', '36', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(4, 'L', 'l', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(5, 'S', 's', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(6, 'XL', 'xl', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(7, 'XXL', 'xxl', '2026-12-07 10:14:21', '2026-12-07 10:14:21'),
(8, '40', '40', '2026-12-07 10:14:21', '2026-12-07 10:14:21');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `zip_code` varchar(255) DEFAULT NULL,
  `profile_completed` int(11) NOT NULL DEFAULT 0,
  `profile_image` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `address`, `country`, `zip_code`, `profile_completed`, `profile_image`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Colt Koelpin DVM', 'admin@email.com', '290 Ofelia Parkways', 'Mexico', '13733-0179', 0, NULL, '2026-12-07 10:14:20', '$2y$12$oSdTl.oMkp0AlgCrix4XteXe4GODPAE9L5U.CO1ciYLBpZsLaqlkG', '5TQCNa18ssPGwL0lGVM94NTWOgXKECqD6OzdKrmjPfHne5bq30mBNRVP2clw', '2026-12-07 10:14:21', '2026-12-07 10:14:21');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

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
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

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
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_user_role_id_foreign` (`role_id`),
  ADD KEY `role_user_user_id_foreign` (`user_id`);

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
-- Tablo için AUTO_INCREMENT değeri `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Tablo için AUTO_INCREMENT değeri `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Tablo için AUTO_INCREMENT değeri `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Tablo için AUTO_INCREMENT değeri `color_product`
--
ALTER TABLE `color_product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Tablo için AUTO_INCREMENT değeri `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Tablo için AUTO_INCREMENT değeri `product_size`
--
ALTER TABLE `product_size`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- Tablo için AUTO_INCREMENT değeri `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Tablo için AUTO_INCREMENT değeri `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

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
-- Tablo kısıtlamaları `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `product_size`
--
ALTER TABLE `product_size`
  ADD CONSTRAINT `product_size_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_size_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
