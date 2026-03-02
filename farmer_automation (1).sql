-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2025 at 08:21 PM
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
-- Database: `farmer_automation`
--

-- --------------------------------------------------------

--
-- Table structure for table `agreements`
--

CREATE TABLE `agreements` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `agreement_text` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `sender_role` enum('Farmer','Labour','Customer') NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `receiver_role` enum('Farmer','Labour','Customer') NOT NULL,
  `message` text NOT NULL,
  `sent_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_messages`
--

INSERT INTO `chat_messages` (`id`, `sender_id`, `sender_role`, `receiver_id`, `receiver_role`, `message`, `sent_at`) VALUES
(1, 13, 'Labour', 2, 'Farmer', 'hlo', '2025-11-24 01:23:27'),
(2, 13, 'Labour', 2, 'Farmer', 'farmer', '2025-11-24 01:24:06'),
(3, 4, 'Customer', 2, 'Farmer', 'hlo', '2025-11-28 12:14:24'),
(4, 4, 'Customer', 2, 'Farmer', 'bro', '2025-11-28 12:14:35');

-- --------------------------------------------------------

--
-- Table structure for table `job_applications`
--

CREATE TABLE `job_applications` (
  `id` int(11) NOT NULL,
  `labour_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `applied_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_applications`
--

INSERT INTO `job_applications` (`id`, `labour_id`, `job_id`, `applied_at`) VALUES
(1, 5, 1, '2025-11-23 22:56:28'),
(2, 5, 5, '2025-11-23 23:32:59');

-- --------------------------------------------------------

--
-- Table structure for table `labour_jobs`
--

CREATE TABLE `labour_jobs` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `labour_jobs`
--

INSERT INTO `labour_jobs` (`id`, `farmer_id`, `title`, `description`, `location`, `phone`, `created_at`) VALUES
(1, 2, 'farmering', 'good', 'manvi', '07710162150', '2025-11-23 22:56:07'),
(4, 2, 'farmering', 'good', 'raichur', '7899560461', '2025-11-23 23:30:25'),
(5, 2, 'tractor driving', 'good', 'raichur', '0910805394', '2025-11-23 23:31:45');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `order_date` datetime NOT NULL,
  `status` varchar(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `farmer_id`, `order_date`, `status`) VALUES
(1, 4, 2, '2025-11-12 21:41:39', 'Pending'),
(2, 4, 2, '2025-11-12 21:46:44', 'Pending'),
(3, 10, 9, '2025-11-13 00:53:13', 'Pending'),
(4, 4, 2, '2025-11-23 13:54:23', 'Pending'),
(5, 4, 9, '2025-11-24 00:23:08', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 1, 77.00),
(2, 2, 2, 4, 77.00),
(3, 3, 7, 1, 125.00),
(4, 4, 1, 1, 77.00),
(5, 5, 7, 1, 125.00);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `payment_id` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `category` enum('Seed','Fertilizer','Product') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `farmer_id`, `product_name`, `price`, `description`, `phone`, `category`, `created_at`) VALUES
(1, 2, 'h', 77.00, 'divd', NULL, 'Fertilizer', '2025-11-03 07:19:51'),
(2, 2, 'h', 77.00, 'divd', '0910805394', 'Fertilizer', '2025-11-03 07:20:43'),
(7, 9, 'RNR-150048(Telangana sona)', 125.00, 'hhjb', NULL, 'Seed', '2025-11-12 19:21:34'),
(11, 2, 'rice', 45.00, 'g', '09108053940', 'Seed', '2025-11-28 17:26:42'),
(12, 2, 'good', 56.00, 'good', '0910805394', 'Fertilizer', '2025-11-28 17:28:14'),
(13, 2, 'promo', 567.00, 'gjj3', '07710162150', 'Seed', '2025-11-28 17:44:58'),
(14, 2, 'rice', 56.00, '1', '0910805397', 'Product', '2025-11-28 18:28:31'),
(15, 2, 'haa', 6.45, '9', '09108053940', 'Seed', '2025-11-28 18:30:06'),
(16, 2, 'haa', 34.00, '12', '9108053940', 'Seed', '2025-11-28 18:30:45');

-- --------------------------------------------------------

--
-- Table structure for table `seeds`
--

CREATE TABLE `seeds` (
  `id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seeds`
--

INSERT INTO `seeds` (`id`, `farmer_id`, `name`, `description`, `price`, `phone`, `created_at`) VALUES
(1, 2, 'RNR-150048(Telangana sona)', 'hs', 125.00, '0910805394', '2025-11-28 21:33:52'),
(2, 14, 'RAM SANTOSH', 'good', 56.00, NULL, '2025-11-28 21:53:55'),
(3, 2, 'RAM SANTOSH', 'good', 56.00, NULL, '2025-11-28 22:22:34'),
(4, 2, 'laber', 'ty3', 34.00, '7899560461', '2025-11-28 23:15:42');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` enum('Admin','Farmer','Labour','Customer') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `contact_number`, `address`, `role`, `created_at`) VALUES
(2, 'Ramsantosh', 'ram@gmail.com', '$2y$10$IP.5CzrfJ59DFMV00DJAF.UIkfeScfiiQ91EbP2fYLVJQy5Z7Nt/e', NULL, NULL, 'Farmer', '2025-11-01 17:32:12'),
(4, 'shiva', 'shiva@gmail.com', '$2y$10$71R42EVbvuuLsHUUay68puT1ViWkh8xVyAHi3puonR2LHfHRlRqAO', NULL, NULL, 'Customer', '2025-11-02 08:42:20'),
(5, 'laber', 'laber@gmail.com', '$2y$10$y9NzRu14XtyAx7vyydiux.1uAs9WqKJT7IshBK5BAo6Tw9osdcS2y', '09740189927', 'srinivas camp Gud-Dinni.K', 'Labour', '2025-11-02 08:45:18'),
(7, 'Admin', 'admin@example.com', '$2y$10$eImiTXuWVxfM37uY4JANj.QDbb/s7DYbhsfEA9IpLt8QUWaqTpwOe', NULL, NULL, 'Admin', '2025-11-04 08:05:27'),
(8, 'amma', 'amma@example.com', '$2y$10$QdW3nyTx0vqsFaq6.ugqyu60e8K8iaSXReKR7Be.I63tEB.x7i06G', NULL, NULL, 'Admin', '2025-11-04 08:15:54'),
(9, 'Ramsantosh', 'santoshramsantosh62@gmail.com', '$2y$10$eTr8UCLSjBkbzy.b1XWfXuHLWm.2z6Wugo7Sq/KL1G/poAkgAyHva', NULL, NULL, 'Farmer', '2025-11-12 19:19:46'),
(10, 'shiva', 'ramsantosh90231@gmail.com', '$2y$10$pM4Au.1PS7rR4E5GUvlpauhQucaiFaUDNn4n7vk313/8xxOe22Oyq', NULL, NULL, 'Customer', '2025-11-12 19:21:01'),
(11, 'customer1', 'customer1@gmail.com', '$2y$10$nJtN6l.DODR2wD4ZqB9Q/OUttj4DlLEw0cnPlMJOcUyYWYwZU6iAe', NULL, NULL, 'Customer', '2025-11-23 19:00:03'),
(12, 'farmer1', 'farmer1@mail.com', '$2y$10$Ev8EPtExaLykkCDeBkOljesjyD9Hlkgv1XQn4dZx5uyQdTEjQyqGW', NULL, NULL, 'Farmer', '2025-11-23 19:01:53'),
(13, 'laber2', 'laber2@gmail.com', '$2y$10$0O5v.ACQ89aSXd5GS4XzlOQAkORiZlNn2zp3nP9GkWzpwKBVKR4X.', NULL, NULL, 'Labour', '2025-11-23 19:29:18'),
(14, 'farmer', 'farmer@gmail.com', '$2y$10$.pkZ69dn0a4NIMF/2isSneN/0WkX3LibQNmsNaKB44EszrVLB3o2O', NULL, NULL, 'Farmer', '2025-11-28 16:22:29'),
(15, 'farmer3', 'farmer3@gmail.com', '$2y$10$cFafq8VpJuMfh5pDS8Ed0eaqVHTOVOMxBaoVKlbM8KkNKpgbNAIVW', NULL, NULL, 'Farmer', '2025-11-28 18:06:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agreements`
--
ALTER TABLE `agreements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `labour_id` (`labour_id`),
  ADD KEY `job_id` (`job_id`);

--
-- Indexes for table `labour_jobs`
--
ALTER TABLE `labour_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `farmer_id` (`farmer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_id` (`payment_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`);

--
-- Indexes for table `seeds`
--
ALTER TABLE `seeds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `farmer_id` (`farmer_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agreements`
--
ALTER TABLE `agreements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `job_applications`
--
ALTER TABLE `job_applications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `labour_jobs`
--
ALTER TABLE `labour_jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `seeds`
--
ALTER TABLE `seeds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `agreements`
--
ALTER TABLE `agreements`
  ADD CONSTRAINT `agreements_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `agreements_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD CONSTRAINT `job_applications_ibfk_1` FOREIGN KEY (`labour_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `job_applications_ibfk_2` FOREIGN KEY (`job_id`) REFERENCES `labour_jobs` (`id`);

--
-- Constraints for table `labour_jobs`
--
ALTER TABLE `labour_jobs`
  ADD CONSTRAINT `labour_jobs_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`farmer_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `seeds`
--
ALTER TABLE `seeds`
  ADD CONSTRAINT `seeds_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
