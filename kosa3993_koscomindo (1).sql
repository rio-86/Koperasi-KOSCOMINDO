-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 10, 2025 at 11:04 AM
-- Server version: 11.4.7-MariaDB-cll-lve
-- PHP Version: 8.4.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kosa3993_koscomindo`
--

-- --------------------------------------------------------

--
-- Table structure for table `all_transaction`
--

CREATE TABLE `all_transaction` (
  `id_transaksi` int(11) NOT NULL,
  `id_anggota` varchar(15) NOT NULL,
  `nama_anggota` varchar(150) NOT NULL,
  `tanggal` date NOT NULL,
  `simpanan_wajib` double NOT NULL,
  `simpanan_hari_raya` double NOT NULL,
  `tabungan_tetap` double NOT NULL,
  `tabungan_sukarela` double NOT NULL,
  `sosial` double NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `anak`
--

CREATE TABLE `anak` (
  `id_anak` int(11) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama_anak` varchar(225) NOT NULL,
  `jenjang_sekolah` varchar(225) NOT NULL,
  `nama_sekolah` varchar(225) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `id_anggota` varchar(64) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nia` varchar(225) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nama` varchar(225) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `jenis_kelamin` varchar(25) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `alamat` varchar(225) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nama_bank` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `nomer_rekening` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `status` varchar(12) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`id_anggota`, `nia`, `nama`, `jenis_kelamin`, `alamat`, `nama_bank`, `nomer_rekening`, `status`) VALUES
('BPU-DD', 'BPU-DD', 'Didik BPU', 'Laki-laki', '', '', '', ' '),
('CAD', 'CAD', 'CAD', 'Modal Cadangan', '', '', '', ' '),
('DNSS', 'DNSS', 'DNSS', 'DANA SOSIAL', '', '', '', ' '),
('DSCL\n', 'DSCL\n', 'DSCL\n', 'Design club\'s\n', '', '', '', ' '),
('HPCL', 'HPCL', 'HPCL', 'Happy Club\'s\n', '', '', '', ' '),
('ID1137', 'ID1137', 'Purniawan', 'Laki-laki', '', '', '', ' '),
('ID1554', 'ID1554', 'Ahmad Iksan', 'Laki-laki', '', '', '', ' '),
('ID1582', 'ID1582', 'Nur Rokhim', 'Laki-laki', '', '', '', ' '),
('ID2033\n', 'ID2033\n', 'ID2033\n', 'Septi\n', '', '', '', ' '),
('JSBRG', 'JSBRG', 'JSBRG', 'Modal Cadangan', '', '', '', ' '),
('JSBRG-YL', 'JSBRG-YL', 'JSBRG-YL', 'Modal Cadangan', '', '', '', ' '),
('JSEMS', 'JSEMS', 'JSEMS', 'Modal Cadangan', '', '', '', ' '),
('KS-RHY', 'KS-RHY', 'KS-RHY', 'MOD Rohaye', '', '', '', ' '),
('N007', 'N007', 'ALI Sodikin', 'Laki-laki', '', '', '', ' '),
('N012', 'N012', 'SiAMAN', 'Laki-laki', '', '', '', ' '),
('N016', 'N016', 'YAYAN', '', '', '', '', ' '),
('N038', 'N038', 'ASHARI', 'Laki-laki', '', '', '', ' '),
('N053', 'N053', 'DARYO Wanda', 'Laki-laki', '', '', '', ' '),
('N065', 'N065', 'Siti NGATIJAH', '', '', '', '', ' '),
('N077', 'N077', 'VEROnica LB', '', '', '', '', ' '),
('N078', 'N078', 'NAJMAH', '', '', '', '', ' '),
('N082', 'N082', 'MISBAHuddin', 'Laki-laki', '', '', '', ' '),
('N088', 'N088', 'SUPRIyono', 'Laki-laki', '', '', '', ' '),
('N097', 'N097', 'MARYONO', 'Laki-laki', '', '', '', ' '),
('N098', 'N098', 'SuTARTO', 'Laki-laki', '', '', '', ' '),
('N100', 'N100', 'UMI Kulsum', '', '', '', '', ' '),
('N104', 'N104', 'Winanto', 'Laki-laki', '', '', '', ' '),
('N106', 'N106', 'M. SUHADI', 'Laki-laki', '', '', '', ' '),
('N109', 'N109', 'JUMENO', 'Laki-laki', '', '', '', ' '),
('N111', 'N111', 'RUDY Wibowo', 'Laki-laki', '', '', '', ' '),
('N113', 'N113', 'ALEX', 'Laki-laki', '', '', '', ' '),
('N115', 'N115', 'SuHARYANTO', 'Laki-laki', '', '', '', ' '),
('N128', 'N128', 'FITRIyadi', 'Laki-laki', '', '', '', ' '),
('N135', 'N135', 'Yohanes DENY Setiaji', 'Laki-laki', '', '', '', ' '),
('N136', 'N136', 'ENNY Kusrini', '', '', '', '', ' '),
('N138', 'N138', 'ARIEF MULyarto', 'Laki-laki', '', '', '', ' '),
('N140', 'N140', 'DIYAH Novita R', 'Laki-laki', '', '', '', ' '),
('N141', 'N141', 'SHOBAH', 'Laki-laki', '', '', '', ' '),
('N142', 'N142', 'EKO Prastianto ', 'Laki-laki', '', '', '', ' '),
('N145', 'N145', 'MAHMUD', 'Laki-laki', '', '', '', ' '),
('N149', 'N149', 'ADI GUNawan', 'Laki-laki', '', '', '', ' '),
('N151', 'N151', 'AGUS Setiadi', 'Laki-laki', '', '', '', ' '),
('n153', 'n153', 'HANIF M', 'Laki-laki', '', '', '', ' '),
('N154', 'N154', 'KASMURI', 'Laki-laki', '', '', '', ' '),
('N158', 'N158', 'SarMONAh', 'Laki-laki', '', '', '', ' '),
('N160', 'N160', 'Mat ROHIM', 'Laki-laki', '', '', '', ' '),
('N167', 'N167', 'JOKO Susilo', 'Laki-laki', '', '', '', ' '),
('N170', 'N170', 'RIO Putranto', 'Laki-laki', '', '', '', ' '),
('N172', 'N172', 'SIGIT Riyanto', 'Laki-laki', '', '', '', ' '),
('N174', 'N174', 'Moh LASTOMO', 'Laki-laki', '', '', '', ' '),
('N183', 'N183', 'OKY Asmarani', '', '', '', '', ' '),
('N184', 'N184', 'ERI Ningsih', '', '', '', '', ' '),
('N186', 'N186', 'Rhuni A Puput', '', '', '', '', ' '),
('N189', 'N189', 'Hubertus Legar', 'Laki-laki', '', '', '', ' '),
('N190', 'N190', 'Hesti Nurhayati', '', '', '', '', ' '),
('N192', 'N192', 'Makhsun Usman', 'Laki-laki', '', '', '', ' '),
('NRHS', 'NRHS', 'ROHIS', '', '', '', '', ' ');

-- --------------------------------------------------------

--
-- Table structure for table `angsuran_pinjaman`
--

CREATE TABLE `angsuran_pinjaman` (
  `id_angsuran` int(11) NOT NULL,
  `no_pinjaman` varchar(20) NOT NULL,
  `id_anggota` varchar(10) NOT NULL,
  `nama_anggota` varchar(100) NOT NULL,
  `tanggal_pembayaran` date DEFAULT NULL,
  `bulan` varchar(20) NOT NULL,
  `tahun` int(11) NOT NULL,
  `pembayaran_tahun_lalu` double NOT NULL,
  `jumlah_bayar` decimal(15,2) DEFAULT NULL,
  `denda` decimal(15,2) DEFAULT 0.00,
  `metode_pembayaran` enum('potong_gaji','setor_tunai') DEFAULT NULL,
  `status_pembayaran` enum('terbayar','libur','belum_bayar') DEFAULT 'belum_bayar',
  `keterangan` text DEFAULT NULL,
  `bulan_tahun_bayar` varchar(80) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `angsuran_pinjaman`
--

INSERT INTO `angsuran_pinjaman` (`id_angsuran`, `no_pinjaman`, `id_anggota`, `nama_anggota`, `tanggal_pembayaran`, `bulan`, `tahun`, `pembayaran_tahun_lalu`, `jumlah_bayar`, `denda`, `metode_pembayaran`, `status_pembayaran`, `keterangan`, `bulan_tahun_bayar`, `created_at`) VALUES
(1, '2324/074', 'N012', 'SiAMAN', '2024-12-01', 'Tahun Lalu', 2024, 0, 4300000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(2, '2324/098', 'N172', 'SIGIT Riyanto', '2024-12-01', 'Tahun Lalu', 2024, 0, 5697000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(3, '2425/004', 'N088', 'SUPRIyono', '2024-12-01', 'Tahun Lalu', 2024, 0, 3450000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(4, '2425/007', 'N104', 'Winanto', '2024-12-01', 'Tahun Lalu', 2024, 0, 6196500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(5, '2425/008', 'N097', 'MARYONO', '2024-12-01', 'Tahun Lalu', 2024, 0, 7087000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(6, '2425/010', 'N167', 'JOKO Susilo', '2024-12-01', 'Tahun Lalu', 2024, 0, 5310000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(7, '2425/012', 'N138', 'ARIEF MULyarto', '2024-12-01', 'Tahun Lalu', 2024, 0, 2047500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(8, '2425/020', 'N142', 'EKO Prastianto ', '2024-12-01', 'Tahun Lalu', 2024, 0, 2070000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(9, '2425/026', 'N167', 'JOKO Susilo', '2024-12-01', 'Tahun Lalu', 2024, 0, 2754500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(10, '2425/029', 'N098', 'SuTARTO', '2024-12-01', 'Tahun Lalu', 2024, 0, 2359000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(11, '2425/033', 'N170', 'RIO Putranto', '2024-12-01', 'Tahun Lalu', 2024, 0, 4600000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(12, '2425/047', 'N128', 'FITRIyadi', '2024-12-01', 'Tahun Lalu', 2024, 0, 2875000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(13, '2425/049', 'N113', 'ALEX', '2024-12-01', 'Tahun Lalu', 2024, 0, 3540000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(14, '2425/050', 'N111', 'RUDY Wibowo', '2024-12-01', 'Tahun Lalu', 2024, 0, 4140000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(15, '2425/051', 'N111', 'RUDY Wibowo', '2024-12-01', 'Tahun Lalu', 2024, 0, 4140000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(16, '2425/059', 'N136', 'ENNY Kusrini', '2024-12-01', 'Tahun Lalu', 2024, 0, 1967500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(17, '2425/060', 'N141', 'SHOBAH', '2024-12-01', 'Tahun Lalu', 2024, 0, 3450000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(18, '2425/061', 'N088', 'SUPRIyono', '2024-12-01', 'Tahun Lalu', 2024, 0, 3450000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(19, '2425/062', 'N189', 'Hubertus Legar', '2024-12-01', 'Tahun Lalu', 2024, 0, 1400000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(20, '2425/063', 'N097', 'MARYONO', '2024-12-01', 'Tahun Lalu', 2024, 0, 517500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(21, '2425/064', 'ID1554', 'Ahmad Iksan', '2024-12-01', 'Tahun Lalu', 2024, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(22, '2425/067', 'N104', 'Winanto', '2024-12-01', 'Tahun Lalu', 2024, 0, 2212500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(23, '2425/069', 'N192', 'Makhsun Usman', '2024-12-01', 'Tahun Lalu', 2024, 0, 2760000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(24, '2425/071', 'N153', 'HANIF M', '2024-12-01', 'Tahun Lalu', 2024, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(25, '2425/072', 'N151', 'AGUS Setiadi', '2024-12-01', 'Tahun Lalu', 2024, 0, 2360000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(26, '2425/073', 'N098', 'SuTARTO', '2024-12-01', 'Tahun Lalu', 2024, 0, 1700000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(27, '2425/074', 'N016', 'YAYAN', '2024-12-01', 'Tahun Lalu', 2024, 0, 980000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(28, '2425/075', 'N135', 'Yohanes DENY Setiaji', '2024-12-01', 'Tahun Lalu', 2024, 0, 2180000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(29, '2425/076', 'N183', 'OKY Asmarani', '2024-12-01', 'Tahun Lalu', 2024, 0, 1610000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(30, '2425/077', 'N154', 'KASMURI', '2024-12-01', 'Tahun Lalu', 2024, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(31, '2425/078', 'N140', 'DIYAH Novita R', '2024-12-01', 'Tahun Lalu', 2024, 0, 1380000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(32, '2425/079', 'N016', 'YAYAN', '2024-12-01', 'Tahun Lalu', 2024, 0, 980000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(33, '2425/081', 'N007', 'ALI Sodikin', '2024-12-01', 'Tahun Lalu', 2024, 0, 2645000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(34, '2425/084', 'N106', 'M. SUHADI', '2024-12-01', 'Tahun Lalu', 2024, 0, 2760000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(35, '2425/086', 'ID0266', 'KASdianto', '2024-12-01', 'Tahun Lalu', 2024, 0, 862500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(36, '2425/088', 'N078', 'NAJMAH', '2024-12-01', 'Tahun Lalu', 2024, 0, 1725000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(37, '2425/089', 'N038', 'ASHARI', '2024-12-01', 'Tahun Lalu', 2024, 0, 2070000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(38, '2425/092', 'N128', 'FITRIyadi', '2024-12-01', 'Tahun Lalu', 2024, 0, 1035000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(39, '2425/093', 'N007', 'ALI Sodikin', '2024-12-01', 'Tahun Lalu', 2024, 0, 1725000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(40, '2425/094', 'BPU-DD', 'Didik BPU', '2024-12-01', 'Tahun Lalu', 2024, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(41, '2425/095', 'N038', 'ASHARI', '2024-12-01', 'Tahun Lalu', 2024, 0, 1150000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(42, '2425/097', 'N113', 'ALEX', '2024-12-01', 'Tahun Lalu', 2024, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(43, '2425/098', 'N142', 'EKO Prastianto ', '2024-12-01', 'Tahun Lalu', 2024, 0, 805000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(44, '2425/099', 'N100', 'UMI Kulsum', '2024-12-01', 'Tahun Lalu', 2024, 0, 430000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(45, '2425/100', 'ID1582', 'Nur Rokhim', '2024-12-01', 'Tahun Lalu', 2024, 0, 270000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(46, '2425/101', 'N135', 'Yohanes DENY Setiaji', '2024-12-01', 'Tahun Lalu', 2024, 0, 1180000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(47, '2425/103', 'N140', 'DIYAH Novita R', '2024-12-01', 'Tahun Lalu', 2024, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(48, '2425/105', 'N078', 'NAJMAH', '2024-12-01', 'Tahun Lalu', 2024, 0, 287500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(49, '2425/106', 'N190', 'Hesti Nurhayati', '2024-12-01', 'Tahun Lalu', 2024, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(50, '2425/107', 'ID2361', 'Taryono', '2024-12-01', 'Tahun Lalu', 2024, 0, 515000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Tahun Lalu-2024', '2025-05-01 00:00:00'),
(51, '2324/074', 'N012', 'SiAMAN', '2025-01-01', 'Januari', 2025, 0, -2520000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(52, '2324/098', 'N172', 'SIGIT Riyanto', '2025-01-01', 'Januari', 2025, 0, 353000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(53, '2425/004', 'N088', 'SUPRIyono', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(54, '2425/007', 'N104', 'Winanto', '2025-01-01', 'Januari', 2025, 0, 688500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(55, '2425/008', 'N097', 'MARYONO', '2025-01-01', 'Januari', 2025, 0, 533000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(56, '2425/010', 'N167', 'JOKO Susilo', '2025-01-01', 'Januari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(57, '2425/012', 'N138', 'ARIEF MULyarto', '2025-01-01', 'Januari', 2025, 0, 353000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(58, '2425/020', 'N142', 'EKO Prastianto ', '2025-01-01', 'Januari', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(59, '2425/026', 'N167', 'JOKO Susilo', '2025-01-01', 'Januari', 2025, 0, 393500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(60, '2425/029', 'N098', 'SuTARTO', '2025-01-01', 'Januari', 2025, 0, 393500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(61, '2425/033', 'N170', 'RIO Putranto', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(62, '2425/047', 'N128', 'FITRIyadi', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(63, '2425/049', 'N113', 'ALEX', '2025-01-01', 'Januari', 2025, 0, 3090000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(64, '2425/050', 'N111', 'RUDY Wibowo', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(65, '2425/051', 'N111', 'RUDY Wibowo', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(66, '2425/059', 'N136', 'ENNY Kusrini', '2025-01-01', 'Januari', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(67, '2425/060', 'N141', 'SHOBAH', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(68, '2425/061', 'N088', 'SUPRIyono', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(69, '2425/062', 'N189', 'Hubertus Legar', '2025-01-01', 'Januari', 2025, 0, 780000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(70, '2425/063', 'N097', 'MARYONO', '2025-01-01', 'Januari', 2025, 0, 517500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(71, '2425/064', 'ID1554', 'Ahmad Iksan', '2025-01-01', 'Januari', 2025, 0, 115000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(72, '2425/067', 'N104', 'Winanto', '2025-01-01', 'Januari', 2025, 0, 442500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(73, '2425/069', 'N192', 'Makhsun Usman', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(74, '2425/071', 'N153', 'HANIF M', '2025-01-01', 'Januari', 2025, 0, 118000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(75, '2425/072', 'N151', 'AGUS Setiadi', '2025-01-01', 'Januari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(76, '2425/073', 'N098', 'SuTARTO', '2025-01-01', 'Januari', 2025, 0, 653500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(77, '2425/074', 'N016', 'YAYAN', '2025-01-01', 'Januari', 2025, 0, 490000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(78, '2425/075', 'N135', 'Yohanes DENY Setiaji', '2025-01-01', 'Januari', 2025, 0, 545000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(79, '2425/076', 'N183', 'OKY Asmarani', '2025-01-01', 'Januari', 2025, 0, 805000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(80, '2425/077', 'N154', 'KASMURI', '2025-01-01', 'Januari', 2025, 0, 636000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(81, '2425/078', 'N140', 'DIYAH Novita R', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(82, '2425/079', 'N016', 'YAYAN', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(83, '2425/081', 'N007', 'ALI Sodikin', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(84, '2425/084', 'N106', 'M. SUHADI', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(85, '2425/086', 'ID0266', 'KASdianto', '2025-01-01', 'Januari', 2025, 0, 1787500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(86, '2425/087', 'N174', 'Moh LASTOMO', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(87, '2425/088', 'N078', 'NAJMAH', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(88, '2425/089', 'N038', 'ASHARI', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(89, '2425/092', 'N128', 'FITRIyadi', '2025-01-01', 'Januari', 2025, 0, 345000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(90, '2425/093', 'N007', 'ALI Sodikin', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(91, '2425/094', 'BPU-DD', 'Didik BPU', '2025-01-01', 'Januari', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(92, '2425/095', 'N038', 'ASHARI', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(93, '2425/097', 'N113', 'ALEX', '2025-01-01', 'Januari', 2025, 0, 295000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(94, '2425/098', 'N142', 'EKO Prastianto ', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(95, '2425/099', 'N100', 'UMI Kulsum', '2025-01-01', 'Januari', 2025, 0, 215000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(96, '2425/100', 'ID1582', 'Nur Rokhim', '2025-01-01', 'Januari', 2025, 0, 115000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(97, '2425/101', 'N135', 'Yohanes DENY Setiaji', '2025-01-01', 'Januari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(98, '2425/103', 'N140', 'DIYAH Novita R', '2025-01-01', 'Januari', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(99, '2425/105', 'N078', 'NAJMAH', '2025-01-01', 'Januari', 2025, 0, 287500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(100, '2425/106', 'N190', 'Hesti Nurhayati', '2025-01-01', 'Januari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(101, '2425/107', 'ID2361', 'Taryono', '2025-01-01', 'Januari', 2025, 0, 515000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(102, '2425/108', 'N136', 'ENNY Kusrini', '2025-01-01', 'Januari', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(103, '2425/109', 'N138', 'ARIEF MULyarto', '2025-01-01', 'Januari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(104, '2425/110', 'N100', 'UMI Kulsum', '2025-01-01', 'Januari', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(105, '2425/111', 'N154', 'KASMURI', '2025-01-01', 'Januari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(106, '2425/112', 'N183', 'OKY Asmarani', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(107, '2425/113', 'N174', 'Moh LASTOMO', '2025-01-01', 'Januari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(108, '2425/114', 'N106', 'M. SUHADI', '2025-01-01', 'Januari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Januari-2025', '2025-01-01 00:00:00'),
(109, '2324/074', 'N012', 'SiAMAN', '2025-02-01', 'Februari', 2025, 0, -3020000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(110, '2425/004', 'N088', 'SUPRIyono', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(111, '2425/007', 'N104', 'Winanto', '2025-02-01', 'Februari', 2025, 0, 1270000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(112, '2425/010', 'N167', 'JOKO Susilo', '2025-02-01', 'Februari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(113, '2425/012', 'N138', 'ARIEF MULyarto', '2025-02-01', 'Februari', 2025, 0, 353000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(114, '2425/026', 'N167', 'JOKO Susilo', '2025-02-01', 'Februari', 2025, 0, 393500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(115, '2425/029', 'N098', 'SuTARTO', '2025-02-01', 'Februari', 2025, 0, 1727500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(116, '2425/033', 'N170', 'RIO Putranto', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(117, '2425/047', 'N128', 'FITRIyadi', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(118, '2425/050', 'N111', 'RUDY Wibowo', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(119, '2425/051', 'N111', 'RUDY Wibowo', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(120, '2425/059', 'N136', 'ENNY Kusrini', '2025-02-01', 'Februari', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(121, '2425/060', 'N141', 'SHOBAH', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(122, '2425/061', 'N088', 'SUPRIyono', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(123, '2425/063', 'N097', 'MARYONO', '2025-02-01', 'Februari', 2025, 0, 517500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(124, '2425/067', 'N104', 'Winanto', '2025-02-01', 'Februari', 2025, 0, 2317500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(125, '2425/069', 'N192', 'Makhsun Usman', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(126, '2425/071', 'N153', 'HANIF M', '2025-02-01', 'Februari', 2025, 0, 118000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(127, '2425/072', 'N151', 'AGUS Setiadi', '2025-02-01', 'Februari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(128, '2425/073', 'N098', 'SuTARTO', '2025-02-01', 'Februari', 2025, 0, 653500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(129, '2425/074', 'N016', 'YAYAN', '2025-02-01', 'Februari', 2025, 0, 490000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(130, '2425/075', 'N135', 'Yohanes DENY Setiaji', '2025-02-01', 'Februari', 2025, 0, 545000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(131, '2425/076', 'N183', 'OKY Asmarani', '2025-02-01', 'Februari', 2025, 0, 805000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(132, '2425/077', 'N154', 'KASMURI', '2025-02-01', 'Februari', 2025, 0, 636000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(133, '2425/078', 'N140', 'DIYAH Novita R', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(134, '2425/079', 'N016', 'YAYAN', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(135, '2425/081', 'N007', 'ALI Sodikin', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(136, '2425/083', 'N097', 'MARYONO', '2025-02-01', 'Februari', 2025, 0, 195500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(137, '2425/084', 'N106', 'M. SUHADI', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(138, '2425/087', 'N174', 'Moh LASTOMO', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(139, '2425/088', 'N078', 'NAJMAH', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(140, '2425/089', 'N038', 'ASHARI', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(141, '2425/092', 'N128', 'FITRIyadi', '2025-02-01', 'Februari', 2025, 0, 345000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(142, '2425/093', 'N007', 'ALI Sodikin', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(143, '2425/094', 'BPU-DD', 'Didik BPU', '2025-02-01', 'Februari', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(144, '2425/095', 'N038', 'ASHARI', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(145, '2425/097', 'N113', 'ALEX', '2025-02-01', 'Februari', 2025, 0, 295000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(146, '2425/098', 'N142', 'EKO Prastianto ', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(147, '2425/099', 'N100', 'UMI Kulsum', '2025-02-01', 'Februari', 2025, 0, 415000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(148, '2425/101', 'N135', 'Yohanes DENY Setiaji', '2025-02-01', 'Februari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(149, '2425/103', 'N140', 'DIYAH Novita R', '2025-02-01', 'Februari', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(150, '2425/105', 'N078', 'NAJMAH', '2025-02-01', 'Februari', 2025, 0, 287500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(151, '2425/106', 'N190', 'Hesti Nurhayati', '2025-02-01', 'Februari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(152, '2425/108', 'N136', 'ENNY Kusrini', '2025-02-01', 'Februari', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(153, '2425/109', 'N138', 'ARIEF MULyarto', '2025-02-01', 'Februari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(154, '2425/110', 'N100', 'UMI Kulsum', '2025-02-01', 'Februari', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(155, '2425/111', 'N154', 'KASMURI', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(156, '2425/112', 'N183', 'OKY Asmarani', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(157, '2425/113', 'N174', 'Moh LASTOMO', '2025-02-01', 'Februari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(158, '2425/114', 'N106', 'M. SUHADI', '2025-02-01', 'Februari', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(159, '2425/115', 'N172', 'SIGIT Riyanto', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(160, '2425/116', 'N115', 'SuHARYANTO', '2025-02-01', 'Februari', 2025, 0, 107500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(161, '2526/001', 'N113', 'ALEX', '2025-02-01', 'Februari', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(162, '2526/002', 'N077', 'VEROnica LB', '2025-02-01', 'Februari', 2025, 0, 515000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(163, '2526/003', 'N160', 'Mat ROHIM', '2025-02-01', 'Februari', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(164, '2526/004', 'N189', 'Hubertus Legar', '2025-02-01', 'Februari', 2025, 0, 350000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Februari-2025', '2025-02-01 00:00:00'),
(165, '2324/074', 'N012', 'SiAMAN', '2025-03-01', 'Maret', 2025, 0, 1500000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(166, '2425/004', 'N088', 'SUPRIyono', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(167, '2425/010', 'N167', 'JOKO Susilo', '2025-03-01', 'Maret', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(168, '2425/012', 'N138', 'ARIEF MULyarto', '2025-03-01', 'Maret', 2025, 0, 353000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(169, '2425/026', 'N167', 'JOKO Susilo', '2025-03-01', 'Maret', 2025, 0, 393500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(170, '2425/047', 'N128', 'FITRIyadi', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(171, '2425/050', 'N111', 'RUDY Wibowo', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(172, '2425/051', 'N111', 'RUDY Wibowo', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(173, '2425/059', 'N136', 'ENNY Kusrini', '2025-03-01', 'Maret', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(174, '2425/060', 'N141', 'SHOBAH', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(175, '2425/061', 'N088', 'SUPRIyono', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(176, '2425/063', 'N097', 'MARYONO', '2025-03-01', 'Maret', 2025, 0, 517500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(177, '2425/064', 'ID1554', 'Ahmad Iksan', '2025-03-01', 'Maret', 2025, 0, 115000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(178, '2425/069', 'N192', 'Makhsun Usman', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(179, '2425/071', 'N153', 'HANIF M', '2025-03-01', 'Maret', 2025, 0, 118000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(180, '2425/072', 'N151', 'AGUS Setiadi', '2025-03-01', 'Maret', 2025, 0, 3090000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(181, '2425/073', 'N098', 'SuTARTO', '2025-03-01', 'Maret', 2025, 0, 653000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(182, '2425/076', 'N183', 'OKY Asmarani', '2025-03-01', 'Maret', 2025, 0, 805000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(183, '2425/077', 'N154', 'KASMURI', '2025-03-01', 'Maret', 2025, 0, 636000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(184, '2425/078', 'N140', 'DIYAH Novita R', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(185, '2425/081', 'N007', 'ALI Sodikin', '2025-03-01', 'Maret', 2025, 0, 2605000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(186, '2425/083', 'N097', 'MARYONO', '2025-03-01', 'Maret', 2025, 0, 195500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(187, '2425/084', 'N106', 'M. SUHADI', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(188, '2425/087', 'N174', 'Moh LASTOMO', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(189, '2425/088', 'N078', 'NAJMAH', '2025-03-01', 'Maret', 2025, 0, 2575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(190, '2425/089', 'N038', 'ASHARI', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(191, '2425/090', 'ID1137', 'Purniawan', '2025-03-01', 'Maret', 2025, 0, 515000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(192, '2425/092', 'N128', 'FITRIyadi', '2025-03-01', 'Maret', 2025, 0, 345000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(193, '2425/093', 'N007', 'ALI Sodikin', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(194, '2425/094', 'BPU-DD', 'Didik BPU', '2025-03-01', 'Maret', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(195, '2425/095', 'N038', 'ASHARI', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(196, '2425/097', 'N113', 'ALEX', '2025-03-01', 'Maret', 2025, 0, 295000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(197, '2425/098', 'N142', 'EKO Prastianto ', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(198, '2425/100', 'ID1582', 'Nur Rokhim', '2025-03-01', 'Maret', 2025, 0, 115000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(199, '2425/101', 'N135', 'Yohanes DENY Setiaji', '2025-03-01', 'Maret', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(200, '2425/103', 'N140', 'DIYAH Novita R', '2025-03-01', 'Maret', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(201, '2425/105', 'N078', 'NAJMAH', '2025-03-01', 'Maret', 2025, 0, 1787500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(202, '2425/106', 'N190', 'Hesti Nurhayati', '2025-03-01', 'Maret', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(203, '2425/108', 'N136', 'ENNY Kusrini', '2025-03-01', 'Maret', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(204, '2425/109', 'N138', 'ARIEF MULyarto', '2025-03-01', 'Maret', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(205, '2425/110', 'N100', 'UMI Kulsum', '2025-03-01', 'Maret', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(206, '2425/111', 'N154', 'KASMURI', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(207, '2425/112', 'N183', 'OKY Asmarani', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(208, '2425/113', 'N174', 'Moh LASTOMO', '2025-03-01', 'Maret', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(209, '2425/114', 'N106', 'M. SUHADI', '2025-03-01', 'Maret', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(210, '2425/115', 'N172', 'SIGIT Riyanto', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(211, '2425/116', 'N115', 'SuHARYANTO', '2025-03-01', 'Maret', 2025, 0, 107500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(212, '2526/001', 'N113', 'ALEX', '2025-03-01', 'Maret', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(213, '2526/002', 'N077', 'VEROnica LB', '2025-03-01', 'Maret', 2025, 0, 515000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(214, '2526/003', 'N160', 'Mat ROHIM', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(215, '2526/004', 'N189', 'Hubertus Legar', '2025-03-01', 'Maret', 2025, 0, 350000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(216, '2526/005', 'N098', 'SuTARTO', '2025-03-01', 'Maret', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(217, '2526/006', 'N104', 'Winanto', '2025-03-01', 'Maret', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(218, '2526/007', 'N100', 'UMI Kulsum', '2025-03-01', 'Maret', 2025, 0, 215000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(219, '2526/008', 'N077', 'VEROnica LB', '2025-03-01', 'Maret', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(220, '2526/009', 'N170', 'RIO Putranto', '2025-03-01', 'Maret', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(221, '2526/010', 'N149', 'ADI GUNawan', '2025-03-01', 'Maret', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'Maret-2025', '2025-03-01 00:00:00'),
(222, '2324/074', 'N012', 'SiAMAN', '2025-04-01', 'April', 2025, 0, 1500000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(223, '2425/004', 'N088', 'SUPRIyono', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(224, '2425/012', 'N138', 'ARIEF MULyarto', '2025-04-01', 'April', 2025, 0, 353000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(225, '2425/026', 'N167', 'JOKO Susilo', '2025-04-01', 'April', 2025, 0, 393500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(226, '2425/047', 'N128', 'FITRIyadi', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(227, '2425/050', 'N111', 'RUDY Wibowo', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(228, '2425/051', 'N111', 'RUDY Wibowo', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(229, '2425/059', 'N136', 'ENNY Kusrini', '2025-04-01', 'April', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(230, '2425/060', 'N141', 'SHOBAH', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(231, '2425/061', 'N088', 'SUPRIyono', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(232, '2425/063', 'N097', 'MARYONO', '2025-04-01', 'April', 2025, 0, 517500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(233, '2425/069', 'N192', 'Makhsun Usman', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(234, '2425/071', 'N153', 'HANIF M', '2025-04-01', 'April', 2025, 0, 118000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(235, '2425/073', 'N098', 'SuTARTO', '2025-04-01', 'April', 2025, 0, 653000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(236, '2425/076', 'N183', 'OKY Asmarani', '2025-04-01', 'April', 2025, 0, 805000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(237, '2425/077', 'N154', 'KASMURI', '2025-04-01', 'April', 2025, 0, 636000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(238, '2425/078', 'N140', 'DIYAH Novita R', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(239, '2425/083', 'N097', 'MARYONO', '2025-04-01', 'April', 2025, 0, 195500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(240, '2425/084', 'N106', 'M. SUHADI', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(241, '2425/087', 'N174', 'Moh LASTOMO', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(242, '2425/089', 'N038', 'ASHARI', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(243, '2425/092', 'N128', 'FITRIyadi', '2025-04-01', 'April', 2025, 0, 345000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(244, '2425/093', 'N007', 'ALI Sodikin', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(245, '2425/095', 'N038', 'ASHARI', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(246, '2425/097', 'N113', 'ALEX', '2025-04-01', 'April', 2025, 0, 295000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(247, '2425/098', 'N142', 'EKO Prastianto ', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(248, '2425/101', 'N135', 'Yohanes DENY Setiaji', '2025-04-01', 'April', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(249, '2425/103', 'N140', 'DIYAH Novita R', '2025-04-01', 'April', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(250, '2425/106', 'N190', 'Hesti Nurhayati', '2025-04-01', 'April', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(251, '2425/108', 'N136', 'ENNY Kusrini', '2025-04-01', 'April', 2025, 0, 460000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(252, '2425/109', 'N138', 'ARIEF MULyarto', '2025-04-01', 'April', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(253, '2425/110', 'N100', 'UMI Kulsum', '2025-04-01', 'April', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(254, '2425/111', 'N154', 'KASMURI', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(255, '2425/112', 'N183', 'OKY Asmarani', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(256, '2425/113', 'N174', 'Moh LASTOMO', '2025-04-01', 'April', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(257, '2425/114', 'N106', 'M. SUHADI', '2025-04-01', 'April', 2025, 0, 690000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(258, '2425/115', 'N172', 'SIGIT Riyanto', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(259, '2425/116', 'N115', 'SuHARYANTO', '2025-04-01', 'April', 2025, 0, 107500.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(260, '2526/001', 'N113', 'ALEX', '2025-04-01', 'April', 2025, 0, 590000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(261, '2526/003', 'N160', 'Mat ROHIM', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(262, '2526/004', 'N189', 'Hubertus Legar', '2025-04-01', 'April', 2025, 0, 350000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(263, '2526/005', 'N098', 'SuTARTO', '2025-04-01', 'April', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(264, '2526/006', 'N104', 'Winanto', '2025-04-01', 'April', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(265, '2526/007', 'N100', 'UMI Kulsum', '2025-04-01', 'April', 2025, 0, 215000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(266, '2526/008', 'N077', 'VEROnica LB', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(267, '2526/009', 'N170', 'RIO Putranto', '2025-04-01', 'April', 2025, 0, 492000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(268, '2526/010', 'N149', 'ADI GUNawan', '2025-04-01', 'April', 2025, 0, 230000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00'),
(269, '2526/011', 'N007', 'ALI Sodikin', '2025-04-01', 'April', 2025, 0, 575000.00, 0.00, 'potong_gaji', 'terbayar', 'Pembayaran Tahun Lalu', 'April-2025', '2025-04-01 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `angsuran_tahun_lalu`
--

CREATE TABLE `angsuran_tahun_lalu` (
  `id_anggota` int(11) NOT NULL,
  `nama_anggota` varchar(100) NOT NULL,
  `no_pinjaman` varchar(50) NOT NULL,
  `pinjaman_sebelumnya` double(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `calender_season`
--

CREATE TABLE `calender_season` (
  `id` int(11) NOT NULL,
  `month` varchar(25) NOT NULL,
  `year` int(11) NOT NULL,
  `status` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `calender_season`
--

INSERT INTO `calender_season` (`id`, `month`, `year`, `status`) VALUES
(1, 'December ', 2024, 'Open'),
(2, 'January', 2025, 'Close'),
(3, 'February', 2025, 'Close'),
(4, 'March', 2025, 'Close'),
(5, 'April', 2025, 'Close'),
(6, 'May', 2025, 'Close'),
(7, 'June', 2025, 'Close'),
(8, 'July', 2025, 'Close'),
(9, 'August', 2025, 'Close'),
(10, 'September', 2025, 'Close'),
(11, 'October', 2025, 'Close'),
(12, 'November', 2025, 'Close'),
(13, 'December', 2025, 'Close'),
(14, 'January', 2025, 'Close'),
(15, 'February', 2025, 'Close'),
(16, 'March', 2025, 'Close'),
(17, 'April', 2025, 'Close'),
(18, 'May', 2025, 'Close');

-- --------------------------------------------------------

--
-- Table structure for table `denda`
--

CREATE TABLE `denda` (
  `id_denda` varchar(64) NOT NULL,
  `id_angsuran_dari_tabel_angsuran` varchar(50) NOT NULL,
  `id_anggota` varchar(15) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `id_pinjaman` varchar(64) NOT NULL,
  `no_pinjaman` varchar(225) NOT NULL,
  `jumlah_denda` double NOT NULL,
  `tanggal` date NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `denda`
--

INSERT INTO `denda` (`id_denda`, `id_angsuran_dari_tabel_angsuran`, `id_anggota`, `nama`, `id_pinjaman`, `no_pinjaman`, `jumlah_denda`, `tanggal`, `timestamp`) VALUES
('6479b4596883e', '', '', '', '6479b407c31b3', '2223/111', 30000, '2023-06-02', '2023-06-02 09:20:31'),
('6479b708a435f', '', '', '', '6479b407c31b3', '2223/111', 100000, '2023-02-02', '2023-06-02 09:33:17'),
('6479b76e34340', '', '', '', '6479b407c31b3', '2223/111', 60000, '2023-07-02', '2023-06-02 09:33:55'),
('6479d1b0a1a8e', '', 'N003', '', '6468c766609cd', '2223/130', 12, '2006-02-23', '2023-06-02 11:25:39'),
('6479d1eca3fc9', '', 'N053', '', '6468cac849f16', '2324/009', 60000, '2006-02-23', '2023-06-02 11:26:40'),
('6479d27acd81b', '', 'N003', 'NUR Solikin', '6479bba9567c0', '2223/114', 223232, '2006-02-23', '2023-06-02 11:29:01'),
('6479ec695645b', '', 'N003', '', '6468c766609cd', '2223/130', 12, '2006-02-23', '2023-06-02 13:19:39'),
('66a2c59784dce', '', 'N170', 'RIO Putranto', '66955c5d6f8ea', '2223/115', 222, '0000-00-00', '2024-07-25 21:37:29'),
('66a2c5b1b9eba', '', 'N170', 'RIO Putranto', '66955c5d6f8ea', '2223/115', 111, '0000-00-00', '2024-07-25 21:37:56'),
('66a2c60a8d7f0', '', 'N007', 'ALI Sodikin', '66a2abff52286', '2223/118', 23232, '0000-00-00', '2024-07-25 21:39:25'),
('66a2c61a7a461', '', 'N007', 'ALI Sodikin', '66a2abff52286', '2223/118', 2323, '0000-00-00', '2024-07-25 21:39:40'),
('66a2c62342a39', '', 'N007', 'ALI Sodikin', '66a2abff52286', '2223/118', 1, '0000-00-00', '2024-07-25 21:39:48'),
('66a2c62a188ed', '', 'N007', 'ALI Sodikin', '66a2abff52286', '2223/118', 111111111111, '0000-00-00', '2024-07-25 21:39:58'),
('66a2c8865befc', '', 'N007', 'ALI Sodikin', '66a2abff52286', '2223/118', 23, '2024-07-01', '2024-07-25 21:50:08'),
('66a2c89c68df6', '', 'N003', 'NUR Solikin', '66a2be592bed3', '2223/120', 23, '2024-07-01', '2024-07-25 21:50:23'),
('66a2c8aaf3763', '', 'N003', 'NUR Solikin', '66a2be592bed3', '2223/120', 22222, '2024-07-01', '2024-07-25 21:50:38'),
('66a6268cc9d31', '', 'N170', 'RIO Putranto', '66955c5d6f8ea', '2223/115', 5000, '2024-07-28', '2024-07-28 11:08:07'),
('66a63d938c1b0', '', 'N170', 'RIO Putranto', '66955c5d6f8ea', '2223/115', 55555, '2024-07-28', '2024-07-28 12:46:11'),
('66a63eee34de9', '', 'N170', 'RIO Putranto', '66955c5d6f8ea', '2223/115', 11111, '2024-08-30', '2024-07-28 13:03:12'),
('66a63effe08f9', '', 'N170', 'RIO Putranto', '66955c5d6f8ea', '2223/115', 33333, '2024-08-30', '2024-07-28 13:02:54'),
('66a645c912b12', '', 'N003', 'NUR Solikin', '66a2bdb6d20b4', '2223/119', 2222, '2024-07-28', '2024-07-28 13:21:13'),
('66a645e2b8990', '', 'N170', 'RIO Putranto', '66a5e3ab1001b', '2223/125', 1, '2024-07-28', '2024-07-28 13:21:38'),
('66a647258182f', '', 'N003', 'NUR Solikin', '66a2bdb6d20b4', '2223/119', 1, '2024-07-28', '2024-07-28 13:27:01'),
('66a6473276a67', '', 'N003', 'NUR Solikin', '66a2bdb6d20b4', '2223/119', 1, '2024-07-28', '2024-07-28 13:27:14');

-- --------------------------------------------------------

--
-- Table structure for table `denda2`
--

CREATE TABLE `denda2` (
  `id_denda` varchar(64) NOT NULL,
  `id_angsuran_dari_tabel_angsuran` varchar(50) NOT NULL,
  `id_anggota` varchar(15) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `id_pinjaman` varchar(64) NOT NULL,
  `no_pinjaman` varchar(225) NOT NULL,
  `jumlah_denda` double NOT NULL,
  `tanggal` date NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `denda2`
--

INSERT INTO `denda2` (`id_denda`, `id_angsuran_dari_tabel_angsuran`, `id_anggota`, `nama`, `id_pinjaman`, `no_pinjaman`, `jumlah_denda`, `tanggal`, `timestamp`) VALUES
('66a628ff448b9', '', 'N003', 'NUR Solikin', '66a2bdb6d20b4', '2223/119', 888, '2024-09-28', '2024-07-28 13:40:13'),
('66a6475833893', '', 'N003', 'NUR Solikin', '66a2bdb6d20b4', '2223/119', 1, '2024-07-28', '2024-07-28 13:27:52');

-- --------------------------------------------------------

--
-- Table structure for table `denda3`
--

CREATE TABLE `denda3` (
  `id_denda` varchar(64) NOT NULL,
  `id_angsuran_dari_tabel_angsuran` varchar(50) NOT NULL,
  `id_anggota` varchar(15) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `id_pinjaman` varchar(64) NOT NULL,
  `no_pinjaman` varchar(225) NOT NULL,
  `jumlah_denda` double NOT NULL,
  `tanggal` date NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `denda3`
--

INSERT INTO `denda3` (`id_denda`, `id_angsuran_dari_tabel_angsuran`, `id_anggota`, `nama`, `id_pinjaman`, `no_pinjaman`, `jumlah_denda`, `tanggal`, `timestamp`) VALUES
('66a650ed4b3dc', '', 'N067', 'PURniawan', '66a5e83c49951', '2223/129', 1, '2024-07-28', '2024-07-28 14:08:45'),
('66a65164534fa', '', 'N065', 'Siti NGATIJAH', '66a6152637980', '2223/132', 1, '2024-08-31', '2024-07-28 14:10:44');

-- --------------------------------------------------------

--
-- Table structure for table `master_tabungan_sukarela`
--

CREATE TABLE `master_tabungan_sukarela` (
  `id_anggota` varchar(50) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tabungan_sukarela` double NOT NULL,
  `bunga` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `master_tabungan_sukarela`
