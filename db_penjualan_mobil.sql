-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 16, 2026 at 02:51 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_penjualan_mobil`
--

-- --------------------------------------------------------

--
-- Table structure for table `mobil`
--

CREATE TABLE `mobil` (
  `id` int(11) NOT NULL,
  `nama_mobil` varchar(100) DEFAULT NULL,
  `merek` varchar(50) DEFAULT NULL,
  `tahun` int(11) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `kondisi` enum('Baru','Bekas') DEFAULT NULL,
  `mesin` varchar(50) DEFAULT NULL,
  `transmisi` varchar(50) DEFAULT NULL,
  `warna` varchar(50) DEFAULT NULL,
  `gambar` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mobil`
--

INSERT INTO `mobil` (`id`, `nama_mobil`, `merek`, `tahun`, `harga`, `kondisi`, `mesin`, `transmisi`, `warna`, `gambar`) VALUES
(1, 'Toyota Avanza', 'Toyota', 2019, 150000000, 'Bekas', '1300 cc', 'Manual', 'Hitam', 'avanza.jpg'),
(2, 'Honda Civic', 'Honda', 2020, 250000000, 'Bekas', '1500 cc', 'Otomatis', 'Putih', 'civic.jpg'),
(3, 'Suzuki Ertiga', 'Suzuki', 2018, 130000000, 'Bekas', '1400 cc', 'Manual', 'Abu-abu', 'ertiga.jpg'),
(4, 'Toyota Avanza', 'Toyota', 2021, 210000000, 'Bekas', '1.5L', 'Manual', 'Putih', 'avanzap.jpg'),
(5, 'Honda Brio', 'Honda', 2022, 185000000, 'Baru', '1.2L', 'Automatic', 'Merah', 'brio.jpg'),
(6, 'Mitsubishi Xpander', 'Mitsubishi', 2023, 295000000, 'Baru', '1.5L', 'Automatic', 'Hitam', 'xpander.jpg'),
(8, 'Daihatsu Terios', 'Daihatsu', 2021, 235000000, 'Bekas', '1.5L', 'Automatic', 'Silver', 'terios.jpg'),
(9, 'Toyota Fortuner', 'Toyota', 2022, 525000000, 'Baru', '2.4L Diesel', 'Automatic', 'Hitam', 'fortuner.jpg'),
(10, 'Honda HR-V', 'Honda', 2023, 375000000, 'Baru', '1.5L', 'Automatic', 'Putih', 'hrv.jpg'),
(11, 'Wuling Alvez', 'Wuling', 2023, 295000000, 'Baru', '1.5L', 'Automatic', 'Abu-Abu', 'alvez.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','user') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `password`, `role`) VALUES
(1, 'Administrator', 'admin', 'admin123', 'admin'),
(2, 'Budi Santoso', 'budi', 'user123', 'user'),
(3, 'Andi Wijaya', 'andi', 'user123', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mobil`
--
ALTER TABLE `mobil`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `mobil`
--
ALTER TABLE `mobil`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
