-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jul 18, 2026 at 02:55 AM
-- Server version: 8.4.8
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_smarthub`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint UNSIGNED NOT NULL,
  `booking_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `equipment_id` bigint UNSIGNED NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `actual_check_in` datetime DEFAULT NULL,
  `actual_check_out` datetime DEFAULT NULL,
  `admin_notes` text COLLATE utf8mb4_unicode_ci,
  `approved_by` bigint UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `status` enum('pending','checked_in','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `booking_code`, `user_id`, `equipment_id`, `start_time`, `end_time`, `actual_check_in`, `actual_check_out`, `admin_notes`, `approved_by`, `approved_at`, `status`, `created_at`, `updated_at`) VALUES
(1, 'BK-20260515-001', 2, 1, '2026-05-15 08:21:05', '2026-05-15 23:21:05', '2026-05-15 21:57:31', '2026-05-15 21:57:40', NULL, NULL, NULL, 'completed', '2026-05-15 07:21:05', '2026-05-15 14:57:40'),
(2, 'BK-20260515-002', 3, 2, '2026-05-15 13:36:05', '2026-05-15 16:21:05', '2026-05-15 13:41:05', NULL, NULL, NULL, NULL, 'checked_in', '2026-05-15 07:21:05', '2026-05-15 07:21:05'),
(3, 'BK-20260514-003', 2, 2, '2026-05-14 10:00:05', '2026-05-14 12:00:05', '2026-05-14 09:55:05', '2026-05-14 12:15:05', 'Pengguna telat keluar ruangan 15 menit, sudah diberikan peringatan lisan.', NULL, NULL, 'completed', '2026-05-15 07:21:05', '2026-05-15 07:21:05'),
(4, 'BK-20260515-FE0W8', 2, 1, '2026-05-21 08:21:05', '2026-05-21 23:21:05', NULL, NULL, NULL, NULL, NULL, 'checked_in', '2026-05-15 15:02:46', '2026-07-17 17:32:34'),
(5, 'BKG-17C39E', 2, 15, '2026-07-17 20:55:00', '2026-07-22 20:55:00', NULL, NULL, NULL, NULL, NULL, 'completed', '2026-07-17 13:55:29', '2026-07-17 17:19:06'),
(6, 'BKG-07037D', 2, 17, '2026-07-18 00:31:00', '2026-07-21 00:31:00', NULL, NULL, NULL, NULL, NULL, 'checked_in', '2026-07-17 17:31:44', '2026-07-17 17:32:28'),
(7, 'BKG-78B9CF', 2, 18, '2026-07-18 00:31:00', '2026-07-25 00:31:00', NULL, NULL, NULL, NULL, NULL, 'cancelled', '2026-07-17 17:31:51', '2026-07-18 01:38:54'),
(8, 'BKG-F7FBA0', 2, 20, '2026-07-18 00:31:00', '2026-07-21 00:31:00', '2026-07-18 08:35:19', '2026-07-18 08:38:58', NULL, NULL, NULL, 'completed', '2026-07-17 17:31:59', '2026-07-18 01:38:58'),
(9, 'BKG-60BD97', 2, 21, '2026-07-18 00:32:00', '2026-07-25 00:32:00', '2026-07-18 00:36:09', '2026-07-18 00:36:40', NULL, NULL, NULL, 'completed', '2026-07-17 17:32:06', '2026-07-17 17:36:40'),
(10, 'BKG-428790', 2, 5, '2026-07-18 08:42:00', '2026-07-20 08:42:00', NULL, NULL, NULL, NULL, NULL, 'checked_in', '2026-07-18 01:42:28', '2026-07-18 01:46:57');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equipments`
--

CREATE TABLE `equipments` (
  `id` bigint UNSIGNED NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('workspace','studio_gear') COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int NOT NULL DEFAULT '1',
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `condition_notes` text COLLATE utf8mb4_unicode_ci,
  `status` enum('available','maintenance','in_use','retired') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `equipments`
--

INSERT INTO `equipments` (`id`, `sku`, `name`, `photo`, `type`, `stock`, `location`, `condition_notes`, `status`, `created_at`, `updated_at`) VALUES
(1, 'WS-MTG-001', 'Meeting Room A (Kapasitas 6 Orang)', 'equipments/LooDDtdYF39AKZwf1z4bueFQRuLq0OP1vvysrqSH.jpg', 'workspace', 3, 'Lantai 2, Sayap Kanan', 'Proyektor berfungsi normal, AC dingin.', 'available', '2026-05-15 07:21:05', '2026-07-15 06:21:13'),
(2, 'CAM-SNY-A73-01', 'Kamera Sony A7III + Lensa 24-70mm', 'equipments/M4U5NSemeYHxnDVcxyk2jgDJeM4o6FrnvoD2Fghl.webp', 'studio_gear', 2, 'Loker Studio Utama, Rak 1', 'Kondisi mulus, sensor bersih.', 'in_use', '2026-05-15 07:21:05', '2026-07-15 06:25:37'),
(3, 'MIC-SHR-SM7B-01', 'Microphone Shure SM7B', 'equipments/cuvkL8amoLUUgPCNbfyOKJ2Z4sy2SM1IaRxovJ0S.jpg', 'studio_gear', 1, 'Gudang Audio, Loker 3', 'Kabel XLR sedikit longgar, butuh pengecekan.', 'maintenance', '2026-05-15 07:21:05', '2026-07-15 06:26:16'),
(5, 'EQ-0001', 'Equipment 1', NULL, 'studio_gear', 19, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-18 01:42:28'),
(6, 'EQ-0002', 'Equipment 2', NULL, 'workspace', 18, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(7, 'EQ-0003', 'Equipment 3', NULL, 'studio_gear', 8, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(8, 'EQ-0004', 'Equipment 4', NULL, 'workspace', 5, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(9, 'EQ-0005', 'Equipment 5', NULL, 'studio_gear', 20, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(10, 'EQ-0006', 'Equipment 6', NULL, 'workspace', 4, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(11, 'EQ-0007', 'Equipment 7', NULL, 'studio_gear', 1, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(12, 'EQ-0008', 'Equipment 8', NULL, 'workspace', 11, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(13, 'EQ-0009', 'Equipment 9', NULL, 'studio_gear', 12, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(14, 'EQ-0010', 'Equipment 10', NULL, 'workspace', 5, 'Gudang Utama', 'Kondisi barang baik', 'retired', '2026-07-15 06:49:08', '2026-07-18 01:46:30'),
(15, 'EQ-0011', 'Equipment 11', NULL, 'studio_gear', 11, 'Gudang Utama', 'Dikembalikan dalam kondisi baik dari Booking #BKG-17C39E', 'available', '2026-07-15 06:49:08', '2026-07-17 17:19:06'),
(16, 'EQ-0012', 'Equipment 12', NULL, 'workspace', 17, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(17, 'EQ-0013', 'Equipment 13', NULL, 'studio_gear', 11, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(18, 'EQ-0014', 'Equipment 14', NULL, 'workspace', 6, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-18 01:38:54'),
(19, 'EQ-0015', 'Equipment 15', NULL, 'studio_gear', 12, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(20, 'EQ-0016', 'Equipment 16', NULL, 'workspace', 4, 'Gudang Utama', 'Dikembalikan dalam kondisi baik dari Booking #BKG-F7FBA0', 'available', '2026-07-15 06:49:08', '2026-07-18 01:38:58'),
(21, 'EQ-0017', 'Equipment 17', NULL, 'studio_gear', 5, 'Gudang Utama', 'Dikembalikan dalam kondisi baik dari Booking #BKG-60BD97', 'available', '2026-07-15 06:49:08', '2026-07-17 17:36:40'),
(22, 'EQ-0018', 'Equipment 18', NULL, 'workspace', 13, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(23, 'EQ-0019', 'Equipment 19', NULL, 'studio_gear', 8, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(24, 'EQ-0020', 'Equipment 20', NULL, 'workspace', 20, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(25, 'EQ-0021', 'Equipment 21', NULL, 'studio_gear', 15, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(26, 'EQ-0022', 'Equipment 22', NULL, 'workspace', 14, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(27, 'EQ-0023', 'Equipment 23', NULL, 'studio_gear', 5, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(28, 'EQ-0024', 'Equipment 24', NULL, 'workspace', 4, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(29, 'EQ-0025', 'Equipment 25', NULL, 'studio_gear', 6, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(30, 'EQ-0026', 'Equipment 26', NULL, 'workspace', 14, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(31, 'EQ-0027', 'Equipment 27', NULL, 'studio_gear', 13, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(32, 'EQ-0028', 'Equipment 28', NULL, 'workspace', 2, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(33, 'EQ-0029', 'Equipment 29', NULL, 'studio_gear', 12, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(34, 'EQ-0030', 'Equipment 30', NULL, 'workspace', 13, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(35, 'EQ-0031', 'Equipment 31', NULL, 'studio_gear', 10, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(36, 'EQ-0032', 'Equipment 32', NULL, 'workspace', 7, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(37, 'EQ-0033', 'Equipment 33', NULL, 'studio_gear', 8, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(38, 'EQ-0034', 'Equipment 34', NULL, 'workspace', 18, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(39, 'EQ-0035', 'Equipment 35', NULL, 'studio_gear', 4, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(40, 'EQ-0036', 'Equipment 36', NULL, 'workspace', 8, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(41, 'EQ-0037', 'Equipment 37', NULL, 'studio_gear', 7, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(42, 'EQ-0038', 'Equipment 38', NULL, 'workspace', 11, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(43, 'EQ-0039', 'Equipment 39', NULL, 'studio_gear', 13, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(44, 'EQ-0040', 'Equipment 40', NULL, 'workspace', 10, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(45, 'EQ-0041', 'Equipment 41', NULL, 'studio_gear', 12, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(46, 'EQ-0042', 'Equipment 42', NULL, 'workspace', 11, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(47, 'EQ-0043', 'Equipment 43', NULL, 'studio_gear', 15, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(48, 'EQ-0044', 'Equipment 44', NULL, 'workspace', 4, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(49, 'EQ-0045', 'Equipment 45', NULL, 'studio_gear', 12, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(50, 'EQ-0046', 'Equipment 46', NULL, 'workspace', 10, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(51, 'EQ-0047', 'Equipment 47', NULL, 'studio_gear', 11, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(52, 'EQ-0048', 'Equipment 48', NULL, 'workspace', 7, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(53, 'EQ-0049', 'Equipment 49', NULL, 'studio_gear', 20, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08'),
(54, 'EQ-0050', 'Equipment 50', NULL, 'workspace', 20, 'Gudang Utama', 'Kondisi barang baik', 'available', '2026-07-15 06:49:08', '2026-07-15 06:49:08');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `attempts` smallint UNSIGNED NOT NULL,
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
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(3, '2026_05_15_062411_create_personal_access_tokens_table', 1),
(4, '2026_05_15_062521_create_roles_table', 1),
(5, '2026_05_15_062524_create_users_table', 1),
(6, '2026_05_15_062535_create_profiles_table', 1),
(7, '2026_05_15_062546_create_equipment_table', 1),
(8, '2026_05_15_062548_create_bookings_table', 1),
(9, '2026_05_15_071011_add_column_member_id_on_table_profiles', 1),
(10, '2026_07_15_093932_add_column_name_users', 2),
(11, '2026_07_15_130920_add_photo_to_equipments_table', 3),
(12, '2026_07_17_205812_add_approval_fields_to_bookings_table', 4);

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

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 2, 'PostmanRuntime/7.54.0', '1dfbebb2061299f19f30144db7d56f579e356ba0c88cdf1e34b2f37f789abbd5', '[\"equipment:read\",\"booking:create\",\"booking:check-in\"]', '2026-05-15 15:03:36', NULL, '2026-05-15 07:24:29', '2026-05-15 15:03:36'),
(2, 'App\\Models\\User', 1, 'PostmanRuntime/7.54.0', 'bf7dc6ed823154dea9f98db347f2921359a24d561004eaeac5e57827a647e4ac', '[\"equipment:manage\",\"booking:manage\"]', '2026-05-15 15:15:28', NULL, '2026-05-15 15:03:25', '2026-05-15 15:15:28'),
(3, 'App\\Models\\User', 1, 'PostmanRuntime/7.54.0', 'a4c6e16390176c127c7141df3dee7e6c99e24b9007540b8dd530405aba9cfb7d', '[\"equipment:manage\",\"booking:manage\"]', NULL, NULL, '2026-07-12 23:35:06', '2026-07-12 23:35:06'),
(4, 'App\\Models\\User', 1, 'auth-token', 'e7e055164b70fa2ca16a1feb4dc52a22d2b683dbbd41a1cc20c22c44ebaa65ce', '[\"*\"]', NULL, NULL, '2026-07-13 10:47:00', '2026-07-13 10:47:00'),
(5, 'App\\Models\\User', 1, 'auth-token', '869f220ef5cc1e2320d5e39858f636581638be7551a74f47b96c9750c71d80a1', '[\"*\"]', NULL, NULL, '2026-07-13 10:49:27', '2026-07-13 10:49:27'),
(6, 'App\\Models\\User', 1, 'auth-token', '5b59f551a2edc01c7b2261fce0f530e868e1a8d6ed876e9d834ae75361bbd6ea', '[\"*\"]', NULL, NULL, '2026-07-13 10:51:05', '2026-07-13 10:51:05'),
(7, 'App\\Models\\User', 1, 'auth-token', '6f2593a36d418f743e71719d6ed881d2c6dadaad41cc38ac4f41e0bce0d5d124', '[\"*\"]', NULL, NULL, '2026-07-13 11:14:06', '2026-07-13 11:14:06'),
(10, 'App\\Models\\User', 1, 'auth-token', '4f57ccfb104ac633bbfb4aecd40856cc06a74c65ed22cc1ac1c82615157682e9', '[\"*\"]', NULL, NULL, '2026-07-13 11:19:05', '2026-07-13 11:19:05'),
(18, 'App\\Models\\User', 1, 'auth-token', '0217376a478080bc0690644b4338137b0125a40ccab71af1941e3e8c009c2d40', '[\"*\"]', NULL, NULL, '2026-07-14 14:04:39', '2026-07-14 14:04:39'),
(32, 'App\\Models\\User', 2, 'auth-token', 'df18f7c75104c7d48607a3437d60c5d2e54974e9ec4e3be27964797f7956d02e', '[\"equipment:read\",\"booking:create\",\"booking:check-in\",\"booking:check-out\"]', NULL, NULL, '2026-07-14 14:10:50', '2026-07-14 14:10:50'),
(36, 'App\\Models\\User', 1, 'auth-token', '2b4fd00a499e3dfd7f93277dd343b26a4926533c944f16dc5bc2bea42c730bbc', '[\"*\"]', NULL, NULL, '2026-07-14 14:14:53', '2026-07-14 14:14:53'),
(38, 'App\\Models\\User', 2, 'auth-token', '42087e3565bfe4012c0264a46e39458a53954570c713317050a2ba1b92293576', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-14 14:15:02', '2026-07-14 14:15:02'),
(40, 'App\\Models\\User', 2, 'auth-token', '7991713b3561aa2532d3804d83e82073166ef6f47f50e4a3f9fd9cd4667d421c', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-14 14:16:08', '2026-07-14 14:16:08'),
(44, 'App\\Models\\User', 2, 'auth-token', 'fc8e5e4ffa512650ba85e610964a866da01313d006614de2788f275d5b83f038', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-14 14:23:16', '2026-07-14 14:23:16'),
(45, 'App\\Models\\User', 2, 'auth-token', 'f718382c34c2b7e50172b606a306ee861c167b0c4a3eb446079930e313ec3143', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-14 14:24:58', '2026-07-14 14:24:58'),
(46, 'App\\Models\\User', 1, 'auth-token', '611e16d9fc925bc707cb9874146aab50b9393f388f15305cf596153d5b3bffbe', '[\"*\"]', NULL, NULL, '2026-07-14 14:25:09', '2026-07-14 14:25:09'),
(47, 'App\\Models\\User', 2, 'auth-token', 'd5f0bfcee7e350a2747a2cacda1a53229c95164ffe1d334e161627c4d1f67754', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-14 14:27:40', '2026-07-14 14:27:40'),
(50, 'App\\Models\\User', 2, 'auth-token', '96e21ae534b72b74b686ae69e2984d43db25762ef8b400c8ecf4e3292fbd3eee', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-14 14:30:11', '2026-07-14 14:30:11'),
(52, 'App\\Models\\User', 2, 'auth-token', '9f67cc2ec5b813fac44044fef40c922712273b70180482f8e59624e6a9236a6b', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-14 14:32:38', '2026-07-14 14:32:38'),
(54, 'App\\Models\\User', 1, 'auth-token', 'f2f67d53e49123b3344e52cdde17bc0da8dcd7ddb9d75e6e15c7f98c79397762', '[\"*\"]', NULL, NULL, '2026-07-14 14:32:45', '2026-07-14 14:32:45'),
(56, 'App\\Models\\User', 1, 'auth-token', 'e67d2e5b159afb62232b3fbc62c9eb55501edef75045da04b3470af438f98c41', '[\"*\"]', NULL, NULL, '2026-07-14 14:33:03', '2026-07-14 14:33:03'),
(58, 'App\\Models\\User', 1, 'auth-token', '8e048d73ad4d5a41ad859d4b1fc947a1cdf94f5f4c3722f4fd184445ffa40a45', '[\"*\"]', NULL, NULL, '2026-07-15 02:14:06', '2026-07-15 02:14:06'),
(68, 'App\\Models\\User', 1, 'auth-token', 'b3c63aa97381a0777548b4d0c45a855dde898cad09cc72f24195bd16f09cc283', '[\"*\"]', NULL, NULL, '2026-07-15 02:24:35', '2026-07-15 02:24:35'),
(71, 'App\\Models\\User', 1, 'auth-token', '610867ce5b943376e758984e892a5f382b4617384c030da344f13ad8c526817b', '[\"*\"]', NULL, NULL, '2026-07-15 02:24:43', '2026-07-15 02:24:43'),
(77, 'App\\Models\\User', 1, 'auth-token', 'bb171ad4842d57f6129428430f3d272252d3bd0e96adb84a6183a954c6929df4', '[\"*\"]', NULL, NULL, '2026-07-15 02:27:30', '2026-07-15 02:27:30'),
(81, 'App\\Models\\User', 1, 'auth-token', '0085fc70e628efca4828aedfc829e4b84c88893d2431f46f924500ec18f3ad80', '[\"*\"]', NULL, NULL, '2026-07-15 02:28:53', '2026-07-15 02:28:53'),
(83, 'App\\Models\\User', 1, 'auth-token', '055dd955ecb80e10b998b17aff279be32e9532d7a526e3841837109a79282bd3', '[\"*\"]', NULL, NULL, '2026-07-15 02:29:08', '2026-07-15 02:29:08'),
(86, 'App\\Models\\User', 1, 'auth-token', '7e6b1975941935721f7d11fb3edb8bda12759f109710459b7e34dfb2ff850170', '[\"*\"]', NULL, NULL, '2026-07-15 02:29:44', '2026-07-15 02:29:44'),
(98, 'App\\Models\\User', 1, 'auth-token', 'ee5a1c8c067559c3622dcadbbbf3d79e28ff52047ff97b2a92086f709e6679cf', '[\"*\"]', NULL, NULL, '2026-07-15 02:38:57', '2026-07-15 02:38:57'),
(101, 'App\\Models\\User', 2, 'auth-token', 'da6c36f35fce904d21888a1604d32c73d81973c4c087bfdee33e15bae2fa93e3', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-15 02:41:02', '2026-07-15 02:41:02'),
(104, 'App\\Models\\User', 1, 'auth-token', '7a2fb1aa5f8ea488ad6fc4bb55ee5694f335b00ee2208c26efa854291f2762b4', '[\"*\"]', NULL, NULL, '2026-07-15 02:41:16', '2026-07-15 02:41:16'),
(112, 'App\\Models\\User', 1, 'auth-token', '19a2671f810a0fbaf7d53a6e3c43999528bdaeead97270b9d2f90ae432323d46', '[\"*\"]', NULL, NULL, '2026-07-15 02:49:33', '2026-07-15 02:49:33'),
(114, 'App\\Models\\User', 1, 'auth-token', 'e07b00d2a4dcd22b9bd170ae7c69a5a4f78eb41fc89107f7225309b6d53b36f5', '[\"*\"]', NULL, NULL, '2026-07-15 02:49:48', '2026-07-15 02:49:48'),
(116, 'App\\Models\\User', 1, 'auth-token', '2cd57cd513a66cf52d6eae3aa1a0ee7179556d064ad9e3aa66bc5db56cab760b', '[\"*\"]', NULL, NULL, '2026-07-15 02:51:10', '2026-07-15 02:51:10'),
(118, 'App\\Models\\User', 1, 'auth-token', '26bbe3d74923d7b70943b8832b5db6958b3a888e32fa11b5377734aa73b4fe12', '[\"*\"]', NULL, NULL, '2026-07-15 02:51:25', '2026-07-15 02:51:25'),
(122, 'App\\Models\\User', 1, 'auth-token', '32f5f24cbc1f49afa76d0f8b065e203dc24f69ddc78105880911d77feaea65f2', '[\"*\"]', NULL, NULL, '2026-07-15 02:52:00', '2026-07-15 02:52:00'),
(128, 'App\\Models\\User', 1, 'auth-token', '348b4eefbff9d47866804838dcd5dbf8e2b45ce44c515efe694cc954eb8c8e5c', '[\"*\"]', NULL, NULL, '2026-07-15 02:52:24', '2026-07-15 02:52:24'),
(130, 'App\\Models\\User', 1, 'auth-token', '968f05aa011a90cfe19099c4a3288f8da14a0536551f7e69ff4c10cdc11b0339', '[\"*\"]', NULL, NULL, '2026-07-15 02:52:40', '2026-07-15 02:52:40'),
(132, 'App\\Models\\User', 1, 'auth-token', '0c083beccfc71b370c3586e94faae2b52eea628e44f396ef57b146da5738e96c', '[\"*\"]', NULL, NULL, '2026-07-15 02:53:12', '2026-07-15 02:53:12'),
(134, 'App\\Models\\User', 1, 'auth-token', '8d511ae27c7878c37ae2e35b49bfb96c3672e6dc5a8e6ea53f101538d8111f98', '[\"*\"]', NULL, NULL, '2026-07-15 02:54:03', '2026-07-15 02:54:03'),
(136, 'App\\Models\\User', 1, 'auth-token', '4f85ac68cf56bdaace898fd37114226b0ca5d0d608e27315936de3cfd8f21f06', '[\"*\"]', NULL, NULL, '2026-07-15 02:56:15', '2026-07-15 02:56:15'),
(164, 'App\\Models\\User', 2, 'auth-token', '50b6133bfed5f3bc1ec5dbb90c5582d0823ab7c012f2d2f76b0f06b88e0941a9', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-15 03:30:26', '2026-07-15 03:30:26'),
(166, 'App\\Models\\User', 2, 'auth-token', 'fe10146d3f0a867df4d2290526f72c1a9a9b99c83d0f05031935923fd39b9ccf', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-15 06:05:04', '2026-07-15 06:05:04'),
(173, 'App\\Models\\User', 1, 'auth-token', 'c20368dfcec68c580a90a83c9589021ef05a37cefa1cb16d46d0d5a1aad28012', '[\"*\"]', NULL, NULL, '2026-07-15 06:14:23', '2026-07-15 06:14:23'),
(177, 'App\\Models\\User', 2, 'auth-token', '031ce30fcf39f851ad70e9a3a88457015d7c9c726058ee04fd0313c22b3ccd55', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-15 06:26:37', '2026-07-15 06:26:37'),
(189, 'App\\Models\\User', 2, 'auth-token', 'd7e0739da086979dcd31a110dd3041cc7eb989df7bc2a47d262673d8a75d0faf', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-17 13:18:16', '2026-07-17 13:18:16'),
(197, 'App\\Models\\User', 1, 'auth-token', '2078839213af1376830e21e69db168bba3590a9af0efae25d99a051961bb61ee', '[\"*\"]', NULL, NULL, '2026-07-17 13:55:46', '2026-07-17 13:55:46'),
(203, 'App\\Models\\User', 2, 'auth-token', '1fdf5bb83351ae550c5ae2626431493a179235b740cc9373dacb01d6e4a1166e', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-17 14:07:28', '2026-07-17 14:07:28'),
(205, 'App\\Models\\User', 2, 'auth-token', '4d74b6a19da128ad40c2739f993fefc39bbc575f27f67234677aa126eca7a7b5', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-17 17:10:52', '2026-07-17 17:10:52'),
(215, 'App\\Models\\User', 2, 'auth-token', '8449d8a184f419aaa396e5666b18bb0c2f6d4d4b876d6e6a3d3a477919d62934', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-17 17:31:35', '2026-07-17 17:31:35'),
(217, 'App\\Models\\User', 1, 'auth-token', '2a08dad62145fca4ffdb3bf3b6350426257bee07958375dbfbb1d62662eb31f1', '[\"*\"]', NULL, NULL, '2026-07-17 17:32:15', '2026-07-17 17:32:15'),
(219, 'App\\Models\\User', 3, 'auth-token', '8e64cea872c67617e66bf968c5e42e63efda852592e97058f7dbbfa0b68bc4f6', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-17 17:32:48', '2026-07-17 17:32:48'),
(221, 'App\\Models\\User', 3, 'auth-token', '50594da452637f22412cee1d8ef116ec3759b33edf555f65aae3830d691ea4ff', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-17 17:33:05', '2026-07-17 17:33:05'),
(222, 'App\\Models\\User', 3, 'spa-token', '162ed78baa3e11f1fb74f7768dcfd4ba36b28f0794e898fdd0fc422fe3648aa7', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', '2026-07-17 17:33:06', NULL, '2026-07-17 17:33:05', '2026-07-17 17:33:06'),
(223, 'App\\Models\\User', 2, 'auth-token', 'a5447ddce4ec3bf07970969fede9c680e9e1b6b24ae26161dcb01d3395cef1bd', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-17 17:33:14', '2026-07-17 17:33:14'),
(227, 'App\\Models\\User', 2, 'auth-token', 'a161c7f3f77edb002845dbadaf6ae2c258ac9298e80572e6c33bb90ae3ca2aa5', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-18 01:31:15', '2026-07-18 01:31:15'),
(230, 'App\\Models\\User', 1, 'auth-token', 'd8b3427607194cc0a85c91424bbb5af997fa05ce10252e1e3e0acc0018cdbf4a', '[\"*\"]', NULL, NULL, '2026-07-18 01:40:16', '2026-07-18 01:40:16'),
(232, 'App\\Models\\User', 2, 'auth-token', '5431e732c01204234c7fee5c915eeea96ebbfa1d0d5a9a44bd920822d7a44d4f', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-18 01:42:20', '2026-07-18 01:42:20'),
(235, 'App\\Models\\User', 1, 'auth-token', 'e40d2e161ada55f16ffd526d1d5d1e8c4e74bd94feaeddf1bab7cbd34a2d6461', '[\"*\"]', NULL, NULL, '2026-07-18 01:42:44', '2026-07-18 01:42:44'),
(238, 'App\\Models\\User', 2, 'auth-token', '1818683b17efb258ec45b93f400d3d219747fa5e3ac1519c0a925f3fe6fc330c', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', NULL, NULL, '2026-07-18 01:52:27', '2026-07-18 01:52:27'),
(240, 'App\\Models\\User', 2, 'spa-token', '767ce39bd96eba7ef75f9c6a0e8c6f54f4c3c8d58cc2c5526cb28dec36804f02', '[\"equipments:read\",\"bookings:create\",\"bookings:check-in\",\"bookings:check-out\"]', '2026-07-18 02:38:19', NULL, '2026-07-18 01:54:29', '2026-07-18 02:38:19'),
(241, 'App\\Models\\User', 1, 'auth-token', 'e49fdeca248d2b68166d1df4353de974a9258c4a35cd06f92b6c4f2d85da753b', '[\"*\"]', NULL, NULL, '2026-07-18 02:38:59', '2026-07-18 02:38:59'),
(242, 'App\\Models\\User', 1, 'spa-token', '88e49330dd9c41c05dab880570afb86144c4ce2b89a81ea05d07fe8bac468261', '[\"*\"]', '2026-07-18 02:47:23', NULL, '2026-07-18 02:38:59', '2026-07-18 02:47:23');

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `id` bigint UNSIGNED NOT NULL,
  `member_id_card` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_or_institution` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profiles`
--

INSERT INTO `profiles` (`id`, `member_id_card`, `user_id`, `full_name`, `phone_number`, `avatar`, `company_or_institution`, `bio`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 'Super Admin Smart-Hub', '081100001111', NULL, NULL, NULL, '2026-05-15 07:21:05', '2026-05-15 07:21:05'),
(2, 'MEM-2026-001', 2, 'Budi Santoso (Desainer Grafis)', '082200002222', NULL, 'Studio Kreatif Nusantara', 'Desainer Grafis dan Illustrator 3D', '2026-05-15 07:21:05', '2026-05-15 07:21:05'),
(3, 'MEM-2026-002', 3, 'Siti Aminah (Podcaster)', '083300003333', NULL, 'Universitas Indonesia', 'Podcaster & Audio Engineer', '2026-05-15 07:21:05', '2026-05-15 07:21:05');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Administrator Sistem Smart-Hub', '2026-05-15 07:21:04', '2026-05-15 07:21:04'),
(2, 'member', 'Anggota Komunitas Kreatif', '2026-05-15 07:21:04', '2026-05-15 07:21:04');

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
('GKsgDIR4chPZBxL4rLXF0rYkYzSy5tgkUsqLK0kn', 1, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3.1 Safari/605.1.15', 'eyJfdG9rZW4iOiI2M1ljOUc4cW40ZDJ6d0Rrc0FrVmppdTI5WmR4bWRjbjk3T3VscXAyIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MX0=', 1784342339),
('nXftsBiquJZ5avxc8PCZEciIWxExx4clnrxFcVqx', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.128.1 Chrome/148.0.7778.271 Electron/42.5.0 Safari/537.36', 'eyJfdG9rZW4iOiJLd0EzYTJIeWNYQVB0aENxSmFLbTNQUlBkTk5sZGliSnB4aUpxZTBoIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1784294231),
('YLunxJADaJ0WMtobTp84QmasxmKOzay9RkSVR4PN', 2, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3.1 Safari/605.1.15', 'eyJfdG9rZW4iOiJJSUQ0amRnV2tsSElnbWM4bXVPZnN0YzdrTHZNNTBTZUlkMThwVVhCIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6Mn0=', 1784297248),
('ZJqsguk0nNSFvkLBlb23T6F39CzQ0yR7UNPbNHYs', 2, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3.1 Safari/605.1.15', 'eyJfdG9rZW4iOiJkSGJuMGdOWFF3b2ViNU9JYk1Pd2ZEN3NBZ0FiTnl4OTFMeDdZUTNUIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImRhc2hib2FyZCJ9fQ==', 1784310095);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `email`, `name`, `password`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin@smarthub.local', 'Admin', '$2y$12$WFRwOAsrjkVQ.J69aY4QlutxdcayXmbsJNvlATZ9ljE9nL/TlSIkm', 1, '2026-05-15 07:21:05', '2026-07-15 03:12:11'),
(2, 2, 'member1@smarthub.local', 'Member A', '$2y$12$dBbLdzk/kZOvhZ/edCCbzOWkkR5bkyzlse4gmV.rVUbYk5uw/lqcC', 1, '2026-05-15 07:21:05', '2026-05-15 07:21:05'),
(3, 2, 'member2@smarthub.local', 'Member B', '$2y$12$zZ2/Y3GhgGv.0PPbxp25KeQ7p/bZ/1jcJAXyLRmSmI8.N7VsXH1P.', 1, '2026-05-15 07:21:05', '2026-05-15 07:21:05');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bookings_booking_code_unique` (`booking_code`),
  ADD KEY `bookings_user_id_foreign` (`user_id`),
  ADD KEY `bookings_equipment_id_foreign` (`equipment_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `equipments`
--
ALTER TABLE `equipments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `equipments_sku_unique` (`sku`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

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
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `profiles_user_id_foreign` (`user_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `equipments`
--
ALTER TABLE `equipments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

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
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=243;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_equipment_id_foreign` FOREIGN KEY (`equipment_id`) REFERENCES `equipments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
