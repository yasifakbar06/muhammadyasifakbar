-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 18, 2025 at 03:06 PM
-- Server version: 10.4.25-MariaDB
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rumahsakit`
--

-- --------------------------------------------------------

--
-- Table structure for table `master_bed`
--

CREATE TABLE `master_bed` (
  `id_bed` int(11) NOT NULL,
  `kamar_id` int(11) DEFAULT NULL,
  `nama_bed` varchar(100) DEFAULT NULL,
  `icekbridging` tinyint(1) DEFAULT NULL,
  `ruang_aplicares` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `master_bed`
--

INSERT INTO `master_bed` (`id_bed`, `kamar_id`, `nama_bed`, `icekbridging`, `ruang_aplicares`) VALUES
(18, 16, '101 A', 1, '26KL3'),
(20, 51, 'NEONATOLOGI E', 1, '10KL3'),
(27, 28, '312 A', 1, '26KL3'),
(28, 28, '312 B', 1, '32HCU'),
(29, 28, '312 C', 1, '26KL3'),
(53, 51, 'NEONATOLOGI A', 1, '30ICU'),
(55, 51, 'NEONATOLOGI I', 1, '32HCU'),
(65, 65, '313 A', 1, '32HCU'),
(66, 65, '313 B', 1, '31HCU'),
(67, 65, '313 C', 1, '26KL3'),
(71, 16, '101 B', 1, NULL),
(78, 51, 'NEONATOLOGI F', 1, '10KL3'),
(79, 51, 'NEONATOLOGI G', 1, '30ICU'),
(95, 93, '416 A', 1, '22KL1'),
(96, 93, '416 B', 1, '10KL3'),
(97, 93, '416 C', 1, '10KL3'),
(110, 93, '414 A', 1, '26KL3'),
(111, 93, '415 A', 1, '26KL3'),
(141, 51, 'NEONATOLOGI B', 1, '10KL1'),
(142, 51, 'NEONATOLOGI C', 1, '26KL3'),
(143, 51, 'NEONATOLOGI D', 1, '8KL1'),
(161, 93, '413 D', 1, '26KL3'),
(179, 51, 'NEONATOLOGI J', 1, NULL),
(212, 51, 'NEONATOLOGI K', 1, '26KL3'),
(233, 229, 'BOX BY 1', 1, '30ICU'),
(236, 51, 'NEONATOLOGI L', 1, '28NIC'),
(241, 51, 'BOX BAYI 31', 1, '8KL1'),
(242, 51, 'BOX BAYI 32', 1, '26KL3'),
(243, 51, 'BOX BAYI 33', 1, NULL),
(244, 51, 'BOX BAYI 34', 1, '26KL3'),
(252, 51, 'NEONATOLOGI M', 1, '31HCU'),
(253, 51, 'NEONATOLOGI N', 1, '8KL1'),
(254, 51, 'NEONATOLOGI O', 1, '8KL1'),
(255, 51, 'NEONATOLOGI P', 1, '7KL2'),
(256, 51, 'NEONATOLOGI Q', 1, '26KL3'),
(257, 51, 'NEONATOLOGI R', 1, '31HCU'),
(258, 51, 'NEONATOLOGI H', 1, '31HCU'),
(259, 16, 'BOX BAYI 38', 1, '10KL3'),
(260, 16, 'BOX BAYI 39', 1, NULL),
(261, 16, 'BOX BAYI 40', 1, NULL),
(264, 16, 'BOX BAYI 41', 1, '31HCU'),
(265, 16, 'BOX BAYI 42', 1, '31HCU'),
(266, 16, 'BOX BAYI 43', 1, '26KL3'),
(267, 16, 'BOX BAYI 44', 1, '16KL1'),
(268, 16, 'BOX BAYI 45', 1, '32HCU'),
(269, 16, 'BOX BAYI 46', 1, '28NIC'),
(287, 16, 'BOX BAYI 47', 1, '28NIC'),
(454, 51, 'NEONATOLOGI O', 1, '24KL3');

-- --------------------------------------------------------

--
-- Table structure for table `master_kamar`
--

CREATE TABLE `master_kamar` (
  `id_kamar` int(11) NOT NULL,
  `ruang_id` int(11) DEFAULT NULL,
  `nama_kamar` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `master_kamar`
--

INSERT INTO `master_kamar` (`id_kamar`, `ruang_id`, `nama_kamar`) VALUES
(16, 10, 'BERSALIN (VK)'),
(28, 8, '(RPA) PERAWATAN ANAK'),
(51, 9, 'NEONATOLOGI'),
(65, 8, '(RPA) PERAWATAN ANAK'),
(93, 7, '(RPU) PERAWATAN UMUM'),
(229, 10, 'VK BAYI');

-- --------------------------------------------------------

--
-- Table structure for table `master_ruang`
--

CREATE TABLE `master_ruang` (
  `id_ruang` int(11) NOT NULL,
  `nama_ruang` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `master_ruang`
--

INSERT INTO `master_ruang` (`id_ruang`, `nama_ruang`) VALUES
(3, 'RPA'),
(5, 'RPU'),
(7, '(RPU) PERAWATAN UMUM'),
(8, '(RPA) PERAWATAN ANAK'),
(9, 'NEONATOLOGI (PERINATOLOGI)'),
(10, 'BERSALIN (VK)');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_data_bed`
-- (See below for the actual view)
--
CREATE TABLE `view_data_bed` (
`id_bed` int(11)
,`nama_bed` varchar(100)
,`nama_kamar` varchar(100)
,`nama_ruang` varchar(100)
,`icekbridging` tinyint(1)
,`ruang_aplicares` varchar(50)
);

-- --------------------------------------------------------

--
-- Structure for view `view_data_bed`
--
DROP TABLE IF EXISTS `view_data_bed`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_data_bed`  AS SELECT `b`.`id_bed` AS `id_bed`, `b`.`nama_bed` AS `nama_bed`, `k`.`nama_kamar` AS `nama_kamar`, `r`.`nama_ruang` AS `nama_ruang`, `b`.`icekbridging` AS `icekbridging`, `b`.`ruang_aplicares` AS `ruang_aplicares` FROM ((`master_bed` `b` left join `master_kamar` `k` on(`b`.`kamar_id` = `k`.`id_kamar`)) left join `master_ruang` `r` on(`k`.`ruang_id` = `r`.`id_ruang`))  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `master_bed`
--
ALTER TABLE `master_bed`
  ADD PRIMARY KEY (`id_bed`);

--
-- Indexes for table `master_kamar`
--
ALTER TABLE `master_kamar`
  ADD PRIMARY KEY (`id_kamar`);

--
-- Indexes for table `master_ruang`
--
ALTER TABLE `master_ruang`
  ADD PRIMARY KEY (`id_ruang`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
