-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 27, 2026 at 02:14 AM
-- Server version: 10.11.15-MariaDB-cll-lve
-- PHP Version: 8.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `devsketv_begun`
--

-- --------------------------------------------------------

--
-- Table structure for table `auto_vouchers`
--

CREATE TABLE `auto_vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `variation_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `code` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `transaction_id` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auto_vouchers`
--

INSERT INTO `auto_vouchers` (`id`, `variation_id`, `order_id`, `code`, `status`, `created_at`, `updated_at`, `transaction_id`) VALUES
(8, 256, 204, '[\"BDMB-T-S-01462516 1626-1431-1513-9973\"]', 0, '2026-01-21 09:40:02', '2026-01-21 09:40:43', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slot` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `slot`, `status`, `created_at`, `updated_at`) VALUES
(8, 'FREE FIRE', '15', '1', '2025-10-06 18:08:52', '2025-12-15 23:04:07'),
(13, 'SMM SERVICES', '3', '0', '2026-01-12 12:28:15', '2026-01-13 08:18:30'),
(14, 'SPECIAL OFFER ', '1', '0', '2026-01-13 08:03:10', '2026-03-26 17:46:16');

-- --------------------------------------------------------

--
-- Table structure for table `deposits`
--

CREATE TABLE `deposits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `track_id` varchar(25) NOT NULL,
  `status` enum('unpaid','paid') NOT NULL DEFAULT 'unpaid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(6817, 'default', '{\"uuid\":\"3ba71530-bc7d-4b33-90e2-2147dfe2073c\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:189;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768223083, 1768223083),
(6818, 'default', '{\"uuid\":\"6424458a-c297-4a48-9cee-5f04fa0b1eda\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:190;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768224916, 1768224916),
(6819, 'default', '{\"uuid\":\"2ff1dd4f-771b-4b37-badb-4e91dd5fb0c8\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:191;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768224930, 1768224930),
(6820, 'default', '{\"uuid\":\"b5df16d1-f55e-4205-a43e-336b5f36070e\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:192;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768224931, 1768224931),
(6821, 'default', '{\"uuid\":\"fa73fab6-72ea-4b12-9a29-a814ca6e945b\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:195;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768983808, 1768983808),
(6822, 'default', '{\"uuid\":\"3fc0e350-f499-45d7-b9f9-4a7e333e8873\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:195;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768983808, 1768983808),
(6823, 'order', '{\"uuid\":\"089b266a-3785-447b-9e57-c14c91f1ddc5\",\"displayName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":5,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"60,120,240,480,960\",\"timeout\":null,\"retryUntil\":1769027009,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\SendOrderRequest\\\":3:{s:8:\\\"\\u0000*\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:195;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:14:\\\"\\u0000*\\u0000autoVoucher\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:22:\\\"App\\\\Models\\\\AutoVoucher\\\";s:2:\\\"id\\\";i:5;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:5:\\\"queue\\\";s:5:\\\"order\\\";}\"}}', 0, NULL, 1768983809, 1768983809),
(6824, 'default', '{\"uuid\":\"f91a3aa6-9b89-464d-ac90-d41632946ed0\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:196;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768984579, 1768984579),
(6825, 'default', '{\"uuid\":\"fa6b5daa-5f83-4673-8e54-f6f0a0a65ceb\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:196;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768984579, 1768984579),
(6826, 'order', '{\"uuid\":\"cc8a26fb-2e13-4463-9999-aee16d403703\",\"displayName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":5,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"60,120,240,480,960\",\"timeout\":null,\"retryUntil\":1769027780,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\SendOrderRequest\\\":3:{s:8:\\\"\\u0000*\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:196;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:14:\\\"\\u0000*\\u0000autoVoucher\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:22:\\\"App\\\\Models\\\\AutoVoucher\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:5:\\\"queue\\\";s:5:\\\"order\\\";}\"}}', 0, NULL, 1768984580, 1768984580),
(6827, 'default', '{\"uuid\":\"f747def0-b2ea-4de9-b392-376cc4544f05\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:197;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985006, 1768985006),
(6828, 'default', '{\"uuid\":\"415747e5-dad9-4b84-be1e-923f5b3bf947\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:197;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985006, 1768985006),
(6829, 'order', '{\"uuid\":\"42c0a8ec-8c7c-4927-9df8-fff407b06a13\",\"displayName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":5,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"60,120,240,480,960\",\"timeout\":null,\"retryUntil\":1769028207,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\SendOrderRequest\\\":3:{s:8:\\\"\\u0000*\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:197;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:14:\\\"\\u0000*\\u0000autoVoucher\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:22:\\\"App\\\\Models\\\\AutoVoucher\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:5:\\\"queue\\\";s:5:\\\"order\\\";}\"}}', 0, NULL, 1768985007, 1768985007),
(6830, 'default', '{\"uuid\":\"91b3ca83-8955-4b99-a7aa-bca7ceeabb5c\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:198;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985096, 1768985096),
(6831, 'default', '{\"uuid\":\"1bdb5ac3-c10b-409d-98ed-65f5fd9e00bb\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:198;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985096, 1768985096),
(6832, 'order', '{\"uuid\":\"f0c0a6f6-f376-4ee1-a156-b717768058ce\",\"displayName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":5,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"60,120,240,480,960\",\"timeout\":null,\"retryUntil\":1769028297,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\SendOrderRequest\\\":3:{s:8:\\\"\\u0000*\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:198;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:14:\\\"\\u0000*\\u0000autoVoucher\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:22:\\\"App\\\\Models\\\\AutoVoucher\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:5:\\\"queue\\\";s:5:\\\"order\\\";}\"}}', 0, NULL, 1768985097, 1768985097),
(6833, 'default', '{\"uuid\":\"1b103751-66c6-4242-accc-48f37c9085d6\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:199;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985585, 1768985585),
(6834, 'default', '{\"uuid\":\"eb8851c6-0da5-4259-9e0a-f87ac4b5430f\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:199;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985585, 1768985585),
(6835, 'order', '{\"uuid\":\"eb530b7e-494e-4792-b659-b3d8667ba125\",\"displayName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":5,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"60,120,240,480,960\",\"timeout\":null,\"retryUntil\":1769028786,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\SendOrderRequest\\\":3:{s:8:\\\"\\u0000*\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:199;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:14:\\\"\\u0000*\\u0000autoVoucher\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:22:\\\"App\\\\Models\\\\AutoVoucher\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:5:\\\"queue\\\";s:5:\\\"order\\\";}\"}}', 0, NULL, 1768985586, 1768985586),
(6836, 'default', '{\"uuid\":\"bb1d0b08-60f0-43b9-81b3-9aef2a806ab7\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:200;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985939, 1768985939),
(6837, 'default', '{\"uuid\":\"dce3417f-c349-4a06-bf35-df05471e1c8e\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:200;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768985939, 1768985939),
(6838, 'order', '{\"uuid\":\"e5fe5fd8-d575-48bc-a1f5-751cdaa7d3eb\",\"displayName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":5,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"60,120,240,480,960\",\"timeout\":null,\"retryUntil\":1769029139,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\SendOrderRequest\\\":3:{s:8:\\\"\\u0000*\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:200;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:14:\\\"\\u0000*\\u0000autoVoucher\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:22:\\\"App\\\\Models\\\\AutoVoucher\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:5:\\\"queue\\\";s:5:\\\"order\\\";}\"}}', 0, NULL, 1768985939, 1768985939),
(6839, 'default', '{\"uuid\":\"e4296c3d-13e8-4aba-9684-8c06ead583bd\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:201;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768986048, 1768986048),
(6840, 'default', '{\"uuid\":\"9c0b9b7f-a319-4802-bf5d-8718fa9ed954\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:201;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768986048, 1768986048),
(6841, 'order', '{\"uuid\":\"1ed653d9-c508-4627-88a1-514110f7638c\",\"displayName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":5,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"60,120,240,480,960\",\"timeout\":null,\"retryUntil\":1769029248,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendOrderRequest\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\SendOrderRequest\\\":3:{s:8:\\\"\\u0000*\\u0000order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:201;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:14:\\\"\\u0000*\\u0000autoVoucher\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:22:\\\"App\\\\Models\\\\AutoVoucher\\\";s:2:\\\"id\\\";i:6;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:5:\\\"queue\\\";s:5:\\\"order\\\";}\"}}', 0, NULL, 1768986048, 1768986048),
(6844, 'default', '{\"uuid\":\"78d51002-2287-4063-a0f8-c9b9d7bf2e68\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:203;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768986272, 1768986272),
(6845, 'default', '{\"uuid\":\"50a18693-5424-489a-8238-cb6f1d10afd2\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:203;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768986272, 1768986272),
(6846, 'default', '{\"uuid\":\"631b6d6c-5434-4da9-887f-6cb6aa015572\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:204;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:21:\\\"adminshozon@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768986643, 1768986643),
(6847, 'default', '{\"uuid\":\"6e550ed4-9e39-4433-8dd9-aaaaf268f393\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:204;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:24:\\\"anndroidartist@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1768986643, 1768986643),
(6848, 'default', '{\"uuid\":\"88372022-058e-4bf3-836a-5141235e5233\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:20000;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:32:\\\"muhammadashfaqbusiness@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1774554653, 1774554653),
(6849, 'default', '{\"uuid\":\"7ca8ee30-e00e-40ea-9b51-55746590f119\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:20001;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:32:\\\"muhammadashfaqbusiness@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1774554679, 1774554679),
(6850, 'default', '{\"uuid\":\"554312f3-5aae-406b-833d-5fd7eccb7ef8\",\"displayName\":\"App\\\\Mail\\\\OrderPlaced\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Mail\\\\SendQueuedMailable\",\"command\":\"O:34:\\\"Illuminate\\\\Mail\\\\SendQueuedMailable\\\":15:{s:8:\\\"mailable\\\";O:20:\\\"App\\\\Mail\\\\OrderPlaced\\\":3:{s:5:\\\"order\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:16:\\\"App\\\\Models\\\\Order\\\";s:2:\\\"id\\\";i:20002;s:9:\\\"relations\\\";a:3:{i:0;s:4:\\\"user\\\";i:1;s:9:\\\"variation\\\";i:2;s:7:\\\"product\\\";}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"to\\\";a:1:{i:0;a:2:{s:4:\\\"name\\\";N;s:7:\\\"address\\\";s:32:\\\"muhammadashfaqbusiness@gmail.com\\\";}}s:6:\\\"mailer\\\";s:4:\\\"smtp\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:13:\\\"maxExceptions\\\";N;s:17:\\\"shouldBeEncrypted\\\";b:0;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:3:\\\"job\\\";N;}\"}}', 0, NULL, 1774554750, 1774554750);

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `uuid` char(36) DEFAULT NULL,
  `collection_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `disk` varchar(255) NOT NULL,
  `conversions_disk` varchar(255) DEFAULT NULL,
  `size` bigint(20) NOT NULL,
  `manipulations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`manipulations`)),
  `custom_properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`custom_properties`)),
  `generated_conversions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`generated_conversions`)),
  `responsive_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responsive_images`)),
  `order_column` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media`
--

INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES
(122, 'App\\Models\\Product', 11, 'af45c925-0fdd-4f83-b7c4-b646b8b4de93', 'default', '20250715_224902~2', '01K0ZZKGC2JX6YY7QVEBZGA41J.jpg', 'image/jpeg', 'media', 'media', 141761, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:36:29', '2025-07-25 05:36:29'),
(123, 'App\\Models\\Product', 12, '76f05eca-b89d-4c58-8aa7-5e60065d4dde', 'default', '20250715_224602~2', '01K0ZZM8DEHNT9640X21C247SG.jpg', 'image/jpeg', 'media', 'media', 118565, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:36:54', '2025-07-25 05:36:54'),
(124, 'App\\Models\\Product', 13, '5a868aac-4f3d-4250-961a-fe98751d3231', 'default', '20250715_224231~2', '01K0ZZNASBCDTTF6PBVGVMHVA2.jpg', 'image/jpeg', 'media', 'media', 117133, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:37:29', '2025-07-25 05:37:29'),
(125, 'App\\Models\\Product', 14, 'a341fbc8-54e5-4fb6-a98c-9d5a828789f1', 'default', '20250715_224336~2', '01K0ZZP81HFFMPQWVDXV37K38A.jpg', 'image/jpeg', 'media', 'media', 121679, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:37:59', '2025-07-25 05:37:59'),
(126, 'App\\Models\\Product', 16, '3b5bb1e7-39bc-487f-9eac-83e336f2092e', 'default', '20250715_224134~2', '01K0ZZQ1VKS8DBVJFETYJ2BYP1.jpg', 'image/jpeg', 'media', 'media', 110712, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:38:25', '2025-07-25 05:38:25'),
(127, 'App\\Models\\Product', 17, '8ac3bf3f-a48f-4553-974f-725d21899612', 'default', '20250715_224447~2', '01K0ZZQS772SF928VG79QAKV1Z.jpg', 'image/jpeg', 'media', 'media', 114804, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:38:49', '2025-07-25 05:38:49'),
(128, 'App\\Models\\Product', 18, '6f87dda6-5e71-4d07-b035-1c1f488f03b7', 'default', '20250715_225020~2', '01K0ZZRZPCP0BVP6FW883ZVAQ6.jpg', 'image/jpeg', 'media', 'media', 139441, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:39:28', '2025-07-25 05:39:28'),
(129, 'App\\Models\\Product', 19, 'e72a265f-7e55-486c-9141-904eff05d4c8', 'default', '20250715_224725~2', '01K0ZZSY4ZHNKYN760ZGJCA2GN.jpg', 'image/jpeg', 'media', 'media', 120320, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:40:00', '2025-07-25 05:40:00'),
(130, 'App\\Models\\Product', 20, '57e4b7dc-6359-4116-9ea0-adfb4881416a', 'default', '20250716_000147~2', '01K0ZZTRRSE2CAC45ZQY6GDV8P.jpg', 'image/jpeg', 'media', 'media', 67676, '[]', '[]', '[]', '[]', 1, '2025-07-25 05:40:27', '2025-07-25 05:40:27'),
(138, 'App\\Models\\Product', 22, '82afda9c-c4b8-4d64-9364-fe58e515a1c7', 'default', '01K13PFJDSTEHJNY1G2223A3EK', '01K1QX215QYF99KS34RDJBMJJE.jpg', 'image/jpeg', 'media', 'media', 31984, '[]', '[]', '[]', '[]', 1, '2025-08-03 12:33:45', '2025-08-03 12:33:45'),
(142, 'App\\Models\\Product', 26, '37906ac9-5154-4c8d-b89e-dfa90af797aa', 'default', '1753803627', '01K1T3E5S9MC4B7P0MV6H5SMP1.png', 'image/png', 'media', 'media', 72300, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:03:44', '2025-08-04 09:03:44'),
(143, 'App\\Models\\Product', 27, '539bd30a-44db-4653-ba71-c20928dcdb0a', 'default', '1753803591', '01K1T3MMWXP1W4AARZ7TTN44GC.png', 'image/png', 'media', 'media', 76390, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:07:16', '2025-08-04 09:07:16'),
(144, 'App\\Models\\Product', 28, 'c0e197dc-af69-4b0c-b3c9-7664a2bf98e3', 'default', '1753803337', '01K1T3ZRDSA4MNPH6S6ESP4F5N.png', 'image/png', 'media', 'media', 73280, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:13:20', '2025-08-04 09:13:20'),
(145, 'App\\Models\\Product', 29, '30c5a313-e63b-474d-a8d4-f924ed1261cf', 'default', '1753803294', '01K1T42ZMKRCP1CNR6861R82S1.png', 'image/png', 'media', 'media', 71465, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:15:06', '2025-08-04 09:15:06'),
(146, 'App\\Models\\Product', 30, 'b55b8b5c-d6f4-458b-9044-78c599f96431', 'default', '1753803551', '01K1T46FJ6QT2KF6AWN5Y81RJW.png', 'image/png', 'media', 'media', 75835, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:17:00', '2025-08-04 09:17:00'),
(147, 'App\\Models\\Product', 31, 'e5343557-6d40-4b13-8daa-7f8b896e8a35', 'default', '1753803951', '01K1T4XS4A74CYSVVZ6GRH9GYY.png', 'image/png', 'media', 'media', 61961, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:29:44', '2025-08-04 09:29:44'),
(148, 'App\\Models\\Product', 32, '5e3c8ae8-5a0e-4746-ab3f-264248cdac38', 'default', '1753804256', '01K1T50F3HPK6PRFRBZHCYBS4P.png', 'image/png', 'media', 'media', 65376, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:31:12', '2025-08-04 09:31:12'),
(149, 'App\\Models\\Product', 33, '3d96c100-febe-4003-973f-f078d8c88fe2', 'default', '1753804177', '01K1T55SVBH445V533EKQC7QBH.png', 'image/png', 'media', 'media', 64517, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:34:07', '2025-08-04 09:34:07'),
(150, 'App\\Models\\Product', 34, '3648e034-c7b8-4b25-86a8-496d5079ce9c', 'default', '1753803197', '01K1T5AE6KXC6NX1QTGKBNTQYF.png', 'image/png', 'media', 'media', 66181, '[]', '[]', '[]', '[]', 1, '2025-08-04 09:36:38', '2025-08-04 09:36:38'),
(153, 'App\\Models\\Product', 23, '13372089-ad93-4c3c-9df7-8b8de5dcea01', 'default', '1753736119', '01K1TFN4GEYRDEMXDQQF09X67F.png', 'image/png', 'media', 'media', 601128, '[]', '[]', '[]', '[]', 1, '2025-08-04 12:37:15', '2025-08-04 12:37:15'),
(237, 'App\\Models\\Product', 44, '4bac756e-90ca-46ad-bee2-de27bbe19fa7', 'default', '01KA6849WFPAWVH4Q8BTG26WVV', '01KES2XHCAMT9E5AW0YA8XJ405.jpg', 'image/jpeg', 'media', 'media', 372944, '[]', '[]', '[]', '[]', 1, '2026-01-12 12:29:28', '2026-01-12 12:29:28'),
(238, 'App\\Models\\Product', 45, '7a7d5d61-bda2-4d9f-b63e-791ead47f9c5', 'default', '01KA6849WFPAWVH4Q8BTG26WVV', '01KES2Z73J1601D5H86ZHKT1J8.jpg', 'image/jpeg', 'media', 'media', 372944, '[]', '[]', '[]', '[]', 1, '2026-01-12 12:30:23', '2026-01-12 12:30:23'),
(239, 'App\\Models\\Product', 46, 'eead1d0f-3e65-4ca7-a7dd-9a26d0a2f9bf', 'default', '01KA6849WFPAWVH4Q8BTG26WVV', '01KES30ZS18V1JCC58BQ2W3R72.jpg', 'image/jpeg', 'media', 'media', 372944, '[]', '[]', '[]', '[]', 1, '2026-01-12 12:31:21', '2026-01-12 12:31:21'),
(240, 'App\\Models\\Product', 47, '1c8ddd80-a005-4f3a-b3d1-103925e3df1b', 'default', '01KA6A3WZDYCQ0QG8NHG5M4X03', '01KES32P0KS22F7Y05C6JTHCHX.jpg', 'image/jpeg', 'media', 'media', 364345, '[]', '[]', '[]', '[]', 1, '2026-01-12 12:32:16', '2026-01-12 12:32:16'),
(241, 'App\\Models\\Product', 48, 'bc0681e4-f0ec-4633-9523-3146ff08d70b', 'default', '01KA69QEGDXKVWXQQPH46YKQ0S', '01KES34T4MJFWTG4MWZT4B3QBS.jpg', 'image/jpeg', 'media', 'media', 429027, '[]', '[]', '[]', '[]', 1, '2026-01-12 12:33:26', '2026-01-12 12:33:26'),
(242, 'App\\Models\\Product', 56, '491736ce-3278-4e00-9ede-3bbc92b9266c', 'default', '01K9VX737H4RJ0PAPHJXMYJSY6', '01KES38DFDMJV94MC5PM97HJ1J.jpg', 'image/jpeg', 'media', 'media', 371616, '[]', '[]', '[]', '[]', 1, '2026-01-12 12:35:24', '2026-01-12 12:35:24'),
(250, 'App\\Models\\Product', 54, '0ada4a36-a41c-49e9-8d8e-25b68ac9aa97', 'default', '20260112_160706', '01KEV5BGZ3SWMJYH7FJ9SZ9VKR.jpg', 'image/jpeg', 'media', 'media', 879421, '[]', '[]', '[]', '[]', 1, '2026-01-13 07:50:32', '2026-01-13 07:50:32'),
(253, 'App\\Models\\Product', 55, 'bbcdebdd-b496-4f4d-931c-568e7fa7df57', 'default', 'unnamed (43)', '01KEV5ZKD31CY1TDHMMETSQ1YY.jpg', 'image/jpeg', 'media', 'media', 166231, '[]', '[]', '[]', '[]', 1, '2026-01-13 08:01:30', '2026-01-13 08:01:30'),
(255, 'App\\Models\\Product', 58, '83100e99-47a3-4db9-9372-bc35095adf00', 'default', '20260112_160534', '01KEV68NCBGQSXWC3VSJNY9XHV.jpg', 'image/jpeg', 'media', 'media', 727539, '[]', '[]', '[]', '[]', 1, '2026-01-13 08:06:27', '2026-01-13 08:06:27'),
(256, 'App\\Models\\Product', 59, '601c4869-ff53-4696-a130-50d23f04bfbb', 'default', '20260112_160551', '01KEV6A6YF45GGCG6QJ7A1HBKZ.jpg', 'image/jpeg', 'media', 'media', 718265, '[]', '[]', '[]', '[]', 1, '2026-01-13 08:07:18', '2026-01-13 08:07:18'),
(257, 'App\\Models\\Product', 60, '2cbd04bc-fcbe-45cb-b171-cb4d62a010cc', 'default', '20260112_160725', '01KEV6CHCSPZ0ZHQF6RVW5G2N2.jpg', 'image/jpeg', 'media', 'media', 764529, '[]', '[]', '[]', '[]', 1, '2026-01-13 08:08:34', '2026-01-13 08:08:34'),
(260, 'App\\Models\\Product', 39, 'dcbaa3fb-4005-40f8-b60d-9204176505ea', 'default', 'New Project 18 [FB11047]', '01KMNKRWM08ACQC5DE6VB0JK0E.png', 'image/png', 'media', 'media', 457718, '[]', '[]', '[]', '[]', 1, '2026-03-26 17:41:15', '2026-03-26 17:41:15'),
(261, 'App\\Models\\Product', 40, '1bca0e7c-9de8-4bb3-97a8-34bf9abc49e7', 'default', 'New Project 18 [5D5C7ED]', '01KMNKT2HR6B1M1N8YYVZJ2D0H.png', 'image/png', 'media', 'media', 488075, '[]', '[]', '[]', '[]', 1, '2026-03-26 17:41:53', '2026-03-26 17:41:53'),
(262, 'App\\Models\\Product', 41, 'bd5c7663-91a1-49b0-a9f6-2fe347abd94a', 'default', 'New Project 18 [FE86397]', '01KMNKV3PYZMSYGG1PX50SSGW6.png', 'image/png', 'media', 'media', 630825, '[]', '[]', '[]', '[]', 1, '2026-03-26 17:42:27', '2026-03-26 17:42:27'),
(263, 'App\\Models\\Product', 43, 'd3949885-6d23-4be2-b2df-c7cdfddb49f0', 'default', 'New Project 18 [B403C29]', '01KMNKWD5D44BRG8719ACAMPG8.png', 'image/png', 'media', 'media', 553028, '[]', '[]', '[]', '[]', 1, '2026-03-26 17:43:10', '2026-03-26 17:43:10'),
(264, 'App\\Models\\Product', 62, '9f8a0877-3d95-4554-a92a-ab80dc30c196', 'default', 'New Project 18 [564BB5C]', '01KMNKXQZ7YQCSCW5VWPF0BR2T.png', 'image/png', 'media', 'media', 622780, '[]', '[]', '[]', '[]', 1, '2026-03-26 17:43:54', '2026-03-26 17:43:54'),
(265, 'App\\Models\\Product', 61, '0c192074-b7bf-4611-ac5d-5eb6286374a8', 'default', 'New Project 18 [290CD7A]', '01KMNKYST4VEECYFJZC2VG6CTR.png', 'image/png', 'media', 'media', 526228, '[]', '[]', '[]', '[]', 1, '2026-03-26 17:44:28', '2026-03-26 17:44:28'),
(266, 'App\\Models\\Slider', 16, 'e711a755-e51c-4ea1-88a9-a2e58b86084b', 'default', 'New Project 19 [FC46112]', '01KMNMR22T28BE6VTGVEW7699Z.png', 'image/png', 'media', 'media', 1272836, '[]', '[]', '[]', '[]', 1, '2026-03-26 17:58:16', '2026-03-26 17:58:16');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `icon` text NOT NULL,
  `type` enum('user','guest','both') NOT NULL DEFAULT 'both',
  `order_column` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `name`, `link`, `icon`, `type`, `order_column`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Home', '/', '<svg data-v-7cfb45cd=\"\" width=\"25\" height=\"25\" viewBox=\"0 0 42 42\" class=\"inline-block mb-1\"><g data-v-7cfb45cd=\"\" stroke=\"none\" stroke-width=\"1\" fill=\"none\" fill-rule=\"evenodd\"><path data-v-7cfb45cd=\"\" d=\"M21.0847458,3.38674884 C17.8305085,7.08474576 17.8305085,10.7827427 21.0847458,14.4807396 C24.3389831,18.1787365 24.3389831,22.5701079 21.0847458,27.6548536 L21.0847458,42 L8.06779661,41.3066256 L6,38.5331279 L6,26.2681048 L6,17.2542373 L8.88135593,12.4006163 L21.0847458,2 L21.0847458,3.38674884 Z\" fill=\"currentColor\" fill-opacity=\"0.1\"></path> <path data-v-7cfb45cd=\"\" d=\"M11,8 L33,8 L11,8 Z M39,17 L39,36 C39,39.3137085 36.3137085,42 33,42 L11,42 C7.6862915,42 5,39.3137085 5,36 L5,17 L7,17 L7,36 C7,38.209139 8.790861,40 11,40 L33,40 C35.209139,40 37,38.209139 37,36 L37,17 L39,17 Z\" fill=\"currentColor\"></path> <path data-v-7cfb45cd=\"\" d=\"M22,27 C25.3137085,27 28,29.6862915 28,33 L28,41 L16,41 L16,33 C16,29.6862915 18.6862915,27 22,27 Z\" stroke=\"currentColor\" stroke-width=\"2\" fill=\"currentColor\" fill-opacity=\"0.1\"></path> <rect data-v-7cfb45cd=\"\" fill=\"currentColor\" transform=\"translate(32.000000, 11.313708) scale(-1, 1) rotate(-45.000000) translate(-32.000000, -11.313708) \" x=\"17\" y=\"10.3137085\" width=\"30\" height=\"2\" rx=\"1\"></rect> <rect data-v-7cfb45cd=\"\" fill=\"currentColor\" transform=\"translate(12.000000, 11.313708) rotate(-45.000000) translate(-12.000000, -11.313708) \" x=\"-3\" y=\"10.3137085\" width=\"30\" height=\"2\" rx=\"1\"></rect></g></svg>', 'both', 0, 1, '2024-06-30 18:50:15', '2024-06-30 18:50:15'),
(2, 'Tutorial', '/page/tutorials', '<svg data-v-7cfb45cd=\"\" viewBox=\"0 0 24 24\" width=\"25\" height=\"25\" stroke=\"currentColor\" stroke-width=\"2\" fill=\"none\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"inline-block mb-1\"><path data-v-7cfb45cd=\"\" d=\"M22.54 6.42a2.78 2.78 0 0 0-1.94-2C18.88 4 12 4 12 4s-6.88 0-8.6.46a2.78 2.78 0 0 0-1.94 2A29 29 0 0 0 1 11.75a29 29 0 0 0 .46 5.33A2.78 2.78 0 0 0 3.4 19c1.72.46 8.6.46 8.6.46s6.88 0 8.6-.46a2.78 2.78 0 0 0 1.94-2 29 29 0 0 0 .46-5.25 29 29 0 0 0-.46-5.33z\"></path> <polygon data-v-7cfb45cd=\"\" points=\"9.75 15.02 15.5 11.75 9.75 8.48 9.75 15.02\"></polygon></svg>', 'guest', 0, 1, '2024-06-30 18:50:53', '2024-07-01 09:50:48'),
(3, 'Topup', '/?#topup', '<svg data-v-7cfb45cd=\"\" width=\"25\" height=\"25\" viewBox=\"0 0 42 42\" class=\"inline-block mb-1\"><g data-v-7cfb45cd=\"\" stroke=\"none\" stroke-width=\"1\" fill=\"none\" fill-rule=\"evenodd\"><path data-v-7cfb45cd=\"\" d=\"M20.5890101,0.254646884 C12.8696785,5.50211755 8.0025785,14.258415 14.1941217,18.8708225 C23.16683,25.5550669 13.3362326,40.2698884 33.1021758,38.4149164 C29.6814884,40.8311956 25.5065164,42.2507054 21,42.2507054 C9.40202025,42.2507054 0,32.8486852 0,21.2507054 C0,9.79003409 9.18071714,0.473634138 20.5890101,0.254646884 Z\" fill=\"currentColor\" opacity=\"0.1\"></path> <path data-v-7cfb45cd=\"\" d=\"M25.9500282,20.3643496 L22.4308312,38.2677802 C22.3775703,38.5387376 22.1147395,38.7152155 21.8437821,38.6619546 C21.6570955,38.6252584 21.507413,38.4857901 21.4576354,38.3021581 L16.5951895,20.3643496 L20.099732,4.44663907 C20.1385204,4.27046145 20.2692032,4.12883813 20.4417012,4.07604096 C20.7057521,3.99522179 20.9853245,4.14376046 21.0661436,4.40781135 L25.9500282,20.3643496 Z M21.3022963,22.2852638 C22.4068658,22.2852638 23.3022963,21.3898333 23.3022963,20.2852638 C23.3022963,19.1806943 22.4068658,18.2852638 21.3022963,18.2852638 C20.1977268,18.2852638 19.3022963,19.1806943 19.3022963,20.2852638 C19.3022963,21.3898333 20.1977268,22.2852638 21.3022963,22.2852638 Z\" fill=\"currentColor\" transform=\"translate(21.272609, 20.629524) rotate(-315.000000) translate(-21.272609, -20.629524) \"></path> <circle data-v-7cfb45cd=\"\" stroke=\"currentColor\" stroke-width=\"2\" cx=\"21\" cy=\"21\" r=\"20\"></circle></g></svg>', 'guest', 0, 1, '2024-06-30 18:51:37', '2024-06-30 18:51:37'),
(4, 'Add Fund', '/add-funds', '<svg data-v-7cfb45cd=\"\" width=\"25\" height=\"25\" viewBox=\"0 0 24 24\" class=\"w-6 h-6 inline-block mb-1\">\n  <g data-v-7cfb45cd=\"\" stroke=\"none\" stroke-width=\"1\" fill=\"none\" fill-rule=\"evenodd\">\n    <path data-v-7cfb45cd=\"\" fill=\"currentColor\" d=\"M3 0V3H0V5H3V8H5V5H8V3H5V0H3M10 3V5H19V7H13C11.9 7 11 7.9 11 9V15C11 16.1 11.9 17 13 17H19V19H5V10H3V19C3 20.1 3.89 21 5 21H19C20.1 21 21 20.1 21 19V16.72C21.59 16.37 22 15.74 22 15V9C22 8.26 21.59 7.63 21 7.28V5C21 3.9 20.1 3 19 3H10M13 9H20V15H13V9M16 10.5A1.5 1.5 0 0 0 14.5 12A1.5 1.5 0 0 0 16 13.5A1.5 1.5 0 0 0 17.5 12A1.5 1.5 0 0 0 16 10.5Z\"></path>\n  </g>\n</svg>', 'user', 0, 1, '2024-06-30 18:52:26', '2024-06-30 18:52:26'),
(5, 'My Orders', '/orders', '<svg data-v-7cfb45cd=\"\" width=\"25\" height=\"25\" viewBox=\"0 0 24 24\" class=\"w-6 h-6 inline-block mb-1\">\n  <g data-v-7cfb45cd=\"\" fill=\"none\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" stroke=\"currentColor\">\n    <path data-v-7cfb45cd=\"\" d=\"M5 5a2 2 0 012-2h10a2 2 0 012 2v16l-7-3.5L5 21V5z\"></path>\n  </g>\n</svg>', 'user', 0, 1, '2024-06-30 18:52:51', '2024-06-30 18:52:51'),
(6, 'My Codes', '/codes', '<svg data-v-7cfb45cd=\"\" width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" class=\"css-i6dzq1 inline-block mb-1\" stroke=\"currentColor\" stroke-width=\"2\" fill=\"none\" stroke-linecap=\"round\" stroke-linejoin=\"round\"><rect data-v-7cfb45cd=\"\" x=\"3\" y=\"3\" width=\"7\" height=\"7\"></rect> <rect data-v-7cfb45cd=\"\" x=\"14\" y=\"3\" width=\"7\" height=\"7\"></rect> <rect data-v-7cfb45cd=\"\" x=\"14\" y=\"14\" width=\"7\" height=\"7\"></rect> <rect data-v-7cfb45cd=\"\" x=\"3\" y=\"14\" width=\"7\" height=\"7\"></rect></svg>', 'user', 0, 1, '2024-06-30 18:53:13', '2024-06-30 18:53:13'),
(7, 'Account', '/account', '<svg data-v-7cfb45cd=\"\" width=\"25\" height=\"25\" viewBox=\"0 0 42 42\" class=\"inline-block mb-1\"><g data-v-7cfb45cd=\"\" stroke=\"none\" stroke-width=\"1\" fill=\"none\" fill-rule=\"evenodd\"><path data-v-7cfb45cd=\"\" d=\"M14.7118754,20.0876892 L8.03575361,20.0876892 C5.82661462,20.0876892 4.03575361,18.2968282 4.03575361,16.0876892 L4.03575361,12.031922 C4.03575361,8.1480343 6.79157254,4.90780265 10.4544842,4.15995321 C8.87553278,8.5612583 8.1226025,14.3600511 10.9452499,15.5413938 C13.710306,16.6986332 14.5947501,18.3118357 14.7118754,20.0876892 Z M14.2420017,23.8186831 C13.515543,27.1052019 12.7414284,30.2811559 18.0438552,31.7330419 L18.0438552,33.4450645 C18.0438552,35.6542035 16.2529942,37.4450645 14.0438552,37.4450645 L9.90612103,37.4450645 C6.14196811,37.4450645 3.09051926,34.3936157 3.09051926,30.6294627 L3.09051926,27.813861 C3.09051926,25.604722 4.88138026,23.813861 7.09051926,23.813861 L14.0438552,23.813861 C14.1102948,23.813861 14.1763561,23.8154808 14.2420017,23.8186831 Z M20.7553776,32.160536 C23.9336213,32.1190063 23.9061943,29.4103976 33.8698747,31.1666916 C34.7935223,31.3295026 35.9925894,31.0627305 37.3154077,30.4407183 C37.09778,34.8980343 33.4149547,38.4450645 28.9036761,38.4450645 C24.9909035,38.4450645 21.701346,35.7767637 20.7553776,32.160536 Z\" fill=\"currentColor\" opacity=\"0.1\"></path> <g data-v-7cfb45cd=\"\" transform=\"translate(2.000000, 3.000000)\"><path data-v-7cfb45cd=\"\" d=\"M8.5,1 C4.35786438,1 1,4.35786438 1,8.5 L1,13 C1,14.6568542 2.34314575,16 4,16 L13,16 C14.6568542,16 16,14.6568542 16,13 L16,4 C16,2.34314575 14.6568542,1 13,1 L8.5,1 Z\" stroke=\"currentColor\" stroke-width=\"2\"></path> <path data-v-7cfb45cd=\"\" d=\"M4,20 C2.34314575,20 1,21.3431458 1,23 L1,27.5 C1,31.6421356 4.35786438,35 8.5,35 L13,35 C14.6568542,35 16,33.6568542 16,32 L16,23 C16,21.3431458 14.6568542,20 13,20 L4,20 Z\" stroke=\"currentColor\" stroke-width=\"2\"></path> <path data-v-7cfb45cd=\"\" d=\"M23,1 C21.3431458,1 20,2.34314575 20,4 L20,13 C20,14.6568542 21.3431458,16 23,16 L32,16 C33.6568542,16 35,14.6568542 35,13 L35,8.5 C35,4.35786438 31.6421356,1 27.5,1 L23,1 Z\" stroke=\"currentColor\" stroke-width=\"2\"></path> <path data-v-7cfb45cd=\"\" d=\"M34.5825451,33.4769886 L38.3146092,33.4322291 C38.8602707,33.4256848 39.3079219,33.8627257 39.3144662,34.4083873 C39.3145136,34.4123369 39.3145372,34.4162868 39.3145372,34.4202367 L39.3145372,34.432158 C39.3145372,34.9797651 38.8740974,35.425519 38.3265296,35.4320861 L34.5944655,35.4768456 C34.048804,35.4833899 33.6011528,35.046349 33.5946085,34.5006874 C33.5945611,34.4967378 33.5945375,34.4927879 33.5945375,34.488838 L33.5945375,34.4769167 C33.5945375,33.9293096 34.0349773,33.4835557 34.5825451,33.4769886 Z\" fill=\"currentColor\" transform=\"translate(36.454537, 34.454537) rotate(-315.000000) translate(-36.454537, -34.454537) \"></path> <circle data-v-7cfb45cd=\"\" stroke=\"currentColor\" stroke-width=\"2\" cx=\"27.5\" cy=\"27.5\" r=\"7.5\"></circle></g></g></svg>', 'both', 0, 1, '2024-06-30 18:53:45', '2024-06-30 18:53:45');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2022_12_14_083707_create_settings_table', 1),
(6, '2024_01_05_061344_create_media_table', 1),
(7, '2024_01_05_131145_create_pages_table', 1),
(8, '2024_01_05_131543_create_popups_table', 1),
(9, '2024_01_05_153517_create_deposits_table', 1),
(10, '2024_01_05_153552_create_products_table', 1),
(11, '2024_01_05_153632_create_sliders_table', 1),
(12, '2024_01_05_153653_create_transactions_table', 1),
(13, '2024_01_05_153738_create_variations_table', 1),
(14, '2024_01_05_153813_create_vouchers_table', 1),
(15, '2024_01_05_153814_create_orders_table', 1),
(16, '2024_01_16_060402_create_general_settings', 1),
(17, '2024_03_10_112630_create_jobs_table', 1),
(18, '2024_04_23_071649_create_menus_table', 1),
(19, '2024_06_28_151327_create_auto_vouchers_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `variation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `delivery_message` text DEFAULT NULL,
  `account_info` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`account_info`)),
  `provider_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`provider_data`)),
  `voucher_code` text DEFAULT NULL,
  `track_id` varchar(25) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `attempts` tinyint(4) NOT NULL DEFAULT 0,
  `status` enum('completed','processing','auto-processing','hold','pending','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `profit` decimal(16,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `product_id`, `variation_id`, `amount`, `delivery_message`, `account_info`, `provider_data`, `voucher_code`, `track_id`, `quantity`, `attempts`, `status`, `created_at`, `updated_at`, `deleted_at`, `profit`) VALUES
(20000, 3997, 39, 256, 38.00, NULL, '{\"player_id\":\"4273364247\"}', NULL, NULL, 'DOUMM7ADRNX3', 1, 0, 'completed', '2026-03-26 19:50:53', '2026-03-26 19:51:50', NULL, 0.00),
(20001, 3997, 41, 281, 750.00, NULL, '{\"player_id\":\"4273364247\"}', NULL, NULL, '3WEX72R37TZH', 1, 0, 'completed', '2026-03-26 19:51:19', '2026-03-26 19:51:47', NULL, 0.00),
(20002, 3997, 39, 265, 1140.00, NULL, '{\"player_id\":\"4273364247\"}', NULL, NULL, 'FHSFET1P243J', 1, 0, 'processing', '2026-03-26 19:52:30', '2026-03-26 19:52:30', NULL, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `order_column` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `slug`, `content`, `order_column`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Tutorial', 'tutorials', '<h2>কিভাবে আমাদের ওয়েবসাইটে একাউন্ট খুলবেন?</h2><p>ভিডিও দেখতে ক্লিক করুন- See Video</p><h2>কিভাবে ওয়ালেটে টাকা এড করবেন?</h2><p>ভিডিও দেখতে ক্লিক করুন- See Video</p><h2>কিভাবে ওয়ালেট ব্যবহার করে অর্ডার করবেন?</h2><p>ভিডিও দেখতে ক্লিক করুন- See Video</p><h2>কিভাবে গুগল ব্যাকআপ কোড পাবেন?</h2><p>ভিডিও দেখতে ক্লিক করুন- See Video</p><h2>কিভাবে ফেসবুক ব্যাকআপ কোড পাবেন?</h2><p>ভিডিও দেখতে ক্লিক করুন- See Video</p>', 1, 1, '2024-07-01 09:36:02', '2024-07-03 07:04:28'),
(3, 'Terms And Conditions', 'terms-and-conditions', '<h2>নিয়ম ও শর্তাবলী</h2><h3>পরিচিতিঃ</h3><p>সজন টপআপ এ আপনাকে স্বাগতম। সজন টপআপ দ্বারা পরিচালিত এই সাইট ব্যবহার করার আগে অনুগ্রহ করে এই ব্যবহারকারীর শর্তগুলি পড়ুন। আমরা আমাদের পণ্য বিক্রয়ের উদ্দেশ্যে এই সাইটটি পরিচালনা করি। আপনি যদি আমাদের পণ্যগুলো ক্রয় করতে আগ্রহী হন তবে আমাদের শর্তাবলির সাথে সম্মত হওয়া বাধ্যতামূলক।</p><h3>প্রোডাক্ট বিক্রয়ঃ-</h3><p>সজন টপআপ ওয়েবসাইটে শুধুমাত্র ভার্চুয়াল বা ডিজিটাল পণ্য বিক্রয় করা হয়। এক্ষেত্রে আমরা বিভিন্ন গেমস এর মূদ্রা ক্রয় করতে বিভিন্ন রকম কারেন্সি ব্যবহার করে থাকি যেমন:(BDT/USD/AUD/RS)। এবং সেসব কারেন্সি ব্যবহার করে আমরা ব্যবহারকারীর পছন্দমতো পণ্য তাদের কাছে ভার্চুয়ালি ডেলিভার করে থাকি। এছাড়াও আমরা ব্যবহারকারীর ভার্চুয়াল ওয়ালেটে কারেন্সি ও প্রদান করে থাকি।</p><h3>ডেলিভারির সময়সীমাঃ-</h3><p>সজন টপআপ এর সকল ভার্চুয়াল প্রোডাক্ট অথবা ডিজিটাল প্রোডাক্ট ডেলিভারির সময়সীমা ১-১০ মিনিট। কোনো যান্ত্রিক ত্রুটি অথবা ওয়েবসাইট কর্মকর্তাদের কোনো সমস্যার কারণে ডেলিভারি সময়ে কিছুটা পরিবর্তন আসতে পারে তবে এ পরিবর্তন অবশ্যই ২৪ ঘন্টার বেশি নয়। এককথায় কোনো সমস্যা না থাকলে আমরা ১-১০ মিনিটের মধ্যে অর্ডারগুলো সম্পন্ন করে থাকি।</p><h3>রিটার্ন এবং রিফান্ড নীতিঃ-</h3><p><strong>রিফান্ড নীতি-</strong> ওয়েবসাইটের ওয়ালেটে টাকা এড করার পর সেটি দিয়ে আপনি ওয়েবসাইটের যেকোনো প্রোডাক্ট অর্ডার করতে পারবেন তবে ওয়ালেটের টাকা উত্তোলন করা সম্ভব নয়। আমাদের সিস্টেমে কোনো সমস্যা হওয়ার কারনে যদি আপনার অর্ডার এ ব্যঘাত ঘটে তাহলে আমরা সেই অর্ডারের সম্পূর্ন মূল্য আপনার ওয়েবসাইট ওয়ালেটে রিফান্ড দিয়ে দিবো। এছাড়াও আপনার গেম আইডি অথবা ডিজিটাল প্রোডাক্ট ডেলিভারির আইডি তে যদি কোনো সমস্যা থেকে থাকে এবং উক্ত সমস্যার কারণে যদি আমরা আপনার অর্ডার টি ডেলিভারি না করতে পারি তাহলেও আপনাকে আপনার প্রোডাক্ট এর সম্পূর্ণ মূল্য ওয়েবসাইট ওয়ালেটে রিফান্ড দেওয়া হবে।</p><p><strong>রিটার্ন নীতি-</strong> যেহেতু আমাদের ওয়েবসাইট পুরোপুরি ভার্চুয়াল এবং ডিজিটাল পণ্য বিক্রয় করে থাকে সেহেতু আমাদের কোনো প্রোডাক্ট রিটার্ন নেওয়া সম্ভব নয়। প্রোডাক্ট ডেলিভারির পর সম্পূর্ণ দায়ভার ওয়েবসাইট ব্যবহারকারীদের নেওয়া বাধ্যতামূলক।</p><h3>বিক্রয় পরবর্তী সেবাঃ-</h3><p>সার্ভিস এবং প্রোডাক্ট বিক্রয়ের পর আমরা ব্যবহারকারীদের প্রোডাক্ট সম্পর্কে তথ্য অথবা প্রোডাক্ট এর বিবরণ এবং প্রোডাক্ট ব্যবহার করা সম্পর্কে সহ যতটুকু সম্ভব সেবা দিয়ে থাকি। তবে প্রোডাক্ট বহির্ভূত কোনো সেবা আমরা প্রোডাক্ট বিক্রয়ের পর দিয়ে থাকি না।</p><p><br></p>', 3, 1, '2024-07-03 07:02:56', '2025-12-15 19:51:30'),
(4, 'Return And Refund Policy', 'return-and-refund-policy', '<h3>রিফান্ড পলিসিঃ-</h3><p>ওয়েবসাইটের ওয়ালেটে টাকা এড করার পর সেটি দিয়ে আপনি ওয়েবসাইটের যেকোনো প্রডাক্ট অর্ডার করতে পারবেন তবে ওয়ালেটের টাকা উত্তোলন করা সম্ভব নয়। আমাদের সিস্টেমে কোনো সমস্যা হওয়ার কারনে যদি আপনার অর্ডার এ ব্যঘাত ঘটে তাহলে আমরা সেই অর্ডারের সম্পূর্ন মূল্য আপনার ওয়েবসাইট ওয়ালেটে রিফান্ড দিয়ে দিবো। এছাড়াও আপনার গেম আইডি অথবা ডিজিটাল প্রোডাক্ট ডেলিভারির আইডি তে যদি কোনো সমস্যা থেকে থাকে এবং উক্ত সমস্যার কারণে যদি আমরা আপনার অর্ডার টি ডেলিভারি না করতে পারি তাহলেও আপনাকে আপনার প্রোডাক্ট এর সম্পূর্ণ মূল্য ওয়েবসাইট ওয়ালেটে রিফান্ড দেওয়া হবে।</p><h3>রিটার্ন পলিসিঃ-</h3><p>যেহেতু আমাদের ওয়েবসাইট পুরোপুরি ভার্চুয়াল এবং ডিজিটাল পণ্য বিক্রয় করে থাকে সেহেতু আমাদের কোনো প্রোডাক্ট রিটার্ন নেওয়া সম্ভব নয়। প্রোডাক্ট ডেলিভারির পর সম্পূর্ণ দায়ভার ওয়েবসাইট কাস্টমারের।</p><h3>সার্ভিস এবং প্রোডাক্ট বিক্রয়ের পর সেবাঃ-</h3><p>সার্ভিস এবং প্রোডাক্ট বিক্রয়ের পর আমরা আপনাকে প্রোডাক্ট সম্পর্কে তথ্য অথবা প্রোডাক্ট এর বিবরণ সহ যতটুকু সম্ভব সেবা দিয়ে থাকি। তবে নিয়ম বহির্ভূত কোনো সেবা আমরা প্রোডাক্ট বিক্রয়ের পর দিয়ে থাকি না।</p><p><br></p>', 4, 1, '2024-07-03 07:03:20', '2024-07-03 07:04:28'),
(5, 'Contact Us', 'contact-us', '<h1>Start a Conversation</h1><p><br></p><p><br></p><p>Telegram https://t.me/devXshozon&nbsp;</p><p>No time to wait around? we us usally respond within a few minutes.</p><p><br></p><p><br></p><p>Phone : +880123456789</p><p>we re online right a few now, talk with are team in real time.</p><p><br></p><p>Email : devshozon999@gmail.com</p><p>No time to wait around? we us usally respond within a few hours.</p><p><br></p>', 2, 1, '2024-07-03 07:04:12', '2025-12-15 19:48:27');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('test@gmail.com', '$2y$12$qYSjXEdYs5tw1E5uRscMo.o6n.I1UhKmzD8ySucSAiBltmorf6ciW', '2025-12-20 20:11:39');

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `payment_methods` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `popups`
--

CREATE TABLE `popups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `button_text` varchar(255) DEFAULT NULL,
  `type` enum('once','daily') NOT NULL DEFAULT 'once',
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `popups`
--

INSERT INTO `popups` (`id`, `url`, `content`, `button_text`, `type`, `status`, `created_at`, `updated_at`) VALUES
(4, 'https://t.me/DeveloperSketvia01', '<h3>নতুন ইভেন্ট এবং ফ্রী অফার জানতে টেলিগ্রাম চ্যানেল এ জয়েন করুন !!</h3><p><br></p>', 'ক্লিক করুন', 'once', 1, '2025-10-06 19:03:00', '2026-03-26 18:01:52');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` text NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `type` enum('ingame','topup','voucher','subscription') NOT NULL,
  `percentage` int(11) DEFAULT 0,
  `order_column` int(11) NOT NULL DEFAULT 0,
  `categorie_id` varchar(255) NOT NULL DEFAULT '1',
  `input` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `uid_checker` tinyint(1) NOT NULL DEFAULT 0,
  `has_tutorial` tinyint(1) NOT NULL DEFAULT 0,
  `tutorial_link` varchar(1024) DEFAULT NULL,
  `tutorial_text` varchar(1024) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `slug`, `content`, `type`, `percentage`, `order_column`, `categorie_id`, `input`, `status`, `created_at`, `updated_at`, `uid_checker`, `has_tutorial`, `tutorial_link`, `tutorial_text`) VALUES
(39, 'FF UID TOPUP (BD)', 'ff-uid-topup-bd', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '8', 'Player ID', 1, '2025-10-06 18:12:40', '2025-11-14 17:21:52', 1, 0, NULL, NULL),
(40, 'UNIPIN VOUCHER', 'unipin-voucher', '<p>How To Top Up Diamond With Unipin Voucher BD (UC):<br><br>1. প্রথমে কত ডায়মন্ড নিতে চান সে অনুযায়ী Unipin Voucher পিন সিলেক্ট করুন ।<br>2. পিন পাওয়ার পর shop.garena.my ওয়েবসাইটে যান ।<br>3. Free Fire অপশনে গিয়ে আপনার Player ID দিয়ে লগিন করুন ।<br>4. এরপর Proccess to Payment ক্লিক করে কত ডায়মন্ড টপআপ করতে চান সেটা সিলেক্ট করে পিন দিয়ে Purchase করে নিন ।</p>', 'voucher', 0, 0, '8', 'Enter Video Url', 1, '2025-10-06 19:24:52', '2025-10-06 19:24:52', 0, 0, NULL, NULL),
(41, 'WEEKLY MONTHLY ', 'weekly-monthly', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '8', 'Player ID', 1, '2025-10-06 19:33:37', '2025-12-19 00:51:35', 1, 0, NULL, NULL),
(43, 'EVO ACCESS ', 'evo-access', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '8', 'Player ID', 1, '2025-10-06 19:40:25', '2025-12-19 00:51:48', 1, 0, NULL, NULL),
(44, 'TIKTOK VIEWS', 'tiktok-views', '<p>⦿ অর্ডার করার সময় অবশ্যই সঠিক লিংক দিবেন<br><br>&nbsp;<br><br>⦿ অর্ডার কমপ্লিট হতে ১ ঘন্টা থেকে ৩ ঘন্টা+ সময় বা কিছু ক্ষেত্রে ১-২ দিন সময় লাগতে পারে, তাই অর্ডার রার পর অধৈর্য না হয়ে অপেক্ষা করবেন<br><br>&nbsp;<br><br>⦿ যদি 2 দিনের ভিতরে অর্ডার Complete না হয় তাহলে টেলিগ্রাম সাপোর্ট এ মেসেজ দিবেন সমস্যা সমাধান করে দেওয়া হবে</p>', 'subscription', 0, 0, '13', 'এখানে ভিডিও লিংক বসান', 1, '2025-10-06 19:46:37', '2026-01-12 12:29:28', 0, 0, NULL, NULL),
(45, 'TIKTOK LIKE', 'tiktok-like', '<p>⦿ অর্ডার করার সময় অবশ্যই সঠিক লিংক দিবেন<br><br>&nbsp;<br><br>⦿ অর্ডার কমপ্লিট হতে ১ ঘন্টা থেকে ৩ ঘন্টা+ সময় বা কিছু ক্ষেত্রে ১-২ দিন সময় লাগতে পারে, তাই অর্ডার রার পর অধৈর্য না হয়ে অপেক্ষা করবেন<br><br>&nbsp;<br><br>⦿ যদি 2 দিনের ভিতরে অর্ডার Complete না হয় তাহলে টেলিগ্রাম সাপোর্ট এ মেসেজ দিবেন সমস্যা সমাধান করে দেওয়া হবে</p>', 'subscription', 0, 0, '13', 'এখানে ভিডিও লিংক বসান', 1, '2025-10-06 19:50:51', '2026-01-12 12:30:23', 0, 0, NULL, NULL),
(46, 'TIKTOK FOLLOWERS', 'tiktok-followers', '<p>⦿ অর্ডার করার সময় অবশ্যই সঠিক লিংক দিবেন<br><br>&nbsp;<br><br>⦿ অর্ডার কমপ্লিট হতে ১ ঘন্টা থেকে ৩ ঘন্টা+ সময় বা কিছু ক্ষেত্রে ১-২ দিন সময় লাগতে পারে, তাই অর্ডার রার পর অধৈর্য না হয়ে অপেক্ষা করবেন<br><br>&nbsp;<br><br>⦿ যদি 2 দিনের ভিতরে অর্ডার Complete না হয় তাহলে টেলিগ্রাম সাপোর্ট এ মেসেজ দিবেন সমস্যা সমাধান করে দেওয়া হবে</p>', 'subscription', 0, 0, '13', 'টিকটক আইডি লিংক বসান', 1, '2025-10-06 19:54:12', '2026-01-12 12:31:21', 0, 0, NULL, NULL),
(47, 'TELEGRAM MEMBERS', 'telegram-members', '<p>⦿ অর্ডার করার সময় অবশ্যই সঠিক লিংক দিবেন<br><br>&nbsp;<br><br>⦿ অর্ডার কমপ্লিট হতে ১ ঘন্টা থেকে ৩ ঘন্টা+ সময় বা কিছু ক্ষেত্রে ১-২ দিন সময় লাগতে পারে, তাই অর্ডার রার পর অধৈর্য না হয়ে অপেক্ষা করবেন<br><br>&nbsp;<br><br>⦿ যদি 2 দিনের ভিতরে অর্ডার Complete না হয় তাহলে টেলিগ্রাম সাপোর্ট এ মেসেজ দিবেন সমস্যা সমাধান করে দেওয়া হবে</p>', 'subscription', 0, 0, '13', 'এখানে আপনার গ্রুপ/চ্যানেল লিংক দিন', 1, '2025-10-06 20:04:25', '2026-01-12 12:32:16', 0, 0, NULL, NULL),
(48, 'FB VIDEO VIEWS', 'fb-video-views', '<p>⦿ অর্ডার করার সময় অবশ্যই সঠিক লিংক দিবেন<br><br>&nbsp;<br><br>⦿ অর্ডার কমপ্লিট হতে ১ ঘন্টা থেকে ৩ ঘন্টা+ সময় বা কিছু ক্ষেত্রে ১-২ দিন সময় লাগতে পারে, তাই অর্ডার রার পর অধৈর্য না হয়ে অপেক্ষা করবেন<br><br>&nbsp;<br><br>⦿ যদি 2 দিনের ভিতরে অর্ডার Complete না হয় তাহলে টেলিগ্রাম সাপোর্ট এ মেসেজ দিবেন সমস্যা সমাধান করে দেওয়া হবে</p>', 'subscription', 0, 0, '13', 'এখানে ভিডিও লিংক বসান', 1, '2025-10-06 20:10:29', '2026-01-12 12:33:26', 0, 0, NULL, NULL),
(54, 'LEVEL UP PASS', 'level-up-pass', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '8', 'Enter Video Url', 0, '2025-12-19 00:40:03', '2026-03-26 17:45:22', 1, 0, NULL, NULL),
(55, 'FREE FIRE LIKE', 'free-fire-like', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p><p><br></p><p><br></p>', 'topup', 0, 0, '8', 'Enter Video Url', 0, '2025-12-20 19:54:54', '2026-03-26 17:45:42', 1, 0, NULL, NULL),
(56, 'YouTube Premium', 'youtube-premium', '<p>.</p>', 'subscription', 0, 0, '13', 'Enter Your Gmail', 1, '2026-01-12 12:35:24', '2026-01-12 12:41:00', 0, 0, NULL, NULL),
(58, 'WEEKLY OFFER', 'weekly-offer', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '14', 'Enter Video Url', 1, '2026-01-13 08:06:27', '2026-01-13 08:06:27', 1, 0, NULL, NULL),
(59, 'MONTHLY OFFER', 'monthly-offer', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '14', 'Enter Video Url', 1, '2026-01-13 08:07:18', '2026-01-13 08:07:18', 1, 0, NULL, NULL),
(60, 'FREE 25 DIAMOND', 'free-25-diamond', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '14', 'Enter Video Url', 1, '2026-01-13 08:08:34', '2026-01-13 08:08:34', 1, 0, NULL, NULL),
(61, 'WEEKLY LITE BD', 'weekly-lite-bd', '<p>⦿ শুধুমাত্র Bangladesh সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '8', 'Enter Video Url', 1, '2026-01-13 08:11:14', '2026-01-13 08:12:13', 1, 0, NULL, NULL),
(62, 'INDONESIA TOPUP', 'indonesia-topup', '<p>⦿ শুধুমাত্র INDONESIA সার্ভারে ID Code দিয়ে টপ আপ হবে।<br><br>⦿ Player ID Code ভুল দিয়ে Diamond না পেলে আমাদের কর্তৃপক্ষ দায়ী নয়।<br><br>⦿ Order কমপ্লিট হওয়ার পরেও আইডিতে ডাইমন্ড না গেলে সাপোর্টে মেসেজ দিন।<br><br>⦿ অর্ডার Cancel হলে কি কারণে তা Cancel হয়েছে তা অর্ডার হিস্টোরিতে দেওয়া থাকে অনুগ্রহ পুর্বক দেখে পুনরায় সঠিক তথ্য দিয়ে অর্ডার করবেন ।</p>', 'topup', 0, 0, '8', 'Enter Video Url', 1, '2026-01-13 08:13:32', '2026-01-13 08:13:32', 0, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `locked` tinyint(1) NOT NULL DEFAULT 0,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`payload`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `group`, `name`, `locked`, `payload`, `created_at`, `updated_at`) VALUES
(1, 'general', 'site_name', 0, '\"EXTRA TOPUP\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(2, 'general', 'site_title', 0, '\"EXTRA TOPUP\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(3, 'general', 'home_title', 0, '\"Home - EXTRA TOPUP\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(4, 'general', 'paginate_per_page', 0, '20', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(5, 'general', 'logo', 0, '\"settings\\/01KMNPN4FGVPNVAVVGW68589VH.png\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(6, 'general', 'favicon', 0, '\"settings\\/01KMNP1C1W95Y63R1RP6J9MYXT.png\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(7, 'general', 'add_money_video_link', 0, '\"https:\\/\\/youtu.be\\/1MmP0vDFyTQ?si=5SuSvMHs4nbomPf0\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(8, 'general', 'backup_code_video_link', 0, '\"https:\\/\\/youtu.be\\/1MmP0vDFyTQ?si=5SuSvMHs4nbomPf0\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(9, 'general', 'tutorial_video_link', 0, '\"https:\\/\\/youtu.be\\/1MmP0vDFyTQ?si=5SuSvMHs4nbomPf0\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(10, 'general', 'google_client_id', 0, '\"########\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(11, 'general', 'google_client_secret', 0, '\"########\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(12, 'general', 'header_tags', 0, '\"  <style>\\n.pwa-install-bar {\\n  position: fixed;\\n  left: 16px;\\n  right: 16px;\\n  bottom: 70px;\\n  background: var(--theme-color, #1D93BF);\\n  border-radius: 8px;\\n  padding: 10px 16px;\\n  display: none;\\n  justify-content: space-between;\\n  align-items: center;\\n  flex-direction: row; \\n  z-index: 9999;\\n  box-shadow: 0 8px 18px rgba(0,0,0,0.25);\\n}\\n.pwa-install-bar button {\\n  background: white;\\n  border: none;\\n  border-radius: 6px;\\n  padding: 6px 12px;\\n  font-weight: 600;\\n  font-size: 13px;\\n  cursor: pointer;\\n}\\n.pwa-install-bar svg {\\n  width: 22px;\\n  height: 22px;\\n}\\n.mobile-layout {\\n  display: flex;\\n  align-items: center;\\n  justify-content: space-between;\\n  width: 100%;\\n}\\n.mobile-left {\\n  display: flex;\\n  align-items: center;\\n  gap: 8px;\\n}\\n#closeInstall {\\n  color: white;\\n  font-size: 18px;\\n  cursor: pointer;\\n}\\n@media (min-width: 768px) {\\n  .pwa-install-bar {\\n    left: auto;\\n    right: 20px;\\n    bottom: 20px;\\n    width: 260px;\\n    flex-direction: column;\\n    align-items: flex-start;\\n    padding: 16px;\\n    border-radius: 10px;\\n    color: white;\\n  }\\n  .mobile-layout { display: none; }\\n  .desktop-layout {\\n    display: flex !important;\\n    flex-direction: column;\\n    align-items: flex-start;\\n    width: 100%;\\n  }\\n  .pwa-install-bar strong {\\n    font-size: 16px;\\n    color: #fff;\\n  }\\n  .pwa-install-bar p {\\n    font-size: 13px;\\n    color: #fff;\\n    margin: 6px 0 10px;\\n  }\\n  .pwa-install-bar button {\\n    width: 100%;\\n    background: white;\\n    color: var(--theme-color, #1D93BF);\\n    font-weight: 600;\\n    border-radius: 6px;\\n    padding: 8px;\\n    display: flex;\\n    align-items: center;\\n    justify-content: center;\\n    gap: 6px;\\n  }\\n  #closeInstall {\\n    position: absolute;\\n    top: 8px;\\n    right: 10px;\\n    color: white;\\n  }\\n}\\n.desktop-layout { display: none; }\\n<\\/style>\\n\\n<div class=\\\"pwa-install-bar\\\" id=\\\"pwaBar\\\">\\n  <div class=\\\"mobile-layout\\\">\\n    <div class=\\\"mobile-left\\\">\\n      <svg width=\\\"24\\\" height=\\\"24\\\" viewBox=\\\"0 0 24 24\\\" fill=\\\"none\\\">\\n        <path d=\\\"M12 5v10\\\" stroke=\\\"white\\\" stroke-width=\\\"2\\\" stroke-linecap=\\\"round\\\" stroke-linejoin=\\\"round\\\"\\/>\\n        <path d=\\\"M8 11l4 4 4-4\\\" stroke=\\\"white\\\" stroke-width=\\\"2\\\" stroke-linecap=\\\"round\\\" stroke-linejoin=\\\"round\\\"\\/>\\n        <path d=\\\"M5 19h14\\\" stroke=\\\"white\\\" stroke-width=\\\"2\\\" stroke-linecap=\\\"round\\\"\\/>\\n      <\\/svg>\\n      <span style=\\\"color:white;font-weight:600;\\\">Install App<\\/span>\\n    <\\/div>\\n    <div class=\\\"mobile-right\\\" style=\\\"display:flex;align-items:center;gap:8px;\\\">\\n      <button id=\\\"installBtn\\\">Install<\\/button>\\n      <span id=\\\"closeInstall\\\">&times;<\\/span>\\n    <\\/div>\\n  <\\/div>\\n\\n  <div class=\\\"desktop-layout\\\">\\n    <span id=\\\"closeInstall\\\">&times;<\\/span>\\n    <strong>Install App<\\/strong>\\n    <p>Install our app for a better experience<\\/p>\\n    <button id=\\\"installBtn\\\">\\n      <svg width=\\\"24\\\" height=\\\"24\\\" viewBox=\\\"0 0 24 24\\\" fill=\\\"none\\\">\\n        <path d=\\\"M12 5v10\\\" stroke=\\\"var(--theme-color, #1D93BF)\\\" stroke-width=\\\"2\\\" stroke-linecap=\\\"round\\\" stroke-linejoin=\\\"round\\\"\\/>\\n        <path d=\\\"M8 11l4 4 4-4\\\" stroke=\\\"var(--theme-color, #1D93BF)\\\" stroke-width=\\\"2\\\" stroke-linecap=\\\"round\\\" stroke-linejoin=\\\"round\\\"\\/>\\n        <path d=\\\"M5 19h14\\\" stroke=\\\"var(--theme-color, #1D93BF)\\\" stroke-width=\\\"2\\\" stroke-linecap=\\\"round\\\"\\/>\\n      <\\/svg>\\n      Install Now\\n    <\\/button>\\n  <\\/div>\\n<\\/div>\\n\\n<script>\\nlet deferredPrompt;\\nconst pwaBar = document.getElementById(\'pwaBar\');\\nconst installBtns = document.querySelectorAll(\'#installBtn\');\\nconst closeBtns = document.querySelectorAll(\'#closeInstall\');\\n\\nfunction showPwaBar() {\\n  const lastClosed = localStorage.getItem(\'pwaLastClosed\');\\n  if (lastClosed && Date.now() - parseInt(lastClosed) < 60000) return;\\n  pwaBar.style.display = \'flex\';\\n}\\n\\nwindow.addEventListener(\'beforeinstallprompt\', (e) => {\\n  e.preventDefault();\\n  deferredPrompt = e;\\n  setTimeout(showPwaBar, 1000);\\n});\\n\\ninstallBtns.forEach(btn => {\\n  btn.addEventListener(\'click\', async () => {\\n    if (deferredPrompt) {\\n      deferredPrompt.prompt();\\n      const { outcome } = await deferredPrompt.userChoice;\\n      deferredPrompt = null;\\n      pwaBar.style.display = \'none\';\\n    }\\n  });\\n});\\n\\ncloseBtns.forEach(btn => btn.addEventListener(\'click\', () => {\\n  pwaBar.style.display = \'none\';\\n  localStorage.setItem(\'pwaLastClosed\', Date.now());\\n}));\\n<\\/script>\\n            \"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(13, 'general', 'footer_js', 0, 'null', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(14, 'general', 'wallet', 0, 'true', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(15, 'general', 'smtp_from_address', 0, '\"info@devsketvia.com\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(16, 'general', 'smtp_host', 0, '\"mail.devsketvia.com\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(17, 'general', 'smtp_port', 0, '\"465\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(18, 'general', 'smtp_username', 0, '\"info@devsketvia.com\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(19, 'general', 'smtp_password', 0, '\"devsketvia\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(20, 'general', 'uddoktapay_api_key', 0, '\"#############\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(21, 'general', 'uddoktapay_api_url', 0, '\"#############\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(22, 'general', 'uddoktapay_min_amount', 0, '10', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(23, 'general', 'uddoktapay_max_amount', 0, '10000', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(24, 'general', 'facebook_link', 0, '\"https:\\/\\/t.me\\/DeveloperSketvia01\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(25, 'general', 'youtube_link', 0, '\"https:\\/\\/t.me\\/DeveloperSketvia01\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(26, 'general', 'messenger_link', 0, '\"https:\\/\\/t.me\\/DeveloperSketvia01\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(27, 'general', 'whatsapp_number', 0, '\"01797488769\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(28, 'general', 'support_number', 0, '\"01797488769\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(29, 'general', 'email_address', 0, '\"developersketvia@gmail.com\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(30, 'general', 'support_time', 0, '\"9AM - 10PM\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(31, 'general', 'background_image', 0, 'true', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(32, 'general', 'footer_menu', 0, 'true', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(33, 'general', 'theme_color', 0, '\"#0081FF\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(34, 'general', 'logo_color', 0, '\"#0081FF\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(35, 'general', 'background_color', 0, '\"#f8f9fc\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(36, 'general', 'font_color', 0, '\"#000000\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(37, 'general', 'navigation_background_color', 0, '\"rgba(255, 255, 255, 0.3)\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(38, 'general', 'navigation_font_color', 0, '\"#000000\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(39, 'general', 'footer_color', 0, '\"#003980\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(40, 'general', 'footer_font_color', 0, '\"#ffffff\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(41, 'general', 'content_box_color', 0, '\"#ffffff\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(42, 'general', 'notice_background_color', 0, '\"#0081FF\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(43, 'general', 'notice_font_color', 0, '\"#ffffff\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(44, 'general', 'seo_description', 0, '\"EXTRA TOPUP \\u2013 Fast, secure & trusted Free Fire Diamond Top Up in Bangladesh. Get instant delivery, cheap prices, special offers and 24\\/7 support only at EXTRA TOPUP\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(45, 'general', 'seo_keywords', 0, '\"free fire diamond top up,free fire top up bd,ff top up bd,free fire diamond buy bd,cheap ff diamond top up,free fire top up offer bd,instant ff diamond top up,trusted ff top up site bd,free fire diamond shop bd,ff diamond bd,garena free fire top up bd,free fire diamond recharge,free fire recharge bd,ff diamond buy online,free fire top up website bd,free fire diamond low price,ff diamond top up offer,free fire top up safe site,bd free fire diamond,cheapest ff top up bd,instant delivery free fire top up,ff top up trusted site,24\\/7 free fire top up bd,free fire diamond bonus bd,ff diamond top up Bangladesh,best free fire top up site in Bangladesh,how to buy free fire diamond in bd,cheap free fire diamond top up Bangladesh,fastest free fire diamond delivery bd,trusted free fire top up website bd,buy ff diamond with bkash nagad rocket,free fire top up bkash payment,bangladesh free fire diamond low price,free fire top up online bd 24 hours,free fire diamond offer today bd\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(46, 'general', 'fb_og_image', 0, '\"settings\\/01KMNPB21N2SRT40WB593B87MQ.png\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(47, 'general', 'twitter_og_image', 0, '\"settings\\/01KMNPB21RKYJRSCGMX9MT3KWE.png\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(48, 'general', 'enable_notice', 0, 'true', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(49, 'general', 'notice_title', 0, '\"Notice\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(50, 'general', 'notice_content', 0, '\"\\u200c\\u0986\\u09ae\\u09be\\u09a6\\u09c7\\u09b0 \\u09b8\\u09be\\u09b0\\u09cd\\u09ad\\u09bf\\u09b8 \\u09e8\\u09ea \\u0998\\u09a8\\u09cd\\u099f\\u09be \\u0996\\u09cb\\u09b2\\u09be \\u09a5\\u09be\\u0995\\u09c7\\u0964 \\u0986\\u09aa\\u09a8\\u09be\\u09b0\\u09be \\u09b0\\u09be\\u09a4-\\u09a6\\u09bf\\u09a8 \\u09e8\\u09ea \\u0998\\u09a8\\u09cd\\u099f\\u09be \\u09e7 \\u09ae\\u09bf\\u09a8\\u09bf\\u099f\\u09c7\\u09b0 \\u09ae\\u09a7\\u09cd\\u09af\\u09c7 \\u0985\\u09b0\\u09cd\\u09a1\\u09be\\u09b0 \\u0995\\u09ae\\u09aa\\u09cd\\u09b2\\u09bf\\u099f \\u09aa\\u09c7\\u09df\\u09c7 \\u09af\\u09be\\u09ac\\u09c7\\u09a8\\u0964 \\u09af\\u09c7\\u0995\\u09cb\\u09a8\\u09cb \\u09b8\\u09ae\\u09b8\\u09cd\\u09af\\u09be\\u09df \\u09b9\\u09b2\\u09c7 \\u0986\\u09ae\\u09be\\u09a6\\u09c7\\u09b0 \\u09b9\\u09cb\\u09af\\u09bc\\u09be\\u099f\\u09b8\\u0985\\u09cd\\u09af\\u09be\\u09aa-\\u098f \\u09ae\\u09c7\\u09b8\\u09c7\\u099c \\u09a6\\u09bf\\u09a8\\u0964 \"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(51, 'general', 'base_currency', 0, '\"BDT\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(52, 'general', 'currency_symbol', 0, '\"\\u09f3\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(53, 'general', 'enable_pwa', 0, 'true', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(54, 'general', 'pwa_icon', 0, '\"settings\\/01KMNPDX3TYMF9ESGWP27PZ0EQ.png\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(55, 'general', 'enable_uid_checker', 0, 'true', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(56, 'general', 'enable_auto_topup', 0, 'true', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(57, 'general', 'topup_provider', 0, '\"FreeFire\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(58, 'general', 'free_fire_server_url', 0, '\"http:\\/\\/devsketvia.xyz\\/api\\/process-topup\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(59, 'general', 'free_fire_server_api_key', 0, '\"#############\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(60, 'general', 'version', 0, '\"1.1.4\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(8430, 'general', 'telegram_bot_token', 0, '\"#############\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37'),
(8431, 'general', 'telegram_chat_id', 0, '\"#############\"', '2024-06-30 17:25:57', '2026-03-26 18:31:37');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `order_column` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `url`, `order_column`, `status`, `created_at`, `updated_at`) VALUES
(16, 'https://t.me/DeveloperSketvia01', 0, 1, '2026-01-13 07:42:44', '2026-03-26 17:58:16');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `deposit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `payment_method` varchar(55) NOT NULL,
  `transaction_id` varchar(55) NOT NULL,
  `trx_type` enum('+','-') NOT NULL DEFAULT '-',
  `remarks` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `order_id`, `deposit_id`, `amount`, `payment_method`, `transaction_id`, `trx_type`, `remarks`, `created_at`, `updated_at`) VALUES
(140, 3997, 20000, NULL, 38.00, 'wallet', 'GPGPADK3OR2D', '-', 'Product is being purchased using the wallet, Order ID: 20000', '2026-03-26 19:50:53', '2026-03-26 19:50:53'),
(141, 3997, 20001, NULL, 750.00, 'wallet', 'OXKXMJWH13UK', '-', 'Product is being purchased using the wallet, Order ID: 20001', '2026-03-26 19:51:19', '2026-03-26 19:51:19'),
(142, 3997, 20002, NULL, 1140.00, 'wallet', 'FN3551X1SKQ6', '-', 'Product is being purchased using the wallet, Order ID: 20002', '2026-03-26 19:52:30', '2026-03-26 19:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `balance` decimal(16,2) NOT NULL DEFAULT 0.00,
  `password` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `gauth_id` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `is_reseller` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `role`, `balance`, `password`, `email_verified_at`, `gauth_id`, `remember_token`, `is_reseller`, `status`, `created_at`, `updated_at`) VALUES
(3997, 'Shafin Chowdhury', 'muhammadashfaqbusiness@gmail.com', '01797488769', 'admin', 8071.00, '$2y$12$KDUxBfnKrNvH1LV3uCZ8I.h3PNPxUdxsBd39Gj3K7mxX7kCdfRUby', NULL, NULL, NULL, 0, 1, '2026-03-26 17:37:49', '2026-03-26 19:52:30');

-- --------------------------------------------------------

--
-- Table structure for table `variations`
--

CREATE TABLE `variations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `price` decimal(16,2) NOT NULL DEFAULT 0.00,
  `stock` int(11) NOT NULL DEFAULT 0,
  `automatic` tinyint(4) NOT NULL DEFAULT 0,
  `provider` varchar(255) DEFAULT NULL,
  `provider_product_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `buy_rate` decimal(16,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `variations`
--

INSERT INTO `variations` (`id`, `product_id`, `title`, `price`, `stock`, `automatic`, `provider`, `provider_product_id`, `created_at`, `updated_at`, `buy_rate`) VALUES
(256, 39, '50 Diamond', 38.00, 989, 1, 'FreeFire', '0', '2025-10-06 18:15:29', '2026-03-26 19:50:53', 38.00),
(258, 39, '240 Diamond', 155.00, 1000, 0, NULL, NULL, '2025-10-06 18:17:28', '2025-10-06 18:17:28', 155.00),
(259, 39, '355 Diamond', 230.00, 1000, 0, NULL, NULL, '2025-10-06 18:19:14', '2025-10-06 18:19:14', 230.00),
(260, 39, '480 Diamond', 302.00, 1000, 0, NULL, NULL, '2025-10-06 18:19:48', '2025-10-06 18:19:48', 302.00),
(261, 39, '610 Diamond', 385.00, 100, 0, NULL, NULL, '2025-10-06 18:53:22', '2025-10-06 18:53:22', 385.00),
(262, 39, '850 Diamond', 535.00, 1000, 0, NULL, NULL, '2025-10-06 18:53:59', '2025-10-06 18:53:59', 535.00),
(263, 39, '1090 Diamond', 692.00, 1000, 0, NULL, NULL, '2025-10-06 18:54:36', '2025-10-06 18:54:36', 692.00),
(264, 39, '1240 Diamond', 762.00, 999, 0, NULL, NULL, '2025-10-06 18:55:14', '2025-12-17 19:46:03', 762.00),
(265, 39, '1850 Diamond', 1140.00, 999, 0, NULL, NULL, '2025-10-06 18:55:37', '2026-03-26 19:52:30', 1140.00),
(266, 39, '2530 Diamond', 1525.00, 1000, 0, NULL, NULL, '2025-10-06 18:56:01', '2025-10-06 18:56:01', 1525.00),
(267, 39, '5060 Diamond', 3040.00, 1000, 0, NULL, NULL, '2025-10-06 18:56:21', '2025-10-06 18:56:21', 3040.00),
(268, 39, '10120 Diamond', 6070.00, 1000, 0, NULL, NULL, '2025-10-06 18:56:48', '2025-10-06 18:56:48', 6070.00),
(269, 39, 'Weekly', 155.00, 100, 0, NULL, NULL, '2025-10-06 18:57:22', '2025-10-06 18:57:22', 155.00),
(270, 39, 'Monthly', 750.00, 999, 0, NULL, NULL, '2025-10-06 18:57:40', '2025-12-15 23:27:01', 750.00),
(271, 40, '25 Diamond Code', 22.00, 197, 0, NULL, NULL, '2025-10-06 19:25:52', '2026-01-12 13:35:31', 22.00),
(272, 40, '50 Diamond Code', 40.00, 200, 0, NULL, NULL, '2025-10-06 19:26:27', '2025-10-06 19:26:27', 40.00),
(274, 40, '240 Diamond Code', 150.00, 200, 0, NULL, NULL, '2025-10-06 19:27:25', '2025-10-06 19:27:25', 150.00),
(275, 40, '610 Diamond Code', 380.00, 200, 0, NULL, NULL, '2025-10-06 19:27:49', '2025-10-06 19:27:49', 380.00),
(276, 40, '1240 Diamond Code', 750.00, 200, 0, NULL, NULL, '2025-10-06 19:28:12', '2025-10-06 19:28:12', 750.00),
(277, 40, '2530 Diamond Code', 1520.00, 200, 0, NULL, NULL, '2025-10-06 19:28:36', '2025-10-06 19:28:36', 1520.00),
(278, 40, 'Weekly Code', 152.00, 200, 0, NULL, NULL, '2025-10-06 19:28:58', '2025-10-06 19:28:58', 152.00),
(279, 40, 'Monthly Code', 750.00, 200, 0, NULL, NULL, '2025-10-06 19:29:16', '2025-10-06 19:29:16', 750.00),
(280, 41, '1X WEEKLY', 152.00, 999, 0, NULL, NULL, '2025-10-06 19:34:25', '2025-12-15 19:31:25', 152.00),
(281, 41, '1X MONTHLY ', 750.00, 999, 0, NULL, NULL, '2025-10-06 19:34:42', '2026-03-26 19:51:19', 750.00),
(283, 43, '3 DAYS', 70.00, 299, 0, NULL, NULL, '2025-10-06 19:41:03', '2025-12-17 16:39:27', 70.00),
(284, 43, '7 DAYS', 100.00, 300, 0, NULL, NULL, '2025-10-06 19:41:34', '2025-10-06 19:41:34', 100.00),
(285, 43, '30 DAYS', 300.00, 300, 0, NULL, NULL, '2025-10-06 19:41:54', '2025-10-06 19:41:54', 300.00),
(286, 44, '10 VIEWS', 15.00, 10000, 0, NULL, NULL, '2025-10-06 19:47:46', '2025-10-06 19:47:46', 15.00),
(287, 44, '50K VIEWS', 75.00, 10000, 0, NULL, NULL, '2025-10-06 19:48:53', '2025-10-06 19:48:53', 75.00),
(288, 45, '1k LIKE', 10.00, 10000, 0, NULL, NULL, '2025-10-06 19:51:56', '2025-10-06 19:51:56', 10.00),
(289, 45, '10K LIKE', 100.00, 10000, 0, NULL, NULL, '2025-10-06 19:52:14', '2025-10-06 19:52:14', 100.00),
(290, 46, '100 FOLLOWERS', 60.00, 9999, 0, NULL, NULL, '2025-10-06 19:56:32', '2025-10-06 19:58:07', 60.00),
(291, 46, '200 FOLLOWERS', 110.00, 10000, 0, NULL, NULL, '2025-10-06 19:56:50', '2025-10-06 19:56:50', 110.00),
(292, 47, '100 MEMBERS', 50.00, 9999, 0, NULL, NULL, '2025-10-06 20:05:23', '2026-01-12 13:04:43', 50.00),
(293, 47, '500 MEMBERS', 200.00, 10000, 0, NULL, NULL, '2025-10-06 20:05:54', '2025-10-06 20:05:54', 200.00),
(294, 48, '2K VIEWS', 40.00, 10000, 0, NULL, NULL, '2025-10-06 20:11:32', '2025-10-06 20:11:32', 40.00),
(295, 48, '5K VIEWS', 90.00, 10000, 0, NULL, NULL, '2025-10-06 20:12:16', '2025-10-06 20:12:16', 90.00),
(300, 39, '25 Diamond ', 25.00, 9998, 1, 'FreeFire', '0', '2025-11-14 11:01:40', '2026-01-12 11:27:21', 25.00),
(302, 54, 'Level Up Package - Level 10 ', 0.00, 998, 1, 'FreeFire', '9', '2025-12-19 00:41:57', '2026-01-12 11:17:45', 0.00),
(303, 54, 'Level Up Package - Level 20 ', 0.00, -1, 1, 'FreeFire', '9', '2025-12-19 00:42:12', '2025-12-19 00:42:12', 0.00),
(304, 54, 'Level Up Package - Level 25 ', 0.00, -1, 1, 'FreeFire', '9', '2025-12-19 00:42:39', '2025-12-19 00:42:39', 0.00),
(305, 54, 'Level Up Pass Full ', 0.00, 999, 1, 'FreeFire', '9', '2025-12-19 00:42:59', '2026-01-12 11:17:11', 0.00),
(306, 55, '100 LIKE', 50.00, 9999, 0, NULL, NULL, '2025-12-20 19:57:06', '2025-12-20 19:57:06', 50.00),
(307, 55, '1 MONTH (6600 LIKE) ', 3500.00, 500, 0, NULL, NULL, '2025-12-20 19:58:26', '2025-12-20 19:58:26', 3500.00),
(308, 56, 'YouTube Premium 1 Month', 40.00, 999, 0, NULL, NULL, '2026-01-12 12:35:44', '2026-01-12 12:35:44', 40.00);

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `visited_at` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `visitors`
--

INSERT INTO `visitors` (`id`, `ip_address`, `visited_at`, `created_at`, `updated_at`) VALUES
(4876, '205.210.31.54', '2026-01-12', '2026-01-12 13:06:55', '2026-01-12 13:06:55'),
(4877, '2404:1c40:444:f2cf:e8de:782a:2f9:9699', '2026-01-12', '2026-01-12 14:42:35', '2026-01-12 14:42:35'),
(4878, '192.178.8.105', '2026-01-12', '2026-01-12 16:10:00', '2026-01-12 16:10:00'),
(4879, '192.178.8.104', '2026-01-12', '2026-01-12 16:10:00', '2026-01-12 16:10:00'),
(4880, '59.152.1.187', '2026-01-13', '2026-01-12 18:20:29', '2026-01-12 18:20:29'),
(4881, '59.152.1.59', '2026-01-13', '2026-01-12 20:26:37', '2026-01-12 20:26:37'),
(4882, '2602:80d:1004::28', '2026-01-13', '2026-01-12 21:53:09', '2026-01-12 21:53:09'),
(4883, '167.94.138.186', '2026-01-13', '2026-01-12 22:24:58', '2026-01-12 22:24:58'),
(4884, '2602:80d:1006::6a', '2026-01-13', '2026-01-12 22:25:04', '2026-01-12 22:25:04'),
(4885, '205.210.31.253', '2026-01-13', '2026-01-12 23:06:12', '2026-01-12 23:06:12'),
(4886, '2a14:7c1::2', '2026-01-13', '2026-01-13 03:46:40', '2026-01-13 03:46:40'),
(4887, '158.69.59.6', '2026-01-13', '2026-01-13 09:01:18', '2026-01-13 09:01:18'),
(4888, '59.152.7.217', '2026-01-14', '2026-01-13 20:35:29', '2026-01-13 20:35:29'),
(4889, '59.152.7.217', '2026-01-14', '2026-01-13 20:35:29', '2026-01-13 20:35:29'),
(4890, '103.169.209.163', '2026-01-14', '2026-01-13 20:40:34', '2026-01-13 20:40:34'),
(4891, '147.185.132.135', '2026-01-14', '2026-01-13 20:40:56', '2026-01-13 20:40:56'),
(4892, '59.152.4.217', '2026-01-14', '2026-01-13 20:57:17', '2026-01-13 20:57:17'),
(4893, '103.31.154.243', '2026-01-14', '2026-01-14 07:42:26', '2026-01-14 07:42:26'),
(4894, '2400:c600:545c:3b0a::1', '2026-01-14', '2026-01-14 07:50:38', '2026-01-14 07:50:38'),
(4895, '203.190.14.157', '2026-01-14', '2026-01-14 09:57:08', '2026-01-14 09:57:08'),
(4896, '103.234.167.5', '2026-01-14', '2026-01-14 09:59:46', '2026-01-14 09:59:46'),
(4897, '103.135.134.175', '2026-01-14', '2026-01-14 10:46:55', '2026-01-14 10:46:55'),
(4898, '59.152.6.152', '2026-01-14', '2026-01-14 12:06:34', '2026-01-14 12:06:34'),
(4899, '116.58.203.181', '2026-01-14', '2026-01-14 12:13:02', '2026-01-14 12:13:02'),
(4900, '103.162.56.132', '2026-01-14', '2026-01-14 12:13:14', '2026-01-14 12:13:14'),
(4901, '103.244.143.169', '2026-01-14', '2026-01-14 12:13:21', '2026-01-14 12:13:21'),
(4902, '59.152.6.98', '2026-01-14', '2026-01-14 13:35:01', '2026-01-14 13:35:01'),
(4903, '116.58.203.2', '2026-01-14', '2026-01-14 13:44:33', '2026-01-14 13:44:33'),
(4904, '103.244.143.172', '2026-01-14', '2026-01-14 15:22:28', '2026-01-14 15:22:28'),
(4905, '59.152.6.26', '2026-01-14', '2026-01-14 16:03:55', '2026-01-14 16:03:55'),
(4906, '203.99.145.202', '2026-01-14', '2026-01-14 16:25:17', '2026-01-14 16:25:17'),
(4907, '106.0.52.76', '2026-01-14', '2026-01-14 16:41:39', '2026-01-14 16:41:39'),
(4908, '2401:1900:1053:a3fd::1', '2026-01-14', '2026-01-14 17:43:01', '2026-01-14 17:43:01'),
(4909, '103.85.157.244', '2026-01-14', '2026-01-14 17:56:42', '2026-01-14 17:56:42'),
(4910, '103.85.157.244', '2026-01-15', '2026-01-14 18:02:56', '2026-01-14 18:02:56'),
(4911, '59.152.3.90', '2026-01-15', '2026-01-14 18:36:36', '2026-01-14 18:36:36'),
(4912, '103.190.204.96', '2026-01-15', '2026-01-14 18:59:47', '2026-01-14 18:59:47'),
(4913, '45.130.203.185', '2026-01-15', '2026-01-14 21:08:47', '2026-01-14 21:08:47'),
(4914, '195.178.110.191', '2026-01-15', '2026-01-15 00:53:15', '2026-01-15 00:53:15'),
(4915, '144.79.224.5', '2026-01-15', '2026-01-15 01:28:46', '2026-01-15 01:28:46'),
(4916, '103.96.71.246', '2026-01-15', '2026-01-15 04:11:59', '2026-01-15 04:11:59'),
(4917, '103.162.56.131', '2026-01-18', '2026-01-17 18:12:41', '2026-01-17 18:12:41'),
(4918, '202.191.122.40', '2026-01-18', '2026-01-17 18:22:13', '2026-01-17 18:22:13'),
(4919, '37.111.245.127', '2026-01-18', '2026-01-17 18:26:19', '2026-01-17 18:26:19'),
(4920, '103.129.238.252', '2026-01-18', '2026-01-17 18:28:20', '2026-01-17 18:28:20'),
(4921, '192.178.8.98', '2026-01-18', '2026-01-17 18:28:45', '2026-01-17 18:28:45'),
(4922, '192.178.8.100', '2026-01-18', '2026-01-17 18:28:45', '2026-01-17 18:28:45'),
(4923, '192.178.8.99', '2026-01-18', '2026-01-17 18:28:46', '2026-01-17 18:28:46'),
(4924, '103.21.42.198', '2026-01-18', '2026-01-17 18:29:00', '2026-01-17 18:29:00'),
(4925, '45.149.132.46', '2026-01-18', '2026-01-17 19:53:11', '2026-01-17 19:53:11'),
(4926, '112.4.101.15', '2026-01-18', '2026-01-17 20:30:10', '2026-01-17 20:30:10'),
(4927, '106.75.101.70', '2026-01-18', '2026-01-17 20:33:09', '2026-01-17 20:33:09'),
(4928, '106.75.14.169', '2026-01-18', '2026-01-17 20:33:47', '2026-01-17 20:33:47'),
(4929, '2a06:98c0:3600::103', '2026-01-18', '2026-01-17 22:01:38', '2026-01-17 22:01:38'),
(4930, '103.244.143.173', '2026-01-18', '2026-01-18 01:42:20', '2026-01-18 01:42:20'),
(4931, '103.155.71.16', '2026-01-18', '2026-01-18 02:37:34', '2026-01-18 02:37:34'),
(4932, '106.0.52.77', '2026-01-18', '2026-01-18 05:36:19', '2026-01-18 05:36:19'),
(4933, '176.53.221.2', '2026-01-18', '2026-01-18 06:25:32', '2026-01-18 06:25:32'),
(4934, '134.209.253.84', '2026-01-18', '2026-01-18 07:11:26', '2026-01-18 07:11:26'),
(4935, '103.105.86.210', '2026-01-18', '2026-01-18 08:57:57', '2026-01-18 08:57:57'),
(4936, '180.153.236.43', '2026-01-18', '2026-01-18 09:04:28', '2026-01-18 09:04:28'),
(4937, '14.128.14.32', '2026-01-18', '2026-01-18 09:05:43', '2026-01-18 09:05:43'),
(4938, '5.133.192.88', '2026-01-18', '2026-01-18 09:13:39', '2026-01-18 09:13:39'),
(4939, '116.58.203.41', '2026-01-18', '2026-01-18 09:15:45', '2026-01-18 09:15:45'),
(4940, '192.178.8.96', '2026-01-18', '2026-01-18 09:27:18', '2026-01-18 09:27:18'),
(4941, '72.14.201.159', '2026-01-18', '2026-01-18 09:27:19', '2026-01-18 09:27:19'),
(4942, '103.240.2.30', '2026-01-18', '2026-01-18 09:35:35', '2026-01-18 09:35:35'),
(4943, '159.65.156.156', '2026-01-18', '2026-01-18 14:19:21', '2026-01-18 14:19:21'),
(4944, '149.57.180.149', '2026-01-18', '2026-01-18 14:53:12', '2026-01-18 14:53:12'),
(4945, '34.125.226.226', '2026-01-18', '2026-01-18 15:15:58', '2026-01-18 15:15:58'),
(4946, '103.162.56.131', '2026-01-19', '2026-01-18 21:13:11', '2026-01-18 21:13:11'),
(4947, '103.157.237.212', '2026-01-19', '2026-01-18 21:35:25', '2026-01-18 21:35:25'),
(4948, '192.168.1.2', '2026-01-19', '2026-01-18 21:35:34', '2026-01-18 21:35:34'),
(4949, '152.53.210.225', '2026-01-19', '2026-01-18 23:56:10', '2026-01-18 23:56:10'),
(4950, '80.66.72.158', '2026-01-19', '2026-01-19 00:14:28', '2026-01-19 00:14:28'),
(4951, '2a06:98c0:3600::103', '2026-01-19', '2026-01-19 00:51:55', '2026-01-19 00:51:55'),
(4952, '66.249.66.192', '2026-01-19', '2026-01-19 06:23:39', '2026-01-19 06:23:39'),
(4953, '157.230.99.60', '2026-01-19', '2026-01-19 08:56:03', '2026-01-19 08:56:03'),
(4954, '104.197.69.115', '2026-01-19', '2026-01-19 09:54:46', '2026-01-19 09:54:46'),
(4955, '43.231.28.143', '2026-01-19', '2026-01-19 10:17:05', '2026-01-19 10:17:05'),
(4956, '45.132.38.167', '2026-01-19', '2026-01-19 13:27:32', '2026-01-19 13:27:32'),
(4957, '195.19.175.179', '2026-01-19', '2026-01-19 13:27:57', '2026-01-19 13:27:57'),
(4958, '45.148.124.134', '2026-01-19', '2026-01-19 13:59:02', '2026-01-19 13:59:02'),
(4959, '167.253.48.36', '2026-01-19', '2026-01-19 13:59:18', '2026-01-19 13:59:18'),
(4960, '176.53.217.13', '2026-01-19', '2026-01-19 14:33:53', '2026-01-19 14:33:53'),
(4961, '45.90.61.222', '2026-01-19', '2026-01-19 14:33:55', '2026-01-19 14:33:55'),
(4962, '176.53.216.215', '2026-01-19', '2026-01-19 15:59:49', '2026-01-19 15:59:49'),
(4963, '13.229.222.218', '2026-01-19', '2026-01-19 17:32:06', '2026-01-19 17:32:06'),
(4964, '154.211.10.136', '2026-01-19', '2026-01-19 17:47:52', '2026-01-19 17:47:52'),
(4965, '136.117.42.33', '2026-01-20', '2026-01-19 18:58:39', '2026-01-19 18:58:39'),
(4966, '192.178.8.96', '2026-01-20', '2026-01-19 20:14:31', '2026-01-19 20:14:31'),
(4967, '162.120.184.35', '2026-01-20', '2026-01-19 20:14:31', '2026-01-19 20:14:31'),
(4968, '193.186.4.159', '2026-01-20', '2026-01-19 20:19:01', '2026-01-19 20:19:01'),
(4969, '2a06:98c0:3600::103', '2026-01-20', '2026-01-20 00:24:53', '2026-01-20 00:24:53'),
(4970, '151.245.206.94', '2026-01-20', '2026-01-20 03:25:00', '2026-01-20 03:25:00'),
(4971, '192.168.1.2', '2026-01-20', '2026-01-20 03:30:53', '2026-01-20 03:30:53'),
(4972, '171.11.121.31', '2026-01-20', '2026-01-20 05:18:12', '2026-01-20 05:18:12'),
(4973, '14.128.14.32', '2026-01-20', '2026-01-20 09:00:12', '2026-01-20 09:00:12'),
(4974, '103.118.77.53', '2026-01-20', '2026-01-20 09:06:47', '2026-01-20 09:06:47'),
(4975, '142.93.215.228', '2026-01-20', '2026-01-20 12:38:48', '2026-01-20 12:38:48'),
(4976, '59.152.7.171', '2026-01-20', '2026-01-20 12:47:45', '2026-01-20 12:47:45'),
(4977, '3.16.108.157', '2026-01-20', '2026-01-20 16:04:25', '2026-01-20 16:04:25'),
(4978, '66.249.66.193', '2026-01-20', '2026-01-20 16:05:07', '2026-01-20 16:05:07'),
(4979, '185.175.208.27', '2026-01-20', '2026-01-20 16:21:52', '2026-01-20 16:21:52'),
(4980, '23.27.145.174', '2026-01-20', '2026-01-20 16:38:13', '2026-01-20 16:38:13'),
(4981, '46.228.199.158', '2026-01-21', '2026-01-20 21:50:24', '2026-01-20 21:50:24'),
(4982, '120.82.85.189', '2026-01-21', '2026-01-21 01:47:22', '2026-01-21 01:47:22'),
(4983, '203.190.14.157', '2026-01-21', '2026-01-21 02:55:53', '2026-01-21 02:55:53'),
(4984, '192.168.1.2', '2026-01-21', '2026-01-21 03:31:33', '2026-01-21 03:31:33'),
(4985, '2a06:98c0:3600::103', '2026-01-21', '2026-01-21 03:37:33', '2026-01-21 03:37:33'),
(4986, '165.22.79.105', '2026-01-21', '2026-01-21 04:15:36', '2026-01-21 04:15:36'),
(4987, '192.178.8.104', '2026-01-21', '2026-01-21 04:40:57', '2026-01-21 04:40:57'),
(4988, '72.14.201.130', '2026-01-21', '2026-01-21 04:40:57', '2026-01-21 04:40:57'),
(4989, '66.249.66.73', '2026-01-21', '2026-01-21 06:19:17', '2026-01-21 06:19:17'),
(4990, '89.104.100.197', '2026-01-21', '2026-01-21 06:47:48', '2026-01-21 06:47:48'),
(4991, '176.53.220.0', '2026-01-21', '2026-01-21 06:47:52', '2026-01-21 06:47:52'),
(4992, '192.36.109.83', '2026-01-21', '2026-01-21 07:36:11', '2026-01-21 07:36:11'),
(4993, '106.0.52.78', '2026-01-21', '2026-01-21 07:45:57', '2026-01-21 07:45:57'),
(4994, '66.102.6.9', '2026-01-21', '2026-01-21 07:46:02', '2026-01-21 07:46:02'),
(4995, '66.102.6.8', '2026-01-21', '2026-01-21 07:46:03', '2026-01-21 07:46:03'),
(4996, '103.134.243.111', '2026-01-21', '2026-01-21 07:57:56', '2026-01-21 07:57:56'),
(4997, '14.128.14.32', '2026-01-21', '2026-01-21 09:00:13', '2026-01-21 09:00:13'),
(4998, '14.128.14.6', '2026-01-21', '2026-01-21 09:04:45', '2026-01-21 09:04:45'),
(4999, '202.173.122.5', '2026-01-21', '2026-01-21 09:07:32', '2026-01-21 09:07:32'),
(5000, '45.118.245.70', '2026-01-21', '2026-01-21 09:08:03', '2026-01-21 09:08:03'),
(5001, '163.53.140.70', '2026-01-21', '2026-01-21 09:08:05', '2026-01-21 09:08:05'),
(5002, '103.15.42.196', '2026-01-21', '2026-01-21 09:08:52', '2026-01-21 09:08:52'),
(5003, '103.162.56.131', '2026-01-21', '2026-01-21 09:55:15', '2026-01-21 09:55:15'),
(5004, '220.247.129.240', '2026-01-21', '2026-01-21 09:59:25', '2026-01-21 09:59:25'),
(5005, '186.82.87.93', '2026-01-21', '2026-01-21 10:13:32', '2026-01-21 10:13:32'),
(5006, '59.152.7.65', '2026-01-21', '2026-01-21 10:58:47', '2026-01-21 10:58:47'),
(5007, '37.111.223.81', '2026-03-27', '2026-03-26 18:00:18', '2026-03-26 18:00:18'),
(5008, '195.178.110.65', '2026-03-27', '2026-03-26 19:13:18', '2026-03-26 19:13:18'),
(5009, '46.101.247.127', '2026-03-27', '2026-03-26 19:29:03', '2026-03-26 19:29:03'),
(5010, '13.235.60.149', '2026-03-27', '2026-03-26 19:40:47', '2026-03-26 19:40:47');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `variation_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `code` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `transaction_id` varchar(55) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `variation_id`, `order_id`, `code`, `status`, `created_at`, `updated_at`, `transaction_id`) VALUES
(143, 271, 192, '[\"DEVSHO_TOP\"]', 1, '2025-10-06 19:30:03', '2026-01-12 13:59:36', '4YM3JN37YU77'),
(144, 271, 191, '[\"DEVSHO_TOP\"]', 1, '2025-10-06 19:30:03', '2026-01-12 13:59:34', 'R5BFHNQQEJQF');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auto_vouchers`
--
ALTER TABLE `auto_vouchers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auto_vouchers_variation_id_foreign` (`variation_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deposits`
--
ALTER TABLE `deposits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deposits_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_slug_unique` (`slug`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `popups`
--
ALTER TABLE `popups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_group_name_unique` (`group`,`name`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_transaction_id_unique` (`transaction_id`),
  ADD KEY `transactions_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `variations`
--
ALTER TABLE `variations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variations_product_id_foreign` (`product_id`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vouchers_variation_id_foreign` (`variation_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auto_vouchers`
--
ALTER TABLE `auto_vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6851;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=267;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20003;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `popups`
--
ALTER TABLE `popups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16336;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3998;

--
-- AUTO_INCREMENT for table `variations`
--
ALTER TABLE `variations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=309;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5011;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=146;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auto_vouchers`
--
ALTER TABLE `auto_vouchers`
  ADD CONSTRAINT `auto_vouchers_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `deposits`
--
ALTER TABLE `deposits`
  ADD CONSTRAINT `deposits_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `variations`
--
ALTER TABLE `variations`
  ADD CONSTRAINT `variations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD CONSTRAINT `vouchers_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
