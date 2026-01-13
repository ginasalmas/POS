-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 18, 2024 at 06:28 PM
-- Server version: 5.7.39
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sportstore`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_pelanggan`
--

CREATE TABLE `tb_pelanggan` (
  `id_pelanggan` varchar(20) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL,
  `no_telpon` varchar(20) NOT NULL,
  `alamat` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_pelanggan`
--

INSERT INTO `tb_pelanggan` (`id_pelanggan`, `nama_pelanggan`, `no_telpon`, `alamat`) VALUES
('PL0001', 'Johanny', '081375859275', 'Ciputat');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pembelian`
--

CREATE TABLE `tb_pembelian` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_produk` varchar(20) NOT NULL,
  `nama_produk` varchar(50) NOT NULL,
  `kode_supplier` varchar(20) NOT NULL,
  `nama_supplier` varchar(50) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `total_harga` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Triggers `tb_pembelian`
--
DELIMITER $$
CREATE TRIGGER `delete` AFTER DELETE ON `tb_pembelian` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok - old.jumlah WHERE tb_produk.id_produk = old.id_produk
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `insert` AFTER INSERT ON `tb_pembelian` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok + NEW.jumlah WHERE tb_produk.id_produk = NEW.id_produk
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `updateMin` AFTER UPDATE ON `tb_pembelian` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok - old.jumlah WHERE tb_produk.id_produk = old.id_produk
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `updatePlus` AFTER UPDATE ON `tb_pembelian` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok + NEW.jumlah WHERE tb_produk.id_produk = NEW.id_produk
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tb_penjualan`
--

CREATE TABLE `tb_penjualan` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_pelanggan` varchar(20) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL,
  `id_produk` varchar(20) NOT NULL,
  `nama_produk` varchar(50) NOT NULL,
  `harga_produk` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `pembayaran` int(11) NOT NULL,
  `kembalian` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_penjualan`
--

INSERT INTO `tb_penjualan` (`id_transaksi`, `id_pelanggan`, `nama_pelanggan`, `id_produk`, `nama_produk`, `harga_produk`, `jumlah`, `pembayaran`, `kembalian`) VALUES
('TRJ0001', 'PL0001', 'Johanny', 'PDK0001', 'Puma N+1', 150000, 1, 150000, 0),
('TRJ0002', 'PL0001', 'Johanny', 'PDK0001', 'Puma N+1', 150000, 1, 200000, 50000);

--
-- Triggers `tb_penjualan`
--
DELIMITER $$
CREATE TRIGGER `deleteKeluar` AFTER DELETE ON `tb_penjualan` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok + old.jumlah WHERE tb_produk.id_produk = old.id_produk
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `insertKeluar` AFTER INSERT ON `tb_penjualan` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok - NEW.jumlah WHERE tb_produk.id_produk = NEW.id_produk
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `updateDeleteMax` AFTER UPDATE ON `tb_penjualan` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok - NEW.jumlah WHERE tb_produk.id_produk = NEW.id_produk
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `updateKeluarMin` AFTER UPDATE ON `tb_penjualan` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok + old.jumlah WHERE tb_produk.id_produk = old.id_produk
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tb_produk`
--

CREATE TABLE `tb_produk` (
  `id_produk` varchar(20) NOT NULL,
  `nama_produk` varchar(50) NOT NULL,
  `tipe` varchar(20) NOT NULL,
  `harga` int(11) NOT NULL,
  `stok` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_produk`
--

INSERT INTO `tb_produk` (`id_produk`, `nama_produk`, `tipe`, `harga`, `stok`) VALUES
('PDK0001', 'Puma N+1', 'Sepatu', 150000, 6),
('PDK0002', 'Adidas Samba', 'Sepatu', 350000, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tb_refund`
--

CREATE TABLE `tb_refund` (
  `id_transaksi` varchar(20) NOT NULL,
  `id_pelanggan` varchar(20) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL,
  `id_produk` varchar(20) NOT NULL,
  `nama_produk` varchar(50) NOT NULL,
  `harga_produk` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_refund`
--

INSERT INTO `tb_refund` (`id_transaksi`, `id_pelanggan`, `nama_pelanggan`, `id_produk`, `nama_produk`, `harga_produk`, `jumlah`) VALUES
('RTR0001', 'PL0001', 'Johanny', 'PDK0001', 'Puma N+1', 150000, 2),
('RTR0002', 'PL0001', 'Johanny', 'PDK0001', 'Puma N+1', 150000, 2);

--
-- Triggers `tb_refund`
--
DELIMITER $$
CREATE TRIGGER `insertRefund` AFTER INSERT ON `tb_refund` FOR EACH ROW UPDATE tb_produk SET tb_produk.stok = tb_produk.stok - NEW.jumlah WHERE tb_produk.id_produk = NEW.id_produk
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tb_supplier`
--

CREATE TABLE `tb_supplier` (
  `id_supplier` varchar(20) NOT NULL,
  `nama_supplier` varchar(50) NOT NULL,
  `no_telpon` varchar(20) NOT NULL,
  `alamat` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_supplier`
--

INSERT INTO `tb_supplier` (`id_supplier`, `nama_supplier`, `no_telpon`, `alamat`) VALUES
('SPL0001', 'PT Rasa Jaya', '08887583755', 'Depok Raya');

-- --------------------------------------------------------

--
-- Table structure for table `tb_user`
--

CREATE TABLE `tb_user` (
  `id` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tb_user`
--

INSERT INTO `tb_user` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin'),
(2, 'admin2', 'admin2');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_pelanggan`
--
ALTER TABLE `tb_pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `tb_pembelian`
--
ALTER TABLE `tb_pembelian`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `tb_penjualan`
--
ALTER TABLE `tb_penjualan`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `tb_produk`
--
ALTER TABLE `tb_produk`
  ADD PRIMARY KEY (`id_produk`);

--
-- Indexes for table `tb_refund`
--
ALTER TABLE `tb_refund`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `tb_supplier`
--
ALTER TABLE `tb_supplier`
  ADD PRIMARY KEY (`id_supplier`);

--
-- Indexes for table `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
