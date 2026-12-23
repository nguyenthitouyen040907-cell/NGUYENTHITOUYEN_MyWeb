-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 09:28 AM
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
-- Database: `myshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Apple', 'apple', 'Thương hiệu Apple', 'brand-apple.png', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(2, 'Samsung', 'samsung', 'Thương hiệu Samsung', 'brand-samsung.png', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(3, 'Xiaomi', 'xiaomi', 'Thương hiệu Xiaomi', 'brand-xiaomi.png', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(4, 'Sony', 'sony', 'Thương hiệu Sony', 'brand-sony.png', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(5, 'Asus', 'asus', 'Thương hiệu Asus', 'brand-asus.png', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Điện thoại', 'dien-thoai', 'Smartphone các dòng', 'cat-phone.jpg', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(2, 'Laptop', 'laptop', 'Laptop văn phòng và gaming', 'cat-laptop.jpg', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(3, 'Tai nghe', 'tai-nghe', 'Tai nghe có dây và không dây', 'cat-headphone.jpg', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(4, 'Phụ kiện', 'phu-kien', 'Sạc, cáp, ốp lưng', 'cat-accessory.jpg', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(5, 'Đồng hồ thông minh', 'dong-ho-thong-minh', 'Smartwatch theo dõi sức khỏe', 'cat-watch.jpg', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'SKU-001', 'iPhone 16 Pro 128GB', 'iphone-16-pro-128gb', 28990000.00, 27490000.00, 15, 'p1.jpg', 'Bản chính hãng', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(2, 1, 1, 'SKU-002', 'iPhone 16 128GB', 'iphone-16-128gb', 22990000.00, NULL, 20, 'p2.jpg', 'Màu đen', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(3, 1, 2, 'SKU-003', 'Galaxy S25 Ultra', 'galaxy-s25-ultra', 31990000.00, 29990000.00, 12, 'p3.jpg', 'Bút S-Pen', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(4, 1, 2, 'SKU-004', 'Galaxy A56 5G', 'galaxy-a56-5g', 10990000.00, 9990000.00, 25, 'p4.jpg', 'Hỗ trợ 5G', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(5, 1, 3, 'SKU-005', 'Xiaomi 14T', 'xiaomi-14t', 12990000.00, NULL, 18, 'p5.jpg', 'Camera Leica', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(6, 2, 1, 'SKU-006', 'MacBook Air M3 13', 'macbook-air-m3-13', 27990000.00, 26490000.00, 10, 'p6.jpg', 'RAM 16GB', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(7, 2, 5, 'SKU-007', 'ASUS Vivobook 15', 'asus-vivobook-15', 15490000.00, 14490000.00, 14, 'p7.jpg', 'Mỏng nhẹ', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(8, 2, 5, 'SKU-008', 'ASUS ROG Strix G16', 'asus-rog-strix-g16', 35990000.00, NULL, 6, 'p8.jpg', 'Laptop gaming', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(9, 2, 2, 'SKU-009', 'Galaxy Book4', 'galaxy-book4', 18990000.00, 17990000.00, 9, 'p9.jpg', 'Màn hình FHD', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(10, 2, 3, 'SKU-010', 'RedmiBook Pro 15', 'redmibook-pro-15', 16990000.00, NULL, 11, 'p10.jpg', 'Pin lâu', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(11, 3, 4, 'SKU-011', 'Sony WH-1000XM5', 'sony-wh-1000xm5', 8490000.00, 7490000.00, 16, 'p11.jpg', 'Chống ồn chủ động', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(12, 3, 1, 'SKU-012', 'AirPods Pro 2', 'airpods-pro-2', 6190000.00, 5690000.00, 30, 'p12.jpg', 'USB-C', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(13, 3, 2, 'SKU-013', 'Galaxy Buds3 Pro', 'galaxy-buds3-pro', 5490000.00, NULL, 19, 'p13.jpg', 'Âm thanh Hi-Fi', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(14, 3, 4, 'SKU-014', 'Sony WF-1000XM5', 'sony-wf-1000xm5', 6990000.00, 6490000.00, 13, 'p14.jpg', 'Nhỏ gọn', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(15, 4, 1, 'SKU-015', 'Củ sạc 20W USB-C', 'cu-sac-20w-usb-c', 590000.00, NULL, 50, 'p15.jpg', 'Sạc nhanh', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(16, 4, 2, 'SKU-016', 'Pin dự phòng 25W', 'pin-du-phong-25w', 890000.00, 790000.00, 35, 'p16.jpg', '10000mAh', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(17, 4, 3, 'SKU-017', 'Cáp Type-C 1.5m', 'cap-type-c-1-5m', 190000.00, NULL, 60, 'p17.jpg', 'Bọc dù', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(18, 4, 5, 'SKU-018', 'Chuột không dây ASUS', 'chuot-khong-day-asus', 450000.00, 390000.00, 28, 'p18.jpg', 'Silent click', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(19, 5, 1, 'SKU-019', 'Apple Watch Series 10', 'apple-watch-series-10', 10990000.00, 10290000.00, 17, 'p19.jpg', 'GPS 42mm', 1, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(20, 5, 3, 'SKU-020', 'Xiaomi Smart Band 9', 'xiaomi-smart-band-9', 990000.00, 890000.00, 40, 'p20.jpg', 'Pin 21 ngày', 0, 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Quản trị viên', 'admin', 'admin@myshop.local', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0900000001', 'TP.HCM', 'av-admin.png', 'admin', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(2, 'Nhân viên kho', 'staff', 'staff@myshop.local', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0900000002', 'Thủ Đức, TP.HCM', 'av-staff.png', 'staff', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29'),
(3, 'Khách hàng mẫu', 'customer', 'customer@myshop.local', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '0900000003', 'Quận 1, TP.HCM', 'av-user.png', 'customer', 1, '2026-12-23 15:21:29', '2026-12-23 15:21:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `fk_products_category` (`category_id`),
  ADD KEY `fk_products_brand` (`brand_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
