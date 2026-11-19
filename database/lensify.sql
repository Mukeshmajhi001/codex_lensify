-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2026 at 05:53 AM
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
-- Database: `lensify`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `label` varchar(40) NOT NULL DEFAULT 'Home',
  `recipient_name` varchar(160) NOT NULL,
  `phone` varchar(40) NOT NULL,
  `line1` varchar(190) NOT NULL,
  `line2` varchar(190) DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `postal_code` varchar(20) NOT NULL,
  `country` varchar(100) NOT NULL DEFAULT 'Nepal',
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `district` varchar(100) DEFAULT NULL,
  `municipality` varchar(140) DEFAULT NULL,
  `ward_number` varchar(20) DEFAULT NULL,
  `tole_locality` varchar(140) DEFAULT NULL,
  `street_chowk` varchar(140) DEFAULT NULL,
  `house_number` varchar(80) DEFAULT NULL,
  `nearby_landmark` varchar(190) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_logs`
--

CREATE TABLE `admin_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `admin_id` int(10) UNSIGNED DEFAULT NULL,
  `event` varchar(190) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_logs`
--

INSERT INTO `admin_logs` (`id`, `admin_id`, `event`, `ip_address`, `created_at`) VALUES
(1, NULL, 'Created category: Name *', '::1', '2026-09-11 01:07:06'),
(2, NULL, 'Created banner: Title *', '::1', '2026-09-11 01:10:03'),
(3, NULL, 'Created brand: Add new brand name', '::1', '2026-09-11 01:12:21'),
(4, NULL, 'Created product: Product name *', '::1', '2026-09-11 01:14:17'),
(5, NULL, 'Updated product: Product name *', '::1', '2026-09-11 01:16:43'),
(6, NULL, 'Updated product: Product name *', '::1', '2026-09-11 01:17:26'),
(7, NULL, 'Created category: Aviator Sunglasses', '::1', '2026-09-11 01:22:48'),
(8, NULL, 'Deleted brand: Add new brand name', '::1', '2026-09-11 01:30:14'),
(9, NULL, 'Updated brand: Armani Exchange', '::1', '2026-09-11 01:38:42'),
(10, NULL, 'Updated brand: Ray-Ban', '::1', '2026-09-11 01:42:30'),
(11, NULL, 'Updated brand: Ray-Ban', '::1', '2026-09-11 01:43:01'),
(12, NULL, 'Updated brand: Burberry', '::1', '2026-09-11 01:56:13'),
(13, NULL, 'Updated brand: Carrera', '::1', '2026-09-11 02:00:27'),
(14, NULL, 'Updated brand: Gucci', '::1', '2026-09-11 06:38:21'),
(15, NULL, 'Updated brand: Dolce & Gabbana', '192.168.128.44', '2026-09-11 06:39:37'),
(16, NULL, 'Updated brand: Fossil', '192.168.128.44', '2026-09-11 06:40:09'),
(17, NULL, 'Updated brand: Hugo Boss', '192.168.128.44', '2026-09-11 06:40:23'),
(18, NULL, 'Updated brand: Maui Jim', '::1', '2026-09-11 06:40:30'),
(19, NULL, 'Updated brand: Tommy Hilfiger', '::1', '2026-09-11 06:41:48'),
(20, NULL, 'Updated brand: Tommy Hilfiger', '192.168.128.44', '2026-09-11 06:42:34'),
(21, NULL, 'Updated brand: Ray-Ban', '::1', '2026-09-11 06:43:46'),
(22, NULL, 'Updated brand: Prada', '::1', '2026-09-11 06:44:26'),
(23, NULL, 'Updated brand: Vogue Eyewear', '192.168.128.44', '2026-09-11 06:52:13'),
(24, NULL, 'Updated brand: Versace', '::1', '2026-09-11 06:53:22'),
(25, NULL, 'Updated brand: Prada', '::1', '2026-09-11 06:56:02'),
(26, NULL, 'Updated brand: Polaroid', '192.168.128.44', '2026-09-11 06:58:14'),
(27, NULL, 'Updated brand: Polaroid', '192.168.128.44', '2026-09-11 06:58:47'),
(28, NULL, 'Updated brand: Oakley', '::1', '2026-09-11 06:59:22'),
(29, NULL, 'Updated 404 page image', '::1', '2026-09-11 07:00:25'),
(30, NULL, 'Created product: Product name *', '::1', '2026-09-12 07:23:10'),
(31, NULL, 'Updated product: Custom Radar® Ev', '::1', '2026-09-12 07:41:41'),
(32, NULL, 'Updated store settings', '::1', '2026-09-12 07:45:53'),
(33, NULL, 'Updated order #1', '::1', '2026-09-12 13:26:37'),
(34, NULL, 'Updated order #1', '::1', '2026-09-12 13:38:48'),
(35, NULL, 'Updated category: Sunglasses', '::1', '2026-09-12 14:16:04'),
(36, NULL, 'Created brand: NO Brand', '::1', '2026-09-12 14:24:01'),
(37, NULL, 'Created product: Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', '::1', '2026-09-12 14:29:07'),
(38, NULL, 'Updated order #2', '::1', '2026-09-12 15:00:04'),
(39, NULL, 'Updated product: Custom Radar® Ev', '::1', '2026-09-12 15:51:43'),
(40, NULL, 'Updated order #4', '::1', '2026-09-12 16:15:12'),
(41, NULL, 'Updated review #1 to approved', '::1', '2026-09-12 16:18:22'),
(42, NULL, 'Updated review #2 to approved', '::1', '2026-09-12 16:18:23'),
(43, NULL, 'Updated store settings', '::1', '2026-09-12 17:56:34'),
(44, NULL, 'Updated store settings', '::1', '2026-09-12 17:57:45'),
(45, NULL, 'Updated store settings', '::1', '2026-09-12 18:18:02'),
(46, NULL, 'Updated order #3', '::1', '2026-09-12 18:37:58'),
(47, NULL, 'Updated order #5', '::1', '2026-09-12 18:41:08'),
(48, NULL, 'Created coupon: MKS75', '::1', '2026-09-12 18:47:13'),
(49, NULL, 'Updated coupon: MKS75', '::1', '2026-09-12 18:47:57'),
(50, NULL, 'Updated coupon: MKS75', '::1', '2026-09-12 18:48:17'),
(51, NULL, 'Updated coupon: MKS75', '::1', '2026-09-12 18:49:20'),
(52, NULL, 'Updated coupon: MKS75', '::1', '2026-09-12 18:49:53'),
(53, NULL, 'Adjusted stock for Custom Radar® Ev by 4', '::1', '2026-09-12 18:51:33'),
(54, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by -9', '::1', '2026-09-12 18:52:11'),
(55, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by 10', '::1', '2026-09-12 18:54:16'),
(56, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by 1', '::1', '2026-09-12 18:54:56'),
(57, NULL, 'Adjusted stock for Custom Radar® Ev by 1', '::1', '2026-09-12 18:55:03'),
(58, NULL, 'Adjusted stock for Custom Radar® Ev by 10', '::1', '2026-09-12 18:55:12'),
(59, NULL, 'Adjusted stock for Custom Radar® Ev by -80', '::1', '2026-09-12 18:57:53'),
(60, NULL, 'Adjusted stock for Custom Radar® Ev by -2', '::1', '2026-09-12 18:58:22'),
(61, NULL, 'Adjusted stock for Custom Radar® Ev by 10', '::1', '2026-09-12 18:58:58'),
(62, NULL, 'Adjusted stock for Custom Radar® Ev by 20', '::1', '2026-09-12 18:59:26'),
(63, NULL, 'Adjusted stock for Custom Radar® Ev by -30', '::1', '2026-09-12 18:59:43'),
(64, NULL, 'Adjusted stock for Custom Radar® Ev by -10', '::1', '2026-09-12 18:59:54'),
(65, NULL, 'Adjusted stock for Custom Radar® Ev by -10', '::1', '2026-09-12 19:00:14'),
(66, NULL, 'Adjusted stock for Custom Radar® Ev by -5', '::1', '2026-09-12 19:00:37'),
(67, NULL, 'Adjusted stock for Custom Radar® Ev by 1', '::1', '2026-09-12 19:00:57'),
(68, NULL, 'Adjusted stock for Custom Radar® Ev by 1', '::1', '2026-09-12 19:01:15'),
(69, NULL, 'Adjusted stock for Custom Radar® Ev by -2', '::1', '2026-09-12 19:04:00'),
(70, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by 52', '::1', '2026-09-12 19:07:45'),
(71, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by -153', '::1', '2026-09-12 19:08:08'),
(72, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by 24', '::1', '2026-09-12 19:08:45'),
(73, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by 1', '::1', '2026-09-12 19:09:02'),
(74, NULL, 'Adjusted stock for Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style by 5', '::1', '2026-09-12 19:09:14'),
(75, NULL, 'Adjusted stock for Custom Radar® Ev by 41', '::1', '2026-09-12 19:09:51'),
(76, NULL, 'Created variant: Radar EV Path – Prizm Road', '::1', '2026-09-12 19:15:48'),
(77, NULL, 'Created product: Retro Vintage Cat Eye Sunglasses For Women', '::1', '2026-09-13 09:43:34'),
(78, NULL, 'Created brand: NewMew', '::1', '2026-09-13 09:55:00'),
(79, NULL, 'Created product: Black Peach Aviator Sunglass', '::1', '2026-09-13 10:00:13'),
(80, NULL, 'Created product: Pink Cp Brown Sunglass', '::1', '2026-09-13 10:06:09'),
(81, NULL, 'Updated product: Pink Cp Brown Sunglass', '::1', '2026-09-13 10:07:32'),
(82, NULL, 'Updated product: Pink Cp Brown Sunglass', '::1', '2026-09-13 10:11:02'),
(83, NULL, 'Created product: Transparent Blue Grey Eyeglass', '::1', '2026-09-13 10:19:35'),
(84, NULL, 'Created category: Eyeglasses', '::1', '2026-09-13 10:20:21'),
(85, NULL, 'Updated product: Transparent Blue Grey Eyeglass', '::1', '2026-09-13 10:21:09'),
(86, NULL, 'Created category: READING GLASSES', '::1', '2026-09-13 10:47:11'),
(87, NULL, 'Updated category: READING GLASSES', '::1', '2026-09-13 10:47:35'),
(88, NULL, 'Updated category: READING GLASSES', '::1', '2026-09-13 10:47:57'),
(89, NULL, 'Updated category: READING GLASSES', '::1', '2026-09-13 10:48:06'),
(90, NULL, 'Created product: Halo Shining Black Eyeglass', '::1', '2026-09-13 10:51:44'),
(91, NULL, 'Created product: Premium Acetate Shining Black Eyeglass', '::1', '2026-09-13 11:32:44'),
(92, NULL, 'Updated store settings', '::1', '2026-09-13 15:53:24'),
(93, NULL, 'Updated store settings', '::1', '2026-09-13 15:55:58'),
(94, NULL, 'Updated admin profile', '::1', '2026-09-13 15:56:07'),
(95, NULL, 'Created product: Prada Shadowplay sunglasses', '::1', '2026-09-13 16:20:54'),
(96, NULL, 'Created product: Prada Shadowplay sunglasses', '::1', '2026-09-13 16:43:38'),
(97, NULL, 'Created product: BILL MAX', '::1', '2026-09-13 16:44:46'),
(98, NULL, 'Updated product: Prada Shadowplay sunglasses', '::1', '2026-09-13 16:46:20'),
(99, NULL, 'Updated product: BILL MAX', '::1', '2026-09-13 16:52:09'),
(100, NULL, 'Created product: Prada sunglasses with the iconic metal plaque', '::1', '2026-09-13 17:20:01'),
(101, NULL, 'Updated product: BILL MAX', '::1', '2026-09-13 17:20:26'),
(102, NULL, 'Updated product: Prada sunglasses with the iconic metal plaque', '::1', '2026-09-13 17:22:27'),
(103, NULL, 'Created product: ORIGINAL WAYFARER CLASSIC', '::1', '2026-09-13 17:26:10'),
(104, NULL, 'Created product: Prada Eyewear Collection sunglasses', '::1', '2026-09-13 17:27:05'),
(105, NULL, 'Updated product: Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', '::1', '2026-09-13 17:33:42'),
(106, NULL, 'Created product: Prada Eyewear Collection sunglasses', '::1', '2026-09-13 17:43:30'),
(107, NULL, 'Created product: Prada sunglasses with the iconic metal plaque', '::1', '2026-09-13 17:48:00'),
(108, NULL, 'Updated product: Prada sunglasses with the iconic metal plaque', '::1', '2026-09-13 17:48:12'),
(109, NULL, 'Updated product: Prada sunglasses with the iconic metal plaque', '::1', '2026-09-13 17:48:23'),
(110, NULL, 'Updated product: Prada sunglasses with the iconic metal plaque', '::1', '2026-09-13 17:48:45'),
(111, NULL, 'Created product: RB3768', '::1', '2026-09-13 17:49:37'),
(112, NULL, 'Created product: Prada sunglasses with the iconic metal plaque', '::1', '2026-09-13 17:58:55'),
(113, NULL, 'Created product: ROUND METAL OPTICS', '::1', '2026-09-13 18:08:02'),
(114, NULL, 'Created product: Unisex pilot-shaped sunglasses', '::1', '2026-09-13 18:13:54'),
(115, NULL, 'Updated product: ORIGINAL WAYFARER CLASSIC', '::1', '2026-09-13 18:15:13'),
(116, NULL, 'Updated product: Unisex pilot-shaped sunglasses', '::1', '2026-09-13 18:16:32'),
(117, NULL, 'Updated product: Unisex pilot-shaped sunglasses', '::1', '2026-09-13 18:16:49'),
(118, NULL, 'Created product: Square-shaped sunglasses for men', '::1', '2026-09-13 18:22:27'),
(119, NULL, 'Created product: CLUBMASTER OPTICS', '::1', '2026-09-13 18:25:47'),
(120, NULL, 'Created product: Textured Check Square Sunglasses', '::1', '2026-09-13 18:35:56'),
(121, NULL, 'Created product: Check Teddy Bear Sunglasses', '::1', '2026-09-13 18:45:51'),
(122, NULL, 'Updated product: Check Teddy Bear Sunglasses', '::1', '2026-09-13 18:46:35'),
(123, NULL, 'Created product: CARRERA 302/S MAN', '::1', '2026-09-13 18:53:28'),
(124, NULL, 'Created product: CARRERA 1070/S MAN', '::1', '2026-09-13 19:02:28'),
(125, NULL, 'Created product: Sunglasses with Prada logo', '::1', '2026-09-14 07:04:09'),
(126, NULL, 'Updated product: Sunglasses with Prada logo', '::1', '2026-09-14 07:04:48'),
(127, NULL, 'Updated order #6', '::1', '2026-09-14 16:14:55'),
(128, NULL, 'Updated order #6', '::1', '2026-09-14 16:15:23'),
(129, NULL, 'Updated order #6', '::1', '2026-09-14 16:17:14'),
(130, NULL, 'Updated order #6', '::1', '2026-09-14 16:18:01'),
(131, NULL, 'Updated return request #2 to approved', '::1', '2026-09-14 16:31:24'),
(132, NULL, 'Updated return request #2 to received', '::1', '2026-09-14 16:31:57'),
(133, NULL, 'Updated return request #2 to refunded', '::1', '2026-09-14 16:32:07'),
(134, NULL, 'Updated order #6', '::1', '2026-09-14 16:52:10'),
(135, NULL, 'Updated order #6', '::1', '2026-09-14 16:53:04'),
(136, NULL, 'Updated order #7', '::1', '2026-09-14 16:54:28'),
(137, NULL, 'Updated return request #3 to requested', '::1', '2026-09-14 16:55:26'),
(138, NULL, 'Updated return request #3 to approved', '::1', '2026-09-14 16:55:48'),
(139, NULL, 'Updated return request #3 to rejected', '::1', '2026-09-14 16:55:57'),
(140, NULL, 'Updated return request #3 to rejected', '::1', '2026-09-14 16:56:37'),
(141, NULL, 'Updated order #7', '::1', '2026-09-14 16:57:05'),
(142, NULL, 'Updated order #7', '::1', '2026-09-14 16:57:10'),
(143, NULL, 'Updated order #7', '::1', '2026-09-14 16:57:45'),
(144, NULL, 'Adjusted stock for Custom Radar® Ev by 100', '::1', '2026-09-14 16:59:32'),
(145, NULL, 'Created variant: Blue light lens', '::1', '2026-09-14 17:19:58'),
(146, NULL, 'Updated product: Custom Radar® Ev', '::1', '2026-09-14 17:22:43'),
(147, NULL, 'Updated variant: Blue light lens', '::1', '2026-09-14 17:23:08'),
(148, NULL, 'Updated variant: Blue light lens', '::1', '2026-09-14 17:24:54'),
(149, NULL, 'Updated variant: Radar EV Path – Prizm Road', '::1', '2026-09-14 17:25:12'),
(150, NULL, 'Updated banner: Title *', '::1', '2026-09-15 19:19:50'),
(151, NULL, 'Updated banner: Title *', '::1', '2026-09-15 19:35:20'),
(152, NULL, 'Deleted banner #1', '::1', '2026-09-15 19:36:24'),
(153, NULL, 'Updated product: Sunglasses with Prada logo', '::1', '2026-09-18 07:53:16'),
(154, NULL, 'Updated product: CARRERA 1070/S MAN', '::1', '2026-09-18 07:53:37'),
(155, NULL, 'Updated product: CARRERA 302/S MAN', '::1', '2026-09-18 07:56:08'),
(156, NULL, 'Updated product: Check Teddy Bear Sunglasses', '::1', '2026-09-18 07:57:04'),
(157, NULL, 'Updated product: Check Teddy Bear Sunglasses', '::1', '2026-09-18 07:57:26'),
(158, NULL, 'Updated product: Check Teddy Bear Sunglasses', '::1', '2026-09-18 08:01:46'),
(159, NULL, 'Updated product: Textured Check Square Sunglasses', '::1', '2026-09-18 08:46:38'),
(160, NULL, 'Updated product: CLUBMASTER OPTICS', '::1', '2026-09-18 08:47:16'),
(161, NULL, 'Updated product: Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', '::1', '2026-09-18 08:50:05'),
(162, NULL, 'Created variant: -5 to +5', '::1', '2026-09-18 09:02:48'),
(163, NULL, 'Updated order #8', '::1', '2026-09-18 09:04:22'),
(164, NULL, 'Updated order #8', '::1', '2026-09-18 09:04:45'),
(165, 19, 'Updated store settings', '::1', '2026-11-17 16:25:52');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(180) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `button_label` varchar(80) DEFAULT NULL,
  `button_url` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `logo_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `logo_url`, `created_at`) VALUES
