-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: sql100.infinityfree.com
-- Thời gian đã tạo: Th3 24, 2026 lúc 03:51 AM
-- Phiên bản máy phục vụ: 11.4.10-MariaDB
-- Phiên bản PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `if0_40534052_qlhaisan`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('admin','staff') NOT NULL DEFAULT 'admin',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `full_name`, `role`, `is_active`, `created_at`) VALUES
(1, 'admin', '1234567', 'Quản trị hệ thống', 'admin', 1, '2025-11-27 23:49:30');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `don_hang`
--

CREATE TABLE `don_hang` (
  `id` int(10) UNSIGNED NOT NULL,
  `khach_id` int(10) UNSIGNED NOT NULL,
  `ma_don` varchar(50) NOT NULL,
  `product` varchar(100) NOT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `unit_price` int(11) NOT NULL DEFAULT 0,
  `total` int(11) NOT NULL DEFAULT 0,
  `paid_amount` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `note` text DEFAULT NULL,
  `use_stock` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `don_hang`
--

INSERT INTO `don_hang` (`id`, `khach_id`, `ma_don`, `product`, `quantity`, `unit_price`, `total`, `paid_amount`, `created_at`, `updated_at`, `note`, `use_stock`) VALUES
(70, 11, 'DH2512140852014158', 'Càng Xô', '16.00', 290000, 4640000, 4640000, '2025-12-14 08:51:00', '2025-12-13 17:52:25', NULL, 1),
(71, 12, 'DH2512140855256376', 'Đùi 260', '30.00', 320000, 9600000, 9600000, '2025-12-14 08:54:00', NULL, NULL, 1),
(72, 13, 'DH2512141947218873', 'Càng A', '1.00', 380000, 380000, 0, '2025-12-14 19:46:00', NULL, NULL, 1),
(73, 11, 'DH2512141952269802', 'Miếng Vỉ', '1.00', 150000, 150000, 0, '2025-12-14 19:52:00', NULL, NULL, 1),
(74, 11, 'DH2512141952414274', 'Que Đỏ', '1.00', 200000, 200000, 0, '2025-12-14 19:52:00', NULL, NULL, 1),
(75, 12, 'DH2601011923454873', 'Càng A', '1.00', 340000, 340000, 0, '2026-01-01 19:23:00', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `kho_san_pham`
--

CREATE TABLE `kho_san_pham` (
  `id` int(11) NOT NULL,
  `product` varchar(100) NOT NULL,
  `quantity` decimal(10,2) NOT NULL DEFAULT 0.00,
  `unit_cost` int(11) NOT NULL DEFAULT 0,
  `note` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `kho_san_pham`
--

INSERT INTO `kho_san_pham` (`id`, `product`, `quantity`, `unit_cost`, `note`, `created_at`) VALUES
(1, 'Càng Xô', '100000.00', 0, '', '2025-11-28 16:14:00'),
(2, 'Càng Xô', '3000.00', 128000, '', '2025-11-28 16:35:00'),
(3, 'Càng Xô', '3000.00', 128000, '', '2025-11-28 18:42:00'),
(4, 'Sò điệp', '300.00', 150000, '', '2025-11-28 18:43:00'),
(5, 'Càng A', '15.00', 250000, '', '2025-11-28 21:42:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `san_pham`
--

CREATE TABLE `san_pham` (
  `id` int(10) UNSIGNED NOT NULL,
  `ten_san_pham` varchar(100) NOT NULL,
  `ma_san_pham` varchar(50) DEFAULT NULL,
  `don_vi` varchar(20) NOT NULL DEFAULT 'kg',
  `gia_kg` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `san_pham`
--

INSERT INTO `san_pham` (`id`, `ten_san_pham`, `ma_san_pham`, `don_vi`, `gia_kg`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Càng Xô', 'CX', 'kg', 290000, 1, '2025-11-27 08:03:33', NULL),
(2, 'Càng A', 'CA', 'kg', 380000, 1, '2025-11-27 08:03:33', NULL),
(3, 'CRX', 'CRX', 'kg', 315000, 1, '2025-11-27 08:03:33', NULL),
(4, 'CRX Lớn', 'CRXL', 'kg', 420000, 1, '2025-11-27 08:03:33', NULL),
(5, 'Miếng Xô Đông', 'MXD', 'kg', 150000, 1, '2025-11-27 08:03:33', NULL),
(6, 'Miếng Vỉ', 'MV', 'kg', 150000, 1, '2025-11-27 08:03:33', NULL),
(7, 'Miếng 170', 'M170', 'kg', 170000, 1, '2025-11-27 08:03:33', NULL),
(8, 'Que Đỏ', 'QD', 'kg', 200000, 1, '2025-11-27 08:03:33', NULL),
(9, 'Đùi 260', 'D260', 'kg', 260000, 1, '2025-11-27 08:03:33', NULL),
(10, 'Sò điệp', 'SD', 'kg', 170000, 1, '2025-11-27 08:03:33', NULL),
(11, 'Sò diệp', 'SDP', 'kg', 220000, 1, '2025-11-27 08:03:33', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `favorite_product` varchar(100) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `phone`, `address`, `city`, `favorite_product`, `note`, `is_active`, `created_at`, `updated_at`) VALUES
(11, 'chị định', '0309067985', '', 'chùa mõ', NULL, NULL, 1, '2025-12-13 17:51:25', NULL),
(12, 'C. Nhã phương', '0941115222', '', 'phú quốc', NULL, NULL, 1, '2025-12-13 17:53:58', NULL),
(13, 'chị lyna Phạm', '0905210965', '', 'bến xe nha trang', NULL, NULL, 1, '2025-12-13 18:05:29', NULL),
(14, 'trâm', '', '', '', NULL, NULL, 1, '2025-12-14 04:58:07', NULL),
(15, 'trâm', '234567890-', '', 'ksdsh', NULL, NULL, 1, '2025-12-14 04:58:29', NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Chỉ mục cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_donhang_madon` (`ma_don`),
  ADD KEY `idx_donhang_khach_created` (`khach_id`,`created_at`);

--
-- Chỉ mục cho bảng `kho_san_pham`
--
ALTER TABLE `kho_san_pham`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_sanpham_ma` (`ma_san_pham`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_users_phone` (`phone`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT cho bảng `kho_san_pham`
--
ALTER TABLE `kho_san_pham`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  ADD CONSTRAINT `fk_donhang_khach` FOREIGN KEY (`khach_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
