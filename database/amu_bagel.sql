-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- ホスト: 127.0.0.1
-- 生成日時: 2026-11-30 16:18:27
-- サーバのバージョン： 10.4.32-MariaDB
-- PHP のバージョン: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- データベース: `amu_bagel`
--

-- --------------------------------------------------------

--
-- テーブルの構造 `admins`
--

CREATE TABLE `admins` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `last_login_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `admins`
--

INSERT INTO `admins` (`id`, `username`, `password_hash`, `last_login_at`) VALUES
(1, 'admin', '$2y$10$ISNM2r0B.LJXWZynpAZHy.A3bhC.O7diNKSLLLsNYjqgryjGUjIZq', '2026-11-30 03:31:53');

-- --------------------------------------------------------

--
-- テーブルの構造 `allergens`
--

CREATE TABLE `allergens` (
  `id` int(10) UNSIGNED NOT NULL,
  `name_ja` varchar(100) NOT NULL,
  `name_en` varchar(100) NOT NULL DEFAULT '',
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `allergens`
--

INSERT INTO `allergens` (`id`, `name_ja`, `name_en`, `sort_order`) VALUES
(1, '小麦', 'Wheat', 1),
(2, '乳', 'Milk', 2),
(3, '卵', 'Egg', 3),
(4, '大豆', 'Soy', 4),
(5, 'くるみ', 'Walnut', 5),
(6, 'アーモンド', 'Almond', 6),
(7, 'カシューナッツ', 'Cashew', 7),
(8, 'ピーナッツ', 'Peanut', 8),
(9, 'そば', 'Buckwheat', 9),
(10, 'えび', 'Shrimp', 10),
(11, 'かに', 'Crab', 11);

-- --------------------------------------------------------

--
-- テーブルの構造 `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name_ja` varchar(100) NOT NULL,
  `name_en` varchar(100) NOT NULL DEFAULT '',
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `categories`
--

INSERT INTO `categories` (`id`, `name_ja`, `name_en`, `sort_order`) VALUES
(1, 'プレーン', 'Plain', 1),
(2, 'おかず', 'Savory', 2),
(3, 'クリームチーズ', 'Cream Cheese', 3),
(4, 'スイーツ', 'Sweets', 4),
(5, 'サンド', 'Sandwich', 5);

-- --------------------------------------------------------

--
-- テーブルの構造 `open_days`
--

CREATE TABLE `open_days` (
  `id` int(10) UNSIGNED NOT NULL,
  `open_date` date NOT NULL,
  `open_time` time NOT NULL DEFAULT '11:00:00',
  `close_time` time NOT NULL DEFAULT '16:00:00',
  `max_items` int(10) UNSIGNED NOT NULL DEFAULT 40,
  `cutoff_at` datetime NOT NULL,
  `note` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `open_days`
--

INSERT INTO `open_days` (`id`, `open_date`, `open_time`, `close_time`, `max_items`, `cutoff_at`, `note`) VALUES
(1, '2026-11-18', '11:00:00', '15:00:00', 40, '2026-11-17 21:00:00', ''),
(2, '2026-11-25', '11:00:00', '16:00:00', 40, '2026-11-24 21:00:00', NULL),
(4, '2026-12-02', '11:00:00', '16:00:00', 40, '2026-12-01 21:00:00', ''),
(5, '2026-11-20', '11:00:00', '16:00:00', 40, '2026-11-19 21:00:00', ''),
(9, '2026-12-13', '11:00:00', '16:00:00', 40, '2026-12-11 21:00:00', ''),
(10, '2026-11-30', '11:00:00', '16:00:00', 40, '2026-11-29 21:00:00', '');

-- --------------------------------------------------------

--
-- テーブルの構造 `open_day_products`
--

CREATE TABLE `open_day_products` (
  `open_day_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `max_qty` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `open_day_products`
--