(2, 'Ray-Ban', 'ray-ban', 'Iconic eyewear brand known for timeless and stylish sunglasses.', 'uploads/brands/fa70d40cc4573cd8dc9d19ac4432f346784f84c113b774e277f845cadbd216cd.svg', '2026-09-11 01:31:55'),
(3, 'Oakley', 'oakley', 'Performance-focused eyewear brand offering sporty and innovative sunglasses.', 'uploads/brands/307c19cb8abe5cd525c7a44b6b33f4c374e6d6276b4522a7b676fafb7b226ab9.png', '2026-09-11 01:31:55'),
(4, 'Gucci', 'gucci', 'Luxury fashion brand offering premium and fashionable sunglasses.', 'uploads/brands/a92b07aca1af9040e884765396c90734cc74dd2ed657b1319a159182d3f8feaf.jpg', '2026-09-11 01:31:55'),
(5, 'Prada', 'prada', 'Luxury Italian fashion brand known for sophisticated and modern eyewear.', 'uploads/brands/0ec95a5e11741fc1defc7d79447831b8bd94c68d9c00cc2fb526b90d4adbd68f.jpg', '2026-09-11 01:31:55'),
(6, 'Versace', 'versace', 'Luxury eyewear featuring bold designs and distinctive Italian style.', 'uploads/brands/230f0f839e5bf0f1dae226fa067da294b2c6b123fd40765d534c45baf81e8649.jpg', '2026-09-11 01:31:55'),
(7, 'Tommy Hilfiger', 'tommy-hilfiger', 'Classic American fashion brand offering stylish and contemporary sunglasses.', 'uploads/brands/2089253f8c6cee67a9fe8b440af83d8326ab064188f63454fb328932dababdfe.jpg', '2026-09-11 01:31:55'),
(8, 'Armani Exchange', 'armani-exchange', 'Modern fashion eyewear combining contemporary designs with everyday style.', 'https://cdn.fynd.com/v2/falling-surf-7c8bb8/fyprod/wrkr/company/1103/applications/6331e737cf60c4c03a2cf965/application/pictures/free-logo/original/3-cTgxKdm-Armani-Exchange.png', '2026-09-11 01:31:55'),
(9, 'Burberry', 'burberry', 'British luxury brand offering elegant and distinctive sunglasses.', 'uploads/brands/6535e6c548d64661dc7a7192574bc3a523a330067bcbd512fdf13aaae692ffc8.png', '2026-09-11 01:31:55'),
(10, 'Dolce & Gabbana', 'dolce-gabbana', 'Italian luxury eyewear featuring glamorous and statement-making designs.', 'uploads/brands/308a21bf097435c760cba5adc37ce7b315cf8bc865c0089dd31817ac6a6df2c8.webp', '2026-09-11 01:31:55'),
(11, 'Polaroid', 'polaroid', 'Eyewear brand known for polarized lenses and comfortable everyday sunglasses.', 'uploads/brands/2df40f7651d2e357f6267d90e2bdf64f0092d3b32b6d2ffe30e6292115e63069.png', '2026-09-11 01:31:55'),
(12, 'Vogue Eyewear', 'vogue-eyewear', 'Fashion-forward eyewear with trendy designs for modern everyday looks.', 'uploads/brands/d307e0090824aa256da74324c0d5d9959e80a64923b9fde2af19dd1ab47a72af.webp', '2026-09-11 01:31:55'),
(13, 'Carrera', 'carrera', 'Sporty and stylish eyewear inspired by performance and modern fashion.', 'uploads/brands/5325087b40f68e148d8b4fd088a1c1144ecbbede3068cf8ceaf661aa8daa1565.svg', '2026-09-11 01:31:55'),
(14, 'Hugo Boss', 'hugo-boss', 'Premium eyewear combining sophisticated design with contemporary style.', 'uploads/brands/c1dbc30a4d89fdd0d60ad86faa3fde6aa87ae14f57b99a1cac422036fe18fe05.jpg', '2026-09-11 01:31:55'),
(15, 'Maui Jim', 'maui-jim', 'Premium sunglasses focused on polarized lenses and enhanced outdoor vision.', 'uploads/brands/76c75aa63fde502c9625048281dddcc81e50c96a04da9c3ce2238dba46b4eb6e.png', '2026-09-11 01:31:55'),
(16, 'Fossil', 'fossil', 'Casual and stylish eyewear designed for everyday fashion and comfort.', 'uploads/brands/020e525ff49d9de715cb296946405b70cafa528c463af1c55457043049cdc97c.svg', '2026-09-11 01:31:55'),
(17, 'NO Brand', 'no-brand', 'Affordable and stylish sunglasses with a simple, unbranded design for everyday wear.', 'uploads/brands/843aaedacc3a7dc491b0782df4814c970e8990c4438a7ba874c9094db742fc23.svg', '2026-09-12 14:24:01'),
(18, 'NewMew', 'newmew.com', 'NewMew is a modern lifestyle brand focused on stylish, quality products designed to bring comfort, confidence, and everyday convenience to customers. Discover thoughtfully selected products that combine contemporary design with practical value.', 'uploads/brands/75c173337f1f1b98f00e8a09536f60577b0834df6d826dd11a42867c84b6ba96.jpg', '2026-09-13 09:55:00');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `icon` varchar(60) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `icon`, `created_at`) VALUES
(1, 'Sunglasses', 'Sunglasses', 'no categories  Sunglasses', 'eyeglasses', '2026-09-11 01:07:06'),
(2, 'Aviator Sunglasses', 'aviator-sunglasses', 'Classic aviator sunglasses with a timeless look for everyday style.', 'flight', '2026-09-11 01:22:48'),
(18, 'Wayfarer Sunglasses', 'wayfarer-sunglasses', 'Stylish wayfarer sunglasses that suit casual and modern outfits.', 'visibility', '2026-09-11 01:29:14'),
(19, 'Round Sunglasses', 'round-sunglasses', 'Trendy round-frame sunglasses for a unique and fashionable appearance.', 'circle', '2026-09-11 01:29:14'),
(20, 'Cat Eye Sunglasses', 'cat-eye-sunglasses', 'Elegant cat-eye sunglasses designed for a bold and stylish look.', 'remove_red_eye', '2026-09-11 01:29:14'),
(21, 'Sports Sunglasses', 'sports-sunglasses', 'Durable sports sunglasses designed for outdoor activities and active lifestyles.', 'sports', '2026-09-11 01:29:14'),
(22, 'Polarized Sunglasses', 'polarized-sunglasses', 'Polarized sunglasses that help reduce glare and improve visual comfort outdoors.', 'wb_sunny', '2026-09-11 01:29:14'),
(23, 'UV Protection Sunglasses', 'uv-protection-sunglasses', 'Sunglasses designed to provide UV protection while keeping your eyes comfortable.', 'shield', '2026-09-11 01:29:14'),
(24, 'Driving Sunglasses', 'driving-sunglasses', 'Comfortable sunglasses designed for clear and comfortable vision while driving.', 'directions_car', '2026-09-11 01:29:14'),
(25, 'Men\'s Sunglasses', 'mens-sunglasses', 'A collection of stylish sunglasses designed for men.', 'man', '2026-09-11 01:29:14'),
(26, 'Women\'s Sunglasses', 'womens-sunglasses', 'Fashionable sunglasses featuring designs selected for women.', 'woman', '2026-09-11 01:29:14'),
(27, 'Kids Sunglasses', 'kids-sunglasses', 'Fun and comfortable sunglasses designed for kids with eye protection in mind.', 'child_care', '2026-09-11 01:29:14'),
(28, 'Luxury Sunglasses', 'luxury-sunglasses', 'Premium sunglasses featuring sophisticated designs and high-quality finishes.', 'diamond', '2026-09-11 01:29:14'),
(29, 'Vintage Sunglasses', 'vintage-sunglasses', 'Retro-inspired sunglasses for customers who love classic fashion styles.', 'history', '2026-09-11 01:29:14'),
(30, 'Oversized Sunglasses', 'oversized-sunglasses', 'Bold oversized sunglasses that add a fashionable statement to any outfit.', 'crop_square', '2026-09-11 01:29:14'),
(31, 'Transparent Frame Sunglasses', 'transparent-frame-sunglasses', 'Modern transparent-frame sunglasses with a clean and contemporary appearance.', 'eyeglasses', '2026-09-11 01:29:14'),
(32, 'Eyeglasses', 'Eyeglasses', NULL, 'eyeglasses', '2026-09-13 10:20:21'),
(33, 'READING GLASSES', 'Reading Glasses', NULL, 'book', '2026-09-13 10:47:11');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(160) NOT NULL,
  `email` varchar(190) NOT NULL,
  `subject` varchar(180) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `type` enum('percent','fixed') NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `minimum_order` decimal(10,2) NOT NULL DEFAULT 0.00,
  `starts_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `type`, `value`, `minimum_order`, `starts_at`, `expires_at`, `usage_limit`, `used_count`, `is_active`, `created_at`) VALUES
(1, 'MKS75', 'fixed', 100.00, 500.00, '2026-09-10 00:31:00', '2026-09-16 02:31:00', 2, 0, 1, '2026-09-12 18:47:13');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(160) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_number` varchar(30) NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `customer_name` varchar(160) NOT NULL,
  `customer_email` varchar(190) NOT NULL,
  `customer_phone` varchar(40) NOT NULL,
  `delivery_address` text NOT NULL,
  `customer_message` varchar(1000) DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `shipping_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_status` enum('pending','paid','failed','refunded') NOT NULL DEFAULT 'pending',
  `order_status` enum('processing','confirmed','shipped','delivered','cancelled','returned') NOT NULL DEFAULT 'processing',
  `cancellation_reason` varchar(1000) DEFAULT NULL,
  `cancelled_by` int(10) UNSIGNED DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `user_id`, `customer_name`, `customer_email`, `customer_phone`, `delivery_address`, `customer_message`, `subtotal`, `shipping_amount`, `discount_amount`, `total`, `payment_method`, `payment_status`, `order_status`, `cancellation_reason`, `cancelled_by`, `cancelled_at`, `created_at`, `updated_at`) VALUES
(1, 'LNS-260912-C0FF2C', NULL, 'Aashika Chy', 'mmks2062.75@gmail.com', '9806357905', 'Aashika Chy\nbiratnagar 8 hatkhola\nbiratnagar, 5600\nNepal\nPhone: 9806357905', 'blue ray please', 10000.00, 1950.00, 0.00, 11950.00, 'cod', 'paid', 'delivered', NULL, NULL, NULL, '2026-09-12 08:27:40', '2026-09-12 13:38:48'),
(2, 'LNS-260912-D60F4E', NULL, 'Aashika Chy', 'mmks2062.75@gmail.com', '9806357905', 'Aashika Chy\nbiratnagar 8 hatkhola\nbiratnagar, 5600\nNepal\nPhone: 9806357905', NULL, 10000.00, 1950.00, 0.00, 11950.00, 'cod', 'paid', 'delivered', NULL, NULL, NULL, '2026-09-12 14:59:19', '2026-09-12 15:00:04'),
(3, 'LNS-260912-3F4779', NULL, 'Aashika Chy', 'mmks2062.75@gmail.com', '9806357905', 'Aashika Chy\nbiratnagar 8 hatkhola\nbiratnagar, 5600\nNepal\nPhone: 9806357905', NULL, 10000.00, 1950.00, 0.00, 11950.00, 'cod', 'paid', 'delivered', NULL, NULL, NULL, '2026-09-12 15:26:37', '2026-09-12 18:37:58'),
(4, 'LNS-260912-7C5D12', NULL, 'Website Designer', 'wd.websitedesigner@gmail.com', '9828732480', 'Website Designer\nratuwamai -1 sonapur\nsonapur, 4500\nNepal\nPhone: 9828732480', NULL, 10000.00, 1950.00, 0.00, 11950.00, 'cod', 'paid', 'delivered', NULL, NULL, NULL, '2026-09-12 16:14:44', '2026-09-12 16:15:12'),
(5, 'LNS-260912-716C42', NULL, 'Aashika Chy', 'mmks2062.75@gmail.com', '9707774841', 'Aashika Chy\nMobile: 9707774841\nProvince: Koshi\nDistrict: morang\nMunicipality / Rural Municipality: ratuwamai\nWard: 1\nTole / Locality: sonapur\nStreet / Chowk: hanuman mandir\nHouse Number: N/A\nNearby Landmark: hanuman mandir\nCity: biratnagar, Koshi\nPostal Code: 5600\nNepal', NULL, 640.00, 124.80, 0.00, 764.80, 'cod', 'paid', 'delivered', NULL, NULL, NULL, '2026-09-12 18:40:55', '2026-09-12 18:41:08'),
(6, 'LNS-260914-929BEF', NULL, 'Aashika Chy', 'mmks2062.75@gmail.com', '9707774841', 'Aashika Chy\nMobile: 9707774841\nProvince: Koshi\nDistrict: morang\nMunicipality / Rural Municipality: ratuwamai\nWard: 1\nTole / Locality: sonapur\nStreet / Chowk: hanuman mandir\nHouse Number: N/A\nNearby Landmark: hanuman mandir\nCity: biratnagar, Koshi\nPostal Code: 5600\nNepal', NULL, 15000.00, 2925.00, 0.00, 17925.00, 'cod', 'refunded', 'returned', NULL, NULL, NULL, '2026-09-14 16:14:31', '2026-09-14 16:53:04'),
(7, 'LNS-260914-38EEEA', NULL, 'Aashika Chy', 'mmks2062.75@gmail.com', '9707774841', 'Aashika Chy\nMobile: 9707774841\nProvince: Koshi\nDistrict: morang\nMunicipality / Rural Municipality: ratuwamai\nWard: 1\nTole / Locality: sonapur\nStreet / Chowk: hanuman mandir\nHouse Number: N/A\nNearby Landmark: hanuman mandir\nCity: biratnagar, Koshi\nPostal Code: 5600\nNepal', NULL, 12620.00, 2460.90, 0.00, 15080.90, 'cod', 'paid', 'delivered', NULL, NULL, NULL, '2026-09-14 16:54:07', '2026-09-14 16:57:45'),
(8, 'LNS-260918-EB9DF9', NULL, 'aadi chy', 'aadi@gmail.com', '9806357905', 'aadi chy\nMobile: 9806357905\nProvince: Koshi\nDistrict: morang\nMunicipality / Rural Municipality: biratnagar\nWard: 1\nTole / Locality: sangam chowk\nStreet / Chowk: N/A\nHouse Number: N/A\nNearby Landmark: central jail\nCity: brt, Koshi\nNepal', NULL, 17000.00, 3315.00, 0.00, 20315.00, 'cod', 'paid', 'delivered', NULL, NULL, NULL, '2026-09-18 09:03:57', '2026-09-18 09:04:45'),
(9, 'LNS-260918-351C57', NULL, 'Mukesh majhi', 'wd.websitedesigner@gmail.com', '9828732480', 'Mukesh majhi\nMobile: 9828732480\nProvince: Koshi\nDistrict: hkf\nMunicipality / Rural Municipality: bikw\nWard: 4\nTole / Locality: kdf\nStreet / Chowk: yguh\nHouse Number: Binod house\nNearby Landmark: zsdvc\nCity: Biratnagar, Koshi\nNepal', NULL, 454900.00, 0.00, 0.00, 454900.00, 'cod', 'pending', 'cancelled', 'Cancelled by customer before shipment.', 8, '2026-09-18 23:03:26', '2026-09-18 17:18:17', '2026-09-18 17:18:26'),
(10, 'LNS-260919-7920EC', NULL, 'aadi chy', 'aadi@gmail.com', '9806357905', 'aadi chy\nMobile: 9806357905\nProvince: Koshi\nDistrict: morang\nMunicipality / Rural Municipality: biratnagar\nWard: 1\nTole / Locality: sangam chowk\nStreet / Chowk: N/A\nHouse Number: N/A\nNearby Landmark: central jail\nCity: brt, Koshi\nNepal', NULL, 5500.00, 1072.50, 0.00, 6572.50, 'cod', 'pending', 'confirmed', NULL, NULL, NULL, '2026-09-19 02:54:39', '2026-09-19 02:54:39');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED DEFAULT NULL,
  `variant_id` int(10) UNSIGNED DEFAULT NULL,
  `product_name` varchar(180) NOT NULL,
  `product_image_url` varchar(500) DEFAULT NULL,
  `variant_name` varchar(120) DEFAULT NULL,
  `sku` varchar(80) NOT NULL,
  `variant_sku` varchar(80) DEFAULT NULL,
  `lens_type` varchar(80) DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `variant_id`, `product_name`, `product_image_url`, `variant_name`, `sku`, `variant_sku`, `lens_type`, `quantity`, `unit_price`, `line_total`) VALUES