--

INSERT INTO `master_tabungan_sukarela` (`id_anggota`, `nama`, `tabungan_sukarela`, `bunga`) VALUES
('N007', 'ALI Sodikin', 6218756, 0),
('N012', 'SiAMAN', -1728512, 0),
('N016', 'YAYAN', -3411496, 0),
('N038', 'ASHARI', -2944444, 0),
('N053', 'DARYO Wanda', 4963637, 0),
('N065', 'Siti NGATIJAH', 314576, 0),
('N067', 'PURniawan', -923865, 0),
('N077', 'VEROnica LB', 202553, 0),
('N078', 'NAJMAH', 76810, 0),
('N082', 'MISBAHuddin', 8322869, 0),
('N088', 'SUPRIyono', 164390, 0),
('N097', 'MARYONO', -7666222, 0),
('N098', 'SuTARTO', 163838, 0),
('N100', 'UMI Kulsum', 81977, 0),
('N104', 'Winanto', 31229, 0),
('N106', 'M. SUHADI', -544239, 0),
('N109', 'JUMENO', 166946, 0),
('N111', 'RUDY Wibowo', 163973, 0),
('N112', 'JURjani', 2090869, 0),
('N113', 'ALEX', 170781, 0),
('N115', 'SuHARYANTO', 833271, 0),
('N119', 'Edi SALMAN', 145761, 0),
('N125', 'USAMAH', 562725, 0),
('N128', 'FITRIyadi', 129256, 0),
('N129', 'SULKANI', -492661, 0),
('N135', 'Yohanes DENY Setiaji', 164536, 0),
('N136', 'ENNY Kusrini', -496949, 0),
('N138', 'ARIEF MULyarto', -373182, 0),
('N140', 'DIYAH Novita R', 214979, 0),
('N141', 'SHOBAH', 1664612, 0),
('N142', 'EKO Prastianto ', 204569, 0),
('N144', 'Kuncoro ADHI', -1462161, 0),
('N145', 'MAHMUD', 4118670, 0),
('N149', 'ADI GUNawan', 2493148, 0),
('N151', 'AGUS Setiadi', -7495359, 0),
('N153', 'HANIF M', 165529, 0),
('N154', 'KASMURI', 620216, 0),
('N158', 'SarMONAh', -266526, 0),
('N160', 'Mat ROHIM', 163672, 0),
('N162', 'Muharjanto S (TOTOK)', 831679, 0),
('N167', 'JOKO Susilo', 163720, 0),
('N170', 'RIO Putranto', 843368, 0),
('N172', 'SIGIT Riyanto', 224690, 0),
('N174', 'Moh LASTOMO', 177904, 0),
('N183', 'OKY Asmarani', 950917, 0),
('N184', 'ERI Ningsih', -1230232, 0),
('N185', 'SarDJONO Dwi P', -1027584, 0),
('N186', 'Rhuni A Puput', 1632163, 0),
('N189', 'Hubertus Legar', 416268, 0),
('N190', 'Hesti Nurhayati', 101716, 0),
('N191', 'Imam Rofi\'i', 0, 0),
('NRHS', 'ROHIS', 1706763, 0),
('JSEMS', 'Modal Cadangan', 930880, 0),
('JSBRG', 'Modal Cadangan', 242391, 0),
('JSBRG-YL', 'Modal Cadangan', 1202707, 0),
('DNSS', 'DANA SOSIAL', -1904, 0),
('KS-RHY', 'MOD Rohaye', 324063, 0),
('CAD', 'Modal Cadangan', -1904, 0),
('HPCL', 'Happy Club\'s', 777279, 3886),
('DSCL', 'Design club\'s', 1141167, 5706),
('ID2033', 'Septi', 1268166, 6341);