INSERT INTO `open_day_products` (`open_day_id`, `product_id`, `max_qty`) VALUES
(1, 1, NULL),
(1, 2, NULL),
(1, 3, NULL),
(1, 4, NULL),
(1, 5, NULL),
(1, 9, NULL),
(1, 10, NULL),
(1, 12, NULL),
(2, 1, NULL),
(2, 3, NULL),
(2, 6, NULL),
(2, 8, NULL),
(2, 11, NULL),
(2, 13, NULL),
(4, 1, 3),
(4, 2, NULL),
(4, 3, NULL),
(4, 4, NULL),
(4, 5, NULL),
(4, 6, NULL),
(4, 7, NULL),
(4, 8, NULL),
(4, 9, NULL),
(4, 10, NULL),
(4, 11, NULL),
(4, 12, NULL),
(4, 13, NULL),
(5, 3, NULL),
(5, 4, NULL),
(5, 5, NULL),
(5, 6, NULL),
(5, 7, NULL),
(5, 8, NULL),
(5, 9, NULL),
(5, 10, NULL),
(5, 11, NULL),
(5, 12, NULL),
(5, 13, NULL),
(5, 14, NULL),
(9, 1, 3),
(9, 2, NULL),
(9, 3, NULL),
(9, 5, NULL),
(9, 6, NULL),
(9, 7, NULL),
(9, 8, NULL),
(9, 9, NULL),
(9, 10, NULL),
(9, 11, NULL),
(9, 13, NULL),
(10, 1, NULL),
(10, 2, NULL),
(10, 3, NULL),
(10, 5, NULL),
(10, 6, NULL),
(10, 7, NULL),
(10, 8, NULL),
(10, 9, NULL),
(10, 10, NULL),
(10, 11, NULL),
(10, 13, NULL);

-- --------------------------------------------------------

--
-- テーブルの構造 `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_code` varchar(20) NOT NULL,
  `open_day_id` int(10) UNSIGNED NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `email` varchar(254) NOT NULL,
  `pickup_time` time NOT NULL,
  `total_items` int(10) UNSIGNED NOT NULL,
  `total_price` int(10) UNSIGNED NOT NULL,
  `status` enum('received','ready','picked_up','cancelled') NOT NULL DEFAULT 'received',
  `note` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `open_day_id`, `customer_name`, `phone`, `email`, `pickup_time`, `total_items`, `total_price`, `status`, `note`, `created_at`) VALUES
(1, 'AB-261118-001', 1, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '15:30:00', 3, 1050, 'received', NULL, '2026-11-09 09:10:26'),
(2, 'AB-261125-001', 2, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '12:30:00', 6, 1500, 'received', NULL, '2026-11-09 09:11:37'),
(3, 'AB-261118-002', 1, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '14:30:00', 4, 2080, 'ready', NULL, '2026-11-09 09:42:53'),
(4, 'AB-261125-002', 2, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '15:30:00', 6, 2520, 'received', NULL, '2026-11-09 09:44:14'),
(5, 'AB-261125-003', 2, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '11:00:00', 5, 1250, 'received', NULL, '2026-11-09 09:45:39'),
(6, 'AB-261125-004', 2, 'Yuka Jinnai', '090-1774-7234', 'jinnai0831@gmail.com', '11:00:00', 3, 750, 'received', NULL, '2026-11-09 09:47:58'),
(7, 'AB-261118-003', 1, 'Yuka Jinnai', '080-1234-5678', 'jinnai0831@gmail.com', '11:30:00', 7, 2100, 'picked_up', NULL, '2026-11-12 21:17:33'),
(8, 'AB-261118-004', 1, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '11:00:00', 3, 900, 'picked_up', NULL, '2026-11-17 10:31:12'),
(9, 'AB-261202-001', 4, 'yuka', '080-1773-1234', 'jinnai0831@gmail.com', '13:00:00', 1, 300, 'received', NULL, '2026-11-21 10:17:32'),
(10, 'AB-261202-002', 4, 'Yuka Jinnai', '080-1234-5678', 'jinnai0831@gmail.com', '14:30:00', 6, 1700, 'received', NULL, '2026-11-28 11:14:06'),
(11, 'AB-261202-003', 4, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '13:30:00', 4, 1000, 'received', NULL, '2026-11-29 19:30:03'),
(12, 'AB-261202-004', 4, 'Yuka Jinnai', '090-1234-5678', 'jinnai0831@gmail.com', '11:00:00', 3, 750, 'received', NULL, '2026-11-29 19:33:48'),
(13, 'AB-261202-005', 4, 'Yuka Jinnai', '080-1234-5678', 'jinnai0831@gmail.com', '14:00:00', 3, 1020, 'received', NULL, '2026-11-30 15:30:12');

