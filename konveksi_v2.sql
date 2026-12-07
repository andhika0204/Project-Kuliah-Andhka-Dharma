-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 13 Bulan Mei 2026 pada 21.13
-- Versi server: 10.1.38-MariaDB
-- Versi PHP: 5.6.40

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `konveksi_v2`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_bahan`
--

CREATE TABLE `t_bahan` (
  `bahan_id` varchar(10) NOT NULL,
  `bahan_nama` varchar(50) NOT NULL,
  `bahan_warna` varchar(50) DEFAULT NULL,
  `bahan_stok` int(11) DEFAULT '0',
  `bahan_satuan` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_belikain`
--

CREATE TABLE `t_belikain` (
  `beli_id` int(11) NOT NULL,
  `beli_nofak` varchar(20) NOT NULL,
  `beli_tanggal` date NOT NULL,
  `beli_user_id` int(11) NOT NULL,
  `beli_rencana_kode` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_detail_belikain`
--

CREATE TABLE `t_detail_belikain` (
  `detail_id` int(11) NOT NULL,
  `beli_id` int(11) NOT NULL,
  `bahan_id` varchar(10) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_detail_penjualan`
--

CREATE TABLE `t_detail_penjualan` (
  `detail_id` int(11) NOT NULL,
  `jual_id` int(11) NOT NULL,
  `produk_id` varchar(10) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_detail_produksi`
--

CREATE TABLE `t_detail_produksi` (
  `detail_id` int(11) NOT NULL,
  `rencana_kode` varchar(15) DEFAULT NULL,
  `produk_id` varchar(15) DEFAULT NULL,
  `jumlah` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_hasiljahit`
--

CREATE TABLE `t_hasiljahit` (
  `jahit_id` int(11) NOT NULL,
  `rencana_kode` varchar(15) NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah_hasil` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_penjualan`
--

CREATE TABLE `t_penjualan` (
  `jual_id` int(11) NOT NULL,
  `jual_nofak` varchar(20) NOT NULL,
  `jual_tanggal` date NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_produkbaju`
--

CREATE TABLE `t_produkbaju` (
  `produk_id` varchar(10) NOT NULL,
  `produk_nama` varchar(50) NOT NULL,
  `produk_harga` int(11) NOT NULL,
  `produk_stok` int(11) DEFAULT '0',
  `produk_gambar` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_rencanaproduksi`
--

CREATE TABLE `t_rencanaproduksi` (
  `rencana_kode` varchar(15) NOT NULL,
  `rencana_tanggal` date NOT NULL,
  `produk_id` varchar(10) NOT NULL,
  `rencana_jumlah` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Struktur dari tabel `t_user`
--

CREATE TABLE `t_user` (
  `user_id` int(11) NOT NULL,
  `user_nama` varchar(50) NOT NULL,
  `user_username` varchar(30) NOT NULL,
  `user_password` varchar(255) NOT NULL,
  `user_level` enum('admin','pimpinan') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `t_bahan`
--
ALTER TABLE `t_bahan`
  ADD PRIMARY KEY (`bahan_id`);

--
-- Indeks untuk tabel `t_belikain`
--
ALTER TABLE `t_belikain`
  ADD PRIMARY KEY (`beli_id`),
  ADD KEY `fk_beli_rencana` (`beli_rencana_kode`),
  ADD KEY `fk_beli_user` (`beli_user_id`);

--
-- Indeks untuk tabel `t_detail_belikain`
--
ALTER TABLE `t_detail_belikain`
  ADD PRIMARY KEY (`detail_id`),
  ADD KEY `fk_detail_bahan` (`bahan_id`),
  ADD KEY `fk_detail_beli` (`beli_id`);

--
-- Indeks untuk tabel `t_detail_penjualan`
--
ALTER TABLE `t_detail_penjualan`
  ADD PRIMARY KEY (`detail_id`),
  ADD KEY `fk_detail_jual` (`jual_id`),
  ADD KEY `fk_detail_produk` (`produk_id`);

--
-- Indeks untuk tabel `t_detail_produksi`
--
ALTER TABLE `t_detail_produksi`
  ADD PRIMARY KEY (`detail_id`),
  ADD KEY `rencana_kode` (`rencana_kode`),
  ADD KEY `produk_id` (`produk_id`);

--
-- Indeks untuk tabel `t_hasiljahit`
--
ALTER TABLE `t_hasiljahit`
  ADD PRIMARY KEY (`jahit_id`),
  ADD KEY `fk_hasil_rencana` (`rencana_kode`);

--
-- Indeks untuk tabel `t_penjualan`
--
ALTER TABLE `t_penjualan`
  ADD PRIMARY KEY (`jual_id`),
  ADD KEY `fk_jual_user` (`user_id`);

--
-- Indeks untuk tabel `t_produkbaju`
--
ALTER TABLE `t_produkbaju`
  ADD PRIMARY KEY (`produk_id`);

--
-- Indeks untuk tabel `t_rencanaproduksi`
--
ALTER TABLE `t_rencanaproduksi`
  ADD PRIMARY KEY (`rencana_kode`),
  ADD KEY `fk_rencana_produk` (`produk_id`);

--
-- Indeks untuk tabel `t_user`
--
ALTER TABLE `t_user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `t_detail_produksi`
--
ALTER TABLE `t_detail_produksi`
  MODIFY `detail_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `t_belikain`
--
ALTER TABLE `t_belikain`
  ADD CONSTRAINT `fk_beli_rencana` FOREIGN KEY (`beli_rencana_kode`) REFERENCES `t_rencanaproduksi` (`rencana_kode`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_beli_user` FOREIGN KEY (`beli_user_id`) REFERENCES `t_user` (`user_id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `t_detail_belikain`
--
ALTER TABLE `t_detail_belikain`
  ADD CONSTRAINT `fk_detail_bahan` FOREIGN KEY (`bahan_id`) REFERENCES `t_bahan` (`bahan_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_beli` FOREIGN KEY (`beli_id`) REFERENCES `t_belikain` (`beli_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `t_detail_penjualan`
--
ALTER TABLE `t_detail_penjualan`
  ADD CONSTRAINT `fk_detail_jual` FOREIGN KEY (`jual_id`) REFERENCES `t_penjualan` (`jual_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_produk` FOREIGN KEY (`produk_id`) REFERENCES `t_produkbaju` (`produk_id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `t_detail_produksi`
--
ALTER TABLE `t_detail_produksi`
  ADD CONSTRAINT `t_detail_produksi_ibfk_1` FOREIGN KEY (`rencana_kode`) REFERENCES `t_rencanaproduksi` (`rencana_kode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `t_detail_produksi_ibfk_2` FOREIGN KEY (`produk_id`) REFERENCES `t_produkbaju` (`produk_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `t_hasiljahit`
--
ALTER TABLE `t_hasiljahit`
  ADD CONSTRAINT `fk_hasil_rencana` FOREIGN KEY (`rencana_kode`) REFERENCES `t_rencanaproduksi` (`rencana_kode`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `t_penjualan`
--
ALTER TABLE `t_penjualan`
  ADD CONSTRAINT `fk_jual_user` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`user_id`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `t_rencanaproduksi`
--
ALTER TABLE `t_rencanaproduksi`
  ADD CONSTRAINT `fk_rencana_produk` FOREIGN KEY (`produk_id`) REFERENCES `t_produkbaju` (`produk_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
