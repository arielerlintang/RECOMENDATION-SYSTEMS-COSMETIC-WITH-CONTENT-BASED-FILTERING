-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 12, 2025 at 06:39 AM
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
-- Database: `aplikasi_siti2`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `nama` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `username`, `password`, `nama`) VALUES
(1, 'admin', 'admin', 'lilis m.kom');

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `no_wa` varchar(15) NOT NULL,
  `alamat` text NOT NULL,
  `jenis` enum('anak','remaja','dewasa') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `username`, `password`, `nama`, `no_wa`, `alamat`, `jenis`) VALUES
(1, 'nimas', 'nimas', 'nimas ayu sartika', '0857023298320', 'Jalan Imogiri nomer 3 Banguntapan Bantul Yogyakarta', 'anak'),
(2, 'intan', 'intan', 'Intan Oktavia Ramadhan ', '08534380430', 'solo', 'dewasa'),
(3, 'tanovia', 'tanovia', 'oktavia ramadhan', '08654387943', 'klaten', 'anak'),
(4, 'sazmi', 'sazmi', 'sazmi', '034093843', '', 'anak');

-- --------------------------------------------------------

--
-- Table structure for table `rekomendasi`
--

CREATE TABLE `rekomendasi` (
  `id_rekomendasi` int(11) NOT NULL,
  `merek` varchar(255) NOT NULL,
  `kategori_produk` varchar(255) NOT NULL,
  `jenis_kulit` varchar(255) NOT NULL,
  `warna_kulit` varchar(255) NOT NULL,
  `varian_produk` varchar(255) NOT NULL,
  `hasil_akhir` varchar(255) NOT NULL,
  `tekstur` varchar(255) NOT NULL,
  `undertone` varchar(255) NOT NULL,
  `harga` int(11) NOT NULL,
  `terjual_per_bulan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rekomendasi`
--

INSERT INTO `rekomendasi` (`id_rekomendasi`, `merek`, `kategori_produk`, `jenis_kulit`, `warna_kulit`, `varian_produk`, `hasil_akhir`, `tekstur`, `undertone`, `harga`, `terjual_per_bulan`) VALUES
(1, 'Wardah Glasting Liquid Lip', 'Lip Glasting', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '01 Caramel Coat', 'Glossy Natural Soft', 'Cair', 'Warm', 72500, 7),
(2, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '02 Peach Polish', 'Glossy Segar Muda', 'Cair', 'Light Warm', 72500, 8),
(3, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang, Gelap', '03 Dazzle Maple', 'Glossy Elegan', 'Cair', 'Warm', 72500, 4),
(4, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '04 Rosewood Radiance', 'Glossy Lembut Romantic', 'Cair', 'Light Warm', 72500, 8),
(5, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '05 Glazing Berry', 'Glossy Berani Glam', 'Cair', 'Warm', 72500, 4),
(6, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '06 Ruby Sparks', 'Glossy Bold', 'Cair', 'Warm', 72500, 7),
(7, 'Wardah', 'Matte Lip Cream', 'Semua Jenis Kulit', 'Cerah', '09 Mauve On', 'Matte Chic', 'Creamy', 'Light Warm', 65000, 2),
(8, 'Wardah', 'Matte Lip Cream', 'Semua Jenis Kulit', 'Sawo Matang', '19 Have a Blush', 'Natural', 'Creamy', 'Warm', 65000, 7),
(9, 'Wardah', 'Matte Lip Cream', 'Semua Jenis Kulit', 'Sawo Matang', '21 Creampuccino', 'Natural Warm', 'Creamy', 'Warm', 65000, 10),
(10, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Cerah', '04 Pink Sweetheart', 'Segar Klasik', 'Creamy', 'Cool', 85000, 10),
(11, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Kuning Langsat', '02 Joyful Orange', 'Natural Warm', 'Creamy', 'Light Warm', 85000, 14),
(12, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Kuning Langsat', '10 Lively Coral', 'Natural Warm', 'Creamy', 'Light Warm', 85000, 16),
(13, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Sawo Matang', '14 Dainty Caramel', 'Nude Elegan', 'Creamy', 'Neutral', 85000, 18),
(14, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Cerah', '01?Rosemilk', 'Glossy Ringan', 'Watery Gel', 'Cool', 70000, 11),
(15, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '02?Pink', 'Glossy Fresh', 'Watery Gel', 'Light Warm', 70000, 10),
(16, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '03?Peach Creme', 'Glossy Dewy', 'Watery Gel', 'Warm', 70000, 9),
(17, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Sawo Matang, Kuning Langsat', '04?Caramel', 'Glossy Warm Nude', 'Watery Gel', 'Warm', 70000, 7),
(18, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Sawo Matang', '05?Cocoa Melt', 'Glossy Deep Brown Red', 'Watery Gel', 'Warm', 70000, 6),
(19, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Cerah', '06?Cherry', 'Glossy Red', 'Watery Gel', 'Cool', 70000, 8),
(20, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Gelap, Sawo Matang', '07?Plum Sorbet', 'Glossy Berry', 'Watery Gel', 'Warm', 70000, 5),
(21, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Gelap', '08?Mulberry', 'Glossy Vampy Look', 'Watery Gel', 'Neutral', 70000, 7),
(22, 'Wardah', 'Lightening Fresh BB Tint', 'Semua Jenis Kulit', 'Cerah', '01 Neutral Fair', 'Natural Matte', 'Creamy', 'Neutral', 45000, 7),
(23, 'Wardah', 'Lightening Fresh BB Tint', 'Kombinasi, Berminyak, Kering', 'Kuning Langsat', '02 Light Ivory', 'Natural Matte', 'Creamy', 'Light Warm', 45000, 7),
(24, 'Wardah', 'Lightening Fresh BB Tint', 'Normal, Kombinasi, Kering', 'Sawo Matang', '03 Warm Ivory', 'Dewy Natural', 'Creamy', 'Warm', 45000, 8),
(25, 'Wardah', 'Lightening Fresh BB Tint', 'Kering, Kombinasi', 'Gelap', '04 Neutral Beige', 'Dewy Natural', 'Creamy', 'Neutral', 45000, 7),
(26, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Cerah', '03 Summer Peach', 'Segar Cerah', 'Creamy', 'Cool', 65000, 16),
(27, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Kuning Langsat', '06 Soulful Brick', 'Hangat Segar', 'Creamy', 'Light Warm', 65000, 13),
(28, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Sawo Matang', '02 Merry Mauve', 'Hangat Segar', 'Creamy', 'Warm', 65000, 8),
(29, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Gelap', '05 Peaceful Plum', 'Dramatis dan Bold', 'Creamy', 'Neutral', 65000, 6),
(30, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Cerah', '11C Pink Fair', 'Velvet Matte', 'Padat', 'Cool', 110000, 12),
(31, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Cerah', '22N Light Ivory', 'Velvet Matte', 'Padat', 'Cool', 110000, 8),
(32, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Kuning Langsat', '23W Warm Ivory', 'Velvet Matte', 'Padat', 'Light Warm', 110000, 5),
(33, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Sawo Matang', '33W Olive Beige', 'Velvet Matte', 'Padat', 'Warm Olive', 110000, 3),
(34, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Gelap', '43W Golden Sand', 'Velvet Matte', 'Padat', 'Neutral', 110000, 2),
(35, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Sensitif, Kombinasi, Berminyak', 'Cerah', '11C?Pink?Fair', 'Medium High Coverage', 'Creamy', 'Cool', 135000, 8),
(36, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Kombinasi, Kering', 'Kuning Langsat', '23W Warm Ivory', 'Dewy', 'Creamy', 'Light Warm', 135000, 6),
(37, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Kombinasi dan Berminyak', 'Sawo Matang', '32N Natural Beige', 'Glowing Natural', 'Creamy', 'Warm', 135000, 5),
(38, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Berminyak', 'Sawo Matang', '42N Neutral Sand', 'Glowing Natural', 'Creamy', 'Warm', 135000, 3),
(39, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Berminyak', 'Sawo Matang', '33W Olive Beige', 'Medium High Coverage', 'Creamy', 'Warm Olive', 135000, 2),
(40, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Semua Jenis Kulit', 'Sawo Matang', '43W Golden Sand', 'Medium High Coverage', 'Creamy', 'Warm', 135000, 1),
(41, 'Wardah', 'EyeXpert Matic Brow Definer', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '01 Light Brown', 'Natural Lembut', 'Cream to Powder', 'Cool', 65000, 7),
(42, 'Wardah', 'EyeXpert Matic Brow Definer', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '02 Dark Brown', 'Natural Lembut', 'Cream to Powder', 'Warm', 65000, 8),
(43, 'Wardah', 'EyeXpert Matic Brow Definer', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '03 Dark Grey', 'Natural Lembut', 'Cream to Powder', 'Warm', 65000, 4),
(44, 'Wardah', 'Exclusive Eyeshadow Palette', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '01 Sunset Brown', 'Pigmented Longwearing', 'Silky Lembut', 'Warm', 110000, 12),
(45, 'Wardah', 'Exclusive Eyeshadow Palette', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '02 Rose Glow', 'Pigmented Longwearing', 'Silky Lembut', 'Light Warm', 110000, 4),
(46, 'Wardah', 'EyeXpert The Volume Expert Macara', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'Etexpert', 'Menebalkan', 'Argan Oil', 'All', 80000, 8),
(47, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'kuning langsat, sawo matang', 'Dark Brown', 'Medium Natural', 'Cream to Powder', 'Warm', 40000, 13),
(48, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', 'Chocolate', 'Medium Natural', 'Cream to Powder', 'Light Warm', 40000, 9),
(49, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'Cerah, Sawo Matang', 'Ash Brown', 'Medium Natural', 'Cream to Powder', 'Neutral', 40000, 4),
(50, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'Gelap', 'Charcoal Grey', 'Medium Natural', 'Cream to Powder', 'Neutral', 40000, 3),
(51, 'YOU', 'Cloud Touch Blurring Skintint', 'Semua Jenis Kulit', 'Cerah', 'C203 Pink Sand', 'natural matte', 'Cair', 'Cool', 120000, 17),
(52, 'YOU', 'Cloud Touch Blurring Skintint', 'kombinasi, berminyak', 'Kuning Langsat', 'N402 Shell Ivory', 'velvet matte', 'Cair', 'Light Warm', 120000, 19),
(53, 'YOU', 'Cloud Touch Blurring Skintint', 'Semua Jenis Kulit', 'Sawo Matang', 'N504 Rose Vanilla', 'Soft Matte', 'Cair', 'Warm', 120000, 10),
(54, 'YOU', 'Cloud Touch Blurring Skintint', 'Normal, Berminyak, Kombinasi', 'Sawo Matang', 'W706 Warm Buff', 'Natural Matte', 'Cair', 'Warm', 120000, 5),
(55, 'YOU', 'Cloud Touch Blurring Skintint', 'kombinasi, kering, berminyak', 'Sawo Matang', 'W708 Creme Beige', 'Natural Matte', 'Cair', 'Warm', 120000, 4),
(56, 'YOU', 'Cloud Touch Blurring Skintint', 'Semua Jenis Kulit', 'Gelap', 'N610 Golden Honey', 'Natural Matte', 'Cair', 'Neutral', 120000, 2),
(57, 'YOU', 'Noutriwear Cushion Foundation Nourishing Poreless', 'normal, sensitif, kering', 'Cerah', 'C304?Pink?Nude', 'medium full coverage', 'Creamy', 'Cool', 130000, 15),
(58, 'YOU', 'Noutriwear Cushion Foundation Nourishing Poreless', 'Semua Jenis Kulit', 'Kuning Langsat', 'W703?Warm?Ivory', 'medium full coverage', 'Creamy', 'Light Warm', 130000, 12),
(59, 'YOU', 'Noutriwear Cushion Foundation Nourishing Poreless', 'Semua Jenis Kulit', 'sawo matang', 'N508?Medium?Beige', 'medium full coverage', 'Creamy', 'Warm', 130000, 5),
(60, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Cerah', 'R199 Airy Kiss', 'light airy matte', 'Water in oil', 'Cool', 75000, 15),
(61, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Kuning Langsat', 'R567 Breezy Day', 'light airy matte', 'Water in oil', 'Light Warm', 75000, 12),
(62, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Sawo Matang', 'R667 Puffy Sky', 'airy to velvety matte', 'Water in oil', 'Warm', 75000, 14),
(63, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Sawo Matang', 'R688 Blushing Sky', 'velvet matte', 'Water in oil', 'Warm', 75000, 9),
(64, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Sawo Matang', 'R868 Sun Fun', 'velvet matte', 'Water in oil', 'Warm', 75000, 12),
(65, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Gelap', 'P796 Misty Night', 'velvet matte', 'Water in oil', 'Neutral', 75000, 6),
(66, 'YOU', 'NoutriWear + Airy Fit Loose Powder Nourishing', 'Kombinasi, normal', 'Cerah', 'C302 Classic Ivory', 'Matte', 'Tabur', 'Cool', 65000, 8),
(67, 'YOU', 'NoutriWear + Airy Fit Loose Powder Nourishing', 'Normal, Kering', 'Kuning Langsat', 'N507 Shell Beige', '', 'Tabur', 'Yellow', 65000, 10),
(68, 'YOU', 'NoutriWear + Airy Fit Loose Powder Nourishing', 'Berminyak, Kombinasi', 'Sawo Matang', 'W804 Natural Buff', '', 'Tabur', 'Netral', 65000, 5),
(69, 'YOU', 'Fit Skin Poreless Primer', 'Semua Jenis Kulit', 'Semua Warna Kulit', '001 Natural', 'Matte', 'Gel', 'All', 60000, 8),
(70, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Cerah', 'R199?Airy Kiss', 'Coral Orange', 'Soft Velvet', 'Cool', 75000, 9),
(71, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Kuning Langsat', 'R667?Puffy Sky', 'Earthy Nude', 'Soft Velvet', 'Light Warm', 75000, 13),
(72, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Sawo Matang', 'R868?Sunn Fun', 'Oranye Cerah', 'Soft Velvet', 'Warm', 75000, 4),
(73, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Gelap', 'R688?Blushing Sky', 'Terracotta Rose', 'Soft Velvet', 'Neutral', 75000, 6),
(74, 'YOU', 'Lashtension Enhancing Fiber Mascara', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'Natural Curl Effect', 'Lash Fit', 'Creamy', 'All', 55000, 5),
(75, 'Pixy', 'Make It Glow Skin', 'Semua Jenis Kulit', 'Semua Warna Kulit', '101 Beige', 'Dewy', 'Creamy', 'All', 55000, 3),
(76, 'Pixy', 'Volume & Curl Maskara Black', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'Black', 'Volume & Curl', 'Waxy & Padat', 'All', 55000, 17),
(77, 'Pixy', 'End Matte Blush', 'Semua Jenis Kulit', 'Cerah', '02?Peach Pause', 'Soft Peach', 'Creamy', 'Cool', 40000, 18),
(78, 'Pixy', 'End Matte Blush', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang, Gelap', '03?Save Terracotta', 'Terracotta Nude', 'Creamy', 'Neutral', 40000, 10),
(79, 'Pixy', 'Wanderlust Quad Eyeshadow', 'Semua Jenis Kulit', 'Cerah', '03 Rosy Fields', 'Segar, Feminim', 'Powder, Cream', 'Cool', 67000, 6),
(80, 'Pixy', 'Wanderlust Quad Eyeshadow', 'Semua Jenis Kulit', 'Kuning Langsat', '02 Twilight Woods', 'soft brown netral', 'Powder, Cream', 'Light Warm', 67000, 4),
(81, 'Pixy', 'Wanderlust Quad Eyeshadow', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '01 Desert Sunset', 'soft brown netral', 'Powder, Cream', 'Warm', 67000, 2),
(82, 'Pixy', 'Make It Glow Cushion', 'Normal, kombinasi, berminyak', 'Cerah', '101 Light Beige', 'High Coverage', 'Creamy', 'Cool', 100000, 9),
(83, 'Pixy', 'Make It Glow Cushion', 'kombinasi, kering', 'Kuning Langsat', '201 Neutral Beige', 'High Coverage', 'Creamy', 'Light Warm', 100000, 13),
(84, 'Pixy', 'Make It Glow Cushion', 'Normal, Kombinasi', 'Sawo Matang, Gelap', '301 Medium Beige', 'High Coverage', 'Creamy', 'Warm', 100000, 5),
(85, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Cerah', 'D03?Never', 'Liquid Gloss', 'Plump Glaze', 'Cool', 130000, 15),
(86, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Kuning Langsat', 'D02?Vixen', 'Liquid Gloss', 'Plump Glaze', 'Light Warm', 130000, 14),
(87, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Sawo Matang', 'D07?Hallway', 'Liquid Gloss', 'Plump Glaze', 'Warm', 130000, 9),
(88, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Gelap', 'D11 Pompous', 'Liquid Gloss', 'Plump Glaze', 'Neutral', 130000, 9),
(89, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Gelap', 'D12 Vintage', 'Liquid Gloss', 'Plump Glaze', 'Neutral', 130000, 6),
(90, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi, Normal', 'Cerah', 'N10 Marble', 'Medium Matte', 'Cair', 'Cool', 170000, 5),
(91, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi, Normal', 'Cerah', 'C21 Pink Ivory', 'Medium Matte', 'Cair', 'Cool', 170000, 5),
(92, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi', 'Kuning Langsat', 'W22 Warm Ivory', 'Medium Matte', 'Cair', 'Light Warm', 170000, 4),
(93, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Kering, Normal', 'Kuning Langsat', 'W21 Coral Ivory', 'Medium Matte', 'Cair', 'Light Warm', 170000, 4),
(94, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi', 'Sawo Matang', 'W42 Warm Sand', 'Medium Matte', 'Cair', 'Warm', 170000, 2),
(95, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Kering, Normal', 'Sawo Matang', 'W41 Coral Sand', 'Medium Matte', 'Cair', 'Warm', 170000, 2),
(96, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Semua Jenis Kulit', 'Gelap', 'W60 Creme Cocoa', 'Medium Retained Matte', 'Cair', 'Netral', 170000, 5),
(97, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Semua Jenis Kulit', 'Gelap', 'C62 Rich Cocoa', 'Medium Retained Matte', 'Cair', 'Netral', 170000, 4),
(98, 'Make Over', 'PowerStay 24H Matte Powder', 'Berminyak, Kombinasi, Normal', 'Cerah', 'N10 Marble', 'Matte', 'Padat', 'Cool', 175000, 5),
(99, 'Make Over', 'PowerStay 24H Matte Powder', 'Kering, Kombinasi', '', 'C11 Pink Marble', 'Matte', 'Padat', 'Cool', 175000, 2),
(100, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '01 Caramel Coat', 'Glossy Natural Soft', 'Cair', 'Warm', 72500, 7),
(101, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '02 Peach Polish', 'Glossy Segar Muda', 'Cair', 'Light Warm', 72500, 8),
(102, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang, Gelap', '03 Dazzle Maple', 'Glossy Elegan', 'Cair', 'Warm', 72500, 4),
(103, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '04 Rosewood Radiance', 'Glossy Lembut Romantic', 'Cair', 'Light Warm', 72500, 8),
(104, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '05 Glazing Berry', 'Glossy Berani Glam', 'Cair', 'Warm', 72500, 4),
(105, 'Wardah', 'Glasting Liquid Lip', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '06 Ruby Sparks', 'Glossy Bold', 'Cair', 'Warm', 72500, 7),
(106, 'Wardah', 'Matte Lip Cream', 'Semua Jenis Kulit', 'Cerah', '09 Mauve On', 'Matte Chic', 'Creamy', 'Light Warm', 65000, 2),
(107, 'Wardah', 'Matte Lip Cream', 'Semua Jenis Kulit', 'Sawo Matang', '19 Have a Blush', 'Natural', 'Creamy', 'Warm', 65000, 7),
(108, 'Wardah', 'Matte Lip Cream', 'Semua Jenis Kulit', 'Sawo Matang', '21 Creampuccino', 'Natural Warm', 'Creamy', 'Warm', 65000, 10),
(109, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Cerah', '04 Pink Sweetheart', 'Segar Klasik', 'Creamy', 'Cool', 85000, 10),
(110, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Kuning Langsat', '02 Joyful Orange', 'Natural Warm', 'Creamy', 'Light Warm', 85000, 14),
(111, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Kuning Langsat', '10 Lively Coral', 'Natural Warm', 'Creamy', 'Light Warm', 85000, 16),
(112, 'Wardah', 'Colorfit Velvet Matte Lip Mousse', 'Semua Jenis Kulit', 'Sawo Matang', '14 Dainty Caramel', 'Nude Elegan', 'Creamy', 'Neutral', 85000, 18),
(113, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Cerah', '01?Rosemilk', 'Glossy Ringan', 'Watery Gel', 'Cool', 70000, 11),
(114, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '02?Pink', 'Glossy Fresh', 'Watery Gel', 'Light Warm', 70000, 10),
(115, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '03?Peach Creme', 'Glossy Dewy', 'Watery Gel', 'Warm', 70000, 9),
(116, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Sawo Matang, Kuning Langsat', '04?Caramel', 'Glossy Warm Nude', 'Watery Gel', 'Warm', 70000, 7),
(117, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Sawo Matang', '05?Cocoa Melt', 'Glossy Deep Brown Red', 'Watery Gel', 'Warm', 70000, 6),
(118, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Cerah', '06?Cherry', 'Glossy Red', 'Watery Gel', 'Cool', 70000, 8),
(119, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Gelap, Sawo Matang', '07?Plum Sorbet', 'Glossy Berry', 'Watery Gel', 'Warm', 70000, 5),
(120, 'Wardah', 'Moist Dew Tint', 'Semua Jenis Kulit', 'Gelap', '08?Mulberry', 'Glossy Vampy Look', 'Watery Gel', 'Neutral', 70000, 7),
(121, 'Wardah', 'Lightening Fresh BB Tint', 'Semua Jenis Kulit', 'Cerah', '01 Neutral Fair', 'Natural Matte', 'Creamy', 'Neutral', 45000, 7),
(122, 'Wardah', 'Lightening Fresh BB Tint', 'Kombinasi, Berminyak, Kering', 'Kuning Langsat', '02 Light Ivory', 'Natural Matte', 'Creamy', 'Light Warm', 45000, 7),
(123, 'Wardah', 'Lightening Fresh BB Tint', 'Normal, Kombinasi, Kering', 'Sawo Matang', '03 Warm Ivory', 'Dewy Natural', 'Creamy', 'Warm', 45000, 8),
(124, 'Wardah', 'Lightening Fresh BB Tint', 'Kering, Kombinasi', 'Gelap', '04 Neutral Beige', 'Dewy Natural', 'Creamy', 'Neutral', 45000, 7),
(125, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Cerah', '03 Summer Peach', 'Segar Cerah', 'Creamy', 'Cool', 65000, 16),
(126, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Kuning Langsat', '06 Soulful Brick', 'Hangat Segar', 'Creamy', 'Light Warm', 65000, 13),
(127, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Sawo Matang', '02 Merry Mauve', 'Hangat Segar', 'Creamy', 'Warm', 65000, 8),
(128, 'Wardah', 'Colorfit Cream Blush', 'Semua Jenis Kulit', 'Gelap', '05 Peaceful Plum', 'Dramatis dan Bold', 'Creamy', 'Neutral', 65000, 6),
(129, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Cerah', '11C Pink Fair', 'Velvet Matte', 'Padat', 'Cool', 110000, 12),
(130, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Cerah', '22N Light Ivory', 'Velvet Matte', 'Padat', 'Cool', 110000, 8),
(131, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Kuning Langsat', '23W Warm Ivory', 'Velvet Matte', 'Padat', 'Light Warm', 110000, 5),
(132, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Sawo Matang', '33W Olive Beige', 'Velvet Matte', 'Padat', 'Warm Olive', 110000, 3),
(133, 'Wardah', 'Colorfit Velvet Powder Foundation', 'Semua Jenis Kulit', 'Gelap', '43W Golden Sand', 'Velvet Matte', 'Padat', 'Neutral', 110000, 2),
(134, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Sensitif, Kombinasi, Berminyak', 'Cerah', '11C?Pink?Fair', 'Medium High Coverage', 'Creamy', 'Cool', 135000, 8),
(135, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Kombinasi, Kering', 'Kuning Langsat', '23W Warm Ivory', 'Dewy', 'Creamy', 'Light Warm', 135000, 6),
(136, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Kombinasi dan Berminyak', 'Sawo Matang', '32N Natural Beige', 'Glowing Natural', 'Creamy', 'Warm', 135000, 5),
(137, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Berminyak', 'Sawo Matang', '42N Neutral Sand', 'Glowing Natural', 'Creamy', 'Warm', 135000, 3),
(138, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Normal, Berminyak', 'Sawo Matang', '33W Olive Beige', 'Medium High Coverage', 'Creamy', 'Warm Olive', 135000, 2),
(139, 'Wardah', 'Colorfit Perfect Glow Cushion', 'Semua Jenis Kulit', 'Sawo Matang', '43W Golden Sand', 'Medium High Coverage', 'Creamy', 'Warm', 135000, 1),
(140, 'Wardah', 'EyeXpert Matic Brow Definer', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', '01 Light Brown', 'Natural Lembut', 'Cream to Powder', 'Cool', 65000, 7),
(141, 'Wardah', 'EyeXpert Matic Brow Definer', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '02 Dark Brown', 'Natural Lembut', 'Cream to Powder', 'Warm', 65000, 8),
(142, 'Wardah', 'EyeXpert Matic Brow Definer', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '03 Dark Grey', 'Natural Lembut', 'Cream to Powder', 'Warm', 65000, 4),
(143, 'Wardah', 'Exclusive Eyeshadow Palette', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '01 Sunset Brown', 'Pigmented Longwearing', 'Silky Lembut', 'Warm', 110000, 12),
(144, 'Wardah', 'Exclusive Eyeshadow Palette', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '02 Rose Glow', 'Pigmented Longwearing', 'Silky Lembut', 'Light Warm', 110000, 4),
(145, 'Wardah', 'EyeXpert The Volume Expert Macara', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'Etexpert', 'Menebalkan', 'Argan Oil', 'All', 80000, 8),
(146, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'kuning langsat, sawo matang', 'Dark Brown', 'Medium Natural', 'Cream to Powder', 'Warm', 40000, 13),
(147, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', 'Chocolate', 'Medium Natural', 'Cream to Powder', 'Light Warm', 40000, 9),
(148, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'Cerah, Sawo Matang', 'Ash Brown', 'Medium Natural', 'Cream to Powder', 'Neutral', 40000, 4),
(149, 'YOU', 'Treardrop Brow Definer', 'Semua Jenis Kulit', 'Gelap', 'Charcoal Grey', 'Medium Natural', 'Cream to Powder', 'Neutral', 40000, 3),
(150, 'YOU', 'Cloud Touch Blurring Skintint', 'Semua Jenis Kulit', 'Cerah', 'C203 Pink Sand', 'natural matte', 'Cair', 'Cool', 120000, 17),
(151, 'YOU', 'Cloud Touch Blurring Skintint', 'kombinasi, berminyak', 'Kuning Langsat', 'N402 Shell Ivory', 'velvet matte', 'Cair', 'Light Warm', 120000, 19),
(152, 'YOU', 'Cloud Touch Blurring Skintint', 'Semua Jenis Kulit', 'Sawo Matang', 'N504 Rose Vanilla', 'Soft Matte', 'Cair', 'Warm', 120000, 10),
(153, 'YOU', 'Cloud Touch Blurring Skintint', 'Normal, Berminyak, Kombinasi', 'Sawo Matang', 'W706 Warm Buff', 'Natural Matte', 'Cair', 'Warm', 120000, 5),
(154, 'YOU', 'Cloud Touch Blurring Skintint', 'kombinasi, kering, berminyak', 'Sawo Matang', 'W708 Creme Beige', 'Natural Matte', 'Cair', 'Warm', 120000, 4),
(155, 'YOU', 'Cloud Touch Blurring Skintint', 'Semua Jenis Kulit', 'Gelap', 'N610 Golden Honey', 'Natural Matte', 'Cair', 'Neutral', 120000, 2),
(156, 'YOU', 'Noutriwear Cushion Foundation Nourishing Poreless', 'normal, sensitif, kering', 'Cerah', 'C304?Pink?Nude', 'medium full coverage', 'Creamy', 'Cool', 130000, 15),
(157, 'YOU', 'Noutriwear Cushion Foundation Nourishing Poreless', 'Semua Jenis Kulit', 'Kuning Langsat', 'W703?Warm?Ivory', 'medium full coverage', 'Creamy', 'Light Warm', 130000, 12),
(158, 'YOU', 'Noutriwear Cushion Foundation Nourishing Poreless', 'Semua Jenis Kulit', 'sawo matang', 'N508?Medium?Beige', 'medium full coverage', 'Creamy', 'Warm', 130000, 5),
(159, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Cerah', 'R199 Airy Kiss', 'light airy matte', 'Water in oil', 'Cool', 75000, 15),
(160, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Kuning Langsat', 'R567 Breezy Day', 'light airy matte', 'Water in oil', 'Light Warm', 75000, 12),
(161, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Sawo Matang', 'R667 Puffy Sky', 'airy to velvety matte', 'Water in oil', 'Warm', 75000, 14),
(162, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Sawo Matang', 'R688 Blushing Sky', 'velvet matte', 'Water in oil', 'Warm', 75000, 9),
(163, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Sawo Matang', 'R868 Sun Fun', 'velvet matte', 'Water in oil', 'Warm', 75000, 12),
(164, 'YOU', 'Cloud Paint Airy Fixing Tint Lip Tint Stain', 'Semua Jenis Kulit', 'Gelap', 'P796 Misty Night', 'velvet matte', 'Water in oil', 'Neutral', 75000, 6),
(165, 'YOU', 'NoutriWear + Airy Fit Loose Powder Nourishing', 'Kombinasi, normal', 'Cerah', 'C302 Classic Ivory', 'Matte', 'Tabur', 'Cool', 65000, 8),
(166, 'YOU', 'NoutriWear + Airy Fit Loose Powder Nourishing', 'Normal, Kering', 'Kuning Langsat', 'N507 Shell Beige', '', 'Tabur', 'Yellow', 65000, 10),
(167, 'YOU', 'NoutriWear + Airy Fit Loose Powder Nourishing', 'Berminyak, Kombinasi', 'Sawo Matang', 'W804 Natural Buff', '', 'Tabur', 'Netral', 65000, 5),
(168, 'YOU', 'Fit Skin Poreless Primer', 'Semua Jenis Kulit', 'Semua Warna Kulit', '001 Natural', 'Matte', 'Gel', 'All', 60000, 8),
(169, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Cerah', 'R199?Airy Kiss', 'Coral Orange', 'Soft Velvet', 'Cool', 75000, 9),
(170, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Kuning Langsat', 'R667?Puffy Sky', 'Earthy Nude', 'Soft Velvet', 'Light Warm', 75000, 13),
(171, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Sawo Matang', 'R868?Sunn Fun', 'Oranye Cerah', 'Soft Velvet', 'Warm', 75000, 4),
(172, 'YOU', 'Cloud Touch Fixing Lip Tint Soft Velvet', 'Semua Jenis Kulit', 'Gelap', 'R688?Blushing Sky', 'Terracotta Rose', 'Soft Velvet', 'Neutral', 75000, 6),
(173, 'YOU', 'Lashtension Enhancing Fiber Mascara', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'Natural Curl Effect', 'Lash Fit', 'Creamy', 'All', 55000, 5),
(174, 'Pixy', 'Make It Glow Skin', 'Semua Jenis Kulit', 'Semua Warna Kulit', '101 Beige', 'Dewy', 'Creamy', 'All', 55000, 3),
(175, 'Pixy', 'Volume & Curl Maskara Black', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'Black', 'Volume & Curl', 'Waxy & Padat', 'All', 55000, 17),
(176, 'Pixy', 'End Matte Blush', 'Semua Jenis Kulit', 'Cerah', '02?Peach Pause', 'Soft Peach', 'Creamy', 'Cool', 40000, 18),
(177, 'Pixy', 'End Matte Blush', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang, Gelap', '03?Save Terracotta', 'Terracotta Nude', 'Creamy', 'Neutral', 40000, 10),
(178, 'Pixy', 'Wanderlust Quad Eyeshadow', 'Semua Jenis Kulit', 'Cerah', '03 Rosy Fields', 'Segar, Feminim', 'Powder, Cream', 'Cool', 67000, 6),
(179, 'Pixy', 'Wanderlust Quad Eyeshadow', 'Semua Jenis Kulit', 'Kuning Langsat', '02 Twilight Woods', 'soft brown netral', 'Powder, Cream', 'Light Warm', 67000, 4),
(180, 'Pixy', 'Wanderlust Quad Eyeshadow', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '01 Desert Sunset', 'soft brown netral', 'Powder, Cream', 'Warm', 67000, 2),
(181, 'Pixy', 'Make It Glow Cushion', 'Normal, kombinasi, berminyak', 'Cerah', '101 Light Beige', 'High Coverage', 'Creamy', 'Cool', 100000, 9),
(182, 'Pixy', 'Make It Glow Cushion', 'kombinasi, kering', 'Kuning Langsat', '201 Neutral Beige', 'High Coverage', 'Creamy', 'Light Warm', 100000, 13),
(183, 'Pixy', 'Make It Glow Cushion', 'Normal, Kombinasi', 'Sawo Matang, Gelap', '301 Medium Beige', 'High Coverage', 'Creamy', 'Warm', 100000, 5),
(184, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Cerah', 'D03?Never', 'Liquid Gloss', 'Plump Glaze', 'Cool', 130000, 15),
(185, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Kuning Langsat', 'D02?Vixen', 'Liquid Gloss', 'Plump Glaze', 'Light Warm', 130000, 14),
(186, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Sawo Matang', 'D07?Hallway', 'Liquid Gloss', 'Plump Glaze', 'Warm', 130000, 9),
(187, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Gelap', 'D11 Pompous', 'Liquid Gloss', 'Plump Glaze', 'Neutral', 130000, 9),
(188, 'Make Over', 'Powerstay Glazed Lock Lip Pigmented', 'Semua Jenis Kulit', 'Gelap', 'D12 Vintage', 'Liquid Gloss', 'Plump Glaze', 'Neutral', 130000, 6),
(189, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi, Normal', 'Cerah', 'N10 Marble', 'Medium Matte', 'Cair', 'Cool', 170000, 5),
(190, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi, Normal', 'Cerah', 'C21 Pink Ivory', 'Medium Matte', 'Cair', 'Cool', 170000, 5),
(191, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi', 'Kuning Langsat', 'W22 Warm Ivory', 'Medium Matte', 'Cair', 'Light Warm', 170000, 4),
(192, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Kering, Normal', 'Kuning Langsat', 'W21 Coral Ivory', 'Medium Matte', 'Cair', 'Light Warm', 170000, 4),
(193, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Berminyak, Kombinasi', 'Sawo Matang', 'W42 Warm Sand', 'Medium Matte', 'Cair', 'Warm', 170000, 2),
(194, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Kering, Normal', 'Sawo Matang', 'W41 Coral Sand', 'Medium Matte', 'Cair', 'Warm', 170000, 2),
(195, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Semua Jenis Kulit', 'Gelap', 'W60 Creme Cocoa', 'Medium Retained Matte', 'Cair', 'Netral', 170000, 5),
(196, 'Make Over', 'Power Stay 24H Weightless Liquid Foundation', 'Semua Jenis Kulit', 'Gelap', 'C62 Rich Cocoa', 'Medium Retained Matte', 'Cair', 'Netral', 170000, 4),
(197, 'Make Over', 'PowerStay 24H Matte Powder', 'Berminyak, Kombinasi, Normal', 'Cerah', 'N10 Marble', 'Matte', 'Padat', 'Cool', 175000, 5),
(198, 'Make Over', 'PowerStay 24H Matte Powder', 'Kering, Kombinasi', '', 'C11 Pink Marble', 'Matte', 'Padat', 'Cool', 175000, 2),
(199, 'Make Over', 'PowerStay 24H Matte Powder', 'Berminyak, Kombinasi', 'Kuning Langsat', 'W22 Warm Ivory', 'Matte', 'Padat', 'Light Warm', 175000, 4),
(200, 'Make Over', 'PowerStay 24H Matte Powder', 'Kering, Normal', '', 'W12 Warm Marble', 'Matte', 'Padat', 'Light Warm', 175000, 3),
(201, 'Make Over', 'PowerStay 24H Matte Powder', 'Berminyak, Kombinasi', 'Sawo Matang', 'W30 Creme Beige', 'Matte', 'Padat', 'Warm', 175000, 3),
(202, 'Make Over', 'PowerStay 24H Matte Powder', 'Berminyak, Kombinasi', 'Sawo Matang', 'W42 Warm Sand', 'Matte', 'Padat', 'Warm', 175000, 8),
(203, 'Make Over', 'PowerStay 24H Matte Powder', 'Kering, Normal', 'Sawo Matang', 'N40 Creme Sand', 'Matte', 'Padat', 'Warm', 175000, 7),
(204, 'Make Over', 'PowerStay 24H Matte Powder', 'Semua Jenis Kulit', 'Gelap', 'W60 Creme Cocoa', 'Matte', 'Padat', 'Neutral', 175000, 6),
(205, 'Make Over', 'PowerStay 24H Matte Powder', 'Semua Jenis Kulit', 'Gelap', 'C62 Rich Cocoa', 'Matte', 'Padat', 'Neutral', 175000, 3),
(206, 'Make Over', 'PowerStay 24H Matte Powder', 'Semua Jenis Kulit', 'Gelap', 'N50 Tan', 'Matte', 'Padat', 'Neutral', 175000, 8),
(207, 'Make Over', 'Velvet Mattifying Primer', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'M01 Natural', 'Matte', 'Gel', 'All', 105000, 5),
(208, 'La Tulipe', 'Pore Refining Primer', 'Semua Jenis Kulit', 'Semua Warna Kulit', 'L00 Natural', 'Matte', 'Cream', 'All', 65000, 15),
(209, 'La Tulipe', 'Liptint Serum', 'Semua Jenis Kulit', 'Cerah', '04?Oopsy Daisy', 'Glosy Pink Muda Coklat', 'Cair', 'Cool', 55000, 12),
(210, 'La Tulipe', 'Liptint Serum', 'Semua Jenis Kulit', 'Kuning Langsat', '06?Cherry Blossom', 'Merah orange', 'Cair', 'Light Warm', 55000, 10),
(211, 'La Tulipe', 'Liptint Serum', 'Semua Jenis Kulit', 'Sawo Matang', '05?Love Lily', 'Merah orange kecoklatan', 'Cair', 'Warm', 55000, 13),
(212, 'La Tulipe', 'Liptint Serum', 'Semua Jenis Kulit', 'Gelap', '03?Midnight Orchid', 'Merah kecoklatan', 'Cair', 'Neutral', 55000, 6),
(213, 'La Tulipe', 'Flawless Pressed Powder', 'Normal, Kombinasi, Kering', 'Cerah', 'Light', 'Natural Matte', 'Padat', 'Cool', 65000, 8),
(214, 'La Tulipe', 'Flawless Pressed Powder', 'Semua Jenis Kulit', 'Kuning Langsat', 'Medium', 'Natural Matte', 'Padat', 'Light Warm', 65000, 6),
(215, 'La Tulipe', 'Flawless Pressed Powder', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', 'Dark', 'Natural Matte', 'Padat', 'Neutral', 65000, 8),
(216, 'Inez', 'Dewy Glow Creamy Blusher', 'Semua Jenis Kulit', 'Cerah', 'Creamy Peach', 'Natural Matte', 'Creamy', 'Cool', 57000, 13),
(217, 'Inez', 'Dewy Glow Creamy Blusher', 'Semua Jenis Kulit', 'Sawo matang', 'Melted Copper', 'Natural Matte', 'Creamy', 'Warm', 57000, 8),
(218, 'Inez', 'Dewy Glow Creamy Blusher', 'Semua Jenis Kulit', 'Kuning Langsat', 'Lovable Coral', 'Natural Matte', 'Creamy', 'Light Warm', 57000, 10),
(219, 'Inez', 'Dewy Glow Creamy Blusher', 'Semua Jenis Kulit', 'Gelap', 'Sweet Pink', 'Natural Matte', 'Creamy', 'Neutral', 57000, 5),
(220, 'Inez', 'Color Collection', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '02 Casablanca', 'Beige Cokelat Natural', 'Powdery', 'Light Warm', 57000, 10),
(221, 'Inez', 'Color Collection', 'Semua Jenis Kulit', 'Sawo Matang', '07 Pattaya', 'Soft Peach Brown', 'Powdery', 'Warm', 57000, 9),
(222, 'Inez', 'Color Collection', 'Semua Jenis Kulit', 'Gelap', '04 Amsterdam', 'Shimmer Metallic', 'Powdery', 'Neutral', 57000, 5),
(223, 'Inez', 'Color Collection', 'Semua Jenis Kulit', 'Gelap', '10 Vienna', 'Shimmer Metallic', 'Powdery', 'Neutral', 57000, 5),
(224, 'Inez', 'Plush Lash Lengthening', 'Semua Jenis Kulit', 'Gelap', 'Lenghthening', 'Panjang dan Lentik', 'Powdery', 'Creamy Pekat', 60000, 4),
(225, 'Ushas', 'Eyebrow Powder Gel', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', 'No 2 Brown', 'Netral', 'Powder, Gel', 'Light Warm', 55000, 15),
(226, 'Ushas', 'Eyebrow Powder Gel', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', 'No1 Black', 'Netral', 'Powder, Gel', 'Warm', 55000, 12),
(227, 'Fanbo', 'Precious White BB Cream', 'Semua Jenis Kulit', 'Cerah', '01?Light', 'Satin Natural', 'Creamy', 'Cool', 55000, 5),
(228, 'Fanbo', 'Precious White BB Cream', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang, Gelap', '02?Beige', 'Satin Natural', 'Creamy', 'Cool', 55000, 12),
(229, 'Fanbo', 'Professional Two Way Cake', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang', '03 Natural Beige', 'Medium Coverage', 'Padat', 'Neutral', 105000, 10),
(230, 'Fanbo', 'Eyebrow Pencil Gold', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat', 'Coklat', 'Cokelat Gelap', 'Pensil', 'Cool', 45000, 3),
(231, 'Fanbo', 'Eyebrow Pencil Gold', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', 'Black', 'Hitam Gelap', 'Pensil', 'Warm', 45000, 3),
(232, 'Rivera', 'Bareskinned Powder Foundation', 'Semua Jenis Kulit', 'Cerah', '01 Fair Light', 'Coverage Medium', 'Padat', 'Cool', 45000, 5),
(233, 'Rivera', 'Bareskinned Powder Foundation', 'Semua Jenis Kulit', 'Kuning Langsat', '02 Light Medium', 'Coverage Medium', 'Padat', 'Light Warm', 45000, 10),
(234, 'Rivera', 'Bareskinned Powder Foundation', 'Semua Jenis Kulit', 'Sawo Matang', '03 Medium Tan', 'Coverage Medium', 'Padat', 'Warm', 45000, 7),
(235, 'Rivera', 'Gotta Be Matte Lipcream', 'Semua Jenis Kulit', 'Cerah', '301?Vibrant?Red', 'Velvet Matte', 'Creamy', 'Cool', 125000, 8),
(236, 'Rivera', 'Gotta Be Matte Lipcream', 'Semua Jenis Kulit', 'Kuning Langsat', '310?Coral?Nude', 'Velvet Matte', 'Creamy', 'Light Warm', 125000, 18),
(237, 'Rivera', 'Gotta Be Matte Lipcream', 'Semua Jenis Kulit', 'Sawo Matang', '?302?Exotic?Maroon', 'Velvet Matte', 'Creamy', 'Warm', 125000, 4),
(238, 'Rivera', 'Gotta Be Matte Lipcream', 'Semua Jenis Kulit', 'Gelap', '?303?Retro?Mauve', 'Velvet Matte', 'Creamy', 'Neutral', 125000, 8),
(239, 'Dazzle Me', 'Better Than Filter Fixed Loose Powder', 'Semua Jenis Kulit', 'Cerah, Kuning Langsat, Gelap', 'T01 True Translucent', 'Matte Natural', 'Tabur', 'Cool', 60000, 15),
(240, 'Dazzle Me', 'Better Than Filter Fixed Loose Powder', 'Semua Jenis Kulit', 'Kuning Langsat', 'C02 Light Ivory', 'Matte Natural', 'Tabur', 'Light Warm', 60000, 17),
(241, 'Dazzle Me', 'Better Than Filter Fixed Loose Powder', 'Semua Jenis Kulit', 'Sawo Matang', 'N03 Medium Sand', 'Matte Natural', 'Tabur', 'Warm', 60000, 6),
(242, 'Dazzle Me', 'The World Traveler Eyeshadow Pallet', 'Semua Jenis Kulit', 'Kuning Langsat, Sawo Matang, Gelap', '01 Arabian Nights', 'Matte', 'Powder', 'Warm', 55000, 10),
(243, 'Dazzle Me', 'The World Traveler Eyeshadow Pallet', 'Semua Jenis Kulit', 'Cerah', '02 California Dreams', 'Matte', 'Powder', 'Cool', 55000, 5),
(244, 'Dazzle Me', 'Mousse Lip Stick Sliky', 'Semua Jenis Kulit', 'Cerah', 'Rainbow Rain', 'Merah Cherry', 'Mousse?Silky', 'Cool', 45000, 12),
(245, 'Dazzle Me', 'Mousse Lip Stick Sliky', 'Semua Jenis Kulit', 'Kuning Langsat', 'Pumpkin Magic', 'Coral Oranye', 'Mousse?Silky', 'Light Warm', 45000, 10),
(246, 'Dazzle Me', 'Mousse Lip Stick Sliky', 'Semua Jenis Kulit', 'Sawo Matang', 'Release Me', 'Cokelat Nude', 'Mousse?Silky', 'Warm', 45000, 7),
(247, 'Dazzle Me', 'Mousse Lip Stick Sliky', 'Semua Jenis Kulit', 'Gelap', 'Blazing Hot', 'Merah Gelap', 'Mousse?Silky', 'Neutral', 45000, 10),
(248, 'Dazzle Me', 'Color Chrome Lip Glaze Lipstick Balm', 'Semua Jenis Kulit', 'Cerah', '01?Foxy Pink', 'Soft Rosy Pink', 'Buttery Silky Glossy', 'Cool', 40000, 8),
(249, 'Dazzle Me', 'Color Chrome Lip Glaze Lipstick Balm', 'Semua Jenis Kulit', 'Kuning Langsat', '03?Ginger Fire', 'Coral Peach', 'Buttery Silky Glossy', 'Cool', 40000, 10),
(250, 'Dazzle Me', 'Color Chrome Lip Glaze Lipstick Balm', 'Semua Jenis Kulit', 'Sawo Matng', '05?Maple Hazle', 'Muted Rose Brown', 'Buttery Silky Glossy', 'Cool', 40000, 5),
(251, 'Dazzle Me', 'Color Chrome Lip Glaze Lipstick Balm', 'Semua Jenis Kulit', 'Gelap', '10?Smoke Auburn', 'Deep Burnt Brown', 'Buttery Silky Glossy', 'Cool', 40000, 7),
(252, 'Dazzle Me', 'Acne Cover & Correct Skintint', 'Berminyak, Berjerawat', 'Cerah', 'W01 Light Ivory', 'Semi Matte', 'Cair', 'Fair Neutral Warm', 55000, 8),
(253, 'Dazzle Me', 'Acne Cover & Correct Skintint', 'Berminyak, Berjerawat', 'Cerah', 'W02 Light Bone', 'Semi Matte', 'Cair', 'Fair Neutral Warm', 55000, 8),
(254, 'Dazzle Me', 'Acne Cover & Correct Skintint', 'Berminyak, Berjerawat', 'Kuning Langsat', 'W04 Yellow Beige', 'Semi Matte', 'Cair', 'Light Warm', 55000, 6),
(255, 'Dazzle Me', 'Acne Cover & Correct Skintint', 'Berminyak, Berjerawat', 'Sawo Matang', 'C05 Medium Pink', 'Semi Matte', 'Cair', 'Medium Cool', 55000, 10),
(256, 'Dazzle Me', 'Acne Cover & Correct Skintint', 'Berminyak, Berjerawat', 'Sawo Matang', 'N06 Medium Almond', 'Semi Matte', 'Cair', 'Neutral', 55000, 10),
(257, 'Dazzle Me', 'Acne Cover & Correct Skintint', 'Berminyak, Berjerawat', 'Gelap', 'W08 Warm Cashew', 'Semi Matte', 'Cair', 'Neutral', 55000, 5),
(258, 'Dazzle Me', 'Acne Armor Flawless Flexx Compact Powder', 'Berminyak, Berjerawat', 'Cerah', 'W01 Light Ivory', 'Matte Natural', 'Padat', 'Cool', 55000, 5),
(259, 'Dazzle Me', 'Acne Armor Flawless Flexx Compact Powder', 'Berminyak, Berjerawat', 'Kuning Langsat', 'C02 Pink Fair', 'Matte Natural', 'Padat', 'Light Warm', 55000, 7),
(260, 'Dazzle Me', 'Acne Armor Flawless Flexx Compact Powder', 'Berminyak, Berjerawat', 'Sawo Matang', 'C06 Pink Beige', 'Matte Natural', 'Padat', 'Warm', 55000, 3),
(261, 'Dazzle Me', 'Acne Armor Flawless Flexx Compact Powder', 'Berminyak, Berjerawat', 'Gelap', 'N08 Hazelnut', 'Matte Natural', 'Padat', 'Neutral', 55000, 5),
(262, 'BNB Barenbliss', 'Bloomatte Perfect Zoom Cover Cushion', 'Kering, Berminyak, Sensitif', 'Cerah', 'FN1?Aster', 'Matte Natural', 'Liquid Creamy', 'Cool', 150000, 10),
(263, 'BNB Barenbliss', 'Bloomatte Perfect Zoom Cover Cushion', 'Kering, Berminyak, Sensitif', 'Kuning Langsat', 'LW2?Daisy', 'Matte Natural', 'Liquid Creamy', 'Light Warm', 150000, 12),
(264, 'BNB Barenbliss', 'Bloomatte Perfect Zoom Cover Cushion', 'Kering, Berminyak, Sensitif', 'Sawo Matang', 'MW1?Gardenia', 'Matte Natural', 'Liquid Creamy', 'Warm', 150000, 7),
(265, 'OMG', 'Coverlast Liquid Foundation', 'Berminyak, Kombinasi Normal', 'Cerah', '13C Ivory', 'Matte Natural', 'Cair', 'Cool', 30000, 5),
(266, 'OMG', 'Coverlast Liquid Foundation', 'Berminyak, Kombinasi Normal', 'Kuning Langsat', '21W Light', 'Matte Natural', 'Cair', 'Light Warm', 30000, 7),
(267, 'OMG', 'Coverlast Liquid Foundation', 'Berminyak, Kombinasi Normal', 'Kuning Langsat', '31W Beige', 'Matte Natural', 'Cair', '', 30000, 12),
(268, 'OMG', 'Coverlast Liquid Foundation', 'Berminyak, Kombinasi Normal', 'Sawo Matang', '41W Sand', 'Matte Natural', 'Cair', 'Warm', 30000, 15),
(269, 'OMG', 'Coverlast Liquid Foundation', 'Berminyak, Kombinasi Normal', 'Gelap', '52N Caramel', 'Matte Natural', 'Cair', 'Neutral', 30000, 10),
(270, 'OMG', 'Oh My Glam Glassy Lip Tint', 'Semua Jenis Kulit', 'Cerah', '01?Crepe', 'Natural Glaze', 'Silky Mousse', 'Cool', 30000, 7),
(271, 'OMG', 'Oh My Glam Glassy Lip Tint', 'Semua Jenis Kulit', 'Kuning Langsat', '02?Sienna', 'Merah Hangat', 'Silky Mousse', 'Light Warm', 30000, 6),
(272, 'OMG', 'Oh My Glam Glassy Lip Tint', 'Semua Jenis Kulit', 'Sawo Matang', '05?Caramel', 'Nude', 'Silky Mousse', 'Warm', 30000, 7),
(273, 'OMG', 'Oh My Glam Glassy Lip Tint', 'Semua Jenis Kulit', 'Gelap', '03?Spring', 'Coral Merah', 'Silky Mousse', 'Light Warm', 30000, 6),
(274, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Cerah, Gelap', '01?Forest Berry', 'Medium Warm Pink', 'Velvet Matte', 'Neutral', 35000, 8),
(275, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Sawo Matang, Gelap', '02?Brown Sugar', 'Brown Hint Orange', 'Velvet Matte', 'Warm', 35000, 17),
(276, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Kuning Langsat', '03?Salted Caramel', 'Nude', 'Velvet Matte', 'Light Warm', 35000, 10),
(277, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Kuning Langsat', '01ÿNot Today', 'Merah Cerah', 'Glossy', 'Cool', 45000, 6),
(278, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Kuning Langsat', '02ÿYes Honey', 'Coral Nude Hangat', 'Glossy', 'Light Warm', 45000, 7),
(279, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Kuning Langsat', '03ÿThank You', 'Peachy Pink', 'Glossy', 'Light Warm', 45000, 3),
(280, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Kuning Langsat', '05ÿSpeechless', 'Cokelat Hangat', 'Glossy', 'Warm', 45000, 5),
(281, 'Hanasui', 'Mattedorable Lip Cream Boba', 'Semua Jenis Kulit', 'Kuning Langsat', '06ÿStay Cool', 'Nude', 'Glossy', 'Neutral', 45000, 15);

-- --------------------------------------------------------

--
-- Table structure for table `riwayat`
--

CREATE TABLE `riwayat` (
  `id_riwayat` int(11) NOT NULL,
  `id_pengguna` int(11) DEFAULT NULL,
  `tanggal` datetime DEFAULT current_timestamp(),
  `pilihan_kategori_produk` text DEFAULT NULL,
  `pilihan_jenis_kulit` text DEFAULT NULL,
  `pilihan_warna_kulit` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat`
--

INSERT INTO `riwayat` (`id_riwayat`, `id_pengguna`, `tanggal`, `pilihan_kategori_produk`, `pilihan_jenis_kulit`, `pilihan_warna_kulit`) VALUES
(6, 1, '2025-07-29 13:09:36', 'Lip Glasting', 'Kombinasi', 'Kuning Langsat, Sawo Matang'),
(7, 3, '2025-08-12 10:11:34', 'Skintint', 'Kombinasi', 'Sawo Matang');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_detail`
--

CREATE TABLE `riwayat_detail` (
  `id_riwayat_detail` int(11) NOT NULL,
  `id_riwayat` int(11) DEFAULT NULL,
  `id_rekomendasi` int(11) DEFAULT NULL,
  `skor` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat_detail`
--

INSERT INTO `riwayat_detail` (`id_riwayat_detail`, `id_riwayat`, `id_rekomendasi`, `skor`) VALUES
(1, 6, 1, 0.756),
(2, 6, 100, 0.717),
(3, 6, 3, 0.684),
(4, 7, 268, 0.53),
(5, 7, 52, 0.354),
(6, 7, 151, 0.354);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`);

--
-- Indexes for table `rekomendasi`
--
ALTER TABLE `rekomendasi`
  ADD PRIMARY KEY (`id_rekomendasi`);

--
-- Indexes for table `riwayat`
--
ALTER TABLE `riwayat`
  ADD PRIMARY KEY (`id_riwayat`);

--
-- Indexes for table `riwayat_detail`
--
ALTER TABLE `riwayat_detail`
  ADD PRIMARY KEY (`id_riwayat_detail`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `rekomendasi`
--
ALTER TABLE `rekomendasi`
  MODIFY `id_rekomendasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=283;

--
-- AUTO_INCREMENT for table `riwayat`
--
ALTER TABLE `riwayat`
  MODIFY `id_riwayat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `riwayat_detail`
--
ALTER TABLE `riwayat_detail`
  MODIFY `id_riwayat_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