-- --------------------------------------------------------

--
-- テーブルの構造 `order_items`
--

CREATE TABLE `order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `quantity`, `unit_price`) VALUES
(1, 1, 2, 'ベーコンチーズ', 3, 350),
(2, 2, 1, 'プレーン', 6, 250),
(3, 3, 12, 'タンドリーチキンサンド', 4, 520),
(4, 4, 3, 'あんバターサンド', 6, 420),
(5, 5, 1, 'プレーン', 5, 250),
(6, 6, 1, 'プレーン', 3, 250),
(7, 7, 4, 'アールグレイオレンジ', 7, 300),
(8, 8, 4, 'アールグレイオレンジ', 3, 300),
(9, 9, 4, 'アールグレイオレンジ', 1, 300),
(10, 10, 1, 'Plain', 2, 250),
(11, 10, 4, 'Earl Grey Orange', 4, 300),
(12, 11, 1, 'Plain', 4, 250),
(13, 12, 1, 'Plain', 3, 250),
(14, 13, 5, 'Cheese & Cheese', 3, 340);

-- --------------------------------------------------------

--
-- テーブルの構造 `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `name_ja` varchar(100) NOT NULL,
  `name_en` varchar(100) NOT NULL DEFAULT '',
  `description_ja` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `price` int(10) UNSIGNED NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `is_sold_out` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `products`
--