(1, 1, 2, NULL, 'Custom Radar® Ev', 'uploads/products/de1f43aad4afb66e169d17c35f46b84b2d1093778f0193e73aaa9e0e311c3d69.jpg', NULL, 'OAKLEY', NULL, 'Single Vision', 1, 10000.00, 10000.00),
(2, 2, 2, NULL, 'Custom Radar® Ev', 'uploads/products/de1f43aad4afb66e169d17c35f46b84b2d1093778f0193e73aaa9e0e311c3d69.jpg', NULL, 'OAKLEY', NULL, 'Single Vision', 1, 10000.00, 10000.00),
(3, 3, 2, NULL, 'Custom Radar® Ev', 'uploads/products/de1f43aad4afb66e169d17c35f46b84b2d1093778f0193e73aaa9e0e311c3d69.jpg', NULL, 'OAKLEY', NULL, 'Computer', 1, 10000.00, 10000.00),
(4, 4, 2, NULL, 'Custom Radar® Ev', 'uploads/products/de1f43aad4afb66e169d17c35f46b84b2d1093778f0193e73aaa9e0e311c3d69.jpg', NULL, 'OAKLEY', NULL, 'Single Vision', 1, 10000.00, 10000.00),
(5, 5, 3, NULL, 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 'uploads/products/02cd309f16f5c3ee76a4155caa3f0f56b369cfd2268e39d199494ff081d62fee.webp', NULL, 'SUNGLASSES', NULL, 'Single Vision', 1, 640.00, 640.00),
(6, 6, 33, NULL, 'Sunglasses with Prada logo', 'uploads/products/ff6fe66561a5730995d75c12cbe38727ccb75da9f2172e0f7b2f5d8eb85e4c18.jpg', NULL, 'SPR02Z_EU43_F00A9_C_052', NULL, 'Single Vision', 2, 7500.00, 15000.00),
(7, 7, 33, NULL, 'Sunglasses with Prada logo', 'uploads/products/ff6fe66561a5730995d75c12cbe38727ccb75da9f2172e0f7b2f5d8eb85e4c18.jpg', NULL, 'SPR02Z_EU43_F00A9_C_052', NULL, 'Single Vision', 1, 7500.00, 7500.00),
(8, 7, 29, NULL, 'Textured Check Square Sunglasses', 'uploads/products/916bc0410957ea17f0672b03419a337916b0b75b3a77ecb134c8787a91add4ed.webp', NULL, 'P40853891', NULL, 'Single Vision', 1, 5120.00, 5120.00),
(9, 8, 28, NULL, 'CLUBMASTER OPTICS', 'uploads/products/8261413caf71d1137dfc3767c0494e8b944755940b0518f074fe5c1cddb5931b.png', NULL, 'RX5154', NULL, 'Single Vision', 2, 5500.00, 11000.00),
(10, 8, 28, 3, 'CLUBMASTER OPTICS', 'uploads/products/8261413caf71d1137dfc3767c0494e8b944755940b0518f074fe5c1cddb5931b.png', '-5 to +5', 'RX5154', 'NS-8019-C17B', 'Single Vision', 1, 6000.00, 6000.00),
(11, 9, 23, NULL, 'RB3768', 'uploads/products/5691144151a78956b53ff275ce0d85a349d889ce197bf2476ebfc4dca31be5d9.png', NULL, 'RB3768', NULL, 'Single Vision', 100, 3999.00, 399900.00),
(12, 9, 28, NULL, 'CLUBMASTER OPTICS', 'uploads/products/8261413caf71d1137dfc3767c0494e8b944755940b0518f074fe5c1cddb5931b.png', NULL, 'RX5154', NULL, 'Single Vision', 10, 5500.00, 55000.00),
(13, 10, 28, NULL, 'CLUBMASTER OPTICS', 'uploads/products/8261413caf71d1137dfc3767c0494e8b944755940b0518f074fe5c1cddb5931b.png', NULL, 'RX5154', NULL, 'Single Vision', 1, 5500.00, 5500.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `brand_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(180) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `sku` varchar(80) NOT NULL,
  `short_description` varchar(500) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `compare_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `gender` enum('Men','Women','Kids','Unisex') NOT NULL DEFAULT 'Unisex',
  `shape` varchar(50) NOT NULL,
  `material` varchar(80) NOT NULL,
  `color` varchar(80) NOT NULL,
  `badge` varchar(30) DEFAULT NULL,
  `rating` decimal(2,1) NOT NULL DEFAULT 4.8,
  `review_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `name`, `slug`, `sku`, `short_description`, `description`, `price`, `compare_price`, `stock_quantity`, `gender`, `shape`, `material`, `color`, `badge`, `rating`, `review_count`, `is_featured`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 23, 3, 'Custom Radar® Ev', 'custom-radar-ev', 'OAKLEY', 'Size: One size fits all<br>\r\nOur sunglasses effortlessly conform to your unique face shape, no exceptions.<br>\r\nFit:  Regular<br>\r\nBridge and nosepad: High Bridge Fit<br><br>', 'Size: One size fits all<br>\r\nOur sunglasses effortlessly conform to your unique face shape, no exceptions.<br>\r\nFit:  Regular<br>\r\nBridge and nosepad: High Bridge Fit<br><br>', 10000.00, 12000.00, 145, 'Men', 'Free Shape', 'O Matter™, Plutonite®', 'Black', 'BESTSELLER', 4.5, 2, 1, 1, '2026-09-12 07:23:10', '2026-09-14 17:22:43'),
(3, 33, 17, 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 'blue-light-blocking-interchangeable-lens-style', 'SUNGLASSES', '<ul><li><b><u>Anti Light Block Ray Cut</u></b></li><li><b>\r\nNumber of Contents</b>: Frame with bluecut fitted lenses, carring case, MICRO FIBER CLEANING CLOTH</li><li><b>\r\nStyle Code:</b> blueeye127</li><li><b>\r\nFrame Size: </b>51 mm</li><li><b>\r\nIdeal For: </b>Men, Women</li><li><b>\r\nFrame Type:</b> Half Rim</li><li><b>\r\nFrame Shape:</b> Rectangle</li><li><b>\r\nFrame Style</b>: Cool/Trendy, Sporty</li><li><b>\r\nLens Type Supported:</b> Single Vision</li><li><b>\r\nCase Type: </b>Hard Case</li><li><', '<ul><li><b><u>Anti Light Block Ray Cut</u></b></li><li><b>\r\nNumber of Contents</b>: Frame with bluecut fitted lenses, carring case, MICRO FIBER CLEANING CLOTH</li><li><b>\r\nStyle Code:</b> blueeye127</li><li><b>\r\nFrame Size: </b>51 mm</li><li><b>\r\nIdeal For: </b>Men, Women</li><li><b>\r\nFrame Type:</b> Half Rim</li><li><b>\r\nFrame Shape:</b> Rectangle</li><li><b>\r\nFrame Style</b>: Cool/Trendy, Sporty</li><li><b>\r\nLens Type Supported:</b> Single Vision</li><li><b>\r\nCase Type: </b>Hard Case</li><li><b>\r\nBody Material:</b> Plastic</li><li><b>\r\nFrame Color:</b> Black</li><li><b>\r\nRim Color:</b> black</li><li><b>\r\nTemple Color:</b> Black</li><li><b>\r\nEye Width: </b>51 mm</li><li><b>\r\nHinge: </b>Yes</li><li><b>\r\nInterchangeable Temple:</b> No</li><li><b>\r\nInterchangeable Lens: </b>Yes</li><li><b>\r\nAdjustable Nose Pads: </b>Yes</li><li><b>\r\nFlexible Temple Arms:</b> Yes</li><li><b>\r\nBridge Width: </b>17 mm</li><li><b>\r\nTemple Length:</b> 141 mm</li></ul>\r\nProtect your eyes from digital strain with these Blue Light Blocking Interchangeable Glasses, the essential summer accessory for the modern professional and student. Crafted from durable, lightweight metal, these glasses for men feature advanced lens technology that filters harmful blue light emitted by mobiles, TVs, and laptops, while offering the versatility of changeable lenses to suit different lighting conditions.<br>\r\n<br>\r\nProduct Specifications<br>\r\nFabric Type: High-Grade Metal Alloy. The frames are constructed from corrosion-resistant metal (such as stainless steel or aluminum alloy), ensuring a sleek, professional look and long-lasting durability. This fabric provides a sturdy yet featherlight feel, preventing pressure marks on the nose and ears during extended wear in warm summer weather.<br>\r\nStyle: Blue Light Blocking Interchangeable. Defined by a functional design that combines eye protection with adaptability. The \"Interchangeable\" feature allows users to swap lenses (e.g., clear for indoor office work, tinted for outdoor use), making them a versatile choice for all-day wear.<br>\r\nColor: Professional Variants. Available in classic finishes including Matte Black, Polished Silver, Gunmetal Grey, and Gold. (Please select your preferred frame color from the dropdown menu).<br>\r\nFit &amp; Size: Universal Men\'s Fit. Engineered with adjustable nose pads and standard temple lengths to comfortably fit most adult male face shapes. The balanced weight distribution of the metal frame ensures a secure fit without slipping, even during active use.<br>\r\nDesign Elements:<br>\r\nBlue Light Filtering: Specialized lens coating blocks high-energy blue violet light from digital screens, helping to reduce eye fatigue, dryness, and sleep disruption.<br>\r\nInterchangeable Lens System: Features a user-friendly mechanism to easily swap lenses, allowing you to transition from clear indoor protection to tinted outdoor sunglasses instantly.<br>\r\nUV400 Protection: When using the tinted interchangeable lenses, enjoy 100% protection against harmful UVA and UVB rays under the bright summer sun.<br>\r\nAdjustable Nose Pads: Soft silicone pads can be customized for a perfect fit, ensuring comfort and stability regardless of face shape.<br>\r\nDurable Hinges: Reinforced metal hinges provide smooth operation and withstand frequent lens changes and daily folding.<br>\r\nCare Instructions:<br>\r\nCleaning: Gently wipe lenses with a clean microfiber cloth. For the metal frame, use a slightly damp cloth to remove sweat and fingerprints, then dry immediately to prevent water spots or corrosion.<br>\r\nLens Changing: When swapping lenses, handle them by the edges to avoid smudges. Ensure they click securely into place before wearing.<br>\r\nStorage: Always store in a protective case when not in use. Keep extra lenses in their provided pouch to prevent scratches.<br>\r\nAvoid Chemicals: Keep the metal parts away from harsh chemicals, perfumes, and salt water, which can cause tarnishing. Rinse with fresh water after exposure to sweat or salt water.', 640.00, 1100.00, 300, 'Unisex', 'Free Shape', 'Plastic', 'blueeye127, Black', NULL, 3.0, 1, 1, 1, '2026-09-12 14:29:07', '2026-09-13 17:33:42'),
(4, 20, 17, 'Retro Vintage Cat Eye Sunglasses For Women', 's1038438706', '129679332_NP-1038438706', '<ul><li>Retro Vintage Cat Eye Sunglasses</li><li>Lense Material :Polycarbonate</li><li>Frame Material :Polycarbonate</li><li>UV Protected Lense</li><li>Suitable For Ladies&nbsp;</li><li>Retro Vintage Cat eye Sunglasses</li><li>Lense Material :Polycarbonate</li><li>Frame Material :Polycarbonate</li><li>UV Protected Lense</li><li>Suitable For Ladies&nbsp;</li><li>Its a perfect choice for outdoor sports and activities such as Cycling , Driving, Shopping, Travelling, Hiking and Suitable as high fash', '<ul><li>Retro Vintage Cat Eye Sunglasses</li><li>Lense Material :Polycarbonate</li><li>Frame Material :Polycarbonate</li><li>UV Protected Lense</li><li>Suitable For Ladies&nbsp;</li><li>Retro Vintage Cat eye Sunglasses</li><li>Lense Material :Polycarbonate</li><li>Frame Material :Polycarbonate</li><li>UV Protected Lense</li><li>Suitable For Ladies&nbsp;</li><li>Its a perfect choice for outdoor sports and activities such as Cycling , Driving, Shopping, Travelling, Hiking and Suitable as high fashion accessory and daily wear all year round</li><li>Perfect Gift For Your Love, Close Friends</li></ul>', 470.00, 980.00, 100, 'Women', 'Cat Eye', 'Polycarbonate', 'Black', 'SALE', 4.8, 0, 1, 1, '2026-09-13 09:43:34', '2026-09-13 09:43:34'),
(5, 2, 18, 'Black Peach Aviator Sunglass', 'black-peach-aviator-sunglass', 'NS-5190-C16', '<div><p>The Black Peach Aviator Sunglass is designed to offer a classic aviator style with a modern and stylish appeal. Featuring a timeless aviator frame shape, this sunglass delivers a confident look, while the black frame finish creates a sleek and versatile appearance suitable for everyday styling.</p><p>Crafted with a Polycarbonate (PC) frame and temples, it provides lightweight comfort, durability, and a secure fit for daily wear. The black lenses complete the clean and classic design, mak', '<div><p>The Black Peach Aviator Sunglass is designed to offer a classic aviator style with a modern and stylish appeal. Featuring a timeless aviator frame shape, this sunglass delivers a confident look, while the black frame finish creates a sleek and versatile appearance suitable for everyday styling.</p><p>Crafted with a Polycarbonate (PC) frame and temples, it provides lightweight comfort, durability, and a secure fit for daily wear. The black lenses complete the clean and classic design, making it an ideal choice for those who prefer simple yet stylish eyewear.</p><h3>Key features:</h3></div><ul><li>PC Frame: Lightweight, durable, and comfortable</li><li>PC Temples: Secure and comfortable fit</li><li>Aviator Shape: Classic and stylish design</li><li>Black Lenses: Sleek and versatile appearance</li><li>Black Frame Finish: Timeless and modern look</li><li>Unisex Design: Suitable for men and women</li></ul><div><h3>When to wear:</h3></div><div><ul><li>Daily lifestyle wear</li><li>Driving and commuting</li><li>Travel and holidays</li><li>Weekend outings</li><li>Outdoor moments</li></ul></div>', 1800.00, NULL, 100, 'Unisex', 'Square / Oversized Square', 'Acetate', 'Black', NULL, 4.8, 0, 1, 1, '2026-09-13 10:00:13', '2026-09-13 10:00:13'),
(6, 1, 18, 'Pink Cp Brown Sunglass', 'pink-cp-brown-sunglass', 'NS-8019-C17', '<b>Technical Information:</b><br>Front Material: PC<br>Temple Material: CP<br>Frame Shape: Square<br>Model No. : NS-8019<br>Lens: Brown<br>Size: 54-17-143<br>Color: Pink<br><br><p>The Pink CP Brown Sunglass brings a soft and stylish touch to the structured square silhouette with its vibrant pink finish. The colorful exterior adds personality, while the defined shape keeps the overall design polished and easy to wear.</p><p>Featuring a polycarbonate front and cellulose propionate temples, these s', '<b>Technical Information:</b><br>Front Material: PC<br>Temple Material: CP<br>Frame Shape: Square<br>Model No. : NS-8019<br>Lens: Brown<br>Size: 54-17-143<br>Color: Pink<br><br><p>The Pink CP Brown Sunglass brings a soft and stylish touch to the structured square silhouette with its vibrant pink finish. The colorful exterior adds personality, while the defined shape keeps the overall design polished and easy to wear.</p><p>Featuring a polycarbonate front and cellulose propionate temples, these sunglasses offer practical construction with a smooth finish. The brown lenses complement the pink exterior, creating a warm contrast that gives the NS-8019 a distinctive visual appeal.<br></p><h3>Key Features:</h3><div><ul><li>Polycarbonate (PC) Front: Provides a practical and lightweight construction.</li><li>Cellulose Propionate (CP) Temples: Offer a smooth and coordinated finish.</li><li>Square Shape: Creates a structured and contemporary silhouette.</li><li>Pink Color: Adds a bright and playful character to the design.</li><li>Brown Lenses: Create a warm contrast against the pink exterior.</li><li>Frame Size: 54-17-143 for a balanced square profile.</li><li>Model No.: NS-8019 for easy product identification.</li></ul><div><h3>When to Wear:</h3></div></div><div><ul><li>Sunny daytime outings</li><li>Coffee dates and casual meet-ups</li><li>Travel and vacations</li><li>Weekend plans</li><li>Outdoor walks and leisure activities</li><li>Fashion-forward everyday styling</li></ul></div>', 2200.00, 1980.00, 100, 'Women', 'Square', 'Acetate', 'Brown / Transparent Purple', NULL, 4.8, 0, 1, 1, '2026-09-13 10:06:09', '2026-09-13 10:11:02'),
(7, 32, 18, 'Transparent Blue Grey Eyeglass', 'transparent-blue-grey-eyeglass', 'NP-6533-C9', 'Technical Information:<br>Front Material: Polycarbonate (PC)<br>Temple Material: Cellulose Propionate (CP)<br>Shape: Round<br>Lens: Blue Cut<br>Model No. : NP-6533<br>Size: 51-19-148<br>Color: Blue Grey<br>Gender: Unisex<div><p>The Transparent Blue Grey Eyeglass brings a cool, understated feel to a timeless round design. Its blue-grey finish creates a subtle contrast that adds personality while keeping the overall appearance clean and easy to style.</p><p>The polycarbonate (PC) front gives the e', 'Technical Information:<br>Front Material: Polycarbonate (PC)<br>Temple Material: Cellulose Propionate (CP)<br>Shape: Round<br>Lens: Blue Cut<br>Model No. : NP-6533<br>Size: 51-19-148<br>Color: Blue Grey<br>Gender: Unisex<div><p>The Transparent Blue Grey Eyeglass brings a cool, understated feel to a timeless round design. Its blue-grey finish creates a subtle contrast that adds personality while keeping the overall appearance clean and easy to style.</p><p>The polycarbonate (PC) front gives the eyewear a lightweight and durable foundation for everyday use. Alongside it, the cellulose propionate (CP) temples offer a smooth feel and comfortable fit. The rounded shape further softens the look, creating an appealing balance between classic styling and contemporary detail.</p><h3>Key Features:</h3></div><div><ul><li>Polycarbonate (PC) Front: Creates a lightweight and durable base for everyday eyewear.</li><li>Cellulose Propionate Temples: Offer a smooth finish and comfortable feel during extended wear.</li><li>Round Shape: Adds a classic, softer touch to the overall appearance.</li><li>Blue Grey Finish: Brings a cool and subtle color combination to everyday styling.</li><li>Blue Cut Lenses: Help filter blue light from digital screens.</li><li>Frame Size: 51-19-148 for a balanced profile.</li><li>Unisex Design: Suitable for both men and women.</li></ul><div><h3>When to Wear:&nbsp;</h3></div></div><div><ul><li>Office and work hours</li><li>Computer and screen use</li><li>Study sessions</li><li>Everyday prescription wear</li><li>Casual outings</li></ul></div>', 1665.00, 1850.00, 100, 'Unisex', 'Round', 'Front Material: Polycarbonate (PC) /Temple Material: Cellulose Propionate (CP)', 'Blue Grey /Blue Cut', NULL, 4.8, 0, 1, 1, '2026-09-13 10:19:35', '2026-09-13 10:21:09'),
(8, 32, 18, 'Halo Shining Black Eyeglass', 'shining-black-frame', 'NP-816-C1', 'Front Material: TR<br>Temple Material: TR<br>Shape: Square<br>Model No.? : NP-816<br>Size: 61-15-146<br>Color: Shining Black<div><p>The Halo Shining Black Eyeglass NP-816 combines a classic square silhouette with a premium glossy finish. Designed for modern everyday wear, this model delivers a bold yet refined appearance that fits effortlessly with professional, casual, and lifestyle looks.</p><p>Crafted with high-quality TR material, both the front frame and temples provide excellent flexibilit', 'Front Material: TR<br>Temple Material: TR<br>Shape: Square<br>Model No.? : NP-816<br>Size: 61-15-146<br>Color: Shining Black<div><p>The Halo Shining Black Eyeglass NP-816 combines a classic square silhouette with a premium glossy finish. Designed for modern everyday wear, this model delivers a bold yet refined appearance that fits effortlessly with professional, casual, and lifestyle looks.</p><p>Crafted with high-quality TR material, both the front frame and temples provide excellent flexibility, durability, and lightweight comfort. The TR construction ensures a smooth wearing experience while maintaining strength for long-term use. Its shining black finish adds a sleek and elegant touch, creating a timeless eyewear style.</p><h3>Key Features:</h3><ul><li>Full TR Frame Construction ensures lightweight comfort and lasting durability.</li><li>TR Temples provide flexibility and a secure fit for extended wear.</li><li>Square Frame Shape delivers a bold and modern eyewear style.</li><li>Shining Black Finish adds a premium glossy appearance.</li><li>Comfortable Frame Size (61-15-146) provides a balanced fit.</li><li>Lightweight Design makes it suitable for all-day use.</li><li>Unisex Design suitable for men and women.</li></ul><h3>When To Wear:</h3><ul><li>Everyday lifestyle wear</li><li>Office and professional use</li><li>Computer and screen work</li><li>Meetings and formal occasions</li><li>Casual outings</li></ul></div>', 1500.00, NULL, 100, 'Unisex', 'Square', 'Front Material: TR Temple Material: TR', 'Shining Black', NULL, 4.8, 0, 1, 1, '2026-09-13 10:51:44', '2026-09-13 10:51:44'),
(9, 32, 18, 'Premium Acetate Shining Black Eyeglass', 'classic-acetate-square-eyeglass', 'LP-1118-C1', '<div>Technical Information:<br>Frame Material: Acetate<br>Temple Material: Acetate (Inside Metal Rod)<br>Frame Shape: Square<br>Model No.: LP-1118<br>Size: 50-20-145<br>Frame color: Shining Black</div><div>Gender: Unisex</div><div>The Classic Acetate Square Eyeglass offers a modern square frame crafted from premium acetate material with reinforced metal rod temples. This unisex eyeglass combines style, durability, and comfort, making it ideal for both men and women. Whether used for prescription', '<div>Technical Information:<br>Frame Material: Acetate<br>Temple Material: Acetate (Inside Metal Rod)<br>Frame Shape: Square<br>Model No.: LP-1118<br>Size: 50-20-145<br>Frame color: Shining Black</div><div>Gender: Unisex</div><div>The Classic Acetate Square Eyeglass offers a modern square frame crafted from premium acetate material with reinforced metal rod temples. This unisex eyeglass combines style, durability, and comfort, making it ideal for both men and women. Whether used for prescription lenses or as a fashion accessory, this frame provides a sleek and timeless look for any occasion.</div><div><h3>Features Of Premium Acetate Shining Black Eyeglasses:</h3><ul><li>Premium Acetate Frame ? Lightweight, strong, and built for daily wear.</li><li>Reinforced Metal Rod Temples ? Ensures durability and flexibility.</li><li>Modern Square Shape ? Complements all face shapes for a sharp, stylish look.</li><li>Unisex Design ? Suitable for both men and women.</li><li>Classic Black Finish ? Timeless color that pairs effortlessly with any outfit.</li><li>Size ? <em>50-20-145 mm</em> for a comfortable and universal fit.</li><li>Model No. ? <em>LP-1118</em> ? Designed for elegance and performance.</li></ul><h3>Why Choose Classic Acetate Square Eyeglass?</h3><ul><li>Lightweight and Comfortable ? Ideal for extended wear without discomfort.</li><li>Durable Design ? Built with reinforced temples for added strength.</li><li>Versatile Appeal ? Perfect for office wear, casual outfits, or evening events.</li><li>Prescription Ready ? Easily fits prescription lenses for functionality and style.</li></ul></div>', 3000.00, NULL, 100, 'Unisex', 'Square', 'Frame Material: Acetate Temple Material: Acetate (Inside Metal Rod)', 'Shining Black', NULL, 4.8, 0, 1, 1, '2026-09-13 11:32:44', '2026-09-13 11:32:44'),
(10, 32, 5, 'Prada Shadowplay sunglasses', 'prada-shadowplay-sunglasses', 'SPRD14_E28O_FE40Q_C_054', 'Acetate sunglasses with a pilot shape. The frame is characterized by curved lines and soft profiles that blend classic style with a contemporary attitude. The curved temples are decorated with the enameled Prada logo.<div>\r\n<ul><li>Product code: SPRD14_E28O_FE40Q_C_054</li><li>Acetate frame front - Color: Iolite Horn</li><li>Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Standard fit</li><li>Lens-nose-temple measurements: 54-19-140 mm</li><li>Article comes w', 'Acetate sunglasses with a pilot shape. The frame is characterized by curved lines and soft profiles that blend classic style with a contemporary attitude. The curved temples are decorated with the enameled Prada logo.<div>\r\n<ul><li>Product code: SPRD14_E28O_FE40Q_C_054</li><li>Acetate frame front - Color: Iolite Horn</li><li>Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Standard fit</li><li>Lens-nose-temple measurements: 54-19-140 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul></div>', 25000.00, 26500.00, 50, 'Unisex', 'Round', 'Acetate', 'Iolite Horn', 'LIMITED', 4.8, 0, 1, 1, '2026-09-13 16:20:54', '2026-09-13 16:20:54'),
(16, 32, 5, 'Prada Shadowplay sunglasses', 'prada210', 'PRADA_20605537451', '<h3><b>Product details</b></h3><div><ul><li>Product code: SPRD14_E20D_FE50Q_C_054</li><li>Acetate frame front - Color: Juniper Tortoiseshell</li><li>Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Standard fit</li><li>Lens-nose-temple measurements: 54-19-140 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div><p>Acetate sunglasses with a pilot shape. The frame is characterized by curved lines and soft profiles that b', '<h3><b>Product details</b></h3><div><ul><li>Product code: SPRD14_E20D_FE50Q_C_054</li><li>Acetate frame front - Color: Juniper Tortoiseshell</li><li>Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Standard fit</li><li>Lens-nose-temple measurements: 54-19-140 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div><p>Acetate sunglasses with a pilot shape. The frame is characterized by curved lines and soft profiles that blend classic style with a contemporary attitude. The curved temples are decorated with the enameled Prada logo.</p><div><ul></ul></div></div></div>', 7850.00, 6750.00, 140, 'Unisex', 'Round', 'Acetate', 'Crystal Clear', NULL, 4.8, 0, 1, 1, '2026-09-13 16:43:38', '2026-09-13 16:43:38'),
(17, 1, 2, 'BILL MAX', 'sunglasses-rb3793', 'RB3793', '<div><h3><b>Product Details</b></h3><ul><li>Frame Shape</li><li>Square</li><li>Frame color</li><li>Polished Arista</li><li>Frame material</li><li>Metal</li><li>Temple color</li><li>Arista</li></ul></div><div><div><div><div></div></div><h3>Lens information</h3></div><div></div><div><div><div><ul><li>Lens color</li><li>Light Brown Mirror Gold</li><li>Treatment</li><li>Solid Color - Mirror</li><li>Lens category</li><li>3N</li></ul></div></div></div></div><div><div><div><div></div></div><h3>Product ', '<div><h3><b>Product Details</b></h3><ul><li>Frame Shape</li><li>Square</li><li>Frame color</li><li>Polished Arista</li><li>Frame material</li><li>Metal</li><li>Temple color</li><li>Arista</li></ul></div><div><div><div><div></div></div><h3>Lens information</h3></div><div></div><div><div><div><ul><li>Lens color</li><li>Light Brown Mirror Gold</li><li>Treatment</li><li>Solid Color - Mirror</li><li>Lens category</li><li>3N</li></ul></div></div></div></div><div><div><div><div></div></div><h3>Product dimensions</h3></div><div></div><div><div><div><b>SIZE:&nbsp;</b>56 17mm</div></div><div><div><b>Lens height:&nbsp;</b>48.6mm</div></div><div><div><b>Temple Length:&nbsp;</b>145mm</div></div></div></div><div>The Ray-Ban Bill Max sunglasses merge modern structure with timeless sophistication. Featuring square, full-rim frames in lightweight gold metal, they exude bold definition and style.</div><div><br></div><div><div><div><div><br><br><br><br><br><br></div></div></div></div>', 3300.00, 5400.00, 150, 'Unisex', 'Square', 'Metal', 'Arista', 'NEW', 4.8, 0, 1, 1, '2026-09-13 16:44:46', '2026-09-13 16:52:09'),
(18, 20, 5, 'Prada sunglasses with the iconic metal plaque', 'sprb15-e17n-fe70r-c-051', 'SPRB15_E17N_FE70R_C_051', '<div><h3><b>Product details</b></h3></div><ul><li>Acetate frame front - Color: Briarwood Tortoiseshell</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Crystal Lenses</li><li>Standard Fit</li><li>Lens-nose-temple measurement: 51-21-145 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>A sleek aesthetic meets the refined touch of details in these new Prada sunglasses. The acetate frame front features sophisticate', '<div><h3><b>Product details</b></h3></div><ul><li>Acetate frame front - Color: Briarwood Tortoiseshell</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Crystal Lenses</li><li>Standard Fit</li><li>Lens-nose-temple measurement: 51-21-145 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>A sleek aesthetic meets the refined touch of details in these new Prada sunglasses. The acetate frame front features sophisticated triangular rivets while the temples highlight the iconic metal element enriched with the Prada lettering logo.</div>', 9800.00, 11198.00, 160, 'Unisex', 'Cat Eye', 'Acetate', 'Chamomile yellow lenses', NULL, 4.8, 0, 1, 1, '2026-09-13 17:20:00', '2026-09-13 17:22:27'),
(19, 1, 2, 'ORIGINAL WAYFARER CLASSIC', 'https-www-ray-ban-com-usa-sunglasses-rb2140', 'RB2140', 'The Ray-Ban Original Wayfarer Classic brings together timeless design and bold style. Crafted from durable black acetate, the black square sunglasses create a structured, iconic look. Green solid color lenses offer 100% UVA/UVB protection, ensuring clarity and comfort.<div><div><div><h3><br>&nbsp;Frame description</h3></div><div></div><div><div><ul><li>Frame Shape: Square</li><li>Frame color: Polished Black</li><li>Frame material: Acetate</li><li>Temple color:&nbsp;Black</li></ul></div></div></d', 'The Ray-Ban Original Wayfarer Classic brings together timeless design and bold style. Crafted from durable black acetate, the black square sunglasses create a structured, iconic look. Green solid color lenses offer 100% UVA/UVB protection, ensuring clarity and comfort.<div><div><div><h3><br>&nbsp;Frame description</h3></div><div></div><div><div><ul><li>Frame Shape: Square</li><li>Frame color: Polished Black</li><li>Frame material: Acetate</li><li>Temple color:&nbsp;Black</li></ul></div></div></div><div><div><h3>Lens information</h3><div><div></div></div></div><div></div><div><div><ul><li>Lens color :&nbsp;G-15 Green</li><li>Treatment :&nbsp;Solid Color</li><li>Lens category :&nbsp;3N</li></ul></div></div></div><div><div><h3>Product dimensions</h3><div><div></div></div></div><div></div><div><div><ul><li>SIZE :&nbsp;50 22mm</li><li>Lens height:&nbsp;41mm</li><li>Temple Length :&nbsp;150mm</li></ul></div></div></div></div>', 4100.00, 4900.00, 110, 'Unisex', 'Square', 'Acetate', 'Polished Black', 'SALE', 4.8, 0, 1, 1, '2026-09-13 17:26:10', '2026-09-13 18:15:13'),
(20, 26, 5, 'Prada Eyewear Collection sunglasses', 'prada-c-034', 'SPRD65_EZVN_FE11G_C_034', '<div><h3><b>Product details</b></h3></div><ul><li>Product code: SPRD65_EZVN_FE11G_C_034</li><li>Metal frame front - Color: Pale Gold</li><li>-Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Adjustable nose pads suitable for any fit</li><li>Lens-nose-temple measurement: 34-134-120 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>Metal sunglasses with a contemporary wraparound design. Inspired by silhouettes from th', '<div><h3><b>Product details</b></h3></div><ul><li>Product code: SPRD65_EZVN_FE11G_C_034</li><li>Metal frame front - Color: Pale Gold</li><li>-Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Adjustable nose pads suitable for any fit</li><li>Lens-nose-temple measurement: 34-134-120 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>Metal sunglasses with a contemporary wraparound design. Inspired by silhouettes from the early 2000s, the semi-rimless frame with a bold attitude is enhanced by large lenses characterized by a refined color palette. The slim temples feature the signature touch of the Prada lettering logo.</div>', 7800.00, 80000.00, 200, 'Women', 'Rectangle', 'Metal', 'Gradient Cherry/Gold Lenses', NULL, 4.8, 0, 1, 1, '2026-09-13 17:27:05', '2026-09-13 17:27:05'),
(21, 26, 5, 'Prada Eyewear Collection sunglasses', 'sprd65-e1bc-fe51e-c-034', '/PRADA-EYEWEAR-COLLECTION-SUNGLASSES-SPRD65_E1BC_FE51E_C_034', '<div><b>Product details</b></div><ul><li>Product code: SPRD65_E1BC_FE51E_C_034</li><li>Metal frame front - Color: Silver</li><li>Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Adjustable nose pads suitable for any fit</li><li>Lens-nose-temple measurement: 34-134-120 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div><br><p>Metal sunglasses with a contemporary wraparound design. Inspired by silhouettes from the earl', '<div><b>Product details</b></div><ul><li>Product code: SPRD65_E1BC_FE51E_C_034</li><li>Metal frame front - Color: Silver</li><li>Frame not compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Adjustable nose pads suitable for any fit</li><li>Lens-nose-temple measurement: 34-134-120 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div><br><p>Metal sunglasses with a contemporary wraparound design. Inspired by silhouettes from the early 2000s, the semi-rimless frame with a bold attitude is enhanced by large lenses characterized by a refined color palette. The slim temples feature the signature touch of the Prada lettering logo.</p></div>', 6990.00, 7990.00, 240, 'Women', 'Rectangular', 'Metal', 'Grey Lenses', NULL, 4.8, 0, 1, 1, '2026-09-13 17:43:30', '2026-09-13 17:43:30'),
(22, 26, 5, 'Prada sunglasses with the iconic metal plaque', 'sprb15-e28i-fe50w-c-051', 'PRADA-SUNGLASSES-WITH-THE-ICONIC-METAL-PLAQUE-SPRB15_E28I_FE50W_C_051', '<div><h3><b>Product details</b></h3></div><ul><li>Product code: SPRB15_E28I_FE50W_C_051</li><li>Recycled bio-acetate frame front - Color: Transparent Clay</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Standard fit</li><li>Lens-nose-temple measurements: 51-21-145 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>A sleek aesthetic meets the refined touch of details in these new Prada sunglasses. The acetate fra', '<div><h3><b>Product details</b></h3></div><ul><li>Product code: SPRB15_E28I_FE50W_C_051</li><li>Recycled bio-acetate frame front - Color: Transparent Clay</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Standard fit</li><li>Lens-nose-temple measurements: 51-21-145 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>A sleek aesthetic meets the refined touch of details in these new Prada sunglasses. The acetate frame front features sophisticated triangular rivets while the temples highlight the iconic metal element enriched with the Prada lettering logo.</div>', 9990.00, 12990.00, 150, 'Women', 'Cat Eye', 'Acetate', 'Crystal lenses', 'LIMITED', 4.8, 0, 1, 1, '2026-09-13 17:48:00', '2026-09-13 17:48:00'),
(23, 1, 2, 'RB3768', 'https-www-ray-ban-com-usa-sunglasses-rb3768', 'RB3768', 'Ray-Ban RB3768 with their irregular frame shape are a stylish and versatile choice for any wardrobe. The metal frame in arista gold adds a touch of elegance, while the dark brown lenses provide 100% UV protection.<div><br></div><div>Frame description<div><div><ul><li><div>Frame Shape&nbsp;:&nbsp;Irregular</div></li><li><div>Frame color&nbsp;:&nbsp;Polished Arista Gold</div></li><li><div>Frame material&nbsp;:&nbsp;Metal</div></li><li><div>Temple color&nbsp;:&nbsp;Arista Gold</div></li></ul></div>', 'Ray-Ban RB3768 with their irregular frame shape are a stylish and versatile choice for any wardrobe. The metal frame in arista gold adds a touch of elegance, while the dark brown lenses provide 100% UV protection.<div><br></div><div>Frame description<div><div><ul><li><div>Frame Shape&nbsp;:&nbsp;Irregular</div></li><li><div>Frame color&nbsp;:&nbsp;Polished Arista Gold</div></li><li><div>Frame material&nbsp;:&nbsp;Metal</div></li><li><div>Temple color&nbsp;:&nbsp;Arista Gold</div></li></ul></div><div>Lens information</div><div><ul><li>Lens color :&nbsp;Dark Brown</li><li><div>Treatment&nbsp;:&nbsp;Solid Color</div></li><li><div>Lens category&nbsp;: 3N</div></li></ul><h3></h3></div></div><div>Product dimensions</div><div><ul><li>Lens height&nbsp;:&nbsp;38.5mm</li><li>TEMPLE LENGTH : 145mm</li><li>size : 56 17 mm</li></ul></div></div>', 3999.00, 4999.00, 75, 'Unisex', 'Irregular', 'Metal', 'Polished Arista Gold', 'NEW', 4.8, 0, 1, 1, '2026-09-13 17:49:37', '2026-09-18 17:18:17'),
(24, 26, 5, 'Prada sunglasses with the iconic metal plaque', 'prada-sunglasses-with-the-iconic-metal-plaque-sprb57-e21e-fe10r-c-059', 'SPRB57_E21E_FE10R_C_059', '<div><h3><b>Product details</b></h3></div><ul><li>Product code: SPRB57_E21E_FE10R_C_059</li><li>Metal frame front - Color: Briarwood Tortoiseshell &amp; Pale Gold</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Adjustable nose pads suitable for any fit</li><li>Lens-nose-temple measurement: 59-15-145 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>Sleek lines and refined details give these new Prada sunglasses', '<div><h3><b>Product details</b></h3></div><ul><li>Product code: SPRB57_E21E_FE10R_C_059</li><li>Metal frame front - Color: Briarwood Tortoiseshell &amp; Pale Gold</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Adjustable nose pads suitable for any fit</li><li>Lens-nose-temple measurement: 59-15-145 mm</li><li>Article comes with dedicated packaging</li><li>Other colors available</li></ul><div>Sleek lines and refined details give these new Prada sunglasses a sense of contemporary elegance. The metal aviator frame front has teardrop lenses enhanced by colored acetate rims. The slim temples are enriched by the metal plaque with the Prada lettering logo. </div>', 7490.00, 8500.00, 190, 'Women', 'Irregular', 'Metal', 'Camomile Lenses', NULL, 4.8, 0, 1, 1, '2026-09-13 17:58:55', '2026-09-13 17:58:55'),
(25, 32, 2, 'ROUND METAL OPTICS', 'https-www-ray-ban-com-usa-eyeglasses-rx3447', 'RX3447', 'Ray-Ban Round Metal Optics feature thin metal frames with a round shape, offering a vintage-inspired look.&nbsp;<h3><br></h3><div>Frame descriptioN</div><div><ul><li><div>Frame Shape&nbsp;:&nbsp;Round</div></li><li><div>Frame color&nbsp;:&nbsp;Polished Havana On Gunmetal</div></li><li><div>Frame material&nbsp;:&nbsp;Metal</div></li><li><div>Temple color&nbsp;:&nbsp;Gunmetal</div></li></ul>Product dimensions</div><div><ul><li><div>SIZE&nbsp;:&nbsp;50 21mm</div></li><li><div>Lens height&nbsp;:&nbs', 'Ray-Ban Round Metal Optics feature thin metal frames with a round shape, offering a vintage-inspired look.&nbsp;<h3><br></h3><div>Frame descriptioN</div><div><ul><li><div>Frame Shape&nbsp;:&nbsp;Round</div></li><li><div>Frame color&nbsp;:&nbsp;Polished Havana On Gunmetal</div></li><li><div>Frame material&nbsp;:&nbsp;Metal</div></li><li><div>Temple color&nbsp;:&nbsp;Gunmetal</div></li></ul>Product dimensions</div><div><ul><li><div>SIZE&nbsp;:&nbsp;50 21mm</div></li><li><div>Lens height&nbsp;:&nbsp;46.9mm</div></li><li>Temple Length&nbsp;: 145&nbsp;5mm</li></ul><h3><br></h3><h3>FACE coverage</h3></div><div><ul><li><div>face coverage&nbsp;:&nbsp;Petite</div></li><li><div>Bridge &amp; nosepads&nbsp;:&nbsp;Adjustable Nose Pads</div></li></ul></div>', 5100.00, NULL, 250, 'Unisex', 'Round', 'Metal', 'Gunmetal', NULL, 4.8, 0, 1, 1, '2026-09-13 18:08:02', '2026-09-13 18:08:02'),
(26, 19, 8, 'Unisex pilot-shaped sunglasses', 'unisex-pilot-shaped-sunglasses-cod-ax2060sl-nlp-613287l', 'AX2060SLNLP613287L', 'Unisex sunglasses with an iconic pilot design, reinterpreted with a contemporary twist for an elegant and decisive look. The thin metal frame with a double bridge flatters the face with light and sophisticated lines. The lenses offer effective sun protection, ensuring visual comfort throughout the day. Adjustable nose pads ensure a personalized fit, while the slim temples complete the design with discretion and refinement.', 'Unisex sunglasses with an iconic pilot design, reinterpreted with a contemporary twist for an elegant and decisive look. The thin metal frame with a double bridge flatters the face with light and sophisticated lines. The lenses offer effective sun protection, ensuring visual comfort throughout the day. Adjustable nose pads ensure a personalized fit, while the slim temples complete the design with discretion and refinement.', 5500.00, 5900.00, 206, 'Unisex', 'Irregular', 'Front fabric: metal / Material 2: metal', 'Blue', NULL, 4.8, 0, 1, 1, '2026-09-13 18:13:54', '2026-09-13 18:13:54'),
(27, 25, 8, 'Square-shaped sunglasses for men', 'square-shaped-sunglasses-for-men-cod-ax4167sul-nlp-830171l', 'AX4167SULNLP830171L', 'Men\'s sunglasses with a clean, contemporary design, featuring a square frame that expresses a bold yet versatile style. The acetate frame adds depth to the look and pairs easily with both casual and sophisticated outfits. The tone-on-tone lenses offer effective sun protection, ensuring visual comfort and a harmonious aesthetic. The linear temples, enhanced by a subtle metal detail, ensure stability and a comfortable fit for everyday use.', 'Men\'s sunglasses with a clean, contemporary design, featuring a square frame that expresses a bold yet versatile style. The acetate frame adds depth to the look and pairs easily with both casual and sophisticated outfits. The tone-on-tone lenses offer effective sun protection, ensuring visual comfort and a harmonious aesthetic. The linear temples, enhanced by a subtle metal detail, ensure stability and a comfortable fit for everyday use.', 4990.00, 5190.00, 250, 'Unisex', 'Irregular', 'Front fabric: nylon / Material 2: nylon', 'Green / Black /Gray', 'NEW', 4.8, 0, 1, 1, '2026-09-13 18:22:27', '2026-09-13 18:22:27'),
(28, 32, 2, 'CLUBMASTER OPTICS', 'https-www-ray-ban-com-usa-eyeglasses-rx5154', 'RX5154', 'The Clubmaster Classic eyeglasses embody bold Ray-Ban style with their iconic browline design.&nbsp;<div><br></div><div>Frame description</div><div><ul><li><div>Frame Shape&nbsp;:&nbsp;Square</div></li><li><div>Frame color&nbsp;:&nbsp;Polished Mock Tortoise</div></li><li><div><div>Frame material :&nbsp;Acetate</div></div></li><li><div>Temple color&nbsp;:&nbsp;Mock Tortoise</div></li></ul><h3>Product dimensions</h3></div><div><ul><li>Lens height : 39.6mm</li><li>Temple Length : 145 mm</li><li><di', 'The Clubmaster Classic eyeglasses embody bold Ray-Ban style with their iconic browline design.&nbsp;<div><br></div><div>Frame description</div><div><ul><li><div>Frame Shape&nbsp;:&nbsp;Square</div></li><li><div>Frame color&nbsp;:&nbsp;Polished Mock Tortoise</div></li><li><div><div>Frame material :&nbsp;Acetate</div></div></li><li><div>Temple color&nbsp;:&nbsp;Mock Tortoise</div></li></ul><h3>Product dimensions</h3></div><div><ul><li>Lens height : 39.6mm</li><li>Temple Length : 145 mm</li><li><div>SIZE&nbsp;:&nbsp;51 21mm</div></li></ul></div>', 5500.00, NULL, 116, 'Men', 'Square', 'Acetate', 'Polished Mock Tortoise', 'NEW', 4.0, 1, 1, 1, '2026-09-13 18:25:47', '2026-09-19 02:54:39'),
(29, 23, 9, 'Textured Check Square Sunglasses', 'textured-check-square-sunglasses-p40853891', 'P40853891', '<h3><ol><li><b>Product Details</b></li></ol></h3><h3><div><div>A pair of square-frame sunglasses made in Italy from matte nylon. The design reworks the iconic Burberry Check in injected rubber at the temples and is finished with our printed logo.</div></div><div><div><ul><li>Scratch-resistant dark-grey lenses with 100% UV protection</li><li>Engraved Equestrian Knight Design at lens</li><li>Printed Burberry lettering at temple</li><li>Comes with a hard leather case and cleaning cloth</li></ul></d', '<h3><ol><li><b>Product Details</b></li></ol></h3><h3><div><div>A pair of square-frame sunglasses made in Italy from matte nylon. The design reworks the iconic Burberry Check in injected rubber at the temples and is finished with our printed logo.</div></div><div><div><ul><li>Scratch-resistant dark-grey lenses with 100% UV protection</li><li>Engraved Equestrian Knight Design at lens</li><li>Printed Burberry lettering at temple</li><li>Comes with a hard leather case and cleaning cloth</li></ul></div><div>Item 40853891</div></div></h3><h3><ol><li>Size &amp; Fit</li></ol><div><h3></h3></div></h3>', 5120.00, NULL, 199, 'Unisex', 'Rectangular', 'polyamide', 'Black / Gray /', NULL, 4.8, 0, 1, 1, '2026-09-13 18:35:56', '2026-09-14 16:54:07'),
(30, 27, 9, 'Check Teddy Bear Sunglasses', 'check-teddy-bear-sunglasses-p40839661', '40839661', '<h3><b>Product Details</b></h3><div>Inspired by our signature teddy, a pair of sunglasses made from Burberry Check acetate. Scratch-resistant black lenses with 100% UV protection Comes with a hard leather case and cleaning cloth<b></b></div><div><ul><li>Frame width: 12.7cm/5in</li><li>Frame height: 4.3cm/1.7in</li><li>Acetate frame</li><li>Item 40839661</li></ul><h3></h3><h3>Size &amp; Fit</h3><div><ul><li>Frame width: 12.7cm/5in. Frame height: 4.3cm/1.7in</li></ul></div><div></div><h3></h3></di', '<h3><b>Product Details</b></h3><div>Inspired by our signature teddy, a pair of sunglasses made from Burberry Check acetate. Scratch-resistant black lenses with 100% UV protection Comes with a hard leather case and cleaning cloth<b></b></div><div><ul><li>Frame width: 12.7cm/5in</li><li>Frame height: 4.3cm/1.7in</li><li>Acetate frame</li><li>Item 40839661</li></ul><h3></h3><h3>Size &amp; Fit</h3><div><ul><li>Frame width: 12.7cm/5in. Frame height: 4.3cm/1.7in</li></ul></div><div></div><h3></h3></div>', 3999.00, 4500.00, 6, 'Kids', 'Circle', 'Acetate', 'Antique yellow', NULL, 4.8, 0, 1, 1, '2026-09-13 18:45:51', '2026-09-18 08:01:46'),
(31, 28, 13, 'CARRERA 302/S MAN', 'variant-48033405010252', '48033405010252', '<div><h3><ul><li><b>Technical details</b></li></ul></h3><ul><li>Frame ShapeSquare double bridge</li><li>Lens TreatmentSolid tint</li><li>TechnologyPolarized</li><li>PolarizedPolarized</li><li>Front Main MaterialPolyamide inj</li><li>UV Protection100</li><li>Lens ColorM9</li><li>RXAbleCompatibile</li><li>Lens filter category3</li></ul></div><div><br></div>Designed to stand out from the crowd, these men\'s sunglasses have undeniable Carrera character thanks to their rectangular shape and double nos', '<div><h3><ul><li><b>Technical details</b></li></ul></h3><ul><li>Frame ShapeSquare double bridge</li><li>Lens TreatmentSolid tint</li><li>TechnologyPolarized</li><li>PolarizedPolarized</li><li>Front Main MaterialPolyamide inj</li><li>UV Protection100</li><li>Lens ColorM9</li><li>RXAbleCompatibile</li><li>Lens filter category3</li></ul></div><div><br></div>Designed to stand out from the crowd, these men\'s sunglasses have undeniable Carrera character thanks to their rectangular shape and double nose bridge. The fin temples, which even come in a multi-layer version, and the metal details add interest to the front. All that’s left to do is choose between the different colour combinations and lens options: gradient, mirrored, polarised or with Ultrapolar technology, for sharp, flawless vision.<div><br></div>', 12000.00, 18000.00, 150, 'Men', 'Irregular', 'Metal', 'MATTE BLACK', 'LIMITED', 4.8, 0, 1, 1, '2026-09-13 18:53:28', '2026-09-13 18:53:28'),
(32, 25, 9, 'CARRERA 1070/S MAN', 'variant-58309637800268', '58309637800268', '<b>Technical details</b><div><ul><li>LensCodeBlue shaded photochromatic antireflex</li><li>Frame ShapeRectangular</li><li>Lens TreatmentGradient + antireflection</li><li>TechnologyPhotochromic</li><li>Front Main MaterialMetal</li><li>UV Protection100</li><li>Lens Color7q</li><li>Lens filter categoryT</li></ul><div>With their iconic character, these Carrera sunglasses make a true statement. The lenses are the protagonists, held onto the structure by visible screws. In a subtle yet powerful detail', '<b>Technical details</b><div><ul><li>LensCodeBlue shaded photochromatic antireflex</li><li>Frame ShapeRectangular</li><li>Lens TreatmentGradient + antireflection</li><li>TechnologyPhotochromic</li><li>Front Main MaterialMetal</li><li>UV Protection100</li><li>Lens Color7q</li><li>Lens filter categoryT</li></ul><div>With their iconic character, these Carrera sunglasses make a true statement. The lenses are the protagonists, held onto the structure by visible screws. In a subtle yet powerful detail, an enamel ‘C’ logo trims the bridge. The forked temples are classic Carrera, with an embossed logo and long acetate end tips. Flexible hinges and adjustable nose pads ensure an impeccable fit.</div></div>', 9990.00, 1290.00, 90, 'Men', 'Irregular', 'Metal', 'MATTE BLACK / GOLD BROWN HAVANA / BLACK WHITE/  CRYSTAL/ MATTE BLACK GOLD', 'LIMITED', 4.8, 0, 1, 1, '2026-09-13 19:02:28', '2026-09-13 19:02:28'),
(33, 25, 5, 'Sunglasses with Prada logo', 'sunglasses-with-prada-logo-spr02z-eu43-f00a9-c-052', 'SPR02Z_EU43_F00A9_C_052', '<div><h3>Product details</h3></div><ul><li>Product code: SPR02Z_EU43_F00A9_C_052</li><li>Acetate frame front - Crystal Gray</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Glass lenses</li><li>Standard fit</li><li>Lens-nose-temple measurement: 52-20-140 mm</li><li>Article comes with dedicated packaging</li><li>Other available colors</li></ul>Acetate sunglasses with a rectangular silhouette and contemporary attitude. The frame front is paired with wide tem', '<div><h3>Product details</h3></div><ul><li>Product code: SPR02Z_EU43_F00A9_C_052</li><li>Acetate frame front - Crystal Gray</li><li>Frame compatible with graduated lenses</li><li>100% UVA / UVB protection</li><li>Glass lenses</li><li>Standard fit</li><li>Lens-nose-temple measurement: 52-20-140 mm</li><li>Article comes with dedicated packaging</li><li>Other available colors</li></ul>Acetate sunglasses with a rectangular silhouette and contemporary attitude. The frame front is paired with wide temples that reveal refined metal details on these exclusive styles available in transparent shades.', 7500.00, 8000.00, 187, 'Men', 'Irregular', 'Acetate', 'Crystal Carbon Lenses', NULL, 3.0, 1, 1, 1, '2026-09-14 07:04:09', '2026-09-14 17:11:19');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `alt_text`, `sort_order`) VALUES
(9, 2, 'uploads/products/de1f43aad4afb66e169d17c35f46b84b2d1093778f0193e73aaa9e0e311c3d69.jpg', 'Custom Radar® Ev', 0),
(10, 2, 'uploads/products/8742417a5e0b13a698543cfab932284c2b0a906e8e340c3b9b95495bbe65bc20.jpg', 'Custom Radar® Ev', 1),
(11, 2, 'uploads/products/1713585905d7de95534ef346130a251d48417802666e9fbc1ff595c35bc6548c.jpg', 'Custom Radar® Ev', 2),
(12, 2, 'uploads/products/6e850375306354db8e07f8fe67aa6f4f84095668bf343d6e6db256134a305691.jpg', 'Custom Radar® Ev', 3),
(13, 2, 'uploads/products/4f04632bc42810001cca129494b52f9649e5687180b521cff41740290700fcca.jpg', 'Custom Radar® Ev', 4),
(14, 2, 'uploads/products/87ad61c938c582f5efd68eabc793eafaefdeca45c9fb9171a720157ad26d0ea2.jpg', 'Custom Radar® Ev', 5),
(17, 2, 'uploads/products/30dd5b9b4e080873c54c0fc43c38d2d585ea6bf3a8c0f41a48537657e37f29ce.png', 'Custom Radar® Ev', 6),
(18, 2, 'uploads/products/dca54e4b2adc25cb88c70d44e095347bc7d2004672968de471e1943666da0fbc.png', 'Custom Radar® Ev', 7),
(19, 3, 'uploads/products/02cd309f16f5c3ee76a4155caa3f0f56b369cfd2268e39d199494ff081d62fee.webp', 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 0),
(20, 3, 'uploads/products/b8d98c286c0b375b88b20ca46d6043b56e89823415060be2b57f3fa25b6488ef.jpg', 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 1),
(21, 3, 'uploads/products/c1fe37add7e6681368eee08f66a1862855044612c9a48b843ff10c04416c2f2d.jpg', 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 2),
(22, 3, 'uploads/products/8a80194fcf78f56d86e6734b75d56914db37bcf08b13fd7275a2073080228c74.jpg', 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 3),
(23, 3, 'uploads/products/180f6404fe3d91c1b1a74ffa8796414749d4b841f715bee739f0e79810b5b9a6.jpg', 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 4),
(24, 3, 'uploads/products/59de652b867f07330d72428b1b43e175b50ebf4972bc18d9781b93e192fd1072.jpg', 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 5),
(25, 4, 'uploads/products/a9ea5a483bb886a8a831fef82f7b35cad66c5e8a7780647b96cfca53a053d351.webp', 'Retro Vintage Cat Eye Sunglasses For Women', 0),
(26, 4, 'uploads/products/8e92148b57e0cfefd487da8b11fabb173aa9d36713b860ef3c7764e84ab024c9.webp', 'Retro Vintage Cat Eye Sunglasses For Women', 1),
(27, 4, 'uploads/products/7c4934b047c11547e4bf610149a72d759fd78905cc748c8e7bc329cc4b7dbb3a.jpg', 'Retro Vintage Cat Eye Sunglasses For Women', 2),
(28, 4, 'uploads/products/21029d1d36de322065d8cefe77bd2c8fdd0d17ce70c4bd41ec1be47083b09fa5.jpg', 'Retro Vintage Cat Eye Sunglasses For Women', 3),
(29, 4, 'uploads/products/ce732cb3535a2d498a68984ef40e7ee6d9ecf3108224577593c389ef2bdd3d78.jpg', 'Retro Vintage Cat Eye Sunglasses For Women', 4),
(30, 5, 'uploads/products/04de9083ac8bce25a26ee96deaab863e1773a888c6dbf3b8a55157cf73b3db46.jpg', 'Black Peach Aviator Sunglass', 0),
(31, 5, 'uploads/products/538dd978d1072be8b09a7302fff54bd46bba4283b685883baaae91b8d431d092.jpg', 'Black Peach Aviator Sunglass', 1),
(32, 5, 'uploads/products/5762d24f6548797471a1909019a44a59d803888558e6a724a02eba956f223e22.jpg', 'Black Peach Aviator Sunglass', 2),
(33, 5, 'uploads/products/1ec45aa562778498efb56467df2824cb8354e3e661d705890a1d0fae47b46336.jpg', 'Black Peach Aviator Sunglass', 3),
(34, 6, 'uploads/products/e33f9e9e51a31eeb0681a72147035078a1818f7a65f760c3b050e7375c8fcc22.jpg', 'Pink Cp Brown Sunglass', 0),
(35, 6, 'uploads/products/ec0fe884514eb47bd37cba9ef561858c34cb52c661a788855a825a53e08f4786.jpg', 'Pink Cp Brown Sunglass', 1),
(36, 6, 'uploads/products/a7740ea6c3dd29d76b70bc73655ef6aa02fec199183d43d20a2f34cefa36f18a.jpg', 'Pink Cp Brown Sunglass', 2),
(37, 6, 'uploads/products/ae31d7f4d1904ce96c1360cdfce68aec3e4ae520b342d0b48797e029d6786744.jpg', 'Pink Cp Brown Sunglass', 3),
(38, 6, 'uploads/products/d20c070587a998b093573fa4f566e783a0a6f36b59d78f0524bf5ae43345189e.jpg', 'Pink Cp Brown Sunglass', 4),
(39, 7, 'uploads/products/918750748012071dcae427356136a4fb7f1e0a181d27652964eb39f389ee418f.jpg', 'Transparent Blue Grey Eyeglass', 0),
(40, 7, 'uploads/products/3f067b94cb8d12793225991a4e6527abbae22f57ecdba6f4035cc35211c92a9d.jpg', 'Transparent Blue Grey Eyeglass', 1),
(41, 7, 'uploads/products/c1b0670a91d43d4ebe02676d12b873a2c5288354d3b0887443e2fc186e4b6e7d.jpg', 'Transparent Blue Grey Eyeglass', 2),
(42, 7, 'uploads/products/c2548c22ae7cd5fdd1f600d24fab7fe97348f8613be8e359d09afaa2f2847c63.jpg', 'Transparent Blue Grey Eyeglass', 3),
(43, 8, 'uploads/products/8004ccc856610047e658fb00105f5809b81b9f892f4005fdad1e0d93411adbb3.jpg', 'Halo Shining Black Eyeglass', 0),
(44, 8, 'uploads/products/c36fe55ade5ec222efc9d829e7e851ae18ec8eb44a3975ceab9811da3e987021.jpg', 'Halo Shining Black Eyeglass', 1),
(45, 8, 'uploads/products/823b2ce814b83f2918024e68bef5efc3ced5adb654a67652395b204399e94455.jpg', 'Halo Shining Black Eyeglass', 2),
(46, 8, 'uploads/products/6356be6da527ba090e727d2ec7b5fc1fffc286aa848543c67f261354849ec0d1.jpg', 'Halo Shining Black Eyeglass', 3),
(47, 9, 'uploads/products/b338c4b98c842fcad8b997ba0d4c1a447c46acafd87aea9a64717c73772ea36c.jpg', 'Premium Acetate Shining Black Eyeglass', 0),
(48, 9, 'uploads/products/1ca2abc72394d6780738137cd149e6c0ff91eea9dfb642fef3a53f68921573ad.jpg', 'Premium Acetate Shining Black Eyeglass', 1),
(49, 9, 'uploads/products/d702a0d1cb750e19ba8c951e257ed54ed56e03d7aa419312dadf61b5f4475964.jpg', 'Premium Acetate Shining Black Eyeglass', 2),
(50, 9, 'uploads/products/577096ef9f58f9abba64e223f068577a413d283856edeb310bfb8d0dd4150572.jpg', 'Premium Acetate Shining Black Eyeglass', 3),
(51, 9, 'uploads/products/ee18a9aef26f7689cb24c43eb1dd33ae12c31db12acdcfc4337be41b6b59bf6d.jpg', 'Premium Acetate Shining Black Eyeglass', 4),
(52, 10, 'uploads/products/1e028e56b7b821766a15a50e5155f1f27c47ecbf378134b3e25e525d20265736.jpg', 'Prada Shadowplay sunglasses', 0),
(53, 10, 'uploads/products/2d7c58156dd95ded9a1026144b95e46155086558be55e9c3197f3747c28609c3.jpg', 'Prada Shadowplay sunglasses', 1),
(54, 10, 'uploads/products/fe8595cf90067875365218d612de0e3c960620f14baa2e43f2521a51ba5f4e49.jpg', 'Prada Shadowplay sunglasses', 2),
(55, 10, 'uploads/products/89a99e18937fee7fe720bb0c16df17871da7079aa4b4c50ba3210541a6072fd9.jpg', 'Prada Shadowplay sunglasses', 3),
(56, 10, 'uploads/products/90f3d98002c875086426122f6669a1258eca59447bf2d485457feaa9b3abf7a8.jpg', 'Prada Shadowplay sunglasses', 4),
(57, 10, 'uploads/products/be9c7f26ef63d5f4c3a1bc37d5bdd496a548fac2013b7e2e83915fdae4cca155.jpg', 'Prada Shadowplay sunglasses', 5),
(58, 16, 'uploads/products/e2905ca5ca532d22f0be663e0537310d14ce59901a932c22c19ae601d1e058a2.jpg', 'Prada Shadowplay sunglasses', 0),
(59, 16, 'uploads/products/89e10dc5f1db6edbd2de1c175852e66b75562e7f11620b3f9d6c566a7062bf89.jpg', 'Prada Shadowplay sunglasses', 1),
(60, 16, 'uploads/products/1ce0f57dd0eb14bee7166d2aa3b3828de96b9184d159a016891a332b58c3c18c.jpg', 'Prada Shadowplay sunglasses', 2),
(61, 16, 'uploads/products/79f1dcb05301f105aa4f7b6de40f32776865c17d96318a623814efac8c8979ee.jpg', 'Prada Shadowplay sunglasses', 3),
(62, 16, 'uploads/products/6014ad5a1dcaa45a1352637b3d6fa9559138a6732e62532452ce65991dfb884b.png', 'Prada Shadowplay sunglasses', 4),
(64, 17, 'uploads/products/4b126ea16e11ac331893507871ff5943757f43b5e41b55443fa45b3096ceb121.png', 'BILL MAX', 0),
(65, 17, 'uploads/products/580e8b05f9e7874817f865d8129bf0b2276ea43346ef6fc12539f1a0fa319cb2.png', 'BILL MAX', 1),
(66, 17, 'uploads/products/2453476f651e9d6ad020e23db4173f6a7d70f007a1123101cce0d001e1b74f96.png', 'BILL MAX', 2),
(67, 17, 'uploads/products/bf55338ffbff1a3bb5760054c2fc3adeb69ac4f7a46c0085c7b1bab724528cd3.png', 'BILL MAX', 3),
(68, 17, 'uploads/products/d6e08f33af8d00cb1229c1278af831ed212c209b2c56a8ac72f96cffb0ed80dd.png', 'BILL MAX', 4),
(69, 16, 'uploads/products/992093a0edac1fd36871f8ae8c40087336cb537ae096f7001cdfcca292f609b1.jpg', 'Prada Shadowplay sunglasses', 5),
(70, 18, 'uploads/products/3af22e36cc7c1b9175b0631d76c09c1bcace37f924b43798d8615c609a82a986.jpg', 'Prada sunglasses with the iconic metal plaque', 0),
(71, 18, 'uploads/products/a6b29f2f2076aa543d90a5954ca763c413c13b3b108a1b50cf165b2fab8bf1ef.jpg', 'Prada sunglasses with the iconic metal plaque', 1),
(72, 18, 'uploads/products/60fe9bd74ffbd7409eeff0cef05e68fb2002890047182c1977306eea7cb7d179.jpg', 'Prada sunglasses with the iconic metal plaque', 2),
(73, 18, 'uploads/products/dc3e60f91c03d8ce279e573cb15c761164836d0e601463d9975af158754b3f3f.jpg', 'Prada sunglasses with the iconic metal plaque', 3),
(74, 18, 'uploads/products/9c53156081307513f609072a33460f6ec53abf6adcc12ce6442919c032887a7c.jpg', 'Prada sunglasses with the iconic metal plaque', 4),
(75, 18, 'uploads/products/30f2fbd5e249a762b46af67bb6c62508e6a2cd5844091148b8510a40e46c5b95.jpg', 'Prada sunglasses with the iconic metal plaque', 5),
(80, 19, 'uploads/products/b857a8297e03e534770940fe9fea33b4f20cea212debe361d0d9e04a456ca67b.png', 'ORIGINAL WAYFARER CLASSIC', 0),
(81, 19, 'uploads/products/8195603fe9c273087351d544d5732f76e138402363123e20a5d17e1670422638.png', 'ORIGINAL WAYFARER CLASSIC', 1),
(82, 19, 'uploads/products/5d526eb1666f4dedf69af72ac3b4275f7926a9126f91d31feb5c2e68600c2b61.png', 'ORIGINAL WAYFARER CLASSIC', 2),
(83, 19, 'uploads/products/454794cd52b357e490835dcf92f4dc960abd7a1f574f27ea82048a789017ad70.png', 'ORIGINAL WAYFARER CLASSIC', 3),
(84, 19, 'uploads/products/ddd024b5019c294351cbaacbd6aec5ef40c2639039f017e7bc7f1290e858edd6.png', 'ORIGINAL WAYFARER CLASSIC', 4),
(85, 20, 'uploads/products/0e0c9bb97a88b60b974bd0ffb86e51f1640dbbf2cebd6516edf559aa216ef8c7.jpg', 'Prada Eyewear Collection sunglasses', 0),
(86, 20, 'uploads/products/1c713fd16e06dcf0c9626094c3e2796609315a63a4605cebf86524d9e3aee7d9.jpg', 'Prada Eyewear Collection sunglasses', 1),
(87, 20, 'uploads/products/c54be7e369d0ccf50ba16048e5ab263ccc5ca8c275f56cca63dc67c4caebb460.jpg', 'Prada Eyewear Collection sunglasses', 2),
(88, 20, 'uploads/products/b379776c07bced8313356f88943d79dd16ca4908ca92ffec9326ad7612e681ae.jpg', 'Prada Eyewear Collection sunglasses', 3),
(89, 20, 'uploads/products/81b5dff7cf1e632e98d7148672519c03f57a46f4365d8b9702c31cd3a6964b43.jpg', 'Prada Eyewear Collection sunglasses', 4),
(90, 20, 'uploads/products/2091e184703325341c45d3e293d834c3408091deaf0d8f2cb52bd1e1d5f10f60.jpg', 'Prada Eyewear Collection sunglasses', 5),
(91, 21, 'uploads/products/ec31991ba44bcc43e5fd3f530119bbe4ec6d0f21dbb2fd08f67642a516ce5fe7.jpg', 'Prada Eyewear Collection sunglasses', 0),
(92, 21, 'uploads/products/1385911ad226920dc6e050e8e6001fe4a7c58cf4d009da005e409bac5912fad9.jpg', 'Prada Eyewear Collection sunglasses', 1),
(93, 21, 'uploads/products/4dbe7ced82354136d0c9443ff68423df582a58bc05ccc9fde1943193fa637070.jpg', 'Prada Eyewear Collection sunglasses', 2),
(94, 21, 'uploads/products/242e859f60ee3a7a683eea5d3bfe1c597ca547600de7db01b7ce93cbcedbf51c.jpg', 'Prada Eyewear Collection sunglasses', 3),
(95, 21, 'uploads/products/1f8bf147c665905294ce920d0703c248676a83824488a83a2ea31db743c21b9d.jpg', 'Prada Eyewear Collection sunglasses', 4),
(96, 21, 'uploads/products/1b3c60a16b9b870198de1f409d73cfe6b90834f83964ae61cb48c7ade3f8c06b.jpg', 'Prada Eyewear Collection sunglasses', 5),
(97, 22, 'uploads/products/9dca02f58b1846223d281604462db511839bdfef7994a05d51ddc1ec4485640d.jpg', 'Prada sunglasses with the iconic metal plaque', 0),
(98, 22, 'uploads/products/df03acfdec629ce38d086a16642f19b85848436eeb40eb2891f7034d0b40420e.jpg', 'Prada sunglasses with the iconic metal plaque', 1),
(99, 22, 'uploads/products/1e308887681d2a88d47eed67d3139576f100501bcf8a0fe4a446eca7bd1abb24.jpg', 'Prada sunglasses with the iconic metal plaque', 2),
(100, 22, 'uploads/products/47f2fc5c7ed19c102847dff5f200c3ae2d7fa0e0eeb2e23634273d27aa75538c.jpg', 'Prada sunglasses with the iconic metal plaque', 3),
(101, 22, 'uploads/products/fcb7af2c3ea84121d7aacc38b72e71c76e5735d43f4894e6df4b25da4b333159.jpg', 'Prada sunglasses with the iconic metal plaque', 4),
(102, 22, 'uploads/products/825d3d16626a4c5c987eb1e818db0550fbd9d15a53e15182280c607e0446f57f.jpg', 'Prada sunglasses with the iconic metal plaque', 5),
(104, 23, 'uploads/products/5691144151a78956b53ff275ce0d85a349d889ce197bf2476ebfc4dca31be5d9.png', 'RB3768', 0),
(105, 23, 'uploads/products/455a7585d95078f5fe8703f87487bae97a16da37de7e1e23daac4afc59411d92.png', 'RB3768', 1),
(106, 23, 'uploads/products/ccbc1fc2fdcda59ea9e7032022f8abbba54c3b0c2ca7f4d470c69973b3b28b3b.png', 'RB3768', 2),
(107, 23, 'uploads/products/be6fd9b1168864515fd747b4de447c453d03dab280e5173457b53ba1997532e6.png', 'RB3768', 3),
(108, 23, 'uploads/products/6d2449a075ed1e23a0a9181d70caeda2146271c85bf060ed356c0ea0163e5321.png', 'RB3768', 4),
(109, 23, 'uploads/products/86f1a07a9bf94b04b03f3fcdb5663922a38a300ee30fef51d09daa8cc8d55a46.png', 'RB3768', 5),
(110, 23, 'uploads/products/e7ac7f4474572c5c81119ead875450b76db7cdf7ebd884e6f3fc7b29a56e6bba.png', 'RB3768', 6),
(111, 24, 'uploads/products/56b2e72e93a96946d804413202c20f3715716d2f4c13e0040fbf62000ba56766.jpg', 'Prada sunglasses with the iconic metal plaque', 0),
(112, 24, 'uploads/products/fe5cf5f07da5fda3e3d1606e0d8faf0298deb319d6317376a384d1bd25f7f8cf.jpg', 'Prada sunglasses with the iconic metal plaque', 1),
(113, 24, 'uploads/products/80155adc505331139288b04ae5f206f257591e77b764a5bab2846759c7e84123.jpg', 'Prada sunglasses with the iconic metal plaque', 2),
(114, 24, 'uploads/products/cfaabf46a5cbbb7f3bd7628fe1d3b6a661a9cf16565505dafc04ff14494d0a1b.jpg', 'Prada sunglasses with the iconic metal plaque', 3),
(115, 24, 'uploads/products/6d621cc70985ec5542a7b6af3e0ae3dfb15d5ae8e4b83027f97ca9e5f283d0ed.jpg', 'Prada sunglasses with the iconic metal plaque', 4),
(116, 24, 'uploads/products/5279e4b99463869909dd1fb70b47dae3eec4915e0ee43f3cef302315b3c98e30.jpg', 'Prada sunglasses with the iconic metal plaque', 5),
(117, 25, 'uploads/products/c2efa4034b011bba6c2ae23b1acf8cbee33c97e7354e9482c3dfd6cceb0200d2.png', 'ROUND METAL OPTICS', 0),
(118, 25, 'uploads/products/bfc306e8f7f7f2f68660fae15023bf6c0596b81a2564eeb60fec3aa24ce1c4c2.png', 'ROUND METAL OPTICS', 1),
(119, 25, 'uploads/products/22be186c579515bf31f7921e252b942e8dba820abdecafb6cb6f46713e65f708.png', 'ROUND METAL OPTICS', 2),
(120, 25, 'uploads/products/662a1df3271ae0a078ac68917d41364fc4902060795e092fbf3c37cd54cb83b3.png', 'ROUND METAL OPTICS', 3),
(121, 25, 'uploads/products/9b3a9575e3e19231f6f532eada965c8d541033bd19b37772305dba3ae59ec60f.png', 'ROUND METAL OPTICS', 4),
(122, 25, 'uploads/products/8f497b4c5c55993d4c080bb62671ea374045d2320e275279a4608bb3f906a71e.png', 'ROUND METAL OPTICS', 5),
(123, 25, 'uploads/products/15013be0e1385d3572460bf892a82a20462629e6853061307c2b3ddbe3e21282.png', 'ROUND METAL OPTICS', 6),
(126, 26, 'uploads/products/9c96843f3a742154732eaf831489eb9c7d1541950361926dfb2f0218b39fffe1.jpg', 'Unisex pilot-shaped sunglasses', 0),
(127, 26, 'uploads/products/50ae852717e6bb58d3f500adf67e1f928a8539690ca440f125077cd706b2a807.jpg', 'Unisex pilot-shaped sunglasses', 1),
(128, 26, 'uploads/products/8147061066ecdc329a5815dd9ac071fd1c91987091bf55c88ec4d1f1169931e8.jpg', 'Unisex pilot-shaped sunglasses', 2),
(129, 26, 'uploads/products/920cca02d46a1b33a206ac921b0b38a868d5013a90b6526efd795ca1ea614712.jpg', 'Unisex pilot-shaped sunglasses', 3),
(130, 27, 'uploads/products/3a61258a2c0a73e39495366f5c57831e4775468232924cadff90d8f89731b694.jpg', 'Square-shaped sunglasses for men', 0),
(131, 27, 'uploads/products/df19daf8b2539b07316cd67da6744f5087ae436592446a34cbca0554c17d627f.jpg', 'Square-shaped sunglasses for men', 1),
(132, 27, 'uploads/products/e82e7d7ce077236c6e51e0abb0070cfc3570439c87d0c430d7902a775b6a7628.jpg', 'Square-shaped sunglasses for men', 2),
(133, 27, 'uploads/products/d05fc6f735a00310b9639cd1cf6f34b363aa11811f3c3f053c19eee16b500fb5.jpg', 'Square-shaped sunglasses for men', 3),
(135, 28, 'uploads/products/8261413caf71d1137dfc3767c0494e8b944755940b0518f074fe5c1cddb5931b.png', 'CLUBMASTER OPTICS', 0),
(136, 28, 'uploads/products/ec3358acaa299b3577cd3e48c496e4de96baf372082e734c6dacec1e793f4fde.png', 'CLUBMASTER OPTICS', 1),
(137, 28, 'uploads/products/909713ba5e57f37c37015ac5ff2e2cf093d63674283ba9b6605b4b426d315eea.png', 'CLUBMASTER OPTICS', 2),
(138, 28, 'uploads/products/47b12912f594adec58e18c0e884d9e7f65cc2c7ff932a094f29bb62603114c7e.png', 'CLUBMASTER OPTICS', 3),
(139, 28, 'uploads/products/5e89fa203e1872f5fa0102cf06223ec0db196908e8f24403c52d25863f6759e6.png', 'CLUBMASTER OPTICS', 4),
(140, 29, 'uploads/products/916bc0410957ea17f0672b03419a337916b0b75b3a77ecb134c8787a91add4ed.webp', 'Textured Check Square Sunglasses', 0),
(141, 29, 'uploads/products/66754cc72f0cbbfa1cd5daf279ea5d95cc2dbf6eeb97715454ace4c460c135cb.webp', 'Textured Check Square Sunglasses', 1),
(142, 29, 'uploads/products/c86937890595ea6829c1bb3bb6658d205669d5e0d4c3cdcb1226c40f26f6cc9e.webp', 'Textured Check Square Sunglasses', 2),
(143, 30, 'uploads/products/fd2f71b3a54ce334284d78de81928dcce463a4528859ac919be8f0d59e4f5c3d.webp', 'Check Teddy Bear Sunglasses', 0),
(144, 30, 'uploads/products/d7d932ce8820c7f498c5c7f16602f950ed4ef37eb798e3fb881af0eeea4a75ee.webp', 'Check Teddy Bear Sunglasses', 1),
(145, 30, 'uploads/products/93980b96b26c655d6422e96704e0b58cd256abaa15dde662ac62064d65a84b07.webp', 'Check Teddy Bear Sunglasses', 2),
(146, 30, 'uploads/products/1a75ed5a4272ceaa9e8ebe1630a3812964b4fa85c8389c67c3bf214dd9333284.webp', 'Check Teddy Bear Sunglasses', 3),
(147, 30, 'uploads/products/5ce2dac5b28f989b6bbfe3fad0756c1075897bd994a3a2e59ad9284b649095be.webp', 'Check Teddy Bear Sunglasses', 4),
(148, 31, 'uploads/products/235efaa5fc3ea38d11e9657b6a6cddebabc5f0d601d47a4817c4928dbd802772.jpg', 'CARRERA 302/S MAN', 0),
(149, 31, 'uploads/products/267f4148af8f0704a636c4ed8cc7554de18d35d116490cec74cc44c0f368344d.jpg', 'CARRERA 302/S MAN', 1),
(150, 31, 'uploads/products/ff47c88803c6621d071a570b03951f269837de9218ca9a73d04a0ac141b56dad.jpg', 'CARRERA 302/S MAN', 2),
(151, 31, 'uploads/products/65e1bd50287805ddc4c93af6cfc7a48816beb7811529b8dcb3cade9635469413.jpg', 'CARRERA 302/S MAN', 3),
(152, 31, 'uploads/products/5a4dfa3d4eeddca8dfb399a90b8c65d09d96c28579e34e68f7790aaeffd8cc2d.jpg', 'CARRERA 302/S MAN', 4),
(153, 32, 'uploads/products/cac33bc381075128d48c63294314cfd077f2442df5c0d189b31d52bb2e8f885e.jpg', 'CARRERA 1070/S MAN', 0),
(154, 32, 'uploads/products/93975c302b9c9ae1dbe0d46ebc45e6d4d47b40c6fcd47e07900105f9f515ddc5.jpg', 'CARRERA 1070/S MAN', 1),
(155, 32, 'uploads/products/a1af6ed5bb4763f45b18895154356bce21374d1b4d67c391b2340786e51fd557.jpg', 'CARRERA 1070/S MAN', 2),
(156, 32, 'uploads/products/eafb17cc20b417a4275ceedf5e0c90d7994751cf41b60fcdcd6021712e52b890.jpg', 'CARRERA 1070/S MAN', 3),
(157, 32, 'uploads/products/b920f44333b37b33eaef41da2f0fce12833ea543c84f78800f7b482dc784ca5f.jpg', 'CARRERA 1070/S MAN', 4),
(158, 33, 'uploads/products/ff6fe66561a5730995d75c12cbe38727ccb75da9f2172e0f7b2f5d8eb85e4c18.jpg', 'Sunglasses with Prada logo', 0),
(159, 33, 'uploads/products/524ffe5e4a62f0df9691790e5715efd52766220f4a5dd2bed6044d57024b7677.jpg', 'Sunglasses with Prada logo', 1),
(160, 33, 'uploads/products/fb867ff4edd96032ed159a30f1aaf2fbe0763b3f3760ba4b6ef7dbd6a511cc0e.jpg', 'Sunglasses with Prada logo', 2),
(161, 33, 'uploads/products/d3c3db3053d94f8567161ba464edd50d73799296215a2be651192e11e633db03.jpg', 'Sunglasses with Prada logo', 3),
(162, 33, 'uploads/products/4d68b9a602712f4de777c3809786fda25ac3f569006580f5327f265afae3ca4b.jpg', 'Sunglasses with Prada logo', 4),
(163, 33, 'uploads/products/7d67ed0590ea68ba7f8e435506f541d71e46fbd88add2904ca28b031199adfb6.png', 'Sunglasses with Prada logo', 5),
(164, 32, 'uploads/products/34f0d6658f68b90eb08fa1a4072610b921f6fa9b3c8310133b7b8070102d58d4.png', 'CARRERA 1070/S MAN', 5),
(165, 31, 'uploads/products/34ce5ec7198dd9e5fa817c9980ac9a17d01efab4255387769bacbf025445924c.png', 'CARRERA 302/S MAN', 5),
(166, 30, 'uploads/products/2a62f01e57a014d7effb4f06daffebee8ef1d50e57c4d97c44f68633ffe54205.png', 'Check Teddy Bear Sunglasses', 5),
(167, 29, 'uploads/products/27b72cbf4bb71afefe3ef18f2a523e86f4e8993e4befde1ac2a7543d3f1e8128.png', 'Textured Check Square Sunglasses', 3),
(168, 28, 'uploads/products/c68e3a185c2ae8a130f2e431a2c91a3af10ef521fab12bac907890f33d606fc2.png', 'CLUBMASTER OPTICS', 5),
(169, 3, 'uploads/products/397c299c7558fe00fd66728c262f51442f3ee6a5548d2892370af05ae242c19d.png', 'Glasses for Men - Metal Frame Blue Light Blocking Interchangeable Lens Style', 6);

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `sku` varchar(80) NOT NULL,
  `color` varchar(80) DEFAULT NULL,
  `price_adjustment` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `product_id`, `name`, `sku`, `color`, `price_adjustment`, `stock_quantity`, `is_active`) VALUES
(1, 2, 'Radar EV Path – Prizm Road', '888392243683', 'Matte Black / Prizm Road', 100.00, 10, 1),
(2, 2, 'Blue light lens', 'NS-8019-C17-BLUE LIGHT LENS', 'Blue', 300.00, 40, 1),
(3, 28, '-5 to +5', 'NS-8019-C17B', NULL, 500.00, 9, 1);

-- --------------------------------------------------------

--
-- Table structure for table `return_requests`
--

CREATE TABLE `return_requests` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `reason` varchar(180) NOT NULL,
  `details` text DEFAULT NULL,
  `status` enum('requested','approved','rejected','received','refunded') NOT NULL DEFAULT 'requested',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `return_requests`
--

INSERT INTO `return_requests` (`id`, `order_id`, `user_id`, `reason`, `details`, `status`, `created_at`, `updated_at`) VALUES
(1, 5, NULL, 'Wrong fit', NULL, 'requested', '2026-09-14 07:38:54', '2026-09-14 07:38:54'),
(2, 6, NULL, 'Damaged item', NULL, 'refunded', '2026-09-14 16:16:42', '2026-09-14 16:32:07'),
(3, 7, NULL, 'Different from expected', 'Kalyani Priyadarshan Kalyani Priyadarshan Kalyani Priyadarshan Kalyani Priyadarshan Kalyani Priyadarshan Kalyani Priyadarshan Kalyani Priyadarshan Kalyani Priyadarshan Kalyani Priyadarshan', 'rejected', '2026-09-14 16:55:11', '2026-09-14 16:55:57');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `reviewer_name` varchar(160) NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `title` varchar(180) DEFAULT NULL,
  `body` text NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `product_id`, `user_id`, `reviewer_name`, `rating`, `title`, `body`, `status`, `created_at`) VALUES
(1, 2, NULL, 'Aashika Chy', 4, 'nice', 'Lorem Ipsum is a standard placeholder or dummy text used across the design, publishing, and web development industries. Its main purpose is to demonstrate the visual form of a document, typography, or webpage layout without relying on meaningful content, keeping the viewer\'s focus strictly on the design elements.', 'approved', '2026-09-12 16:02:59'),
(2, 2, NULL, 'Website Designer', 5, 'Nice', 'Lorem Ipsum is a standard placeholder or dummy text used across the design, publishing, and web development industries. Its main purpose is to demonstrate the visual form of a document, typography, or webpage layout without relying on meaningful content, keeping the viewer\'s focus strictly on the design elements.', 'approved', '2026-09-12 16:15:30'),
(3, 3, NULL, 'Aashika Chy', 3, 'fee', '## Free Shipping on Orders Above Minimum Amount\r\n\r\n**Status:** Closed ✅\r\n\r\n### Completed\r\n\r\n* Free shipping rule implemented.\r\n* Orders above the configured minimum amount receive free shipping.\r\n* Normal shipping charges apply to orders below the minimum amount.\r\n* Shipping information is displayed in the cart.\r\n* Shipping information is displayed during checkout.\r\n\r\n### Acceptance Criteria\r\n\r\n* [x] Minimum order amount is configured.\r\n* [x] Free shipping is automatically applied when eligible.\r\n* [x] Shipping charge is applied below the threshold.\r\n* [x] Free shipping status is clearly shown in the cart.\r\n* [x] Shipping information is shown during checkout.', 'approved', '2026-09-12 18:41:34'),
(4, 33, NULL, 'Aashika Chy', 3, 'Good functionality, but falls short on battery and polish', 'hbpalrd\r\nserefgv\r\nerekhbo \r\ner gffu nergf ser\r\ns ergser\r\nragsergqa3remare\r\naew\r\nf', 'approved', '2026-09-14 17:11:19'),
(5, 28, NULL, 'aadi chy', 4, 'nice', 'lkjb apweou pprge', 'approved', '2026-09-18 09:05:03');

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`setting_key`, `setting_value`, `updated_by`, `updated_at`) VALUES
('error_page_image', 'uploads/errors/60ca12155593687802b2cbcbae906fad4197bf797363eeea2fd6474506446552.jpg', NULL, '2026-09-11 07:00:25'),
('free_shipping_threshold', '25000', 19, '2026-11-17 16:25:52'),
('store_name', 'Lensify', 19, '2026-11-17 16:25:52'),
('support_email', 'wd.websitedesigner@gmail.com', 19, '2026-11-17 16:25:52');

-- --------------------------------------------------------

--
-- Table structure for table `stock_history`
--

CREATE TABLE `stock_history` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `admin_id` int(10) UNSIGNED DEFAULT NULL,
  `quantity_before` int(11) NOT NULL,
  `quantity_change` int(11) NOT NULL,
  `quantity_after` int(11) NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_history`
--

INSERT INTO `stock_history` (`id`, `product_id`, `admin_id`, `quantity_before`, `quantity_change`, `quantity_after`, `note`, `created_at`) VALUES
(1, 2, NULL, 96, 4, 100, 'BUY FROM MKS SHOP', '2026-09-12 18:51:33'),
(2, 3, NULL, 99, -9, 90, 'DEFULT PICES', '2026-09-12 18:52:11'),
(3, 3, NULL, 90, 10, 100, 'Return 9  default pieces with 1 extra', '2026-09-12 18:54:16'),
(4, 3, NULL, 100, 1, 101, 'buy from mks venders', '2026-09-12 18:54:56'),
(5, 2, NULL, 100, 1, 101, 'buy from mks venders', '2026-09-12 18:55:03'),
(6, 2, NULL, 101, 10, 111, 'buy from mks venders', '2026-09-12 18:55:12'),
(7, 2, NULL, 111, -80, 31, 'defective piece return', '2026-09-12 18:57:53'),
(8, 2, NULL, 31, -2, 29, 'defective piece return', '2026-09-12 18:58:22'),
(9, 2, NULL, 29, 10, 39, 'defective piece return', '2026-09-12 18:58:58'),
(10, 2, NULL, 39, 20, 59, 'defective piece return', '2026-09-12 18:59:26'),
(11, 2, NULL, 59, -30, 29, 'defective piece return', '2026-09-12 18:59:43'),
(12, 2, NULL, 29, -10, 19, 'defective piece return', '2026-09-12 18:59:54'),
(13, 2, NULL, 19, -10, 9, 'defective piece return', '2026-09-12 19:00:14'),
(14, 2, NULL, 9, -5, 4, 'defective piece return', '2026-09-12 19:00:37'),
(15, 2, NULL, 4, 1, 5, 'buy', '2026-09-12 19:00:57'),
(16, 2, NULL, 5, 1, 6, 'buy', '2026-09-12 19:01:15'),
(17, 2, NULL, 6, -2, 4, 'defective piece return', '2026-09-12 19:04:00'),
(18, 3, NULL, 101, 52, 153, 'defective piece return', '2026-09-12 19:07:45'),
(19, 3, NULL, 153, -153, 0, 'defective piece return', '2026-09-12 19:08:08'),
(20, 3, NULL, 0, 24, 24, 'add', '2026-09-12 19:08:45'),
(21, 3, NULL, 24, 1, 25, 'add', '2026-09-12 19:09:02'),
(22, 3, NULL, 25, 5, 30, 'add', '2026-09-12 19:09:14'),
(23, 2, NULL, 4, 41, 45, 'add', '2026-09-12 19:09:51'),
(24, 2, NULL, 45, 100, 145, NULL, '2026-09-14 16:59:32');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(80) NOT NULL,
  `last_name` varchar(80) NOT NULL,
  `email` varchar(190) NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(40) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `bio` text DEFAULT NULL,
  `email_notifications` tinyint(1) NOT NULL DEFAULT 1,
  `role` enum('customer','admin') NOT NULL DEFAULT 'customer'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `google_id`, `profile_image`, `password_hash`, `phone`, `is_active`, `created_at`, `updated_at`, `bio`, `email_notifications`, `role`) VALUES
