-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Des 2025 pada 12.46
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_diary`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `diary`
--

CREATE TABLE `diary` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `judul` varchar(100) DEFAULT NULL,
  `isi_cerita` text DEFAULT NULL,
  `tanggal` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `diary`
--

INSERT INTO `diary` (`id`, `username`, `judul`, `isi_cerita`, `tanggal`) VALUES
(4, 'Dita', 'parenting anak usia dini', 'anak anak lucu menggemaskan', '2025-12-17 15:49:39'),
(5, 'Dita', 'jalan jalan malam hari', 'senangnya berjalan menikmati malam hari ini', '2025-12-17 16:03:50'),
(7, 'Dita', 'jalan-jalan ke pantai', 'indahnya pemandangan di sore hari', '2025-12-17 16:22:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notes`
--

CREATE TABLE `notes` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `tanggal` datetime DEFAULT current_timestamp(),
  `judul` varchar(100) DEFAULT NULL,
  `isi` text DEFAULT NULL,
  `mood` varchar(20) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `notes`
--

INSERT INTO `notes` (`id`, `user_id`, `tanggal`, `judul`, `isi`, `mood`, `foto`) VALUES
(1, 2, '2025-12-13 11:05:48', 'Website baru', 'Saya membuat website baru hari ini, dengan menggunakan tools NeatBens, untuk database nya menggunakan XAMPP', 'Happy', NULL),
(3, 3, '2025-12-13 14:16:52', 'Kenangan Tanggal 10', '\"Ternyata hari ini sangat seru! Aku baru sadar kalau aplikasi diary buatanku ini canggih banget, bisa menyimpan cerita yang sudah lewat. Hebat kan?\"', 'Happy', NULL),
(4, 3, '2025-12-13 14:21:56', 'Akhirnya Aplikasi Jadi!', 'Hari ini luar biasa! Setelah bergadang dan berjuang melawan error, akhirnya aplikasi Diary-ku selesai 100%. Rasanya puas banget melihat kode yang tadinya merah semua sekarang jalan mulus. Saatnya merayakan dengan kopi enak!', 'Happy', NULL),
(5, 3, '2025-12-13 14:22:34', 'Hujan Seharian', 'Seharian ini hujan turun awet banget. Udaranya jadi dingin dan enak buat tidur. Aku cuma menghabiskan waktu baca buku sambil dengerin lagu lofi. Kadang hari yang lambat seperti ini justru yang paling dibutuhkan.', 'Calm', NULL),
(6, 3, '2025-12-13 14:23:08', 'Internet Lemot Parah', 'Kesel banget hari ini! Lagi asyik streaming tutorial koding, tiba-tiba wifi mati total. Pas ditelepon operatornya malah suruh restart modem doang. Bikin mood hancur seharian, kerjaan jadi ketunda semua.', 'Angry', NULL),
(7, 3, '2025-12-13 14:23:57', 'Makan Enak di Pantai', 'Tadi sore diajak teman-teman makan ikan bakar di pinggir pantai. Mataharinya bagus banget pas terbenam, warnanya ungu kejinggaan. Makanannya enak, sambalnya pedas mantap. Perut kenyang, hati senang.', 'Happy', NULL),
(8, 3, '2025-12-13 14:24:40', 'Dompet Ketinggalan', 'Apes banget hari ini. Udah sampai di tempat makan, pas mau bayar baru sadar dompet ketinggalan di rumah. Terpaksa balik lagi dan nahan lapar. Rasanya pengen nangis karena malu dilihatin kasirnya.', 'Sad', NULL),
(9, 3, '2025-12-13 14:25:13', 'Bersih-bersih Kamar', 'Hari Minggu yang produktif. Aku merapikan meja belajar yang super berantakan. Nemu barang-barang lama zaman sekolah dulu, jadi nostalgia sedikit. Sekarang kamarnya jadi wangi dan rapi, siap buat mulai minggu baru.', 'Calm', NULL),
(10, 3, '2025-12-13 14:25:47', 'Maraton Film Horor', 'Malam minggu nggak kemana-mana, cuma di kosan nonton film horor berturut-turut sama teman. Teriak-teriak nggak jelas tapi seru banget. Popcorn habis duluan sebelum filmnya mulai.', 'Happy', NULL),
(11, 3, '2025-12-12 14:38:36', 'Struktur Organisasi', 'Struktur ini hanya tampilan saja', 'Happy', 'Picture2.png'),
(12, 3, '2025-12-12 14:39:10', 'Struktur Organisasi', 'acawevaev', 'Happy', 'Picture1.png'),
(13, 4, '2025-12-17 14:56:30', 'Belajar Laravel', 'Membuat CRUD', 'Happy', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT 'default.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `foto_profil`) VALUES
(1, 'aku', '123', 'Si Penulis', 'default.png'),
(2, 'Leodra Marsanda', '123', 'Leodra', 'default.png'),
(3, 'Age', '123', 'Agus', 'default.png'),
(4, 'Dita', '123', 'Meidita', 'default.png'),
(5, 'Naya', '123', 'Nia', 'default.png'),
(6, 'Agus', '123', 'Agustinus', 'default.png'),
(7, 'Yohan', '123', 'Yohana', 'default.png');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `diary`
--
ALTER TABLE `diary`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `diary`
--
ALTER TABLE `diary`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `notes`
--
ALTER TABLE `notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `notes`
--
ALTER TABLE `notes`
  ADD CONSTRAINT `notes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