INSERT INTO `products` (`id`, `category_id`, `name_ja`, `name_en`, `description_ja`, `description_en`, `price`, `image_path`, `is_sold_out`, `is_active`, `created_at`) VALUES
(1, 1, 'プレーン', 'Plain', '基本のプレーン。ブランド小麦「春よ恋」をつかっています。', 'Our basic bagel, made with Haruyokoi wheat.', 250, 'uploads/products/eb5f168e3198354f.png', 0, 1, '2026-11-08 17:24:56'),
(2, 2, 'ベーコンチーズ', 'Bacon & Cheese', '中にはベーコンとチーズがたっぷり。黒こしょう入り。', 'Filled with bacon and cheese, with black pepper.', 350, 'uploads/products/e3c101f741f5e1d1.png', 1, 1, '2026-11-08 17:24:56'),
(3, 5, 'あんバターサンド', 'Red Bean & Butter Sandwich', '北海道産小豆のつぶあんと、太めのバター。', 'Hokkaido red bean paste and a thick slab of butter.', 420, 'uploads/products/50f74188dce56d96.png', 0, 1, '2026-11-08 17:24:56'),
(4, 1, 'アールグレイオレンジ', 'Earl Grey Orange', '生地にはアールグレイ茶葉をたっぷり。中にはオレンジピール。', 'Dough packed with Earl Grey tea leaves, with orange peel inside.', 300, NULL, 0, 0, '2026-11-08 17:24:56'),
(5, 2, 'チーズ＆チーズ', 'Cheese & Cheese', '上には2種のチーズ、中にはごろごろのプロセスチーズ。黒こしょうがきいています。', 'Two cheeses on top and chunks of cheese inside, with a kick of black pepper.', 340, 'uploads/products/f65caef9de815b30.png', 0, 1, '2026-11-08 17:24:56'),
(6, 2, 'チェダーポテト', 'Cheddar Potato', '中にはシンプルなポテトサラダ。上からチェダーチーズとスパイス。ずっしり具だくさん。', 'Potato salad inside, topped with cheddar and spices. Hearty and filling.', 360, 'uploads/products/429b26d12d914aa7.png', 0, 1, '2026-11-08 17:24:56'),
(7, 3, 'くるみクリームチーズ', 'Walnut Cream Cheese', '中にはKiriのクリームチーズとくるみがごろっと。トッピングのくるみが目じるし。', 'Kiri cream cheese and chunky walnuts inside. Look for the walnut on top.', 350, 'uploads/products/95d2584e1a076772.png', 0, 1, '2026-11-08 17:24:56'),
(8, 3, 'ブルーベリークリームチーズ', 'Blueberry Cream Cheese', 'Kiriのクリームチーズとブルーベリージャム。人気ですぐなくなりがち！', 'Kiri cream cheese with blueberry jam. Popular, so it sells out fast!', 350, 'uploads/products/4f7ca066da7a79cf.png', 0, 1, '2026-11-08 17:24:56'),
(9, 4, 'シナモンバターシュガー', 'Cinnamon Butter Sugar', '中にもたっぷりシナモンときび砂糖。バターもしみこんでいます。', 'Plenty of cinnamon and cane sugar inside, soaked with butter.', 320, 'uploads/products/f709a6458658fd1f.png', 0, 1, '2026-11-08 17:24:56'),
(10, 4, 'Wチョコオレオ', 'Double Chocolate Oreo', 'みんな大すきチョコのベーグルにオレオ。子どもたちにも大人気。', 'Everyone\'s favorite chocolate bagel with Oreo. A big hit with kids.', 340, 'uploads/products/8f97de118c576fbf.png', 0, 1, '2026-11-08 17:24:56'),
(11, 4, 'キャラメルナッツ', 'Caramel Nuts', 'ほどよいキャラメルソースとナッツのごろごろ感。ナッツは日によってかわります。', 'Just-right caramel sauce with chunky nuts. The nuts change day to day.', 360, 'uploads/products/eecc59e0fcced3e1.png', 0, 1, '2026-11-08 17:24:56'),
(12, 5, 'タンドリーチキンサンド', 'Tandoori Chicken Sandwich', '国産とりもも使用。辛みはおさえてあるので子どもも食べやすい。お昼にぴったり！', 'Japanese chicken thigh, mildly spiced so kids can enjoy it too. Perfect for lunch!', 520, NULL, 0, 0, '2026-11-08 17:24:56'),
(13, 2, 'めんたいマヨチーズ', 'Mentaiko Mayo Cheese', '明太マヨとチーズの季節メニュー。アレルギー表示はお店に確認中です。', 'Seasonal bagel with spicy cod roe mayo and cheese. Allergen info is being confirmed.', 380, 'uploads/products/df16f39a2f2a7cd3.png', 0, 1, '2026-11-08 17:24:56'),
(14, 3, 'いちじく', 'Fig', '', '', 100, NULL, 0, 0, '2026-11-12 20:07:53');

-- --------------------------------------------------------

--
-- テーブルの構造 `product_allergens`
--

CREATE TABLE `product_allergens` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `allergen_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `product_allergens`
--

INSERT INTO `product_allergens` (`product_id`, `allergen_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(2, 3),
(3, 1),
(3, 2),
(4, 1),
(5, 1),
(5, 2),
(6, 1),
(6, 2),
(7, 1),
(7, 2),
(7, 5),
(8, 1),
(8, 2),
(9, 1),
(9, 2),
(10, 1),
(10, 2),
(10, 4),
(11, 1),
(11, 2),
(11, 4),
(11, 5),
(11, 6),
(11, 7),
(11, 8),
(12, 1);

-- --------------------------------------------------------

--
-- テーブルの構造 `shops`
--

