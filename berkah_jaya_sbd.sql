-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Des 2026 pada 02.17
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `berkah_jaya_sbd`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_setoran`
--

CREATE TABLE `detail_setoran` (
  `id_detail` int(11) NOT NULL,
  `no_setoran` varchar(15) NOT NULL,
  `kode_kue` varchar(10) NOT NULL,
  `qty_titip` int(11) NOT NULL,
  `qty_terjual` int(11) NOT NULL,
  `qty_sisa` int(11) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `detail_setoran`
--

INSERT INTO `detail_setoran` (`id_detail`, `no_setoran`, `kode_kue`, `qty_titip`, `qty_terjual`, `qty_sisa`, `subtotal`) VALUES
(1, 'STR-001', 'KUE-01', 6, 5, 1, 65000.00),
(2, 'STR-001', 'KUE-02', 8, 8, 0, 104000.00),
(3, 'STR-001', 'KUE-03', 6, 6, 0, 78000.00),
(4, 'STR-002', 'KUE-04', 8, 4, 4, 52000.00),
(5, 'STR-002', 'KUE-05', 10, 5, 5, 65000.00),
(6, 'STR-002', 'KUE-06', 8, 7, 1, 91000.00),
(7, 'STR-003', 'KUE-01', 8, 5, 3, 65000.00),
(8, 'STR-003', 'KUE-02', 10, 5, 5, 65000.00),
(9, 'STR-003', 'KUE-03', 6, 6, 0, 78000.00),
(10, 'STR-004', 'KUE-04', 8, 8, 0, 104000.00),
(11, 'STR-004', 'KUE-05', 6, 6, 0, 78000.00),
(12, 'STR-004', 'KUE-06', 8, 8, 0, 104000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kue`
--

CREATE TABLE `kue` (
  `kode_kue` varchar(10) NOT NULL,
  `nama_kue` varchar(100) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `harga_titip` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kue`
--

INSERT INTO `kue` (`kode_kue`, `nama_kue`, `kategori`, `harga_titip`) VALUES
('KUE-01', 'Sosis Solo', 'Gorengan / Gurih', 13000.00),
('KUE-02', 'Risoles', 'Gorengan / Gurih', 13000.00),
('KUE-03', 'Risoles Segitiga', 'Gorengan / Gurih', 13000.00),
('KUE-04', 'Dadar Gulung', 'Kue Basah / Gurih', 13000.00),
('KUE-05', 'Lapis Kanji', 'Gorengan / Gurih', 13000.00),
('KUE-06', 'Onde-Onde', 'Gorengan / Gurih', 13000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `setoran`
--

CREATE TABLE `setoran` (
  `no_setoran` varchar(15) NOT NULL,
  `id_toko` varchar(10) NOT NULL,
  `tgl_setor` date NOT NULL,
  `total_setoran` decimal(12,2) NOT NULL,
  `status_bayar` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `setoran`
--

INSERT INTO `setoran` (`no_setoran`, `id_toko`, `tgl_setor`, `total_setoran`, `status_bayar`) VALUES
('STR-001', 'TK-01', '2026-12-14', 247000.00, 'Belum Lunas'),
('STR-002', 'TK-01', '2026-12-14', 208000.00, 'Belum Lunas'),
('STR-003', 'TK-01', '2026-12-15', 208000.00, 'Belum Lunas'),
('STR-004', 'TK-01', '2026-12-15', 286000.00, 'Belum Lunas');

-- --------------------------------------------------------

--
-- Struktur dari tabel `toko`
--

CREATE TABLE `toko` (
  `id_toko` varchar(10) NOT NULL,
  `nama_toko` varchar(100) NOT NULL,
  `alamat_toko` varchar(200) NOT NULL,
  `no_telp` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `toko`
--

INSERT INTO `toko` (`id_toko`, `nama_toko`, `alamat_toko`, `no_telp`) VALUES
('TK-01', 'Toko Roti Citarasa', 'Komplek Kopkar PKT, Belimbing, Kec. Bontang Barat', '0812 5060 4411');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `detail_setoran`
--
ALTER TABLE `detail_setoran`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_setoran` (`no_setoran`),
  ADD KEY `fk_detail_kue` (`kode_kue`);

--
-- Indeks untuk tabel `kue`
--
ALTER TABLE `kue`
  ADD PRIMARY KEY (`kode_kue`);

--
-- Indeks untuk tabel `setoran`
--
ALTER TABLE `setoran`
  ADD PRIMARY KEY (`no_setoran`),
  ADD KEY `fk_setoran_toko` (`id_toko`);

--
-- Indeks untuk tabel `toko`
--
ALTER TABLE `toko`
  ADD PRIMARY KEY (`id_toko`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `detail_setoran`
--
ALTER TABLE `detail_setoran`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `detail_setoran`
--
ALTER TABLE `detail_setoran`
  ADD CONSTRAINT `fk_detail_kue` FOREIGN KEY (`kode_kue`) REFERENCES `kue` (`kode_kue`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_setoran` FOREIGN KEY (`no_setoran`) REFERENCES `setoran` (`no_setoran`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `setoran`
--
ALTER TABLE `setoran`
  ADD CONSTRAINT `fk_setoran_toko` FOREIGN KEY (`id_toko`) REFERENCES `toko` (`id_toko`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
