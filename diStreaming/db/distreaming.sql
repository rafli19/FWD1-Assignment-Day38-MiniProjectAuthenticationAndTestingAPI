-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2025 at 02:30 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `distreaming`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `has_category`
--

CREATE TABLE `has_category` (
  `id_movie` int(11) NOT NULL,
  `id_category` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `has_category`
--

INSERT INTO `has_category` (`id_movie`, `id_category`) VALUES
(1, 1),
(1, 6),
(1, 7),
(2, 1),
(2, 2),
(3, 5),
(3, 7),
(5, 3),
(13, 1),
(13, 9);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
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
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(3, '2025_12_10_210822_create_movie_category_table', 1),
(8, '2025_12_10_210832_create_movies_table', 1),
(11, '2025_12_10_210851_create_watch_table', 1),
(16, '2025_12_13_201416_add_email_to_users_table', 2),
(17, '2025_12_10_213522_create_personal_access_tokens_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id_movie` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `release_year` year(4) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `director` varchar(100) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 0.0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id_movie`, `title`, `release_year`, `duration_minutes`, `director`, `rating`) VALUES
(1, 'Kutunggu Dudamu', '2025', 119, 'Mr. Ironi', 8.8),
(2, 'Uget Uget Boyolali', '2022', 96, 'Rusdi', 8.7),
(3, 'Kepiting Banyuwangi', '2018', 107, 'Gatot', 7.3),
(5, 'Kera Hijau Ponorogo', '2013', 157, 'Reyhan Wangsaff', 7.9),
(6, 'Kodok Selat Sunda', '2010', 113, 'Narji', 8.4),
(7, 'Batle of Ngawi', '2024', 142, 'Farhan Kebab', 9.3),
(8, 'Ambaruwo', '2019', 126, 'Ambatukam', 9.7),
(9, 'Anggrek Mekar Berduri', '2023', 101, 'Ambatukam', 9.5),
(10, 'Kereta Argo Ngawi Gejes Gejes', '2016', 94, 'Rusdi', 7.3),
(13, 'Meluncur 2', '2025', 128, 'Mardinah', 8.9);

-- --------------------------------------------------------

--
-- Table structure for table `movie_category`
--

CREATE TABLE `movie_category` (
  `id_category` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie_category`
--

INSERT INTO `movie_category` (`id_category`, `category_name`) VALUES
(1, 'Action'),
(2, 'Sci-Fi'),
(3, 'Thriller'),
(4, 'Adventure'),
(5, 'Comedy'),
(6, 'Drama'),
(7, 'Horror'),
(8, 'Romance'),
(9, 'Animation'),
(10, 'Documentary');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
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
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 13, 'auth_token', '6a225a41437463a04833caeb7207a18048147963102fb410a800abe837472450', '[\"*\"]', '2025-12-13 15:00:20', NULL, '2025-12-13 14:47:45', '2025-12-13 15:00:20'),
(2, 'App\\Models\\User', 13, 'auth_token', '7f2f0a2c239cd9feba9350f6995a1a31b992c22f8bd0221a9aae0691ed1e1250', '[\"*\"]', NULL, NULL, '2025-12-13 14:52:29', '2025-12-13 14:52:29'),
(3, 'App\\Models\\User', 13, 'auth_token', 'c1adcf8930ca54e0500000c004b9b5930945b6bd097c041838676a4d75554776', '[\"*\"]', NULL, NULL, '2025-12-13 14:54:46', '2025-12-13 14:54:46'),
(4, 'App\\Models\\User', 13, 'auth_token', '6fef2248e61fb8c4787ed76e47b079e07b907a6160da4575aeaa912795f38fb2', '[\"*\"]', NULL, NULL, '2025-12-16 05:34:42', '2025-12-16 05:34:42'),
(5, 'App\\Models\\User', 13, 'auth_token', 'beec7c1de1f3eeb8916c94e5754fe6dac43e3e86bc08204fea0e0333a1292d93', '[\"*\"]', '2025-12-16 05:49:46', NULL, '2025-12-16 05:40:42', '2025-12-16 05:49:46'),
(6, 'App\\Models\\User', 14, 'auth_token', '31990cdf7420a4a420628eec922950d9dfd10dc8438e86a4321ade65b1b2fb58', '[\"*\"]', NULL, NULL, '2025-12-16 05:54:30', '2025-12-16 05:54:30'),
(7, 'App\\Models\\User', 14, 'auth_token', '26212bda3a2ad53bb689c7b0bd03e36363ddc2ca0c2839b57acedc01f6fc8b62', '[\"*\"]', '2025-12-16 06:12:46', NULL, '2025-12-16 05:54:50', '2025-12-16 06:12:46'),
(8, 'App\\Models\\User', 14, 'auth_token', '83a19ceb60dd030b872e9fa120789c6fc70b45758a3226ab1797b9a553469c87', '[\"*\"]', NULL, NULL, '2025-12-16 06:25:23', '2025-12-16 06:25:23'),
(9, 'App\\Models\\User', 14, 'auth_token', '8bff9a802210a30c025efa8b6a4ad9e9fd007b226121c8a03581cb3ea8381c55', '[\"*\"]', NULL, NULL, '2025-12-16 06:25:29', '2025-12-16 06:25:29'),
(10, 'App\\Models\\User', 14, 'auth_token', '5b90fb6314e6387c39c3da16b52593a28a0ebd8466849adb37e92772b96f3525', '[\"*\"]', NULL, NULL, '2025-12-16 06:25:53', '2025-12-16 06:25:53'),
(11, 'App\\Models\\User', 14, 'auth_token', '6bd41ad7c85cc261ef40a851c502b9f0ce794938f28bcbb92a00dde971d44c26', '[\"*\"]', '2025-12-16 06:26:44', NULL, '2025-12-16 06:26:06', '2025-12-16 06:26:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pass` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `email`, `pass`) VALUES
(1, 'Rafli', 'rafli@mail.com', 'rafli123'),
(2, 'Erlangga', 'erlangga@mail.com', 'erlangga123'),
(3, 'Dyah', 'dyah@mail.com', 'dyah123'),
(4, 'Nisa', 'nisa@mail.com', 'nisa123'),
(5, 'Raudiyah', 'raudiyah@mail.com', 'raudyah123'),
(6, 'Ci Imut', 'ciimut@mail.com', 'ciimut123'),
(7, 'Andre', 'andre@mail.com', 'andre123'),
(8, 'Dion', 'dion@mail.com', 'dion123'),
(9, 'Harto', 'harto@mail.com', 'harto123'),
(10, 'Narto', 'narto@mail.com', 'narto123'),
(13, 'rinai', 'rinai@mail.com', '$2y$12$jhp5KaLiQzDz82UdndS6n./vOVOk5TbHRfZhGmiFIuL2Pn5BkYoGW'),
(14, 'Doni', 'doni@mail.com', '$2y$12$u6cTZ0icrNEiNqI/KK2Wvu7aRi8jSeaKsTHrtBc6bQyp3L3kx6Pny');

-- --------------------------------------------------------

--
-- Table structure for table `watch`
--

CREATE TABLE `watch` (
  `id_user` int(11) NOT NULL,
  `id_movie` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `watch`
--

INSERT INTO `watch` (`id_user`, `id_movie`) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 5),
(4, 2),
(5, 1),
(5, 3);

--
-- Indexes for dumped tables
--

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `has_category`
--
ALTER TABLE `has_category`
  ADD KEY `id_movie` (`id_movie`),
  ADD KEY `id_category` (`id_category`);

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
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id_movie`);

--
-- Indexes for table `movie_category`
--
ALTER TABLE `movie_category`
  ADD PRIMARY KEY (`id_category`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- Indexes for table `watch`
--
ALTER TABLE `watch`
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_movie` (`id_movie`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id_movie` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `movie_category`
--
ALTER TABLE `movie_category`
  MODIFY `id_category` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `has_category`
--
ALTER TABLE `has_category`
  ADD CONSTRAINT `has_category_ibfk_1` FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`) ON DELETE CASCADE,
  ADD CONSTRAINT `has_category_ibfk_2` FOREIGN KEY (`id_category`) REFERENCES `movie_category` (`id_category`) ON DELETE CASCADE;

--
-- Constraints for table `watch`
--
ALTER TABLE `watch`
  ADD CONSTRAINT `watch_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `watch_ibfk_2` FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