-- --------------------------------------------------------

--
-- Table structure for table `master_tabungan_tetap`
--

CREATE TABLE `master_tabungan_tetap` (
  `id_anggota` varchar(50) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `tabungan_tetap` double NOT NULL,
  `bunga` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `master_tabungan_tetap`
--

INSERT INTO `master_tabungan_tetap` (`id_anggota`, `nama`, `tabungan_tetap`, `bunga`) VALUES
('N007', 'ALI Sodikin', 656848.48525, 3284.242426),
('N012', 'SiAMAN', 777602.254753, 3888.011274),
('N016', 'YAYAN', 2584243.951629, 12921.219758),
('N038', 'ASHARI', 3606941.285168, 18034.706426),
('N053', 'DARYO Wanda', 2939236.191682, 14696.180958),
('N065', 'Siti NGATIJAH', 2480785.558194, 12403.927791),
('N067', 'PURniawan', 2059202.524488, 10296.012622),
('N077', 'VEROnica LB', 1404585.493056, 7022.927465),
('N078', 'NAJMAH', 500366.732393, 2501.833662),
('N082', 'MISBAHuddin', 1098061.701256, 5490.308506),
('N088', 'SUPRIyono', 2166868.860242, 10834.344301),
('N097', 'MARYONO', 947589.770845, 4737.948854),
('N098', 'SuTARTO', 1995336.682554, 9976.683413),
('N100', 'UMI Kulsum', 1765323.870615, 8826.619353),
('N104', 'Winanto', 1997158.481666, 9985.792408),
('N106', 'M. SUHADI', 1936308.083511, 9681.540418),
('N109', 'JUMENO', 1906792.268952, 9533.961345),
('N111', 'RUDY Wibowo', 1906792.268952, 9533.961345),
('N112', 'JURjani', 1906792.268952, 9533.961345),
('N113', 'ALEX', 1899413.820325, 9497.069102),
('N115', 'SuHARYANTO', 1892035.371698, 9460.176858),
('N119', 'Edi SALMAN', 419098.678863, 2095.493394),
('N125', 'USAMAH', 1650378.447262, 8251.892236),
('N128', 'FITRIyadi', 1871719.804878, 9358.599024),
('N129', 'SULKANI', 1825626.303978, 9128.13152),
('N135', 'Yohanes DENY Setiaji', 1110175.204014, 5550.87602),
('N136', 'ENNY Kusrini', 1649961.466008, 8249.80733),
('N138', 'ARIEF MULyarto', 480438.178844, 2402.190894),
('N140', 'DIYAH Novita R', 1574577.038732, 7872.885194),
('N141', 'SHOBAH', 1614115.39277, 8070.576964),
('N142', 'EKO Prastianto ', 626385.769232, 3131.928846),
('N144', 'Kuncoro ADHI', 1609269.438836, 8046.347194),
('N145', 'MAHMUD', 1636312.858211, 8181.564291),
('N149', 'ADI GUNawan', 1351249.912496, 6756.249562),
('N151', 'AGUS Setiadi', 1204841.406822, 6024.207034),
('N153', 'HANIF M', 1049289.874322, 5246.449372),
('N154', 'KASMURI', 1091545.664457, 5457.728322),
('N158', 'SarMONAh', 1071795.781623, 5358.978908),
('N160', 'Mat ROHIM', 1052045.898789, 5260.229494),
('N162', 'Muharjanto S (TOTOK)', 1032297.02598, 5161.48513),
('N167', 'JOKO Susilo', 838060.432375, 4190.302162),
('N170', 'RIO Putranto', 755806.746505, 3779.033733),
('N172', 'SIGIT Riyanto', 592290.045929, 2961.45023),
('N174', 'Moh LASTOMO', 706453.322953, 3532.266615),
('N183', 'OKY Asmarani', 258162.877365, 1290.814387),
('N184', 'ERI Ningsih', 222696.287538, 1113.481438),
('N185', 'SarDJONO Dwi P', 222696.287538, 1113.481438),
('N186', 'Rhuni A Puput', 189268.220194, 946.341101),
('N189', 'Hubertus Legar', 60108.279506, 300.541398),
('N190', 'Hesti Nurhayati', 26287.178507, 131.435893),
('N189', 'Hubertus Legar', 60108.279506, 300.541398);

-- --------------------------------------------------------

--
-- Table structure for table `month`
--

CREATE TABLE `month` (
  `nomer` int(11) NOT NULL,
  `month` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `month`
--

INSERT INTO `month` (`nomer`, `month`) VALUES
(1, '2023-06-01'),
(2, '2024-07-01');

-- --------------------------------------------------------

--
-- Table structure for table `number_sequence`
--

CREATE TABLE `number_sequence` (
  `keterangan` varchar(30) NOT NULL,
  `nomer` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `number_sequence`
--

INSERT INTO `number_sequence` (`keterangan`, `nomer`) VALUES
('season', '2223'),
('pinjaman', '145');

-- --------------------------------------------------------

--
-- Table structure for table `pasangan`
--

CREATE TABLE `pasangan` (
  `id_pasangan` int(11) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama_pasangan` varchar(225) NOT NULL,
  `pekerjaan` varchar(225) NOT NULL,
  `alamat` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id_pegawai` varchar(64) NOT NULL,
  `nik` varchar(225) NOT NULL,
  `nama` varchar(225) NOT NULL,
  `alamat` text NOT NULL,
  `nohp` bigint(225) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id_pegawai`, `nik`, `nama`, `alamat`, `nohp`) VALUES
('5ce5259b11686', '142410101039', 'Ino Galwargan', 'Jl Made Dadi No 13 Lamongan', 81253708899),
('5ce525c33a6df', '142410101037', 'Rozha aulya Nurvianti', 'Jl Salak 2 No 15, Patrang, Kab. Jember', 81278909865),
('5ce52601bf6eb', '142410101038', 'Khasanul Alfiani', 'Jl Blimbing Gg IV no 16, Kec. Genteng, Kab. Banyuwangi', 87990187298),
('5ce55366393e1', '1424001', 'Gunawan Asmeda ', 'Jl Durian Runtuh No 16, Lamongan', 81253709129),
('5ce55366393e8', '1424002', 'Andika Nanda', 'Lamongan Jawa Timur', 81456789098),
('5ce55366393e9', '1424003', 'Anriko Chiesa', 'Lamongan Jawa Timur', 81456789098);

-- --------------------------------------------------------

--
-- Table structure for table `penangguhan`
--

CREATE TABLE `penangguhan` (
  `id_penangguhan` varchar(25) NOT NULL,
  `id_simpanan` varchar(25) NOT NULL,
  `id_anggota` varchar(10) NOT NULL,
  `nama` varchar(35) NOT NULL,
  `jumlah` double NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pinjaman`
--

CREATE TABLE `pinjaman` (
  `id_pinjaman` int(11) NOT NULL,
  `no_pinjaman` varchar(20) NOT NULL,
  `nama_anggota` varchar(100) NOT NULL,
  `id_anggota` varchar(11) DEFAULT NULL,
  `jumlah_pinjaman` decimal(15,2) DEFAULT NULL,
  `tenor` int(11) DEFAULT NULL,
  `bunga` decimal(5,2) DEFAULT NULL,
  `biaya_admin` decimal(15,2) DEFAULT NULL,
  `angsuran_bulanan` decimal(15,2) DEFAULT NULL,
  `status` enum('aktif','lunas') DEFAULT 'aktif',
  `approval_status` varchar(25) NOT NULL,
  `catatan` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `bulan` varchar(20) NOT NULL,
  `tahun` int(11) NOT NULL,
  `tanggal_approval` date NOT NULL,
  `tanggal_keluar_pinjaman` date NOT NULL,
  `nomer_kuitansi_pengeluaran_uang` varchar(30) NOT NULL,
  `cara_pencairan` varchar(50) NOT NULL,
  `rekening_tujuan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pinjaman`
--

INSERT INTO `pinjaman` (`id_pinjaman`, `no_pinjaman`, `nama_anggota`, `id_anggota`, `jumlah_pinjaman`, `tenor`, `bunga`, `biaya_admin`, `angsuran_bulanan`, `status`, `approval_status`, `catatan`, `created_at`, `bulan`, `tahun`, `tanggal_approval`, `tanggal_keluar_pinjaman`, `nomer_kuitansi_pengeluaran_uang`, `cara_pencairan`, `rekening_tujuan`) VALUES
(1, '2324/074', 'SiAMAN', 'N012', 6000000.00, 6, 9.00, 540000.00, 1090000.00, '', '', 'Pinj ke1', '2023-07-01 00:00:00', 'Juli', 2023, '2023-07-01', '2023-07-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(2, '2324/098', 'SIGIT Riyanto', 'N172', 5000000.00, 14, 21.00, 1050000.00, 432142.86, '', '', 'Pinj ke1', '2023-10-01 00:00:00', 'Oktober', 2023, '2023-10-01', '2023-10-01', '', 'Transfer', ' '),
(3, '2425/004', 'SUPRIyono', 'N088', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2024-01-01 00:00:00', 'Januari', 2024, '2024-01-01', '2024-01-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(4, '2425/007', 'Winanto', 'N104', 7000000.00, 11, 16.50, 1155000.00, 741363.64, '', '', 'Pinj ke1', '2024-01-01 00:00:00', 'Januari', 2024, '2024-01-01', '2024-01-01', '', 'Transfer', ' '),
(5, '2425/008', 'MARYONO', 'N097', 6000000.00, 18, 27.00, 1620000.00, 423333.33, '', '', 'Pinj ke1', '2024-01-01 00:00:00', 'Januari', 2024, '2024-01-01', '2024-01-01', '', 'Transfer', ' '),
(6, '2425/010', 'JOKO Susilo', 'N167', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke1', '2024-01-01 00:00:00', 'Januari', 2024, '2024-01-01', '2024-01-01', '', 'Transfer', ' '),
(7, '2425/012', 'ARIEF MULyarto', 'N138', 5000000.00, 18, 27.00, 1350000.00, 352777.78, '', '', 'Pinj ke1', '2024-01-01 00:00:00', 'Januari', 2024, '2024-01-01', '2024-01-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(8, '2425/020', 'EKO Prastianto ', 'N142', 2000000.00, 10, 15.00, 300000.00, 230000.00, '', '', 'Pinj ke1', '2024-02-01 00:00:00', 'Februari', 2024, '2024-02-01', '2024-02-01', '', 'Transfer', ' '),
(9, '2425/026', 'JOKO Susilo', 'N167', 4000000.00, 12, 18.00, 720000.00, 393333.33, '', '', 'Pinj ke2', '2024-02-01 00:00:00', 'Februari', 2024, '2024-02-01', '2024-02-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(10, '2425/029', 'SuTARTO', 'N098', 4000000.00, 8, 12.00, 480000.00, 560000.00, '', '', 'Pinj ke1', '2024-02-01 00:00:00', 'Februari', 2024, '2024-02-01', '2024-02-01', '', 'Transfer', ' '),
(11, '2425/033', 'RIO Putranto', 'N170', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke1', '2024-03-01 00:00:00', 'Maret', 2024, '2024-03-01', '2024-03-01', '', 'Transfer', ' '),
(12, '2425/037', 'SiAMAN', 'N012', 7770000.00, 14, 21.00, 1631700.00, 671550.00, '', '', 'Pinj ke2', '2024-04-01 00:00:00', 'April', 2024, '2024-04-01', '2024-04-01', '', 'Transfer', ' '),
(13, '2425/047', 'FITRIyadi', 'N128', 5000000.00, 9, 13.50, 675000.00, 630555.56, '', '', 'Pinj ke1', '2024-05-01 00:00:00', 'Mei', 2024, '2024-05-01', '2024-05-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(14, '2425/049', 'ALEX', 'N113', 6000000.00, 7, 10.50, 630000.00, 947142.86, '', '', 'Pinj ke1', '2024-05-01 00:00:00', 'Mei', 2024, '2024-05-01', '2024-05-01', '', 'Transfer', ' '),
(15, '2425/050', 'RUDY Wibowo', 'N111', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2024-05-01 00:00:00', 'Mei', 2024, '2024-05-01', '2024-05-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(16, '2425/051', 'RUDY Wibowo', 'N111', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke2', '2024-05-01 00:00:00', 'Mei', 2024, '2024-05-01', '2024-05-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(17, '2425/059', 'ENNY Kusrini', 'N136', 5000000.00, 12, 18.00, 900000.00, 491666.67, '', '', 'Pinj ke1', '2024-05-01 00:00:00', 'Mei', 2024, '2024-05-01', '2024-05-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(18, '2425/060', 'SHOBAH', 'N141', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(19, '2425/061', 'SUPRIyono', 'N088', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke2', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(20, '2425/062', 'Hubertus Legar', 'N189', 2000000.00, 6, 9.00, 180000.00, 363333.33, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', '', 'Transfer', ' '),
(21, '2425/063', 'MARYONO', 'N097', 4500000.00, 5, 7.50, 337500.00, 967500.00, '', '', 'Pinj ke2', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(22, '2425/064', 'Ahmad Iksan', 'ID1554', 1000000.00, 10, 15.00, 150000.00, 115000.00, '', '', 'Pinj ke1', '2024-05-01 00:00:00', 'Mei', 2024, '2024-05-01', '2024-05-01', '', 'Transfer', ' '),
(23, '2425/067', 'Winanto', 'N104', 4500000.00, 7, 10.50, 472500.00, 710357.14, '', '', 'Pinj ke2', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', '', 'Transfer', ' '),
(24, '2425/069', 'Makhsun Usman', 'N192', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(25, '2425/071', 'HANIF M', 'N153', 1200000.00, 9, 13.50, 162000.00, 151333.33, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(26, '2425/072', 'AGUS Setiadi', 'N151', 6000000.00, 7, 10.50, 630000.00, 947142.86, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', '', 'Transfer', ' '),
(27, '2425/073', 'SuTARTO', 'N098', 8000000.00, 15, 22.50, 1800000.00, 653333.33, '', '', 'Pinj ke2', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(28, '2425/074', 'YAYAN', 'N016', 6000000.00, 15, 22.50, 1350000.00, 490000.00, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', '', 'Transfer', ' '),
(29, '2425/075', 'Yohanes DENY Setiaji', 'N135', 3000000.00, 6, 9.00, 270000.00, 545000.00, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', '', 'Transfer', ' '),
(30, '2425/076', 'OKY Asmarani', 'N183', 7000000.00, 10, 15.00, 1050000.00, 805000.00, '', '', 'Pinj ke1', '2024-06-01 00:00:00', 'Juni', 2024, '2024-06-01', '2024-06-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(31, '2425/077', 'KASMURI', 'N154', 3500000.00, 6, 9.00, 315000.00, 635833.33, '', '', 'Pinj ke1', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(32, '2425/078', 'DIYAH Novita R', 'N140', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(33, '2425/079', 'YAYAN', 'N016', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke2', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', '', 'Transfer', ' '),
(34, '2425/081', 'ALI Sodikin', 'N007', 6000000.00, 7, 10.50, 630000.00, 947142.86, '', '', 'Pinj ke1', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', '', 'Transfer', ' '),
(35, '2425/083', 'MARYONO', 'N097', 1700000.00, 10, 15.00, 255000.00, 195500.00, '', '', 'Pinj ke3', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(36, '2425/084', 'M. SUHADI', 'N106', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(37, '2425/086', 'KASdianto', 'ID0266', 2500000.00, 4, 6.00, 150000.00, 662500.00, '', '', 'Pinj ke1', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', '', 'Transfer', ' '),
(38, '2425/087', 'Moh LASTOMO', 'N174', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke1', '2024-07-01 00:00:00', 'Juli', 2024, '2024-07-01', '2024-07-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(39, '2425/088', 'NAJMAH', 'N078', 5000000.00, 6, 9.00, 450000.00, 908333.33, '', '', 'Pinj ke1', '2024-08-01 00:00:00', 'Agustus', 2024, '2024-08-01', '2024-08-01', 'LNS', 'Transfer', ' '),
(40, '2425/089', 'ASHARI', 'N038', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2024-08-01 00:00:00', 'Agustus', 2024, '2024-08-01', '2024-08-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(41, '2425/090', 'Purniawan', 'ID1137', 1000000.00, 2, 3.00, 30000.00, 515000.00, '', '', 'Pinj ke1', '2024-08-01 00:00:00', 'Agustus', 2024, '2024-08-01', '2024-08-01', '', 'Transfer', ' '),
(42, '2425/092', 'FITRIyadi', 'N128', 3000000.00, 10, 15.00, 450000.00, 345000.00, '', '', 'Pinj ke2', '2024-08-01 00:00:00', 'Agustus', 2024, '2024-08-01', '2024-08-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(43, '2425/093', 'ALI Sodikin', 'N007', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke2', '2024-08-01 00:00:00', 'Agustus', 2024, '2024-08-01', '2024-08-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(44, '2425/094', 'Didik BPU', 'BPU-DD', 2000000.00, 10, 15.00, 300000.00, 230000.00, '', '', 'Pinj ke1', '2024-08-01 00:00:00', 'Agustus', 2024, '2024-08-01', '2024-08-01', 'BL', 'Transfer', ' '),
(45, '2425/095', 'ASHARI', 'N038', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke2', '2024-10-01 00:00:00', 'Oktober', 2024, '2024-10-01', '2024-10-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(46, '2425/097', 'ALEX', 'N113', 3000000.00, 12, 18.00, 540000.00, 295000.00, '', '', 'Pinj ke2', '2024-10-01 00:00:00', 'Oktober', 2024, '2024-10-01', '2024-10-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(47, '2425/098', 'EKO Prastianto ', 'N142', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke2', '2024-10-01 00:00:00', 'Oktober', 2024, '2024-10-01', '2024-10-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(48, '2425/099', 'UMI Kulsum', 'N100', 1000000.00, 4, 6.00, 60000.00, 265000.00, '', '', 'Pinj ke1', '2024-10-01 00:00:00', 'Oktober', 2024, '2024-10-01', '2024-10-01', '', 'Transfer', ' '),
(49, '2425/100', 'Nur Rokhim', 'ID1582', 1000000.00, 10, 15.00, 150000.00, 115000.00, '', '', 'Pinj ke1', '2024-10-01 00:00:00', 'Oktober', 2024, '2024-10-01', '2024-10-01', '', 'Transfer', ' '),
(50, '2425/101', 'Yohanes DENY Setiaji', 'N135', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke2', '2024-10-01 00:00:00', 'Oktober', 2024, '2024-10-01', '2024-10-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(51, '2425/103', 'DIYAH Novita R', 'N140', 4000000.00, 10, 15.00, 600000.00, 460000.00, '', '', 'Pinj ke2', '2024-11-01 00:00:00', 'November', 2024, '2024-11-01', '2024-11-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(52, '2425/105', 'NAJMAH', 'N078', 2500000.00, 4, 6.00, 150000.00, 662500.00, '', '', 'Pinj ke2', '2024-11-01 00:00:00', 'November', 2024, '2024-11-01', '2024-11-01', 'LNS', 'Transfer', ' '),
(53, '2425/106', 'Hesti Nurhayati', 'N190', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke1', '2024-11-01 00:00:00', 'November', 2024, '2024-11-01', '2024-11-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(54, '2425/107', 'Taryono', 'ID2361', 1000000.00, 2, 3.00, 30000.00, 515000.00, '', '', 'Pinj ke1', '2024-11-01 00:00:00', 'November', 2024, '2024-11-01', '2024-11-01', '', 'Transfer', ' '),
(55, '2425/108', 'ENNY Kusrini', 'N136', 4000000.00, 10, 15.00, 600000.00, 460000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(56, '2425/109', 'ARIEF MULyarto', 'N138', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(57, '2425/110', 'UMI Kulsum', 'N100', 2000000.00, 10, 15.00, 300000.00, 230000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(58, '2425/111', 'KASMURI', 'N154', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(59, '2425/112', 'OKY Asmarani', 'N183', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(60, '2425/113', 'Moh LASTOMO', 'N174', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(61, '2425/114', 'M. SUHADI', 'N106', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(62, '2425/115', 'SIGIT Riyanto', 'N172', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke2', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(63, '2425/116', 'SuHARYANTO', 'N115', 500000.00, 5, 7.50, 37500.00, 107500.00, '', '', 'Pinj ke1', '2024-12-01 00:00:00', 'Desember', 2024, '2024-12-01', '2024-12-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(64, '2526/001', 'ALEX', 'N113', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke3', '2025-01-01 00:00:00', 'Januari', 2025, '2025-01-01', '2025-01-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(65, '2526/002', 'VEROnica LB', 'N077', 1000000.00, 2, 3.00, 30000.00, 515000.00, '', '', 'Pinj ke1', '2025-01-01 00:00:00', 'Januari', 2025, '2025-01-01', '2025-01-01', '', 'Transfer', ' '),
(66, '2526/003', 'Mat ROHIM', 'N160', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke1', '2025-01-01 00:00:00', 'Januari', 2025, '2025-01-01', '2025-01-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(67, '2526/004', 'Hubertus Legar', 'N189', 2500000.00, 8, 12.00, 300000.00, 350000.00, '', '', 'Pinj ke2', '2025-01-01 00:00:00', 'Januari', 2025, '2025-01-01', '2025-01-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(68, '2526/005', 'SuTARTO', 'N098', 5000000.00, 12, 18.00, 900000.00, 491666.67, '', '', 'Pinj ke3', '2025-02-01 00:00:00', 'Februari', 2025, '2025-02-01', '2025-02-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(69, '2526/006', 'Winanto', 'N104', 5000000.00, 12, 18.00, 900000.00, 491666.67, '', '', 'Pinj ke3', '2025-02-01 00:00:00', 'Februari', 2025, '2025-02-01', '2025-02-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(70, '2526/007', 'UMI Kulsum', 'N100', 1000000.00, 5, 7.50, 75000.00, 215000.00, '', '', 'Pinj ke3', '2025-02-01 00:00:00', 'Februari', 2025, '2025-02-01', '2025-02-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(71, '2526/008', 'VEROnica LB', 'N077', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke2', '2025-02-01 00:00:00', 'Februari', 2025, '2025-02-01', '2025-02-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(72, '2526/009', 'RIO Putranto', 'N170', 5000000.00, 12, 18.00, 900000.00, 491666.67, '', '', 'Pinj ke2', '2025-02-01 00:00:00', 'Februari', 2025, '2025-02-01', '2025-02-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(73, '2526/010', 'ADI GUNawan', 'N149', 2000000.00, 10, 15.00, 300000.00, 230000.00, '', '', 'Pinj ke1', '2025-02-01 00:00:00', 'Februari', 2025, '2025-02-01', '2025-02-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(74, '2526/011', 'ALI Sodikin', 'N007', 5000000.00, 10, 15.00, 750000.00, 575000.00, '', '', 'Pinj ke3', '2025-03-01 00:00:00', 'Maret', 2025, '2025-03-01', '2025-03-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(75, '2526/012', 'AGUS Setiadi', 'N151', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke2', '2025-03-01 00:00:00', 'Maret', 2025, '2025-03-01', '2025-03-01', '', 'Transfer', ' '),
(76, '2526/013', 'DARYO Wanda', 'N053', 5000000.00, 1, 1.50, 75000.00, 5075000.00, '', '', 'Pinj ke1', '2025-03-01 00:00:00', 'Maret', 2025, '2025-03-01', '2025-03-01', 'POT. gj PEB, 25', 'Transfer', ' '),
(77, '2526/014', 'ERI Ningsih', 'N184', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke1', '2025-04-01 00:00:00', 'April', 2025, '2025-04-01', '2025-04-01', '', 'Transfer', ' '),
(78, '2526/015', 'MARYONO', 'N097', 6000000.00, 12, 18.00, 1080000.00, 590000.00, '', '', 'Pinj ke4', '2025-04-01 00:00:00', 'April', 2025, '2025-04-01', '2025-04-01', '', 'Transfer', ' '),
(79, '2526/016', 'VEROnica LB', 'N077', 6000000.00, 10, 15.00, 900000.00, 690000.00, '', '', 'Pinj ke3', '2025-04-01 00:00:00', 'April', 2025, '2025-04-01', '2025-04-01', '', 'Transfer', ' '),
(80, '2526/017', 'FITRIyadi', 'N128', 4000000.00, 10, 15.00, 600000.00, 460000.00, '', '', 'Pinj ke3', '2025-04-01 00:00:00', 'April', 2025, '2025-04-01', '2025-04-01', '', 'Transfer', ' '),
(81, '2526/018', 'HANIF M', 'N153', 2000000.00, 12, 18.00, 360000.00, 196666.67, '', '', 'Pinj ke2', '2025-04-01 00:00:00', 'April', 2025, '2025-04-01', '2025-04-01', '', 'Transfer', ' '),
(82, '2526/019', 'Rhuni A Puput', 'N186', 1000000.00, 2, 3.00, 30000.00, 515000.00, '', '', 'Pinj ke1', '2025-04-01 00:00:00', 'April', 2025, '2025-04-01', '2025-04-01', '', 'Transfer', ' ');

-- --------------------------------------------------------

--
-- Table structure for table `simpanan_hari_raya`
--

CREATE TABLE `simpanan_hari_raya` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `jumlah` double NOT NULL,
  `tanggal_dibayar` date NOT NULL,
  `created_date` date NOT NULL,
  `season` int(11) NOT NULL,
  `keterangan` varchar(15) NOT NULL,
  `bulan` varchar(10) NOT NULL,
  `tahun` int(11) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

--
-- Dumping data for table `simpanan_hari_raya`
--

INSERT INTO `simpanan_hari_raya` (`id_transaksi`, `id_anggota`, `nama`, `jumlah`, `tanggal_dibayar`, `created_date`, `season`, `keterangan`, `bulan`, `tahun`, `timestamp`) VALUES
('1', 'N007', 'ALI Sodikin', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('10', 'N088', 'SUPRIyono', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('100', 'N104', 'Winanto', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('101', 'N106', 'M. SUHADI', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('102', 'N109', 'JUMENO', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('103', 'N111', 'RUDY Wibowo', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('104', 'N113', 'ALEX', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('105', 'N115', 'SuHARYANTO', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('106', 'N128', 'FITRIyadi', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('107', 'N135', 'Yohanes DENY Setiaji', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('108', 'N136', 'ENNY Kusrini', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('109', 'N138', 'ARIEF MULyarto', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('11', 'N097', 'MARYONO', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('110', 'N140', 'DIYAH Novita R', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('111', 'N141', 'SHOBAH', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('112', 'N142', 'EKO Prastianto ', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('113', 'N145', 'MAHMUD', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('114', 'N149', 'ADI GUNawan', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('115', 'N151', 'AGUS Setiadi', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('116', 'N153', 'HANIF M', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('117', 'N154', 'KASMURI', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('118', 'N158', 'SarMONAh', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('119', 'N160', 'Mat ROHIM', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('12', 'N098', 'SuTARTO', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('120', 'N167', 'JOKO Susilo', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('121', 'N170', 'RIO Putranto', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('122', 'N172', 'SIGIT Riyanto', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('123', 'N174', 'Moh LASTOMO', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('124', 'N183', 'OKY Asmarani', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('125', 'N184', 'ERI Ningsih', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('126', 'N186', 'Rhuni A Puput', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('127', 'N189', 'Hubertus Legar', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('128', 'N190', 'Hesti Nurhayati', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('129', 'N192', 'Makhsun Usman', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('13', 'N100', 'UMI Kulsum', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('14', 'N104', 'Winanto', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('15', 'N106', 'M. SUHADI', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('16', 'N109', 'JUMENO', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('17', 'N111', 'RUDY Wibowo', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('18', 'N113', 'ALEX', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('19', 'N115', 'SuHARYANTO', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('2', 'N012', 'SiAMAN', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('20', 'N128', 'FITRIyadi', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('21', 'N135', 'Yohanes DENY Setiaji', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('22', 'N136', 'ENNY Kusrini', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('23', 'N138', 'ARIEF MULyarto', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('24', 'N140', 'DIYAH Novita R', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('25', 'N141', 'SHOBAH', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('26', 'N142', 'EKO Prastianto ', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('27', 'N145', 'MAHMUD', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('28', 'N149', 'ADI GUNawan', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('29', 'N151', 'AGUS Setiadi', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('3', 'N016', 'YAYAN', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('30', 'N153', 'HANIF M', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('31', 'N154', 'KASMURI', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('32', 'N158', 'SarMONAh', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('33', 'N160', 'Mat ROHIM', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('34', 'N167', 'JOKO Susilo', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('35', 'N170', 'RIO Putranto', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('36', 'N172', 'SIGIT Riyanto', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('37', 'N174', 'Moh LASTOMO', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('38', 'N183', 'OKY Asmarani', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('39', 'N184', 'ERI Ningsih', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('4', 'N038', 'ASHARI', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('40', 'N186', 'Rhuni A Puput', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('41', 'N189', 'Hubertus Legar', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('42', 'N190', 'Hesti Nurhayati', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('43', 'N192', 'Makhsun Usman', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('44', 'N007', 'ALI Sodikin', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('45', 'N012', 'SiAMAN', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('46', 'N016', 'YAYAN', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('47', 'N038', 'ASHARI', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('48', 'N053', 'DARYO Wanda', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('49', 'N065', 'Siti NGATIJAH', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('5', 'N053', 'DARYO Wanda', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('50', 'N077', 'VEROnica LB', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('51', 'N078', 'NAJMAH', -30000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('52', 'N082', 'MISBAHuddin', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('53', 'N088', 'SUPRIyono', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('54', 'N097', 'MARYONO', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('55', 'N098', 'SuTARTO', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('56', 'N100', 'UMI Kulsum', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('57', 'N104', 'Winanto', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('58', 'N106', 'M. SUHADI', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('59', 'N109', 'JUMENO', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('6', 'N065', 'Siti NGATIJAH', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('60', 'N111', 'RUDY Wibowo', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('61', 'N113', 'ALEX', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('62', 'N115', 'SuHARYANTO', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('63', 'N128', 'FITRIyadi', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('64', 'N135', 'Yohanes DENY Setiaji', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('65', 'N136', 'ENNY Kusrini', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('66', 'N138', 'ARIEF MULyarto', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('67', 'N140', 'DIYAH Novita R', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('68', 'N141', 'SHOBAH', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('69', 'N142', 'EKO Prastianto ', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('7', 'N077', 'VEROnica LB', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('70', 'N145', 'MAHMUD', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('71', 'N149', 'ADI GUNawan', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('72', 'N151', 'AGUS Setiadi', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('73', 'N153', 'HANIF M', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('74', 'N154', 'KASMURI', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('75', 'N158', 'SarMONAh', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('76', 'N160', 'Mat ROHIM', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('77', 'N167', 'JOKO Susilo', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('78', 'N170', 'RIO Putranto', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('79', 'N172', 'SIGIT Riyanto', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('8', 'N078', 'NAJMAH', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('80', 'N174', 'Moh LASTOMO', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('81', 'N183', 'OKY Asmarani', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('82', 'N184', 'ERI Ningsih', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('83', 'N186', 'Rhuni A Puput', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('84', 'N189', 'Hubertus Legar', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('85', 'N190', 'Hesti Nurhayati', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('86', 'N192', 'Makhsun Usman', 15000, '2025-03-01', '2025-03-01', 2025, '', 'Maret', 2025, '2025-02-28 17:00:00'),
('87', 'N007', 'ALI Sodikin', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('88', 'N012', 'SiAMAN', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('89', 'N016', 'YAYAN', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('9', 'N082', 'MISBAHuddin', 30000, '2025-01-01', '2025-01-01', 2025, '', 'Januari', 2025, '2024-12-31 17:00:00'),
('90', 'N038', 'ASHARI', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('91', 'N053', 'DARYO Wanda', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('92', 'N065', 'Siti NGATIJAH', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('93', 'N077', 'VEROnica LB', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('94', 'N078', 'NAJMAH', 0, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('95', 'N082', 'MISBAHuddin', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('96', 'N088', 'SUPRIyono', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('97', 'N097', 'MARYONO', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('98', 'N098', 'SuTARTO', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00'),
('99', 'N100', 'UMI Kulsum', 15000, '2025-04-01', '2025-04-01', 2025, '', 'April', 2025, '2025-03-31 17:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `simpanan_pokok`
--

CREATE TABLE `simpanan_pokok` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `bulan` varchar(10) NOT NULL,
  `tahun` int(11) NOT NULL,
  `jumlah` double NOT NULL,
  `tanggal_dibayar` date NOT NULL,
  `created_date` date NOT NULL,
  `season` varchar(8) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `keterangan` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `simpanan_pokok_tahun_lalu`
--

CREATE TABLE `simpanan_pokok_tahun_lalu` (
  `id_simpanan_wajib_tahun_lalu` varchar(15) NOT NULL,
  `id_anggota` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jumlah` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `simpanan_tabungan_sukarela`
--

CREATE TABLE `simpanan_tabungan_sukarela` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `awal` double NOT NULL,
  `jumlah` double NOT NULL,
  `bunga` double NOT NULL,
  `created_date` date NOT NULL,
  `tanggal_dibayar` date NOT NULL,
  `bulan` varchar(10) NOT NULL,
  `tahun` varchar(6) NOT NULL,
  `keterangan` varchar(80) NOT NULL,
  `season` varchar(8) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

-- --------------------------------------------------------

--
-- Table structure for table `simpanan_tabungan_tetap`
--

CREATE TABLE `simpanan_tabungan_tetap` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `awal` double NOT NULL,
  `jumlah` double NOT NULL,
  `bunga` double NOT NULL,
  `created_date` date NOT NULL,
  `tanggal_dibayar` date NOT NULL,
  `season` varchar(8) NOT NULL,
  `bulan` varchar(20) NOT NULL,
  `tahun` varchar(5) NOT NULL,
  `keterangan` varchar(15) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

-- --------------------------------------------------------

--
-- Table structure for table `simpanan_wajib`
--

CREATE TABLE `simpanan_wajib` (
  `id_transaksi` varchar(30) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `jumlah` double NOT NULL,
  `tanggal_dibayar` date NOT NULL,
  `created_date` date NOT NULL,
  `season` int(11) NOT NULL,
  `bulan` varchar(10) NOT NULL,
  `tahun` int(11) NOT NULL,
  `status` varchar(30) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `simpanan_wajib`
--

INSERT INTO `simpanan_wajib` (`id_transaksi`, `id_anggota`, `nama`, `jumlah`, `tanggal_dibayar`, `created_date`, `season`, `bulan`, `tahun`, `status`, `timestamp`) VALUES
('1', 'N007', 'ALI Sodikin', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('2', 'N012', 'SiAMAN', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('3', 'N016', 'YAYAN', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('4', 'N038', 'ASHARI', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('5', 'N053', 'DARYO Wanda', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('6', 'N065', 'Siti NGATIJAH', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('7', 'N077', 'VEROnica LB', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('8', 'N078', 'NAJMAH', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('9', 'N082', 'MISBAHuddin', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('10', 'N088', 'SUPRIyono', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('11', 'N097', 'MARYONO', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('12', 'N098', 'SuTARTO', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('13', 'N100', 'UMI Kulsum', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('14', 'N104', 'Winanto', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('15', 'N106', 'M. SUHADI', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('16', 'N109', 'JUMENO', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('17', 'N111', 'RUDY Wibowo', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('18', 'N113', 'ALEX', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('19', 'N115', 'SuHARYANTO', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('20', 'N128', 'FITRIyadi', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('21', 'N135', 'Yohanes DENY Setiaji', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('22', 'N136', 'ENNY Kusrini', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('23', 'N138', 'ARIEF MULyarto', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('24', 'N140', 'DIYAH Novita R', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('25', 'N141', 'SHOBAH', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('26', 'N142', 'EKO Prastianto ', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('27', 'N145', 'MAHMUD', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('28', 'N149', 'ADI GUNawan', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('29', 'N151', 'AGUS Setiadi', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('30', 'N153', 'HANIF M', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('31', 'N154', 'KASMURI', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('32', 'N158', 'SarMONAh', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('33', 'N160', 'Mat ROHIM', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('34', 'N167', 'JOKO Susilo', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('35', 'N170', 'RIO Putranto', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('36', 'N172', 'SIGIT Riyanto', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('37', 'N174', 'Moh LASTOMO', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('38', 'N183', 'OKY Asmarani', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('39', 'N184', 'ERI Ningsih', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('40', 'N186', 'Rhuni A Puput', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('41', 'N189', 'Hubertus Legar', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('42', 'N190', 'Hesti Nurhayati', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('43', 'N192', 'Makhsun Usman', 40000, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('44', 'N193', 'Arif Kris BudiANTO', 0, '2025-01-01', '2025-01-01', 2024, 'Januari', 2025, '', '2024-12-31 17:00:00'),
('45', 'N007', 'ALI Sodikin', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('46', 'N012', 'SiAMAN', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('47', 'N016', 'YAYAN', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('48', 'N038', 'ASHARI', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('49', 'N053', 'DARYO Wanda', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('50', 'N065', 'Siti NGATIJAH', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('51', 'N077', 'VEROnica LB', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('52', 'N078', 'NAJMAH', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('53', 'N082', 'MISBAHuddin', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('54', 'N088', 'SUPRIyono', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('55', 'N097', 'MARYONO', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('56', 'N098', 'SuTARTO', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('57', 'N100', 'UMI Kulsum', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('58', 'N104', 'Winanto', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('59', 'N106', 'M. SUHADI', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('60', 'N109', 'JUMENO', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('61', 'N111', 'RUDY Wibowo', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('62', 'N113', 'ALEX', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('63', 'N115', 'SuHARYANTO', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('64', 'N128', 'FITRIyadi', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('65', 'N135', 'Yohanes DENY Setiaji', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('66', 'N136', 'ENNY Kusrini', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('67', 'N138', 'ARIEF MULyarto', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('68', 'N140', 'DIYAH Novita R', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('69', 'N141', 'SHOBAH', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('70', 'N142', 'EKO Prastianto ', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('71', 'N145', 'MAHMUD', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('72', 'N149', 'ADI GUNawan', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('73', 'N151', 'AGUS Setiadi', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('74', 'N153', 'HANIF M', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('75', 'N154', 'KASMURI', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('76', 'N158', 'SarMONAh', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('77', 'N160', 'Mat ROHIM', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('78', 'N167', 'JOKO Susilo', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('79', 'N170', 'RIO Putranto', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('80', 'N172', 'SIGIT Riyanto', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('81', 'N174', 'Moh LASTOMO', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('82', 'N183', 'OKY Asmarani', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('83', 'N184', 'ERI Ningsih', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('84', 'N186', 'Rhuni A Puput', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('85', 'N189', 'Hubertus Legar', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('86', 'N190', 'Hesti Nurhayati', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('87', 'N192', 'Makhsun Usman', 40000, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('88', 'N193', 'Arif Kris BudiANTO', 0, '2025-02-01', '2025-02-01', 2024, 'Februari', 2025, '', '2025-01-31 17:00:00'),
('89', 'N007', 'ALI Sodikin', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('90', 'N012', 'SiAMAN', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('91', 'N016', 'YAYAN', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('92', 'N038', 'ASHARI', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('93', 'N053', 'DARYO Wanda', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('94', 'N065', 'Siti NGATIJAH', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('95', 'N077', 'VEROnica LB', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('96', 'N078', 'NAJMAH', -80000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('97', 'N082', 'MISBAHuddin', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('98', 'N088', 'SUPRIyono', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('99', 'N097', 'MARYONO', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('100', 'N098', 'SuTARTO', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('101', 'N100', 'UMI Kulsum', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('102', 'N104', 'Winanto', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('103', 'N106', 'M. SUHADI', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('104', 'N109', 'JUMENO', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('105', 'N111', 'RUDY Wibowo', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('106', 'N113', 'ALEX', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('107', 'N115', 'SuHARYANTO', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('108', 'N128', 'FITRIyadi', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('109', 'N135', 'Yohanes DENY Setiaji', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('110', 'N136', 'ENNY Kusrini', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('111', 'N138', 'ARIEF MULyarto', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('112', 'N140', 'DIYAH Novita R', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('113', 'N141', 'SHOBAH', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('114', 'N142', 'EKO Prastianto ', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('115', 'N145', 'MAHMUD', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('116', 'N149', 'ADI GUNawan', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('117', 'N151', 'AGUS Setiadi', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('118', 'N153', 'HANIF M', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('119', 'N154', 'KASMURI', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('120', 'N158', 'SarMONAh', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('121', 'N160', 'Mat ROHIM', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('122', 'N167', 'JOKO Susilo', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('123', 'N170', 'RIO Putranto', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('124', 'N172', 'SIGIT Riyanto', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('125', 'N174', 'Moh LASTOMO', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('126', 'N183', 'OKY Asmarani', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('127', 'N184', 'ERI Ningsih', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('128', 'N186', 'Rhuni A Puput', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('129', 'N189', 'Hubertus Legar', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('130', 'N190', 'Hesti Nurhayati', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('131', 'N192', 'Makhsun Usman', 40000, '2025-03-01', '2025-03-01', 2024, 'Maret', 2025, '', '2025-02-28 17:00:00'),
('132', 'N007', 'ALI Sodikin', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('133', 'N012', 'SiAMAN', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('134', 'N016', 'YAYAN', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('135', 'N038', 'ASHARI', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('136', 'N053', 'DARYO Wanda', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('137', 'N065', 'Siti NGATIJAH', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('138', 'N077', 'VEROnica LB', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('139', 'N078', 'NAJMAH', 0, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('140', 'N082', 'MISBAHuddin', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('141', 'N088', 'SUPRIyono', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('142', 'N097', 'MARYONO', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('143', 'N098', 'SuTARTO', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('144', 'N100', 'UMI Kulsum', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('145', 'N104', 'Winanto', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('146', 'N106', 'M. SUHADI', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('147', 'N109', 'JUMENO', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('148', 'N111', 'RUDY Wibowo', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('149', 'N113', 'ALEX', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('150', 'N115', 'SuHARYANTO', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('151', 'N128', 'FITRIyadi', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('152', 'N135', 'Yohanes DENY Setiaji', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('153', 'N136', 'ENNY Kusrini', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('154', 'N138', 'ARIEF MULyarto', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('155', 'N140', 'DIYAH Novita R', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('156', 'N141', 'SHOBAH', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('157', 'N142', 'EKO Prastianto ', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('158', 'N145', 'MAHMUD', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('159', 'N149', 'ADI GUNawan', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('160', 'N151', 'AGUS Setiadi', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('161', 'N153', 'HANIF M', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('162', 'N154', 'KASMURI', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('163', 'N158', 'SarMONAh', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('164', 'N160', 'Mat ROHIM', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('165', 'N167', 'JOKO Susilo', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('166', 'N170', 'RIO Putranto', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('167', 'N172', 'SIGIT Riyanto', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('168', 'N174', 'Moh LASTOMO', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('169', 'N183', 'OKY Asmarani', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('170', 'N184', 'ERI Ningsih', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('171', 'N186', 'Rhuni A Puput', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('172', 'N189', 'Hubertus Legar', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('173', 'N190', 'Hesti Nurhayati', 40000, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00'),
('174', 'N192', 'Makhsun Usman', 0, '2025-04-01', '2025-04-01', 2024, 'April', 2025, '', '2025-03-31 17:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `simpanan_wajib_tahun_lalu`
--

CREATE TABLE `simpanan_wajib_tahun_lalu` (
  `id_simpanan_wajib_tahun_lalu` varchar(15) NOT NULL,
  `id_anggota` varchar(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jumlah` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sosial`
--

CREATE TABLE `sosial` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_anggota` varchar(64) NOT NULL,
  `nama` varchar(80) NOT NULL,
  `jumlah` double NOT NULL,
  `created_date` date NOT NULL,
  `season` varchar(8) NOT NULL,
  `tanggal_dibayar` date NOT NULL,
  `bulan` varchar(10) NOT NULL,
  `tahun` int(11) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `keterangan` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=COMPACT;

--
-- Dumping data for table `sosial`
--

INSERT INTO `sosial` (`id_transaksi`, `id_anggota`, `nama`, `jumlah`, `created_date`, `season`, `tanggal_dibayar`, `bulan`, `tahun`, `timestamp`, `keterangan`) VALUES
('1', 'N007', 'ALI Sodikin', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('10', 'N088', 'SUPRIyono', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('100', 'N104', 'Winanto', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('101', 'N106', 'M. SUHADI', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('102', 'N109', 'JUMENO', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('103', 'N111', 'RUDY Wibowo', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('104', 'N113', 'ALEX', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('105', 'N115', 'SuHARYANTO', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('106', 'N128', 'FITRIyadi', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('107', 'N135', 'Yohanes DENY Setiaji', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('108', 'N136', 'ENNY Kusrini', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('109', 'N138', 'ARIEF MULyarto', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('11', 'N097', 'MARYONO', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('110', 'N140', 'DIYAH Novita R', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('111', 'N141', 'SHOBAH', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('112', 'N142', 'EKO Prastianto ', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('113', 'N145', 'MAHMUD', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('114', 'N149', 'ADI GUNawan', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('115', 'N151', 'AGUS Setiadi', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('116', 'N153', 'HANIF M', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('117', 'N154', 'KASMURI', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('118', 'N158', 'SarMONAh', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('119', 'N160', 'Mat ROHIM', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('12', 'N098', 'SuTARTO', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('120', 'N167', 'JOKO Susilo', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('121', 'N170', 'RIO Putranto', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('122', 'N172', 'SIGIT Riyanto', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('123', 'N174', 'Moh LASTOMO', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('124', 'N183', 'OKY Asmarani', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('125', 'N184', 'ERI Ningsih', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('126', 'N186', 'Rhuni A Puput', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('127', 'N189', 'Hubertus Legar', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('128', 'N190', 'Hesti Nurhayati', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('129', 'N192', 'Makhsun Usman', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('13', 'N100', 'UMI Kulsum', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('130', 'N007', 'ALI Sodikin', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('131', 'N012', 'SiAMAN', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('132', 'N016', 'YAYAN', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('133', 'N038', 'ASHARI', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('134', 'N053', 'DARYO Wanda', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('135', 'N065', 'Siti NGATIJAH', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('136', 'N077', 'VEROnica LB', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('137', 'N078', 'NAJMAH', 0, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('138', 'N082', 'MISBAHuddin', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('139', 'N088', 'SUPRIyono', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('14', 'N104', 'Winanto', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('140', 'N097', 'MARYONO', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('141', 'N098', 'SuTARTO', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('142', 'N100', 'UMI Kulsum', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('143', 'N104', 'Winanto', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('144', 'N106', 'M. SUHADI', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('145', 'N109', 'JUMENO', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('146', 'N111', 'RUDY Wibowo', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('147', 'N113', 'ALEX', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('148', 'N115', 'SuHARYANTO', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('149', 'N128', 'FITRIyadi', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('15', 'N106', 'M. SUHADI', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('150', 'N135', 'Yohanes DENY Setiaji', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('151', 'N136', 'ENNY Kusrini', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('152', 'N138', 'ARIEF MULyarto', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('153', 'N140', 'DIYAH Novita R', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('154', 'N141', 'SHOBAH', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('155', 'N142', 'EKO Prastianto ', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('156', 'N145', 'MAHMUD', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('157', 'N149', 'ADI GUNawan', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('158', 'N151', 'AGUS Setiadi', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('159', 'N153', 'HANIF M', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('16', 'N109', 'JUMENO', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('160', 'N154', 'KASMURI', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('161', 'N158', 'SarMONAh', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('162', 'N160', 'Mat ROHIM', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('163', 'N167', 'JOKO Susilo', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('164', 'N170', 'RIO Putranto', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('165', 'N172', 'SIGIT Riyanto', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('166', 'N174', 'Moh LASTOMO', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('167', 'N183', 'OKY Asmarani', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('168', 'N184', 'ERI Ningsih', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('169', 'N186', 'Rhuni A Puput', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('17', 'N111', 'RUDY Wibowo', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('170', 'N189', 'Hubertus Legar', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('171', 'N190', 'Hesti Nurhayati', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('172', 'N192', 'Makhsun Usman', 5000, '2025-04-01', '2024/202', '2025-04-01', 'Maret', 2025, '2025-03-31 17:00:00', ''),
('18', 'N113', 'ALEX', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('19', 'N115', 'SuHARYANTO', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('2', 'N012', 'SiAMAN', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('20', 'N128', 'FITRIyadi', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('21', 'N135', 'Yohanes DENY Setiaji', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('22', 'N136', 'ENNY Kusrini', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('23', 'N138', 'ARIEF MULyarto', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('24', 'N140', 'DIYAH Novita R', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('25', 'N141', 'SHOBAH', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('26', 'N142', 'EKO Prastianto ', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('27', 'N145', 'MAHMUD', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('28', 'N149', 'ADI GUNawan', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('29', 'N151', 'AGUS Setiadi', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('3', 'N016', 'YAYAN', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('30', 'N153', 'HANIF M', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('31', 'N154', 'KASMURI', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('32', 'N158', 'SarMONAh', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('33', 'N160', 'Mat ROHIM', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('34', 'N167', 'JOKO Susilo', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('35', 'N170', 'RIO Putranto', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('36', 'N172', 'SIGIT Riyanto', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('37', 'N174', 'Moh LASTOMO', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('38', 'N183', 'OKY Asmarani', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('39', 'N184', 'ERI Ningsih', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('4', 'N038', 'ASHARI', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('40', 'N186', 'Rhuni A Puput', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('41', 'N189', 'Hubertus Legar', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('42', 'N190', 'Hesti Nurhayati', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('43', 'N192', 'Makhsun Usman', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('44', 'N007', 'ALI Sodikin', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('45', 'N012', 'SiAMAN', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('46', 'N016', 'YAYAN', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('47', 'N038', 'ASHARI', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('48', 'N053', 'DARYO Wanda', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('49', 'N065', 'Siti NGATIJAH', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('5', 'N053', 'DARYO Wanda', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('50', 'N077', 'VEROnica LB', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('51', 'N078', 'NAJMAH', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('52', 'N082', 'MISBAHuddin', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('53', 'N088', 'SUPRIyono', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('54', 'N097', 'MARYONO', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('55', 'N098', 'SuTARTO', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('56', 'N100', 'UMI Kulsum', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('57', 'N104', 'Winanto', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('58', 'N106', 'M. SUHADI', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('59', 'N109', 'JUMENO', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('6', 'N065', 'Siti NGATIJAH', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('60', 'N111', 'RUDY Wibowo', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('61', 'N113', 'ALEX', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('62', 'N115', 'SuHARYANTO', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('63', 'N128', 'FITRIyadi', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('64', 'N135', 'Yohanes DENY Setiaji', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('65', 'N136', 'ENNY Kusrini', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('66', 'N138', 'ARIEF MULyarto', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('67', 'N140', 'DIYAH Novita R', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('68', 'N141', 'SHOBAH', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('69', 'N142', 'EKO Prastianto ', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('7', 'N077', 'VEROnica LB', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('70', 'N145', 'MAHMUD', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('71', 'N149', 'ADI GUNawan', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('72', 'N151', 'AGUS Setiadi', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('73', 'N153', 'HANIF M', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('74', 'N154', 'KASMURI', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('75', 'N158', 'SarMONAh', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('76', 'N160', 'Mat ROHIM', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('77', 'N167', 'JOKO Susilo', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('78', 'N170', 'RIO Putranto', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('79', 'N172', 'SIGIT Riyanto', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('8', 'N078', 'NAJMAH', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('80', 'N174', 'Moh LASTOMO', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('81', 'N183', 'OKY Asmarani', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('82', 'N184', 'ERI Ningsih', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('83', 'N186', 'Rhuni A Puput', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('84', 'N189', 'Hubertus Legar', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('85', 'N190', 'Hesti Nurhayati', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('86', 'N192', 'Makhsun Usman', 5000, '2025-02-01', '2024/202', '2025-02-01', 'Februari', 2025, '2025-01-31 17:00:00', ''),
('87', 'N007', 'ALI Sodikin', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('88', 'N012', 'SiAMAN', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('89', 'N016', 'YAYAN', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('9', 'N082', 'MISBAHuddin', 5000, '2025-01-01', '2024/202', '2025-01-01', 'Januari', 2025, '2024-12-31 17:00:00', ' '),
('90', 'N038', 'ASHARI', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('91', 'N053', 'DARYO Wanda', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('92', 'N065', 'Siti NGATIJAH', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('93', 'N077', 'VEROnica LB', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('94', 'N078', 'NAJMAH', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('95', 'N082', 'MISBAHuddin', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('96', 'N088', 'SUPRIyono', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('97', 'N097', 'MARYONO', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('98', 'N098', 'SuTARTO', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', ''),
('99', 'N100', 'UMI Kulsum', 5000, '2025-03-01', '2024/202', '2025-03-01', 'Maret', 2025, '2025-02-28 17:00:00', '');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(30) NOT NULL,
  `id_pinjaman` varchar(50) NOT NULL,
  `id_angsuran` varchar(50) NOT NULL,
  `no_angsuran` varchar(10) NOT NULL,
  `no_pinjaman` varchar(10) NOT NULL,
  `id_denda` varchar(50) NOT NULL,
  `id_simpanan_wajib` varchar(50) NOT NULL,
  `id_simpanan_hari_raya` varchar(50) NOT NULL,
  `id_tabungan_sukarela` varchar(50) NOT NULL,
  `id_sosial` varchar(50) NOT NULL,
  `id_anggota` varchar(30) NOT NULL,
  `pembayaran` varchar(15) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah` double NOT NULL,
  `jumlah_angsuran` double NOT NULL,
  `status` varchar(30) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `aktifitas` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_keluar`
--

CREATE TABLE `transaksi_keluar` (
  `id` int(11) NOT NULL,
  `id_anggota` varchar(14) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nomer_kuitansi` int(11) NOT NULL,
  `jenis_transaksi` varchar(25) NOT NULL,
  `bulan` varchar(25) NOT NULL,
  `tahun` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `amount_keluar` double NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_masuk`
--

CREATE TABLE `transaksi_masuk` (
  `id` int(11) NOT NULL,
  `id_anggota` varchar(14) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nomer_kuitansi` int(11) NOT NULL,
  `jenis_transaksi` varchar(25) NOT NULL,
  `bulan` varchar(25) NOT NULL,
  `tahun` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `amount_masuk` double NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(50) NOT NULL,
  `nama` varchar(225) NOT NULL,
  `level` enum('admin','user','manager','') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `nama`, `level`) VALUES
(1, 'azhari', 'Scancom123', 'Achmad Azhari', 'admin'),
(2, 'siaman', 'Scancom123', 'Siaman', 'admin'),
(3, 'koperasi', '12345678', 'Koperasi', 'user'),
(4, 'approval', '12345678', 'approver', 'manager'),
(5, 'puput', 'Scancom123', 'Rhuni Amalia Putri', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `all_transaction`
--
ALTER TABLE `all_transaction`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `anak`
--
ALTER TABLE `anak`
  ADD PRIMARY KEY (`id_anak`),
  ADD KEY `id_anggota` (`id_anggota`);

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`id_anggota`);

--
-- Indexes for table `angsuran_pinjaman`
--
ALTER TABLE `angsuran_pinjaman`
  ADD PRIMARY KEY (`id_angsuran`);

--
-- Indexes for table `denda`
--
ALTER TABLE `denda`
  ADD PRIMARY KEY (`id_denda`);

--
-- Indexes for table `pasangan`
--
ALTER TABLE `pasangan`
  ADD PRIMARY KEY (`id_pasangan`),
  ADD KEY `id_anggota` (`id_anggota`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id_pegawai`);

--
-- Indexes for table `pinjaman`
--
ALTER TABLE `pinjaman`
  ADD PRIMARY KEY (`id_pinjaman`);

--
-- Indexes for table `simpanan_hari_raya`
--
ALTER TABLE `simpanan_hari_raya`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_anggota` (`id_anggota`);

--
-- Indexes for table `simpanan_pokok`
--
ALTER TABLE `simpanan_pokok`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_anggota` (`id_anggota`);

--
-- Indexes for table `simpanan_tabungan_sukarela`
--
ALTER TABLE `simpanan_tabungan_sukarela`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `simpanan_tabungan_tetap`
--
ALTER TABLE `simpanan_tabungan_tetap`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `sosial`
--
ALTER TABLE `sosial`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_anggota` (`id_anggota`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `transaksi_keluar`
--
ALTER TABLE `transaksi_keluar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi_masuk`
--
ALTER TABLE `transaksi_masuk`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `all_transaction`
--
ALTER TABLE `all_transaction`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `anak`
--
ALTER TABLE `anak`
  MODIFY `id_anak` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `angsuran_pinjaman`
--
ALTER TABLE `angsuran_pinjaman`
  MODIFY `id_angsuran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=270;

--
-- AUTO_INCREMENT for table `pasangan`
--
ALTER TABLE `pasangan`
  MODIFY `id_pasangan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pinjaman`
--
ALTER TABLE `pinjaman`
  MODIFY `id_pinjaman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `transaksi_keluar`
--
ALTER TABLE `transaksi_keluar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transaksi_masuk`
--
ALTER TABLE `transaksi_masuk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `anak`
--
ALTER TABLE `anak`
  ADD CONSTRAINT `anak_ibfk_1` FOREIGN KEY (`id_anggota`) REFERENCES `anggota` (`id_anggota`) ON DELETE CASCADE;

--
-- Constraints for table `pasangan`
--
ALTER TABLE `pasangan`
  ADD CONSTRAINT `pasangan_ibfk_1` FOREIGN KEY (`id_anggota`) REFERENCES `anggota` (`id_anggota`) ON DELETE CASCADE;

--
-- Constraints for table `simpanan_pokok`
--
ALTER TABLE `simpanan_pokok`
  ADD CONSTRAINT `simpanan_pokok_ibfk_1` FOREIGN KEY (`id_anggota`) REFERENCES `anggota` (`id_anggota`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