CREATE TABLE `shops` (
  `id` int(10) UNSIGNED NOT NULL,
  `name_ja` varchar(100) NOT NULL,
  `name_en` varchar(100) NOT NULL DEFAULT '',
  `days_ja` varchar(100) NOT NULL DEFAULT '',
  `days_en` varchar(100) NOT NULL DEFAULT '',
  `address` varchar(255) DEFAULT NULL,
  `hours` varchar(100) DEFAULT NULL,
  `description_ja` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- テーブルのデータのダンプ `shops`
--

INSERT INTO `shops` (`id`, `name_ja`, `name_en`, `days_ja`, `days_en`, `address`, `hours`, `description_ja`, `description_en`, `url`, `sort_order`) VALUES
(1, 'CRAMBOX 美原町店', 'CRAMBOX Miharamachi', '毎週 木・金', 'Every Thu & Fri', NULL, NULL, 'AMU BAGELのベーグルがならぶお店です。', 'A shop where you can find AMU BAGEL bagels.', NULL, 1),
(2, 'カミトンノ珈琲焙煎所', 'Kamitonno Coffee Roastery', '毎週 金・土', 'Every Fri & Sat', NULL, NULL, 'AMU BAGELのベーグルを販売しているコーヒー焙煎所です。', 'A coffee roastery that sells AMU BAGEL bagels.', NULL, 2);

--
-- ダンプしたテーブルのインデックス
--

--
-- テーブルのインデックス `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_admins_username` (`username`);

--
-- テーブルのインデックス `allergens`
--
ALTER TABLE `allergens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_allergens_name_ja` (`name_ja`);

--
-- テーブルのインデックス `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- テーブルのインデックス `open_days`
--
ALTER TABLE `open_days`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_open_days_open_date` (`open_date`);

--
-- テーブルのインデックス `open_day_products`
--
ALTER TABLE `open_day_products`
  ADD PRIMARY KEY (`open_day_id`,`product_id`),
  ADD KEY `fk_open_day_products_product` (`product_id`);

--
-- テーブルのインデックス `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_orders_order_code` (`order_code`),
  ADD KEY `fk_orders_open_day` (`open_day_id`);

--
-- テーブルのインデックス `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_order` (`order_id`),
  ADD KEY `fk_order_items_product` (`product_id`);

--
-- テーブルのインデックス `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_products_category` (`category_id`);

--
-- テーブルのインデックス `product_allergens`
--
ALTER TABLE `product_allergens`
  ADD PRIMARY KEY (`product_id`,`allergen_id`),
  ADD KEY `fk_product_allergens_allergen` (`allergen_id`);

--
-- テーブルのインデックス `shops`
--
ALTER TABLE `shops`
  ADD PRIMARY KEY (`id`);

--
-- ダンプしたテーブルの AUTO_INCREMENT
--

--
-- テーブルの AUTO_INCREMENT `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- テーブルの AUTO_INCREMENT `allergens`
--
ALTER TABLE `allergens`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- テーブルの AUTO_INCREMENT `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- テーブルの AUTO_INCREMENT `open_days`
--
ALTER TABLE `open_days`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- テーブルの AUTO_INCREMENT `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- テーブルの AUTO_INCREMENT `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- テーブルの AUTO_INCREMENT `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- テーブルの AUTO_INCREMENT `shops`
--
ALTER TABLE `shops`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- ダンプしたテーブルの制約
--

--
-- テーブルの制約 `open_day_products`
--
ALTER TABLE `open_day_products`
  ADD CONSTRAINT `fk_open_day_products_open_day` FOREIGN KEY (`open_day_id`) REFERENCES `open_days` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_open_day_products_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- テーブルの制約 `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_open_day` FOREIGN KEY (`open_day_id`) REFERENCES `open_days` (`id`);

--
-- テーブルの制約 `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- テーブルの制約 `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- テーブルの制約 `product_allergens`
--
ALTER TABLE `product_allergens`
  ADD CONSTRAINT `fk_product_allergens_allergen` FOREIGN KEY (`allergen_id`) REFERENCES `allergens` (`id`),
  ADD CONSTRAINT `fk_product_allergens_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
