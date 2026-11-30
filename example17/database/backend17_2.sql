-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 30 Kas 2026, 14:36:58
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
-- Veritabanı: `backend17`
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

--
-- Tablo döküm verisi `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-roster:project:v3:a2b402192bd3e7df357738be975d59d0', 'O:26:\"Laravel\\Roster\\ProjectScan\":8:{s:8:\"basePath\";s:82:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\\";s:3:\"php\";O:35:\"Laravel\\Roster\\Ecosystems\\Ecosystem\":2:{s:9:\"\0*\0byName\";a:133:{s:10:\"brick/math\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"brick/math\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";E:43:\"Laravel\\Roster\\Enums\\PackageSource:Composer\";s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:99:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\brick\\math\";}s:31:\"carbonphp/carbon-doctrine-types\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"carbonphp/carbon-doctrine-types\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:120:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\carbonphp\\carbon-doctrine-types\";}s:23:\"dflydev/dot-access-data\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"dflydev/dot-access-data\";s:10:\"\0*\0version\";s:5:\"3.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\dflydev\\dot-access-data\";}s:18:\"doctrine/inflector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"doctrine/inflector\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\doctrine\\inflector\";}s:14:\"doctrine/lexer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"doctrine/lexer\";s:10:\"\0*\0version\";s:5:\"3.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\doctrine\\lexer\";}s:29:\"dragonmantank/cron-expression\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"dragonmantank/cron-expression\";s:10:\"\0*\0version\";s:5:\"3.6.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\dragonmantank\\cron-expression\";}s:23:\"egulias/email-validator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"egulias/email-validator\";s:10:\"\0*\0version\";s:5:\"4.0.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\egulias\\email-validator\";}s:18:\"fruitcake/php-cors\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"fruitcake/php-cors\";s:10:\"\0*\0version\";s:5:\"1.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\fruitcake\\php-cors\";}s:27:\"graham-campbell/result-type\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"graham-campbell/result-type\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\graham-campbell\\result-type\";}s:17:\"guzzlehttp/guzzle\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"guzzlehttp/guzzle\";s:10:\"\0*\0version\";s:5:\"8.6.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\guzzlehttp\\guzzle\";}s:19:\"guzzlehttp/promises\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"guzzlehttp/promises\";s:10:\"\0*\0version\";s:5:\"3.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\guzzlehttp\\promises\";}s:15:\"guzzlehttp/psr7\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"guzzlehttp/psr7\";s:10:\"\0*\0version\";s:5:\"3.6.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\guzzlehttp\\psr7\";}s:23:\"guzzlehttp/uri-template\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"guzzlehttp/uri-template\";s:10:\"\0*\0version\";s:5:\"2.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\guzzlehttp\\uri-template\";}s:17:\"laravel/framework\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"laravel/framework\";s:10:\"\0*\0version\";s:7:\"13.44.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^13.17\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\framework\";}s:15:\"laravel/prompts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"laravel/prompts\";s:10:\"\0*\0version\";s:6:\"0.3.28\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\prompts\";}s:15:\"laravel/sanctum\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"laravel/sanctum\";s:10:\"\0*\0version\";s:5:\"4.5.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^4.0\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\sanctum\";}s:28:\"laravel/serializable-closure\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"laravel/serializable-closure\";s:10:\"\0*\0version\";s:5:\"2.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:117:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\serializable-closure\";}s:14:\"laravel/tinker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"laravel/tinker\";s:10:\"\0*\0version\";s:5:\"3.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^3.0\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\tinker\";}s:17:\"league/commonmark\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"league/commonmark\";s:10:\"\0*\0version\";s:7:\"2.10.10\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\league\\commonmark\";}s:13:\"league/config\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"league/config\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\league\\config\";}s:16:\"league/flysystem\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"league/flysystem\";s:10:\"\0*\0version\";s:6:\"3.36.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\league\\flysystem\";}s:22:\"league/flysystem-local\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"league/flysystem-local\";s:10:\"\0*\0version\";s:6:\"3.35.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\league\\flysystem-local\";}s:26:\"league/mime-type-detection\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"league/mime-type-detection\";s:10:\"\0*\0version\";s:6:\"1.17.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:115:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\league\\mime-type-detection\";}s:10:\"league/uri\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"league/uri\";s:10:\"\0*\0version\";s:6:\"7.10.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:99:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\league\\uri\";}s:21:\"league/uri-interfaces\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"league/uri-interfaces\";s:10:\"\0*\0version\";s:6:\"7.10.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\league\\uri-interfaces\";}s:15:\"monolog/monolog\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"monolog/monolog\";s:10:\"\0*\0version\";s:6:\"3.13.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\monolog\\monolog\";}s:13:\"nesbot/carbon\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"nesbot/carbon\";s:10:\"\0*\0version\";s:6:\"3.15.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\nesbot\\carbon\";}s:12:\"nette/schema\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"nette/schema\";s:10:\"\0*\0version\";s:5:\"1.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:101:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\nette\\schema\";}s:11:\"nette/utils\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"nette/utils\";s:10:\"\0*\0version\";s:5:\"4.1.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\nette\\utils\";}s:16:\"nikic/php-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"nikic/php-parser\";s:10:\"\0*\0version\";s:6:\"5.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\nikic\\php-parser\";}s:19:\"nunomaduro/termwind\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"nunomaduro/termwind\";s:10:\"\0*\0version\";s:5:\"2.4.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\nunomaduro\\termwind\";}s:19:\"phpoption/phpoption\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"phpoption/phpoption\";s:10:\"\0*\0version\";s:6:\"1.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpoption\\phpoption\";}s:9:\"psr/clock\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"psr/clock\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:98:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\clock\";}s:13:\"psr/container\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"psr/container\";s:10:\"\0*\0version\";s:5:\"2.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\container\";}s:20:\"psr/event-dispatcher\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"psr/event-dispatcher\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\event-dispatcher\";}s:15:\"psr/http-client\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"psr/http-client\";s:10:\"\0*\0version\";s:5:\"1.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\http-client\";}s:16:\"psr/http-factory\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/http-factory\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\http-factory\";}s:16:\"psr/http-message\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/http-message\";s:10:\"\0*\0version\";s:3:\"2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\http-message\";}s:7:\"psr/log\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"psr/log\";s:10:\"\0*\0version\";s:5:\"3.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:96:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\log\";}s:16:\"psr/simple-cache\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/simple-cache\";s:10:\"\0*\0version\";s:5:\"3.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psr\\simple-cache\";}s:9:\"psy/psysh\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"psy/psysh\";s:10:\"\0*\0version\";s:7:\"0.12.24\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:98:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\psy\\psysh\";}s:17:\"ramsey/collection\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"ramsey/collection\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\ramsey\\collection\";}s:11:\"ramsey/uuid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"ramsey/uuid\";s:10:\"\0*\0version\";s:6:\"4.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\ramsey\\uuid\";}s:13:\"symfony/clock\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"symfony/clock\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\clock\";}s:15:\"symfony/console\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/console\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\console\";}s:20:\"symfony/css-selector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"symfony/css-selector\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\css-selector\";}s:29:\"symfony/deprecation-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"symfony/deprecation-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\deprecation-contracts\";}s:21:\"symfony/error-handler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"symfony/error-handler\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\error-handler\";}s:24:\"symfony/event-dispatcher\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"symfony/event-dispatcher\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:113:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\event-dispatcher\";}s:34:\"symfony/event-dispatcher-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"symfony/event-dispatcher-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:123:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\event-dispatcher-contracts\";}s:14:\"symfony/finder\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/finder\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\finder\";}s:23:\"symfony/http-foundation\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"symfony/http-foundation\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\http-foundation\";}s:19:\"symfony/http-kernel\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"symfony/http-kernel\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\http-kernel\";}s:14:\"symfony/mailer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/mailer\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\mailer\";}s:12:\"symfony/mime\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"symfony/mime\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:101:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\mime\";}s:22:\"symfony/polyfill-ctype\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-ctype\";s:10:\"\0*\0version\";s:6:\"1.37.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-ctype\";}s:26:\"symfony/polyfill-deepclone\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"symfony/polyfill-deepclone\";s:10:\"\0*\0version\";s:6:\"1.43.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:115:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-deepclone\";}s:30:\"symfony/polyfill-intl-grapheme\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"symfony/polyfill-intl-grapheme\";s:10:\"\0*\0version\";s:6:\"1.43.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:119:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-intl-grapheme\";}s:25:\"symfony/polyfill-intl-idn\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/polyfill-intl-idn\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:114:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-intl-idn\";}s:32:\"symfony/polyfill-intl-normalizer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"symfony/polyfill-intl-normalizer\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:121:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-intl-normalizer\";}s:25:\"symfony/polyfill-mbstring\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/polyfill-mbstring\";s:10:\"\0*\0version\";s:6:\"1.43.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:114:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-mbstring\";}s:22:\"symfony/polyfill-php80\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php80\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-php80\";}s:22:\"symfony/polyfill-php82\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php82\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-php82\";}s:22:\"symfony/polyfill-php84\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php84\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-php84\";}s:22:\"symfony/polyfill-php85\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php85\";s:10:\"\0*\0version\";s:6:\"1.44.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-php85\";}s:22:\"symfony/polyfill-php86\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php86\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-php86\";}s:21:\"symfony/polyfill-time\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"symfony/polyfill-time\";s:10:\"\0*\0version\";s:6:\"1.42.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\polyfill-time\";}s:15:\"symfony/process\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/process\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\process\";}s:15:\"symfony/routing\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/routing\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\routing\";}s:25:\"symfony/service-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/service-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:114:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\service-contracts\";}s:14:\"symfony/string\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/string\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\string\";}s:19:\"symfony/translation\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"symfony/translation\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\translation\";}s:29:\"symfony/translation-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"symfony/translation-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\translation-contracts\";}s:11:\"symfony/uid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"symfony/uid\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\uid\";}s:18:\"symfony/var-dumper\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"symfony/var-dumper\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\var-dumper\";}s:33:\"tijsverkoyen/css-to-inline-styles\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"tijsverkoyen/css-to-inline-styles\";s:10:\"\0*\0version\";s:5:\"2.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:122:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\tijsverkoyen\\css-to-inline-styles\";}s:16:\"vlucas/phpdotenv\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"vlucas/phpdotenv\";s:10:\"\0*\0version\";s:5:\"5.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\vlucas\\phpdotenv\";}s:19:\"voku/portable-ascii\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"voku/portable-ascii\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\voku\\portable-ascii\";}s:17:\"brianium/paratest\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"brianium/paratest\";s:10:\"\0*\0version\";s:6:\"7.29.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\brianium\\paratest\";}s:15:\"composer/semver\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"composer/semver\";s:10:\"\0*\0version\";s:5:\"3.6.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\composer\\semver\";}s:21:\"doctrine/deprecations\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"doctrine/deprecations\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\doctrine\\deprecations\";}s:14:\"fakerphp/faker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"fakerphp/faker\";s:10:\"\0*\0version\";s:6:\"1.24.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:5:\"^1.23\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\fakerphp\\faker\";}s:22:\"fidry/cpu-core-counter\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"fidry/cpu-core-counter\";s:10:\"\0*\0version\";s:5:\"1.4.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\fidry\\cpu-core-counter\";}s:11:\"filp/whoops\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"filp/whoops\";s:10:\"\0*\0version\";s:6:\"2.19.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\filp\\whoops\";}s:21:\"hamcrest/hamcrest-php\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"hamcrest/hamcrest-php\";s:10:\"\0*\0version\";s:5:\"3.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\hamcrest\\hamcrest-php\";}s:30:\"jean85/pretty-package-versions\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"jean85/pretty-package-versions\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:119:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\jean85\\pretty-package-versions\";}s:22:\"laravel/agent-detector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"laravel/agent-detector\";s:10:\"\0*\0version\";s:5:\"2.0.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\agent-detector\";}s:13:\"laravel/boost\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"laravel/boost\";s:10:\"\0*\0version\";s:6:\"2.10.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^2.2\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\boost\";}s:11:\"laravel/mcp\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"laravel/mcp\";s:10:\"\0*\0version\";s:5:\"1.3.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\mcp\";}s:12:\"laravel/pail\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"laravel/pail\";s:10:\"\0*\0version\";s:5:\"1.3.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^1.2.5\";s:7:\"\0*\0path\";s:101:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\pail\";}s:11:\"laravel/pao\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"laravel/pao\";s:10:\"\0*\0version\";s:5:\"1.1.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^1.0.6\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\pao\";}s:12:\"laravel/pint\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"laravel/pint\";s:10:\"\0*\0version\";s:6:\"1.32.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:5:\"^1.27\";s:7:\"\0*\0path\";s:101:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\pint\";}s:14:\"laravel/roster\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"laravel/roster\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\laravel\\roster\";}s:15:\"mockery/mockery\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"mockery/mockery\";s:10:\"\0*\0version\";s:6:\"1.6.15\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^1.6\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\mockery\\mockery\";}s:17:\"myclabs/deep-copy\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"myclabs/deep-copy\";s:10:\"\0*\0version\";s:6:\"1.14.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\myclabs\\deep-copy\";}s:20:\"nunomaduro/collision\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"nunomaduro/collision\";s:10:\"\0*\0version\";s:5:\"8.9.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^8.6\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\nunomaduro\\collision\";}s:12:\"pestphp/pest\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"pestphp/pest\";s:10:\"\0*\0version\";s:5:\"5.3.7\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^5.3\";s:7:\"\0*\0path\";s:101:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\pestphp\\pest\";}s:19:\"pestphp/pest-plugin\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"pestphp/pest-plugin\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\pestphp\\pest-plugin\";}s:24:\"pestphp/pest-plugin-arch\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"pestphp/pest-plugin-arch\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:113:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\pestphp\\pest-plugin-arch\";}s:27:\"pestphp/pest-plugin-laravel\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"pestphp/pest-plugin-laravel\";s:10:\"\0*\0version\";s:5:\"5.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^5.0\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\pestphp\\pest-plugin-laravel\";}s:26:\"pestphp/pest-plugin-mutate\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"pestphp/pest-plugin-mutate\";s:10:\"\0*\0version\";s:5:\"5.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:115:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\pestphp\\pest-plugin-mutate\";}s:29:\"pestphp/pest-plugin-profanity\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"pestphp/pest-plugin-profanity\";s:10:\"\0*\0version\";s:5:\"5.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\pestphp\\pest-plugin-profanity\";}s:16:\"phar-io/manifest\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"phar-io/manifest\";s:10:\"\0*\0version\";s:5:\"2.0.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phar-io\\manifest\";}s:15:\"phar-io/version\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"phar-io/version\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phar-io\\version\";}s:31:\"phpdocumentor/reflection-common\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"phpdocumentor/reflection-common\";s:10:\"\0*\0version\";s:5:\"2.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:120:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpdocumentor\\reflection-common\";}s:33:\"phpdocumentor/reflection-docblock\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"phpdocumentor/reflection-docblock\";s:10:\"\0*\0version\";s:5:\"6.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:122:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpdocumentor\\reflection-docblock\";}s:27:\"phpdocumentor/type-resolver\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"phpdocumentor/type-resolver\";s:10:\"\0*\0version\";s:5:\"2.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpdocumentor\\type-resolver\";}s:21:\"phpstan/phpdoc-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"phpstan/phpdoc-parser\";s:10:\"\0*\0version\";s:5:\"2.5.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpstan\\phpdoc-parser\";}s:25:\"phpunit/php-code-coverage\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-code-coverage\";s:10:\"\0*\0version\";s:6:\"14.5.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:114:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpunit\\php-code-coverage\";}s:25:\"phpunit/php-file-iterator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-file-iterator\";s:10:\"\0*\0version\";s:5:\"7.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:114:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpunit\\php-file-iterator\";}s:19:\"phpunit/php-invoker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"phpunit/php-invoker\";s:10:\"\0*\0version\";s:5:\"7.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpunit\\php-invoker\";}s:25:\"phpunit/php-text-template\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-text-template\";s:10:\"\0*\0version\";s:5:\"6.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:114:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpunit\\php-text-template\";}s:17:\"phpunit/php-timer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"phpunit/php-timer\";s:10:\"\0*\0version\";s:5:\"9.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpunit\\php-timer\";}s:15:\"phpunit/phpunit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"phpunit/phpunit\";s:10:\"\0*\0version\";s:6:\"13.4.7\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\phpunit\\phpunit\";}s:20:\"sebastian/cli-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/cli-parser\";s:10:\"\0*\0version\";s:5:\"5.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\cli-parser\";}s:20:\"sebastian/comparator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/comparator\";s:10:\"\0*\0version\";s:5:\"8.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\comparator\";}s:20:\"sebastian/complexity\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/complexity\";s:10:\"\0*\0version\";s:5:\"6.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\complexity\";}s:14:\"sebastian/diff\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"sebastian/diff\";s:10:\"\0*\0version\";s:5:\"9.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\diff\";}s:21:\"sebastian/environment\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"sebastian/environment\";s:10:\"\0*\0version\";s:5:\"9.3.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\environment\";}s:18:\"sebastian/exporter\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"sebastian/exporter\";s:10:\"\0*\0version\";s:5:\"8.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\exporter\";}s:21:\"sebastian/file-filter\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"sebastian/file-filter\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\file-filter\";}s:19:\"sebastian/git-state\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"sebastian/git-state\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\git-state\";}s:22:\"sebastian/global-state\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"sebastian/global-state\";s:10:\"\0*\0version\";s:5:\"9.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\global-state\";}s:23:\"sebastian/lines-of-code\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"sebastian/lines-of-code\";s:10:\"\0*\0version\";s:5:\"5.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\lines-of-code\";}s:27:\"sebastian/object-enumerator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"sebastian/object-enumerator\";s:10:\"\0*\0version\";s:5:\"8.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\object-enumerator\";}s:26:\"sebastian/object-reflector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"sebastian/object-reflector\";s:10:\"\0*\0version\";s:5:\"6.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:115:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\object-reflector\";}s:27:\"sebastian/recursion-context\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"sebastian/recursion-context\";s:10:\"\0*\0version\";s:5:\"8.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\recursion-context\";}s:14:\"sebastian/type\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"sebastian/type\";s:10:\"\0*\0version\";s:5:\"7.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\type\";}s:17:\"sebastian/version\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"sebastian/version\";s:10:\"\0*\0version\";s:5:\"7.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\sebastian\\version\";}s:28:\"staabm/side-effects-detector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"staabm/side-effects-detector\";s:10:\"\0*\0version\";s:5:\"1.0.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:117:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\staabm\\side-effects-detector\";}s:12:\"symfony/yaml\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"symfony/yaml\";s:10:\"\0*\0version\";s:5:\"8.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:101:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\symfony\\yaml\";}s:35:\"ta-tikoma/phpunit-architecture-test\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:35:\"ta-tikoma/phpunit-architecture-test\";s:10:\"\0*\0version\";s:5:\"0.8.7\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:124:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\ta-tikoma\\phpunit-architecture-test\";}s:16:\"webmozart/assert\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"webmozart/assert\";s:10:\"\0*\0version\";s:5:\"2.5.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\vendor\\webmozart\\assert\";}}s:11:\"\0*\0packages\";O:32:\"Laravel\\Roster\\PackageCollection\":2:{s:8:\"\0*\0items\";a:133:{i:0;r:5;i:1;r:13;i:2;r:21;i:3;r:29;i:4;r:37;i:5;r:45;i:6;r:53;i:7;r:61;i:8;r:69;i:9;r:77;i:10;r:85;i:11;r:93;i:12;r:101;i:13;r:109;i:14;r:117;i:15;r:125;i:16;r:133;i:17;r:141;i:18;r:149;i:19;r:157;i:20;r:165;i:21;r:173;i:22;r:181;i:23;r:189;i:24;r:197;i:25;r:205;i:26;r:213;i:27;r:221;i:28;r:229;i:29;r:237;i:30;r:245;i:31;r:253;i:32;r:261;i:33;r:269;i:34;r:277;i:35;r:285;i:36;r:293;i:37;r:301;i:38;r:309;i:39;r:317;i:40;r:325;i:41;r:333;i:42;r:341;i:43;r:349;i:44;r:357;i:45;r:365;i:46;r:373;i:47;r:381;i:48;r:389;i:49;r:397;i:50;r:405;i:51;r:413;i:52;r:421;i:53;r:429;i:54;r:437;i:55;r:445;i:56;r:453;i:57;r:461;i:58;r:469;i:59;r:477;i:60;r:485;i:61;r:493;i:62;r:501;i:63;r:509;i:64;r:517;i:65;r:525;i:66;r:533;i:67;r:541;i:68;r:549;i:69;r:557;i:70;r:565;i:71;r:573;i:72;r:581;i:73;r:589;i:74;r:597;i:75;r:605;i:76;r:613;i:77;r:621;i:78;r:629;i:79;r:637;i:80;r:645;i:81;r:653;i:82;r:661;i:83;r:669;i:84;r:677;i:85;r:685;i:86;r:693;i:87;r:701;i:88;r:709;i:89;r:717;i:90;r:725;i:91;r:733;i:92;r:741;i:93;r:749;i:94;r:757;i:95;r:765;i:96;r:773;i:97;r:781;i:98;r:789;i:99;r:797;i:100;r:805;i:101;r:813;i:102;r:821;i:103;r:829;i:104;r:837;i:105;r:845;i:106;r:853;i:107;r:861;i:108;r:869;i:109;r:877;i:110;r:885;i:111;r:893;i:112;r:901;i:113;r:909;i:114;r:917;i:115;r:925;i:116;r:933;i:117;r:941;i:118;r:949;i:119;r:957;i:120;r:965;i:121;r:973;i:122;r:981;i:123;r:989;i:124;r:997;i:125;r:1005;i:126;r:1013;i:127;r:1021;i:128;r:1029;i:129;r:1037;i:130;r:1045;i:131;r:1053;i:132;r:1061;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:2:\"js\";O:37:\"Laravel\\Roster\\Ecosystems\\JsEcosystem\":3:{s:9:\"\0*\0byName\";a:128:{s:24:\"@alcalzone/ansi-tokenize\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"@alcalzone/ansi-tokenize\";s:10:\"\0*\0version\";s:5:\"0.3.2\";s:9:\"\0*\0source\";E:38:\"Laravel\\Roster\\Enums\\PackageSource:Npm\";s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:119:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@alcalzone\\ansi-tokenize\";}s:18:\"@laravel/multiplex\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"@laravel/multiplex\";s:10:\"\0*\0version\";s:5:\"0.4.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^0.4.1\";s:7:\"\0*\0path\";s:113:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@laravel\\multiplex\";}s:12:\"ansi-escapes\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"ansi-escapes\";s:10:\"\0*\0version\";s:5:\"7.3.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\ansi-escapes\";}s:10:\"ansi-regex\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"ansi-regex\";s:10:\"\0*\0version\";s:5:\"6.6.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\ansi-regex\";}s:11:\"ansi-styles\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"ansi-styles\";s:10:\"\0*\0version\";s:5:\"7.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\ansi-styles\";}s:9:\"auto-bind\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"auto-bind\";s:10:\"\0*\0version\";s:5:\"5.0.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\auto-bind\";}s:5:\"chalk\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"chalk\";s:10:\"\0*\0version\";s:5:\"5.6.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\chalk\";}s:9:\"cli-boxes\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"cli-boxes\";s:10:\"\0*\0version\";s:5:\"4.0.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\cli-boxes\";}s:10:\"cli-cursor\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"cli-cursor\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\cli-cursor\";}s:12:\"cli-truncate\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"cli-truncate\";s:10:\"\0*\0version\";s:5:\"6.2.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\cli-truncate\";}s:12:\"code-excerpt\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"code-excerpt\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\code-excerpt\";}s:9:\"commander\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"commander\";s:10:\"\0*\0version\";s:6:\"15.1.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\commander\";}s:17:\"convert-to-spaces\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"convert-to-spaces\";s:10:\"\0*\0version\";s:5:\"2.0.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\convert-to-spaces\";}s:11:\"environment\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"environment\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\environment\";}s:10:\"es-toolkit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"es-toolkit\";s:10:\"\0*\0version\";s:6:\"1.53.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\es-toolkit\";}s:20:\"escape-string-regexp\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"escape-string-regexp\";s:10:\"\0*\0version\";s:5:\"2.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:115:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\escape-string-regexp\";}s:20:\"get-east-asian-width\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"get-east-asian-width\";s:10:\"\0*\0version\";s:5:\"1.7.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:115:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\get-east-asian-width\";}s:13:\"indent-string\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"indent-string\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\indent-string\";}s:3:\"ink\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:3:\"ink\";s:10:\"\0*\0version\";s:5:\"7.1.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:98:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\ink\";}s:23:\"is-fullwidth-code-point\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"is-fullwidth-code-point\";s:10:\"\0*\0version\";s:5:\"5.1.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\is-fullwidth-code-point\";}s:8:\"is-in-ci\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"is-in-ci\";s:10:\"\0*\0version\";s:5:\"2.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\is-in-ci\";}s:8:\"mimic-fn\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"mimic-fn\";s:10:\"\0*\0version\";s:5:\"2.1.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\mimic-fn\";}s:7:\"onetime\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"onetime\";s:10:\"\0*\0version\";s:5:\"5.1.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\onetime\";}s:13:\"patch-console\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"patch-console\";s:10:\"\0*\0version\";s:5:\"2.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\patch-console\";}s:5:\"react\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"react\";s:10:\"\0*\0version\";s:6:\"19.3.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\react\";}s:16:\"react-reconciler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"react-reconciler\";s:10:\"\0*\0version\";s:6:\"0.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\react-reconciler\";}s:14:\"restore-cursor\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"restore-cursor\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\restore-cursor\";}s:9:\"scheduler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"scheduler\";s:10:\"\0*\0version\";s:6:\"0.27.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\scheduler\";}s:11:\"signal-exit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"signal-exit\";s:10:\"\0*\0version\";s:5:\"3.0.7\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\signal-exit\";}s:10:\"slice-ansi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"slice-ansi\";s:10:\"\0*\0version\";s:5:\"9.0.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\slice-ansi\";}s:11:\"stack-utils\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"stack-utils\";s:10:\"\0*\0version\";s:5:\"2.0.6\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\stack-utils\";}s:12:\"string-width\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"string-width\";s:10:\"\0*\0version\";s:5:\"8.3.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\string-width\";}s:10:\"strip-ansi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"strip-ansi\";s:10:\"\0*\0version\";s:5:\"7.2.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\strip-ansi\";}s:10:\"tagged-tag\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"tagged-tag\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\tagged-tag\";}s:13:\"terminal-size\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"terminal-size\";s:10:\"\0*\0version\";s:5:\"4.0.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\terminal-size\";}s:9:\"type-fest\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"type-fest\";s:10:\"\0*\0version\";s:6:\"5.10.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\type-fest\";}s:11:\"widest-line\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"widest-line\";s:10:\"\0*\0version\";s:5:\"6.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\widest-line\";}s:9:\"wrap-ansi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"wrap-ansi\";s:10:\"\0*\0version\";s:6:\"10.0.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\wrap-ansi\";}s:2:\"ws\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:2:\"ws\";s:10:\"\0*\0version\";s:6:\"8.23.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:97:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\ws\";}s:11:\"yoga-layout\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"yoga-layout\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\yoga-layout\";}s:23:\"@jridgewell/gen-mapping\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"@jridgewell/gen-mapping\";s:10:\"\0*\0version\";s:6:\"0.3.13\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@jridgewell\\gen-mapping\";}s:21:\"@jridgewell/remapping\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"@jridgewell/remapping\";s:10:\"\0*\0version\";s:5:\"2.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@jridgewell\\remapping\";}s:23:\"@jridgewell/resolve-uri\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"@jridgewell/resolve-uri\";s:10:\"\0*\0version\";s:5:\"3.1.3\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@jridgewell\\resolve-uri\";}s:27:\"@jridgewell/sourcemap-codec\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"@jridgewell/sourcemap-codec\";s:10:\"\0*\0version\";s:5:\"1.6.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:122:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@jridgewell\\sourcemap-codec\";}s:25:\"@jridgewell/trace-mapping\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"@jridgewell/trace-mapping\";s:10:\"\0*\0version\";s:6:\"0.3.31\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:120:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@jridgewell\\trace-mapping\";}s:18:\"@oxc-project/types\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"@oxc-project/types\";s:10:\"\0*\0version\";s:7:\"0.160.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:113:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@oxc-project\\types\";}s:34:\"@rolldown/binding-android-arm-eabi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@rolldown/binding-android-arm-eabi\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:129:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-android-arm-eabi\";}s:31:\"@rolldown/binding-android-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"@rolldown/binding-android-arm64\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:126:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-android-arm64\";}s:30:\"@rolldown/binding-darwin-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"@rolldown/binding-darwin-arm64\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:125:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-darwin-arm64\";}s:28:\"@rolldown/binding-darwin-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"@rolldown/binding-darwin-x64\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:123:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-darwin-x64\";}s:29:\"@rolldown/binding-freebsd-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"@rolldown/binding-freebsd-x64\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:124:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-freebsd-x64\";}s:37:\"@rolldown/binding-linux-arm-gnueabihf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:37:\"@rolldown/binding-linux-arm-gnueabihf\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:132:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-linux-arm-gnueabihf\";}s:33:\"@rolldown/binding-linux-arm64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@rolldown/binding-linux-arm64-gnu\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:128:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-linux-arm64-gnu\";}s:34:\"@rolldown/binding-linux-arm64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@rolldown/binding-linux-arm64-musl\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:129:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-linux-arm64-musl\";}s:33:\"@rolldown/binding-linux-ppc64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@rolldown/binding-linux-ppc64-gnu\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:128:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-linux-ppc64-gnu\";}s:33:\"@rolldown/binding-linux-s390x-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@rolldown/binding-linux-s390x-gnu\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:128:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-linux-s390x-gnu\";}s:31:\"@rolldown/binding-linux-x64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"@rolldown/binding-linux-x64-gnu\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:126:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-linux-x64-gnu\";}s:32:\"@rolldown/binding-linux-x64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@rolldown/binding-linux-x64-musl\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:127:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-linux-x64-musl\";}s:35:\"@rolldown/binding-openharmony-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:35:\"@rolldown/binding-openharmony-arm64\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:130:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-openharmony-arm64\";}s:29:\"@rolldown/binding-wasm32-wasi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"@rolldown/binding-wasm32-wasi\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:124:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-wasm32-wasi\";}s:34:\"@rolldown/binding-win32-arm64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@rolldown/binding-win32-arm64-msvc\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:129:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-win32-arm64-msvc\";}s:32:\"@rolldown/binding-win32-x64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@rolldown/binding-win32-x64-msvc\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:127:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\binding-win32-x64-msvc\";}s:21:\"@rolldown/pluginutils\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"@rolldown/pluginutils\";s:10:\"\0*\0version\";s:5:\"1.1.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@rolldown\\pluginutils\";}s:17:\"@tailwindcss/node\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"@tailwindcss/node\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\node\";}s:18:\"@tailwindcss/oxide\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"@tailwindcss/oxide\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:113:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide\";}s:32:\"@tailwindcss/oxide-android-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@tailwindcss/oxide-android-arm64\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:127:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-android-arm64\";}s:31:\"@tailwindcss/oxide-darwin-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"@tailwindcss/oxide-darwin-arm64\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:126:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-darwin-arm64\";}s:29:\"@tailwindcss/oxide-darwin-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"@tailwindcss/oxide-darwin-x64\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:124:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-darwin-x64\";}s:30:\"@tailwindcss/oxide-freebsd-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"@tailwindcss/oxide-freebsd-x64\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:125:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-freebsd-x64\";}s:38:\"@tailwindcss/oxide-linux-arm-gnueabihf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:38:\"@tailwindcss/oxide-linux-arm-gnueabihf\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:133:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-linux-arm-gnueabihf\";}s:34:\"@tailwindcss/oxide-linux-arm64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"@tailwindcss/oxide-linux-arm64-gnu\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:129:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-linux-arm64-gnu\";}s:35:\"@tailwindcss/oxide-linux-arm64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:35:\"@tailwindcss/oxide-linux-arm64-musl\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:130:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-linux-arm64-musl\";}s:32:\"@tailwindcss/oxide-linux-x64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"@tailwindcss/oxide-linux-x64-gnu\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:127:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-linux-x64-gnu\";}s:33:\"@tailwindcss/oxide-linux-x64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@tailwindcss/oxide-linux-x64-musl\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:128:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-linux-x64-musl\";}s:30:\"@tailwindcss/oxide-wasm32-wasi\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"@tailwindcss/oxide-wasm32-wasi\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:125:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-wasm32-wasi\";}s:35:\"@tailwindcss/oxide-win32-arm64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:35:\"@tailwindcss/oxide-win32-arm64-msvc\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:130:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-win32-arm64-msvc\";}s:33:\"@tailwindcss/oxide-win32-x64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"@tailwindcss/oxide-win32-x64-msvc\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:128:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\oxide-win32-x64-msvc\";}s:17:\"@tailwindcss/vite\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"@tailwindcss/vite\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^4.0.0\";s:7:\"\0*\0path\";s:112:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tailwindcss\\vite\";}s:5:\"cliui\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"cliui\";s:10:\"\0*\0version\";s:5:\"9.0.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\cliui\";}s:12:\"concurrently\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"concurrently\";s:10:\"\0*\0version\";s:6:\"10.0.7\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^10.0.3\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\concurrently\";}s:11:\"detect-libc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"detect-libc\";s:10:\"\0*\0version\";s:5:\"2.1.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\detect-libc\";}s:11:\"emoji-regex\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"emoji-regex\";s:10:\"\0*\0version\";s:6:\"10.6.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\emoji-regex\";}s:16:\"enhanced-resolve\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"enhanced-resolve\";s:10:\"\0*\0version\";s:6:\"5.27.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\enhanced-resolve\";}s:8:\"escalade\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"escalade\";s:10:\"\0*\0version\";s:5:\"3.2.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\escalade\";}s:4:\"fdir\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"fdir\";s:10:\"\0*\0version\";s:5:\"6.5.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:99:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\fdir\";}s:8:\"fsevents\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"fsevents\";s:10:\"\0*\0version\";s:5:\"2.3.3\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\fsevents\";}s:15:\"get-caller-file\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"get-caller-file\";s:10:\"\0*\0version\";s:5:\"2.0.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\get-caller-file\";}s:11:\"graceful-fs\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"graceful-fs\";s:10:\"\0*\0version\";s:6:\"4.2.12\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\graceful-fs\";}s:4:\"jiti\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"jiti\";s:10:\"\0*\0version\";s:5:\"2.7.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:99:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\jiti\";}s:19:\"laravel-vite-plugin\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"laravel-vite-plugin\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^3.1\";s:7:\"\0*\0path\";s:114:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\laravel-vite-plugin\";}s:12:\"lightningcss\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"lightningcss\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss\";}s:26:\"lightningcss-android-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"lightningcss-android-arm64\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:121:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-android-arm64\";}s:25:\"lightningcss-darwin-arm64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"lightningcss-darwin-arm64\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:120:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-darwin-arm64\";}s:23:\"lightningcss-darwin-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"lightningcss-darwin-x64\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-darwin-x64\";}s:24:\"lightningcss-freebsd-x64\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"lightningcss-freebsd-x64\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:119:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-freebsd-x64\";}s:32:\"lightningcss-linux-arm-gnueabihf\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"lightningcss-linux-arm-gnueabihf\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:127:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-linux-arm-gnueabihf\";}s:28:\"lightningcss-linux-arm64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"lightningcss-linux-arm64-gnu\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:123:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-linux-arm64-gnu\";}s:29:\"lightningcss-linux-arm64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"lightningcss-linux-arm64-musl\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:124:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-linux-arm64-musl\";}s:26:\"lightningcss-linux-x64-gnu\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"lightningcss-linux-x64-gnu\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:121:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-linux-x64-gnu\";}s:27:\"lightningcss-linux-x64-musl\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"lightningcss-linux-x64-musl\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:122:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-linux-x64-musl\";}s:29:\"lightningcss-win32-arm64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"lightningcss-win32-arm64-msvc\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:124:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-win32-arm64-msvc\";}s:27:\"lightningcss-win32-x64-msvc\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"lightningcss-win32-x64-msvc\";s:10:\"\0*\0version\";s:6:\"1.33.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:122:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\lightningcss-win32-x64-msvc\";}s:12:\"magic-string\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"magic-string\";s:10:\"\0*\0version\";s:5:\"1.4.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\magic-string\";}s:6:\"nanoid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:6:\"nanoid\";s:10:\"\0*\0version\";s:6:\"3.3.20\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:101:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\nanoid\";}s:31:\"napi-windows-process-start-time\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"napi-windows-process-start-time\";s:10:\"\0*\0version\";s:5:\"0.1.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:126:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\napi-windows-process-start-time\";}s:10:\"picocolors\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"picocolors\";s:10:\"\0*\0version\";s:5:\"1.1.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\picocolors\";}s:9:\"picomatch\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"picomatch\";s:10:\"\0*\0version\";s:5:\"4.0.7\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\picomatch\";}s:7:\"postcss\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"postcss\";s:10:\"\0*\0version\";s:6:\"8.5.34\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\postcss\";}s:8:\"rolldown\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:8:\"rolldown\";s:10:\"\0*\0version\";s:5:\"1.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:103:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\rolldown\";}s:4:\"rxjs\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"rxjs\";s:10:\"\0*\0version\";s:5:\"7.8.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:99:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\rxjs\";}s:11:\"shell-quote\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"shell-quote\";s:10:\"\0*\0version\";s:6:\"1.12.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\shell-quote\";}s:13:\"source-map-js\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"source-map-js\";s:10:\"\0*\0version\";s:5:\"1.2.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:108:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\source-map-js\";}s:14:\"supports-color\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"supports-color\";s:10:\"\0*\0version\";s:6:\"10.2.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:109:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\supports-color\";}s:11:\"tailwindcss\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"tailwindcss\";s:10:\"\0*\0version\";s:5:\"4.3.5\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^4.0.0\";s:7:\"\0*\0path\";s:106:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\tailwindcss\";}s:7:\"tapable\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"tapable\";s:10:\"\0*\0version\";s:5:\"2.3.4\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:102:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\tapable\";}s:10:\"tinyglobby\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"tinyglobby\";s:10:\"\0*\0version\";s:6:\"0.2.17\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:105:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\tinyglobby\";}s:9:\"tree-kill\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"tree-kill\";s:10:\"\0*\0version\";s:5:\"1.2.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:104:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\tree-kill\";}s:5:\"tslib\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"tslib\";s:10:\"\0*\0version\";s:5:\"2.9.1\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\tslib\";}s:4:\"vite\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"vite\";s:10:\"\0*\0version\";s:5:\"8.4.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^8.0.0\";s:7:\"\0*\0path\";s:99:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\vite\";}s:23:\"vite-plugin-full-reload\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"vite-plugin-full-reload\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:118:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\vite-plugin-full-reload\";}s:4:\"y18n\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"y18n\";s:10:\"\0*\0version\";s:5:\"5.0.8\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:99:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\y18n\";}s:5:\"yargs\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:5:\"yargs\";s:10:\"\0*\0version\";s:6:\"18.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:100:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\yargs\";}s:12:\"yargs-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"yargs-parser\";s:10:\"\0*\0version\";s:6:\"22.0.0\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\yargs-parser\";}s:12:\"@emnapi/core\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"@emnapi/core\";s:10:\"\0*\0version\";s:6:\"1.11.3\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:107:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@emnapi\\core\";}s:15:\"@emnapi/runtime\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"@emnapi/runtime\";s:10:\"\0*\0version\";s:6:\"1.11.3\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:110:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@emnapi\\runtime\";}s:20:\"@emnapi/wasi-threads\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"@emnapi/wasi-threads\";s:10:\"\0*\0version\";s:5:\"1.2.3\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:115:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@emnapi\\wasi-threads\";}s:21:\"@napi-rs/wasm-runtime\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"@napi-rs/wasm-runtime\";s:10:\"\0*\0version\";s:5:\"1.2.2\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:116:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@napi-rs\\wasm-runtime\";}s:16:\"@tybys/wasm-util\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"@tybys/wasm-util\";s:10:\"\0*\0version\";s:6:\"0.10.3\";s:9:\"\0*\0source\";r:1210;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:111:\"C:\\Users\\Sezer\\Documents\\GitHub\\CollectiveLaravelVueExercises\\example17\\backend17\\node_modules\\@tybys\\wasm-util\";}}s:11:\"\0*\0packages\";O:32:\"Laravel\\Roster\\PackageCollection\":2:{s:8:\"\0*\0items\";a:128:{i:0;r:1207;i:1;r:1215;i:2;r:1223;i:3;r:1231;i:4;r:1239;i:5;r:1247;i:6;r:1255;i:7;r:1263;i:8;r:1271;i:9;r:1279;i:10;r:1287;i:11;r:1295;i:12;r:1303;i:13;r:1311;i:14;r:1319;i:15;r:1327;i:16;r:1335;i:17;r:1343;i:18;r:1351;i:19;r:1359;i:20;r:1367;i:21;r:1375;i:22;r:1383;i:23;r:1391;i:24;r:1399;i:25;r:1407;i:26;r:1415;i:27;r:1423;i:28;r:1431;i:29;r:1439;i:30;r:1447;i:31;r:1455;i:32;r:1463;i:33;r:1471;i:34;r:1479;i:35;r:1487;i:36;r:1495;i:37;r:1503;i:38;r:1511;i:39;r:1519;i:40;r:1527;i:41;r:1535;i:42;r:1543;i:43;r:1551;i:44;r:1559;i:45;r:1567;i:46;r:1575;i:47;r:1583;i:48;r:1591;i:49;r:1599;i:50;r:1607;i:51;r:1615;i:52;r:1623;i:53;r:1631;i:54;r:1639;i:55;r:1647;i:56;r:1655;i:57;r:1663;i:58;r:1671;i:59;r:1679;i:60;r:1687;i:61;r:1695;i:62;r:1703;i:63;r:1711;i:64;r:1719;i:65;r:1727;i:66;r:1735;i:67;r:1743;i:68;r:1751;i:69;r:1759;i:70;r:1767;i:71;r:1775;i:72;r:1783;i:73;r:1791;i:74;r:1799;i:75;r:1807;i:76;r:1815;i:77;r:1823;i:78;r:1831;i:79;r:1839;i:80;r:1847;i:81;r:1855;i:82;r:1863;i:83;r:1871;i:84;r:1879;i:85;r:1887;i:86;r:1895;i:87;r:1903;i:88;r:1911;i:89;r:1919;i:90;r:1927;i:91;r:1935;i:92;r:1943;i:93;r:1951;i:94;r:1959;i:95;r:1967;i:96;r:1975;i:97;r:1983;i:98;r:1991;i:99;r:1999;i:100;r:2007;i:101;r:2015;i:102;r:2023;i:103;r:2031;i:104;r:2039;i:105;r:2047;i:106;r:2055;i:107;r:2063;i:108;r:2071;i:109;r:2079;i:110;r:2087;i:111;r:2095;i:112;r:2103;i:113;r:2111;i:114;r:2119;i:115;r:2127;i:116;r:2135;i:117;r:2143;i:118;r:2151;i:119;r:2159;i:120;r:2167;i:121;r:2175;i:122;r:2183;i:123;r:2191;i:124;r:2199;i:125;r:2207;i:126;r:2215;i:127;r:2223;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:17:\"\0*\0packageManager\";E:41:\"Laravel\\Roster\\Enums\\JsPackageManager:Npm\";}s:6:\"stacks\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:1:{i:0;E:30:\"Laravel\\Roster\\Enums\\Stack:Api\";}}s:21:\"browserTestFrameworks\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}s:9:\"frontends\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}s:6:\"agents\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:2:{i:0;E:37:\"Laravel\\Roster\\Enums\\Agent:ClaudeCode\";i:1;E:32:\"Laravel\\Roster\\Enums\\Agent:Codex\";}}s:7:\"editors\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}}', 1795979656);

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
  `slug` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `categories`
--

INSERT INTO `categories` (`id`, `slug`, `name`, `created_at`, `updated_at`) VALUES
(2, 'boy-kid', 'Boy Kid', '2026-11-29 17:43:37', '2026-11-29 17:43:37'),
(3, 'girl-kid', 'Girl Kid', '2026-11-29 17:43:43', '2026-11-29 17:43:43'),
(4, 'man', 'Man', '2026-11-29 17:43:48', '2026-11-29 17:43:48'),
(5, 'woman', 'Woman', '2026-11-29 17:43:54', '2026-11-29 17:43:54'),
(6, 'old-man', 'Old Man', '2026-11-29 17:44:01', '2026-11-29 17:44:01'),
(7, 'old-woman', 'Old Woman', '2026-11-29 17:44:08', '2026-11-29 17:44:08');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `colors`
--

INSERT INTO `colors` (`id`, `slug`, `name`, `created_at`, `updated_at`) VALUES
(1, 'red', 'Red', '2026-11-29 17:48:36', '2026-11-29 17:48:36'),
(2, 'green', 'Green', '2026-11-29 17:48:41', '2026-11-29 17:48:41'),
(3, 'blue', 'Blue', '2026-11-29 17:48:46', '2026-11-29 17:48:46'),
(4, 'black', 'Black', '2026-11-29 17:48:51', '2026-11-29 17:48:51'),
(5, 'yellow', 'Yellow', '2026-11-29 17:48:56', '2026-11-29 17:48:56'),
(6, 'purple', 'Purple', '2026-11-29 17:49:02', '2026-11-29 17:49:02'),
(7, 'orange', 'Orange', '2026-11-29 17:49:08', '2026-11-29 17:49:08'),
(8, 'brown', 'Brown', '2026-11-29 17:49:15', '2026-11-29 17:49:15'),
(9, 'gray', 'Gray', '2026-11-29 17:49:20', '2026-11-29 17:49:20');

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
(7, 5, 2, NULL, NULL),
(8, 8, 2, NULL, NULL),
(9, 2, 2, NULL, NULL),
(10, 1, 3, NULL, NULL),
(11, 4, 3, NULL, NULL),
(12, 2, 3, NULL, NULL),
(13, 3, 3, NULL, NULL),
(14, 5, 4, NULL, NULL),
(15, 6, 4, NULL, NULL),
(16, 4, 4, NULL, NULL),
(17, 7, 4, NULL, NULL),
(18, 8, 4, NULL, NULL),
(19, 9, 4, NULL, NULL),
(20, 1, 4, NULL, NULL),
(21, 2, 4, NULL, NULL),
(22, 8, 5, NULL, NULL),
(23, 1, 6, NULL, NULL),
(24, 9, 6, NULL, NULL),
(25, 6, 6, NULL, NULL),
(26, 8, 7, NULL, NULL),
(27, 7, 7, NULL, NULL),
(28, 4, 7, NULL, NULL),
(29, 3, 7, NULL, NULL),
(30, 5, 7, NULL, NULL),
(31, 2, 7, NULL, NULL),
(32, 6, 7, NULL, NULL),
(33, 1, 7, NULL, NULL),
(34, 9, 8, NULL, NULL),
(35, 4, 8, NULL, NULL),
(36, 9, 9, NULL, NULL),
(37, 1, 9, NULL, NULL),
(38, 5, 9, NULL, NULL),
(39, 9, 10, NULL, NULL),
(40, 8, 10, NULL, NULL),
(41, 7, 10, NULL, NULL),
(42, 3, 10, NULL, NULL),
(43, 6, 10, NULL, NULL),
(44, 5, 10, NULL, NULL),
(45, 1, 10, NULL, NULL),
(46, 9, 11, NULL, NULL),
(47, 1, 12, NULL, NULL),
(48, 6, 12, NULL, NULL),
(49, 3, 12, NULL, NULL),
(50, 4, 12, NULL, NULL),
(51, 8, 12, NULL, NULL),
(52, 7, 12, NULL, NULL),
(53, 5, 12, NULL, NULL),
(54, 2, 12, NULL, NULL),
(55, 5, 13, NULL, NULL),
(56, 7, 13, NULL, NULL),
(57, 3, 13, NULL, NULL),
(58, 6, 13, NULL, NULL),
(59, 9, 13, NULL, NULL),
(60, 1, 13, NULL, NULL),
(61, 8, 13, NULL, NULL),
(62, 5, 14, NULL, NULL),
(63, 2, 14, NULL, NULL),
(64, 4, 14, NULL, NULL),
(65, 3, 14, NULL, NULL),
(66, 3, 15, NULL, NULL),
(67, 8, 15, NULL, NULL),
(68, 9, 15, NULL, NULL),
(69, 6, 15, NULL, NULL),
(70, 5, 16, NULL, NULL),
(71, 7, 16, NULL, NULL),
(72, 4, 16, NULL, NULL),
(73, 2, 17, NULL, NULL),
(74, 1, 17, NULL, NULL),
(75, 9, 17, NULL, NULL),
(76, 7, 17, NULL, NULL),
(77, 6, 17, NULL, NULL),
(78, 4, 17, NULL, NULL),
(79, 6, 18, NULL, NULL),
(80, 1, 18, NULL, NULL),
(81, 2, 18, NULL, NULL),
(82, 9, 18, NULL, NULL),
(83, 5, 18, NULL, NULL),
(84, 3, 18, NULL, NULL),
(85, 4, 18, NULL, NULL),
(86, 7, 18, NULL, NULL),
(87, 1, 19, NULL, NULL),
(88, 8, 20, NULL, NULL),
(89, 3, 21, NULL, NULL),
(90, 9, 21, NULL, NULL),
(91, 5, 21, NULL, NULL),
(92, 1, 21, NULL, NULL),
(93, 2, 21, NULL, NULL),
(94, 8, 22, NULL, NULL),
(95, 6, 22, NULL, NULL),
(96, 9, 22, NULL, NULL),
(97, 7, 22, NULL, NULL),
(98, 5, 22, NULL, NULL),
(99, 4, 22, NULL, NULL),
(100, 3, 22, NULL, NULL),
(101, 1, 22, NULL, NULL),
(102, 2, 22, NULL, NULL),
(103, 5, 23, NULL, NULL),
(104, 6, 23, NULL, NULL),
(105, 7, 23, NULL, NULL),
(106, 9, 23, NULL, NULL),
(107, 3, 23, NULL, NULL),
(108, 2, 23, NULL, NULL),
(109, 4, 23, NULL, NULL),
(110, 8, 23, NULL, NULL),
(111, 1, 23, NULL, NULL),
(112, 1, 24, NULL, NULL),
(113, 2, 24, NULL, NULL),
(114, 3, 24, NULL, NULL),
(115, 5, 24, NULL, NULL),
(116, 7, 24, NULL, NULL),
(117, 2, 25, NULL, NULL),
(118, 5, 25, NULL, NULL),
(119, 9, 25, NULL, NULL),
(120, 3, 25, NULL, NULL),
(121, 6, 25, NULL, NULL),
(122, 7, 25, NULL, NULL),
(123, 4, 26, NULL, NULL),
(124, 3, 26, NULL, NULL),
(125, 5, 26, NULL, NULL),
(126, 9, 26, NULL, NULL),
(127, 2, 26, NULL, NULL),
(128, 6, 26, NULL, NULL),
(129, 1, 26, NULL, NULL),
(130, 7, 26, NULL, NULL),
(131, 4, 27, NULL, NULL),
(132, 6, 28, NULL, NULL),
(133, 4, 28, NULL, NULL),
(134, 4, 29, NULL, NULL),
(135, 8, 29, NULL, NULL),
(136, 2, 29, NULL, NULL),
(137, 8, 30, NULL, NULL),
(138, 9, 30, NULL, NULL),
(139, 4, 30, NULL, NULL),
(140, 7, 30, NULL, NULL),
(141, 1, 30, NULL, NULL),
(142, 5, 30, NULL, NULL),
(143, 3, 31, NULL, NULL),
(144, 5, 31, NULL, NULL),
(145, 8, 31, NULL, NULL),
(146, 4, 31, NULL, NULL),
(147, 9, 32, NULL, NULL),
(148, 8, 32, NULL, NULL),
(149, 4, 32, NULL, NULL),
(150, 7, 32, NULL, NULL),
(151, 6, 32, NULL, NULL),
(152, 3, 32, NULL, NULL);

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
(4, '2026_11_29_180106_create_roles_table', 1),
(5, '2026_11_29_180126_create_role_user_table', 1),
(6, '2026_11_29_181420_create_personal_access_tokens_table', 2),
(7, '2026_11_29_185426_create_categories_table', 3),
(8, '2026_11_29_185434_create_colors_table', 3),
(9, '2026_11_29_185443_create_sizes_table', 3),
(10, '2026_11_29_185449_create_products_table', 3),
(11, '2026_11_29_185513_create_color_product_table', 3),
(12, '2026_11_29_185527_create_product_size_table', 3);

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

--
-- Tablo döküm verisi `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'new_user', 'c7f422f303406dd46263a1316c2acd48862722f8e0ecfa35e0fea11e3dedf67f', '[\"*\"]', NULL, NULL, '2026-11-30 11:25:07', '2026-11-30 11:25:07'),
(2, 'App\\Models\\User', 1, 'new_user', 'e7ca1d41c59536d145f38b71cb12655848716385b78d345d294c43f4a19a15c3', '[\"*\"]', NULL, NULL, '2026-11-30 11:25:47', '2026-11-30 11:25:47'),
(3, 'App\\Models\\User', 1, 'new_user', '3a326f05f45b2de26aad805d00ab882bfaf5505b6b3b7e51568749478269eecf', '[\"*\"]', NULL, NULL, '2026-11-30 11:25:58', '2026-11-30 11:25:58'),
(4, 'App\\Models\\User', 1, 'new_user', '2f6ce6f5bb53707315669ca0449127f6f3753b2b36ed75e5d5d97031b426d354', '[\"*\"]', NULL, NULL, '2026-11-30 11:26:40', '2026-11-30 11:26:40'),
(5, 'App\\Models\\User', 1, 'new_user', '98261ab2023c974068652fd2c360240db5c53131814ef01ec4ee0fe27abf5ada', '[\"*\"]', NULL, NULL, '2026-11-30 11:26:58', '2026-11-30 11:26:58'),
(6, 'App\\Models\\User', 1, 'new_user', 'cf002cb82a375a1dd7aa720db233f4c81c0abd83b5e505029b4dca6e25acfd3f', '[\"*\"]', NULL, NULL, '2026-11-30 11:27:16', '2026-11-30 11:27:16'),
(7, 'App\\Models\\User', 1, 'new_user', '80c2b461b0d81d59bc4021c5af8986fdcfb10b5875098d38b247385bb0f5bb26', '[\"*\"]', NULL, NULL, '2026-11-30 11:28:54', '2026-11-30 11:28:54'),
(8, 'App\\Models\\User', 1, 'new_user', '40069c77812aebc10dc18a7193e7b360da560e60f814cf6d9c700acac9ea10b8', '[\"*\"]', NULL, NULL, '2026-11-30 11:30:23', '2026-11-30 11:30:23');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `products`
--

