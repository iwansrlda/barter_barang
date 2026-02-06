-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 06, 2026 at 10:06 AM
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
-- Database: `barter_barang_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `nama_barang` varchar(150) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `kondisi` enum('sangat baik','baik','cukup') DEFAULT 'baik',
  `foto` varchar(255) DEFAULT NULL,
  `barang_dicari` varchar(255) DEFAULT NULL COMMENT 'Barang yang dicari sebagai gantinya',
  `status` enum('tersedia','ditukar','tidak tersedia') DEFAULT 'tersedia',
  `poin` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id`, `user_id`, `nama_barang`, `kategori`, `deskripsi`, `kondisi`, `foto`, `barang_dicari`, `status`, `poin`, `created_at`, `updated_at`) VALUES
(1, 4, 'kontoll', 'mainan', 'rjh', 'baik', 'barang_1770343533.png', 'ergt', 'ditukar', 0, '2026-02-06 02:05:33', '2026-02-06 02:42:42'),
(2, 1, '???? Buku', 'buku', 'sangat baik', 'sangat baik', 'barang_1770345698.png', 'buku panduan kabur lompat pagar', 'ditukar', 0, '2026-02-06 02:41:38', '2026-02-06 02:42:42'),
(3, 4, 'rhe', 'elektronik', 'eruykre', 'cukup', 'barang_1770347608.png', 'buku panduan kabur lompat pagareuk', 'ditukar', 0, '2026-02-06 03:13:28', '2026-02-06 06:11:10'),
(4, 1, '???? Buku', 'sepatu', 'layak', 'sangat baik', 'barang_1770356607.png', 'buku panduan kabur lompat pagareuk', 'ditukar', 0, '2026-02-06 05:43:27', '2026-02-06 06:11:10'),
(5, 5, 'kitab', 'buku', 'layak di gunakan', 'sangat baik', 'barang_1770357909.png', 'baju vintage', 'tersedia', 0, '2026-02-06 06:05:09', '2026-02-06 06:05:09'),
(6, 1, 'mobill', 'lainnya', 'cukup layakk', 'sangat baik', 'barang_1770358988.png', 'mobil pajeroo', 'tersedia', 0, '2026-02-06 06:23:08', '2026-02-06 06:23:08'),
(7, 4, 'mobill', 'aksesori', 'ewwqr', 'sangat baik', 'barang_1770359073.png', 'mobil pajeroo', 'tersedia', 0, '2026-02-06 06:24:33', '2026-02-06 06:24:33');

-- --------------------------------------------------------

--
-- Table structure for table `penawaran`
--

CREATE TABLE `penawaran` (
  `id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `dari_user_id` int(11) NOT NULL,
  `ke_user_id` int(11) NOT NULL,
  `barang_penawaran_id` int(11) DEFAULT NULL,
  `status` enum('pending','diterima','ditolak','selesai') DEFAULT 'pending',
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penawaran`
--

INSERT INTO `penawaran` (`id`, `barang_id`, `dari_user_id`, `ke_user_id`, `barang_penawaran_id`, `status`, `catatan`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 4, 2, 'selesai', 'wergw', '2026-02-06 02:42:07', '2026-02-06 02:42:42'),
(2, 4, 4, 1, 3, 'selesai', 'hn', '2026-02-06 05:44:25', '2026-02-06 06:11:10');

-- --------------------------------------------------------

--
-- Table structure for table `poin_user`
--

CREATE TABLE `poin_user` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_poin` int(11) DEFAULT 0,
  `riwayat_poin` text DEFAULT NULL COMMENT 'JSON history poin',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `foto_profil` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `no_hp`, `alamat`, `role`, `foto_profil`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Admin Sekolah', 'admin@sekolah.com', '$2y$10$qRDGGPlo5MltI/xFrp6C1eAg8BK9zsVSvX/3JGmzNherf1Dk8jzV2', '082391283263', '', 'admin', NULL, 'aktif', '2026-02-05 13:29:59', '2026-02-06 06:22:31'),
(2, 'Budi Santoso', 'budi@example.com', '$2y$10$14K.D8/763/OPneWiAO43OsdoV3g8t4Dg6K.12W2blFS7o2rV1.z.', NULL, NULL, 'user', NULL, 'aktif', '2026-02-05 13:30:00', '2026-02-06 02:44:53'),
(4, 'mukaim', 'mukaiml@gmail.com', '$2y$10$bkq4O1xUblKHIeNUMZPveeOR78JR5AN1hbwufdX2RbUDG8InD1z3K', '082391283263', 'manado sulut', 'user', NULL, 'aktif', '2026-02-06 02:01:44', '2026-02-06 02:01:44'),
(5, 'iwan', 'riswanwan0812@gmail.com', '$2y$10$Vid2tTRKCv0R.7ZJjyWw7.L.rlZxU417XuePP5Dib20/808MssFbi', '082391283263', 'tembilahan,riau', 'user', NULL, 'aktif', '2026-02-06 06:04:14', '2026-02-06 06:04:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_barang_user` (`user_id`),
  ADD KEY `idx_barang_status` (`status`);

--
-- Indexes for table `penawaran`
--
ALTER TABLE `penawaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barang_id` (`barang_id`),
  ADD KEY `dari_user_id` (`dari_user_id`),
  ADD KEY `ke_user_id` (`ke_user_id`),
  ADD KEY `barang_penawaran_id` (`barang_penawaran_id`),
  ADD KEY `idx_penawaran_status` (`status`);

--
-- Indexes for table `poin_user`
--
ALTER TABLE `poin_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_user_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `penawaran`
--
ALTER TABLE `penawaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `poin_user`
--
ALTER TABLE `poin_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `penawaran`
--
ALTER TABLE `penawaran`
  ADD CONSTRAINT `penawaran_ibfk_1` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penawaran_ibfk_2` FOREIGN KEY (`dari_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penawaran_ibfk_3` FOREIGN KEY (`ke_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penawaran_ibfk_4` FOREIGN KEY (`barang_penawaran_id`) REFERENCES `barang` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `poin_user`
--
ALTER TABLE `poin_user`
  ADD CONSTRAINT `poin_user_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