(19, 'Mukesh', 'Majhi', 'mukesh206203@gmail.com', NULL, 'uploads/avatars/c535df84e490d2fe4cb015fbbe494106ea75afd7bfbd2250cb28261a0128687d.jpg', '$2y$10$7O5xNayovTDw0Sa6SLdTVugIzSFnJX/JvFwUxdrloQZ4CwUogaqQS', NULL, 1, '2026-11-17 16:19:01', '2026-11-17 16:25:02', NULL, 1, 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `user_login_logs`
--

CREATE TABLE `user_login_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_address_user` (`user_id`);

--
-- Indexes for table `admin_logs`
--
ALTER TABLE `admin_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_log_admin` (`admin_id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notification_user_read` (`user_id`,`is_read`,`created_at`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `fk_order_user` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_item_order` (`order_id`),
  ADD KEY `fk_order_item_product` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `fk_product_category` (`category_id`),
  ADD KEY `fk_product_brand` (`brand_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_image_product` (`product_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `fk_variant_product` (`product_id`);

--
-- Indexes for table `return_requests`
--
ALTER TABLE `return_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_return_order` (`order_id`),
  ADD KEY `fk_return_user` (`user_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_review_product_user` (`product_id`,`user_id`),
  ADD KEY `fk_review_user` (`user_id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`setting_key`),
  ADD KEY `fk_settings_admin` (`updated_by`);

--
-- Indexes for table `stock_history`
--
ALTER TABLE `stock_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_stock_product` (`product_id`),
  ADD KEY `fk_stock_admin` (`admin_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `google_id` (`google_id`);

--
-- Indexes for table `user_login_logs`
--
ALTER TABLE `user_login_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_login_user` (`user_id`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_wishlist` (`user_id`,`product_id`),
  ADD KEY `fk_wishlist_product` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `admin_logs`
--
ALTER TABLE `admin_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `return_requests`
--
ALTER TABLE `return_requests`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `stock_history`
--
ALTER TABLE `stock_history`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `user_login_logs`
--
ALTER TABLE `user_login_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `fk_address_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `admin_logs`
--
ALTER TABLE `admin_logs`
  ADD CONSTRAINT `fk_log_admin` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_item_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_product_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `fk_image_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `fk_variant_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `return_requests`
--
ALTER TABLE `return_requests`
  ADD CONSTRAINT `fk_return_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_return_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `fk_review_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_review_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD CONSTRAINT `fk_settings_admin` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stock_history`
--
ALTER TABLE `stock_history`
  ADD CONSTRAINT `fk_stock_admin` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_stock_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_login_logs`
--
ALTER TABLE `user_login_logs`
  ADD CONSTRAINT `fk_login_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `fk_wishlist_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_wishlist_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