INSERT INTO `products` (`id`, `slug`, `name`, `quantity`, `category_id`, `price`, `thumbnail`, `description`, `created_at`, `updated_at`) VALUES
(2, 'distinctio-nihil', 'Distinctio nihil', 3, 2, 29.99, 'storage/images/products/wRi2v3oRvNwsnoUag4UDtcu437x0uf6ngjBluiJK.jpg', 'Rerum ad enim laudantium molestiae distinctio aliquam. Cumque fugiat ut quos aut. Qui sint est nobis dicta molestiae sed.', '2026-11-29 18:18:08', '2026-11-30 02:36:14'),
(3, 'id-quia', 'Id quia', 27, 7, 51.58, 'storage/images/products/B4e2HBrcVKRXWC2w9MiMfFBVSD7gorHGMlY3l6rX.jpg', 'Aut earum consequatur vero incidunt incidunt. Id ullam omnis omnis dolores commodi eum. Nisi odit eaque ut ipsa non quaerat molestiae non. Qui quos commodi laborum quis cum similique sequi.', '2026-11-29 18:18:08', '2026-11-30 02:36:25'),
(4, 'debitis-ex', 'Debitis ex', 0, 5, 63.23, 'storage/images/products/JVmqVZ5UOEwxIDxxw0cInmNE4cbrMokMShMmI7DV.jpg', 'Sapiente commodi qui voluptas quia repellendus blanditiis corporis nesciunt. Aperiam eligendi voluptatem necessitatibus id. Sequi nihil a odio laboriosam unde quidem sunt.', '2026-11-29 18:18:08', '2026-11-30 02:36:35'),
(5, 'vitae-id', 'Vitae id', 7, 7, 98.44, 'storage/images/products/F7604Cvub7ytOmrn14FbFlMPPHqbEa4kJ9SZyAxV.jpg', 'Harum soluta nobis eius vel et saepe voluptas. Tempora molestias soluta ut fuga minus. Minus repellat sint quis ut qui placeat sit commodi. Eum ea facere ut ut sit.', '2026-11-29 18:18:08', '2026-11-30 02:36:46'),
(6, 'omnis-totam', 'Omnis totam', 16, 6, 50.98, 'storage/images/products/04LjPVglAix0QuLnY3eqvPpEPEUk26F3Wi5eVSKd.jpg', 'Voluptates velit vitae accusamus dolor. Accusantium et quia quo facere. Explicabo atque eveniet magnam laborum tempore corrupti officiis. Itaque et ut consequatur sit quod culpa.', '2026-11-29 18:18:08', '2026-11-30 02:36:59'),
(7, 'quia-doloribus', 'Quia doloribus', 9, 7, 18.29, 'storage/images/products/SHZimBxYGjDbRwehfgvhPL220eK0WPZBeHRRD8e8.jpg', 'Incidunt eaque voluptas eum doloremque suscipit. Doloremque fugiat occaecati sint id sint enim. Aut eos eos eos quasi dolores possimus qui doloremque.', '2026-11-29 18:18:08', '2026-11-30 02:37:10'),
(8, 'enim-consequatur', 'Enim consequatur', 13, 7, 73.88, 'storage/images/products/plRLUjGoM2xY5TEPmyldeqEG7tRLnSrKrhoEDmf1.jpg', 'Ut ex autem sed consequatur omnis consectetur laborum. Ad veniam dolores quia officiis animi consequatur quaerat. Voluptate doloremque repellendus dicta magni consequatur autem dignissimos sunt. Possimus voluptas fugit beatae quisquam tenetur. Quam ratione tempora quia earum adipisci.', '2026-11-29 18:18:08', '2026-11-30 02:37:20'),
(9, 'dolorem-magnam', 'Dolorem magnam', 30, 5, 83.90, 'storage/images/products/Ifpl6m8cz5H53d5yezixscDJp8oEzw1iLbvoMnij.jpg', 'Aut commodi veritatis earum nihil sequi in quibusdam. Rem esse sed exercitationem fugiat dignissimos. Fuga deserunt cum porro provident occaecati repellat aut.', '2026-11-29 18:18:08', '2026-11-30 02:37:32'),
(10, 'delectus-placeat', 'Delectus placeat', 19, 2, 41.03, 'storage/images/products/o1Pie0uoCIBpcmJawUubqpBN6tfBVXaeRQWmajfy.jpg', 'Voluptates a molestiae magnam explicabo odit consequatur. Ut consequatur nobis voluptatem totam tempora mollitia. Vitae et distinctio culpa itaque dolorum. Et laborum eveniet et suscipit pariatur earum.', '2026-11-29 18:18:08', '2026-11-30 02:37:47'),
(11, 'est-qui', 'Est qui', 12, 4, 33.88, 'storage/images/products/O4LlXkkeeAaEE4zBcHwb9odaD5KVvc1ej1ObtSWU.jpg', 'Ratione magni totam facilis. Alias nihil quia minima architecto. Doloremque est est illo porro.', '2026-11-29 18:18:08', '2026-11-30 02:37:57'),
(12, 'qui-corporis', 'Qui corporis', 15, 3, 33.95, 'storage/images/products/vCMiSi6iSuoG2yPwH0sa7qgypog6Rkh1KfY3keuP.jpg', 'Aut aspernatur nam et deleniti. Debitis nobis iusto reiciendis optio numquam sed eaque sequi. Sed ea quo est dignissimos error enim qui doloribus. Ad nulla temporibus libero ut eaque voluptatem aut perspiciatis.', '2026-11-29 18:18:08', '2026-11-30 02:38:08'),
(13, 'et-modi', 'Et modi', 24, 4, 59.20, 'storage/images/products/nSFklr2N3BHq6AO5IKfaQUsiJKlGjJRbqAs5kkPz.jpg', 'Commodi explicabo ut maiores eaque voluptatum blanditiis ullam. Omnis suscipit harum non laudantium ut dolorem. Enim et dolores unde eius. Delectus officia laborum corporis necessitatibus odit quia. Impedit sit voluptas rem illo quibusdam qui sequi qui.', '2026-11-29 18:18:08', '2026-11-30 02:38:21'),
(14, 'voluptatum-voluptatum', 'Voluptatum voluptatum', 7, 5, 17.52, 'storage/images/products/RA6u9dqCsgedPiiyXa5A8ELnc9SEg8yJV5I6LUAq.jpg', 'Ipsa quo quia reiciendis ad. Non architecto reiciendis voluptatem voluptatem eos. Sunt sit eveniet mollitia accusantium maiores qui. Non architecto maiores consectetur nisi quisquam.', '2026-11-29 18:18:08', '2026-11-30 02:38:32'),
(15, 'molestiae-autem', 'Molestiae autem', 4, 6, 32.19, 'storage/images/products/cQuF6xJZKdY83y6rbRTYxOitWZssqCNW0zi0Foph.jpg', 'Recusandae perspiciatis itaque quasi. Incidunt aut aut eos aliquam. Eligendi totam omnis nihil suscipit veritatis est.', '2026-11-29 18:18:08', '2026-11-30 02:38:44'),
(16, 'voluptatibus-commodi', 'Voluptatibus commodi', 14, 7, 25.31, 'storage/images/products/GEEzt3CHOkVwq4uKQlpOCRSytvD4oIWYgheqc6Z4.jpg', 'Voluptate hic quam est natus non. Sed qui aliquid molestiae. Sint ut nam omnis quis explicabo doloremque.', '2026-11-29 18:18:08', '2026-11-30 02:38:55'),
(17, 'ut-aliquid', 'Ut aliquid', 1, 6, 96.75, 'storage/images/products/sBUDOOxjSvhg2WRM6tn4QwWbAbDwaT717Joclggq.jpg', 'Veniam quae ut id qui necessitatibus quidem. Et ut dolore id voluptatem neque perferendis.', '2026-11-29 18:18:08', '2026-11-30 02:39:08'),
(18, 'tempora-sed', 'Tempora sed', 18, 4, 82.01, 'storage/images/products/NHfWCbKx23Hffvqc6W4pejG6QudEH7s2pslesd9Y.jpg', 'Ad aperiam quasi ducimus est minus quo eius et. Nostrum excepturi omnis praesentium natus ut provident possimus. Alias et iste nam temporibus.', '2026-11-29 18:18:08', '2026-11-30 02:39:23'),
(19, 'fugit-et', 'Fugit et', 12, 7, 56.32, 'storage/images/products/tXpgWeRFvPUUkFOG1CJBZFZu5Y1Zblq1bMsBBDCK.jpg', 'Occaecati ducimus beatae voluptatem. Eligendi molestias doloremque quis deserunt iure. Alias consequatur facere laborum voluptatem sequi rem voluptate.', '2026-11-29 18:18:08', '2026-11-30 02:39:33'),
(20, 'et-unde', 'Et unde', 18, 5, 31.96, 'storage/images/products/m9vElNxJSUVBCz2kgfhwGOmcMoOmArwr1vVXrlPN.jpg', 'Alias nihil qui vel et vel perspiciatis voluptas. Dolorum est error in quam quasi provident. Eius similique dolore et.', '2026-11-29 18:18:08', '2026-11-30 02:41:19'),
(21, 'hic-nisi', 'Hic nisi', 12, 6, 51.07, 'storage/images/products/jK0d6K8qLQB1xCXuOSHNcZrkc3H8z8IVT1Uuecfx.jpg', 'Inventore et molestiae ducimus quaerat voluptatem illo. Asperiores nobis doloribus ut quae. Ipsa exercitationem ut temporibus aut. Tenetur et sit soluta nihil illum sint.', '2026-11-29 18:18:08', '2026-11-30 02:41:31'),
(22, 'aut-dolorem', 'Aut dolorem', 24, 5, 69.49, 'storage/images/products/tTCwFoyfFPzzo3U2fBduiRKbLN84ZzqMpgGD6NOp.jpg', 'Nam illum voluptate ex assumenda quia. Labore itaque et laudantium deserunt nihil ullam natus sint. Dolores laboriosam recusandae consequatur laboriosam ad impedit. Non soluta numquam voluptatem impedit.', '2026-11-29 18:18:08', '2026-11-30 02:41:43'),
(23, 'quisquam-quis', 'Quisquam quis', 1, 2, 60.04, 'storage/images/products/AVy03jhdHefzpZbrHKmi9CIvubWkq1KtleVpMANm.jpg', 'Sunt ex voluptas dolorem non neque dolor. Totam ea distinctio aliquam error. Tenetur consequatur sed excepturi aut dolorum. Id sint aliquam et fuga sed.', '2026-11-29 18:18:08', '2026-11-30 02:41:53'),
(24, 'neque-quibusdam', 'Neque quibusdam', 10, 5, 26.37, 'storage/images/products/VESgcSCi2f61qQOpHgINBzlT3LX4LEZM5x9g5fx6.jpg', 'Ut velit culpa voluptatibus enim. Dignissimos sunt autem laudantium amet quo aspernatur. Architecto rerum doloremque iste eius cupiditate.', '2026-11-29 18:18:08', '2026-11-30 02:42:03'),
(25, 'tempora-sunt', 'Tempora sunt', 29, 4, 52.34, 'storage/images/products/uA9UZOgG9dcAf1qBEWd0XyPbSr4L1mhAzHDayKtm.jpg', 'Est quo natus et ea et vel quo. Similique voluptas non nihil laudantium. Voluptatem qui reprehenderit officiis.', '2026-11-29 18:18:08', '2026-11-30 02:41:09'),
(26, 'velit-quibusdam', 'Velit quibusdam', 18, 3, 89.50, 'storage/images/products/omigcSw0cT0DjT5bqniM0fV4dS8JXXqa3rpSmhX8.jpg', 'Voluptas et ad culpa et sunt fuga. In vel at impedit pariatur amet consequatur quia.', '2026-11-29 18:18:08', '2026-11-30 02:40:58'),
(27, 'voluptas-debitis', 'Voluptas debitis', 17, 3, 49.12, 'storage/images/products/XfPrN7w2gxaXRd4Cfh8x6A9SMpJqYX0QHvsWDB3s.jpg', 'Dolor voluptas eligendi harum voluptas laboriosam veniam modi. Et quia dolor expedita quam sed aliquam saepe beatae. Perspiciatis dignissimos sed soluta ipsa ipsam id corporis.', '2026-11-29 18:18:08', '2026-11-30 02:40:47'),
(28, 'expedita-sed', 'Expedita sed', 13, 3, 36.81, 'storage/images/products/6wZXzEwlfgOm74Eaqha1WBuu760rcHNr1b2j4NVV.jpg', 'Veniam explicabo dicta quia illo voluptates ea dolor. Tenetur quasi error laboriosam reprehenderit quia ut rem eveniet. Numquam incidunt ut quia quibusdam dolore ut ab. Optio quae et qui sapiente est.', '2026-11-29 18:18:08', '2026-11-30 02:40:32'),
(29, 'voluptas-sed', 'Voluptas sed', 2, 6, 95.01, 'storage/images/products/OVSe7mF9pTJP2fH73WdbgoEPLA1ow0g2tkgfcSns.jpg', 'Omnis quis facere libero accusantium ipsum. Iste doloribus exercitationem voluptatem ratione fugiat non qui. Animi aut atque molestiae fugiat et nemo.', '2026-11-29 18:18:08', '2026-11-30 02:40:16'),
(30, 'recusandae-quod', 'Recusandae quod', 28, 2, 51.88, 'storage/images/products/msqPojfDzA7yEC1JE7SZ1XOuOJmtWRW9LFzYoFjw.jpg', 'Itaque inventore aspernatur expedita quasi. Enim ad sed et. At quidem harum omnis quo alias aut doloribus quia. Vel ut voluptatibus vitae quas quam hic.', '2026-11-29 18:18:08', '2026-11-30 02:40:05'),
(31, 'et-maiores', 'Et maiores', 28, 7, 30.54, 'storage/images/products/DpXczFAIHTGJZS0FmX7qv1lRXYwq7H1dCt39YuME.jpg', 'Maxime laboriosam velit quia omnis porro dolore. Assumenda at sequi placeat sit laboriosam veritatis provident. Qui velit maiores ex amet minima. Qui aspernatur molestiae quas sed officiis in.', '2026-11-29 18:18:08', '2026-11-30 02:39:54'),
(32, 'voluptatum-fuga', 'Voluptatum fuga', 14, 3, 50.58, 'storage/images/products/5ooOvzG8jvhADvqfZyWmttwfh6uvIJxAADxp4zVX.jpg', 'Corrupti impedit modi eum sit eos incidunt quis temporibus. Optio aspernatur est vero cupiditate consectetur. Quia aperiam dolorem quidem aut veritatis eos a.', '2026-11-29 18:18:08', '2026-11-30 02:39:44');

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
(7, 2, 2, NULL, NULL),
(8, 2, 3, NULL, NULL),
(9, 2, 6, NULL, NULL),
(10, 2, 1, NULL, NULL),
(11, 2, 4, NULL, NULL),
(12, 2, 5, NULL, NULL),
(13, 3, 3, NULL, NULL),
(14, 3, 4, NULL, NULL),
(15, 4, 1, NULL, NULL),
(16, 4, 3, NULL, NULL),
(17, 4, 5, NULL, NULL),
(18, 4, 4, NULL, NULL),
(19, 4, 6, NULL, NULL),
(20, 5, 6, NULL, NULL),
(21, 5, 5, NULL, NULL),
(22, 5, 4, NULL, NULL),
(23, 5, 2, NULL, NULL),
(24, 5, 3, NULL, NULL),
(25, 6, 6, NULL, NULL),
(26, 6, 1, NULL, NULL),
(27, 6, 3, NULL, NULL),
(28, 6, 4, NULL, NULL),
(29, 6, 2, NULL, NULL),
(30, 6, 5, NULL, NULL),
(31, 7, 6, NULL, NULL),
(32, 7, 1, NULL, NULL),
(33, 7, 2, NULL, NULL),
(34, 7, 4, NULL, NULL),
(35, 8, 4, NULL, NULL),
(36, 8, 2, NULL, NULL),
(37, 8, 6, NULL, NULL),
(38, 8, 3, NULL, NULL),
(39, 9, 1, NULL, NULL),
(40, 10, 1, NULL, NULL),
(41, 10, 2, NULL, NULL),
(42, 10, 6, NULL, NULL),
(43, 10, 3, NULL, NULL),
(44, 10, 5, NULL, NULL),
(45, 10, 4, NULL, NULL),
(46, 11, 4, NULL, NULL),
(47, 11, 5, NULL, NULL),
(48, 11, 2, NULL, NULL),
(49, 11, 3, NULL, NULL),
(50, 11, 1, NULL, NULL),
(51, 12, 2, NULL, NULL),
(52, 12, 3, NULL, NULL),
(53, 13, 5, NULL, NULL),
(54, 14, 2, NULL, NULL),
(55, 14, 1, NULL, NULL),
(56, 15, 4, NULL, NULL),
(57, 16, 2, NULL, NULL),
(58, 16, 3, NULL, NULL),
(59, 16, 6, NULL, NULL),
(60, 16, 4, NULL, NULL),
(61, 17, 6, NULL, NULL),
(62, 17, 5, NULL, NULL),
(63, 17, 3, NULL, NULL),
(64, 17, 2, NULL, NULL),
(65, 17, 1, NULL, NULL),
(66, 17, 4, NULL, NULL),
(67, 18, 3, NULL, NULL),
(68, 18, 2, NULL, NULL),
(69, 18, 5, NULL, NULL),
(70, 18, 4, NULL, NULL),
(71, 18, 6, NULL, NULL),
(72, 18, 1, NULL, NULL),
(73, 19, 1, NULL, NULL),
(74, 19, 5, NULL, NULL),
(75, 19, 3, NULL, NULL),
(76, 19, 4, NULL, NULL),
(77, 20, 2, NULL, NULL),
(78, 20, 5, NULL, NULL),
(79, 20, 4, NULL, NULL),
(80, 20, 1, NULL, NULL),
(81, 20, 6, NULL, NULL),
(82, 20, 3, NULL, NULL),
(83, 21, 1, NULL, NULL),
(84, 21, 4, NULL, NULL),
(85, 22, 4, NULL, NULL),
(86, 22, 1, NULL, NULL),
(87, 22, 6, NULL, NULL),
(88, 23, 5, NULL, NULL),
(89, 23, 4, NULL, NULL),
(90, 23, 3, NULL, NULL),
(91, 24, 1, NULL, NULL),
(92, 24, 2, NULL, NULL),
(93, 24, 6, NULL, NULL),
(94, 24, 4, NULL, NULL),
(95, 24, 5, NULL, NULL),
(96, 24, 3, NULL, NULL),
(97, 25, 4, NULL, NULL),
(98, 25, 5, NULL, NULL),
(99, 25, 6, NULL, NULL),
(100, 25, 3, NULL, NULL),
(101, 25, 1, NULL, NULL),
(102, 25, 2, NULL, NULL),
(103, 26, 4, NULL, NULL),
(104, 26, 5, NULL, NULL),
(105, 26, 3, NULL, NULL),
(106, 26, 1, NULL, NULL),
(107, 26, 6, NULL, NULL),
(108, 26, 2, NULL, NULL),
(109, 27, 1, NULL, NULL),
(110, 27, 6, NULL, NULL),
(111, 27, 3, NULL, NULL),
(112, 27, 2, NULL, NULL),
(113, 27, 5, NULL, NULL),
(114, 28, 3, NULL, NULL),
(115, 28, 5, NULL, NULL),
(116, 28, 4, NULL, NULL),
(117, 28, 1, NULL, NULL),
(118, 29, 4, NULL, NULL),
(119, 30, 1, NULL, NULL),
(120, 31, 5, NULL, NULL),
(121, 31, 6, NULL, NULL),
(122, 31, 1, NULL, NULL),
(123, 31, 3, NULL, NULL),
(124, 32, 2, NULL, NULL);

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
(2, 'editor', NULL, NULL),
(3, 'content creator', NULL, NULL);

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
('xLcOspwQwS9B0bpkHH4aO0kkZ8qaIOvumERRA02L', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI5RzNSQllHczNoM2FzdVNhdDg0ZWhwWHhmTTlmRUhPcTBpSEUzRERIIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvcHJvZHVjdFwvaWQtcXVpYS0yMjkyXC9lZGl0Iiwicm91dGUiOiJhZG1pbi5wcm9kdWN0LmVkaXQifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJwYXNzd29yZF9oYXNoX3dlYiI6IjU0NGUxODgxZjJjOTdiYTMyYTMyMTRiYzI2NjZlMDYwYWZmMTU0YWYwMjI2ZDIwMDdlMzlkMGI4MDhhNzZjNGMiLCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MX0=', 1795987158),
('YIUOt77Bl9bjDrLc9GIXV4QCbGOiil216ICkCDEC', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJOcThYVEo4TlZqdE1yQTdXUmdoY0NMUEkwQ2NoTG40bHBlWGhrNUxlIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvaW5kZXgiLCJyb3V0ZSI6ImFkbWluLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEsInBhc3N3b3JkX2hhc2hfd2ViIjoiZWY1NjI4MmQzMDY2MDQyZWFlZTBmNDkyZjE2ZDFjMmJkNjA5OTQ2ODg4YmUyN2I5Njg3YTMyZTA3YjU4NWYxOCJ9', 1796025552);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `sizes`
--

INSERT INTO `sizes` (`id`, `slug`, `name`, `created_at`, `updated_at`) VALUES
(1, 'xs', 'XS', '2026-11-29 17:49:29', '2026-11-29 17:49:29'),
(2, 's', 'S', '2026-11-29 17:49:34', '2026-11-29 17:49:34'),
(3, 'm', 'M', '2026-11-29 17:49:39', '2026-11-29 17:49:39'),
(4, 'l', 'L', '2026-11-29 17:49:45', '2026-11-29 17:49:45'),
(5, 'xl', 'XL', '2026-11-29 17:49:50', '2026-11-29 17:49:50'),
(6, 'xxl', 'XXL', '2026-11-29 17:49:55', '2026-11-29 17:49:55');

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
  `profile_completed` int(11) NOT NULL DEFAULT 0,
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
(1, 'Sezer Ünalmış', NULL, NULL, NULL, NULL, 0, 'admin@email.com', NULL, '$2y$12$ncHUpM/5bu7KcW6bBdS3RuD.8Lqq2FX24RR0xsvAF00vAkljMU.Z.', NULL, NULL, '2026-11-29 15:27:24');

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Tablo için AUTO_INCREMENT değeri `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `color_product`
--
ALTER TABLE `color_product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=153;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Tablo için AUTO_INCREMENT değeri `product_size`
--
ALTER TABLE `product_size`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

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
