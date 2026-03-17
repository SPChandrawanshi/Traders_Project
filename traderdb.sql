-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 16, 2026 at 09:39 AM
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
-- Database: `traderdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `action_ledger`
--

CREATE TABLE `action_ledger` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `action_type` varchar(50) NOT NULL,
  `target_table` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank_details`
--

CREATE TABLE `bank_details` (
  `id` int(11) NOT NULL,
  `bank_name` varchar(100) NOT NULL,
  `account_holder` varchar(150) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `ifsc` varchar(20) NOT NULL,
  `branch` varchar(150) NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bank_details`
--

INSERT INTO `bank_details` (`id`, `bank_name`, `account_holder`, `account_number`, `ifsc`, `branch`, `status`, `created_at`) VALUES
(2, 'HDFC Bank', 'shrinath', '343344343433', '3434344', 'test', 'Active', '2026-03-14 07:01:52');

-- --------------------------------------------------------

--
-- Table structure for table `banned_limit_orders`
--

CREATE TABLE `banned_limit_orders` (
  `id` int(11) NOT NULL,
  `scrip_id` varchar(50) NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banned_limit_orders`
--

INSERT INTO `banned_limit_orders` (`id`, `scrip_id`, `start_time`, `end_time`, `created_at`) VALUES
(5, 'CRUDEOIL', '2026-03-20 00:00:00', '2026-03-19 00:00:00', '2026-03-14 13:25:50');

-- --------------------------------------------------------

--
-- Table structure for table `broker_shares`
--

CREATE TABLE `broker_shares` (
  `user_id` int(11) NOT NULL,
  `share_pl_pct` int(11) DEFAULT 0,
  `share_brokerage_pct` int(11) DEFAULT 0,
  `share_swap_pct` int(11) DEFAULT 0,
  `brokerage_type` enum('Percentage','Fixed') DEFAULT 'Percentage',
  `trading_clients_limit` int(11) DEFAULT 10,
  `sub_brokers_limit` int(11) DEFAULT 3,
  `permissions_json` text DEFAULT NULL,
  `segments_json` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `broker_shares`
--

INSERT INTO `broker_shares` (`user_id`, `share_pl_pct`, `share_brokerage_pct`, `share_swap_pct`, `brokerage_type`, `trading_clients_limit`, `sub_brokers_limit`, `permissions_json`, `segments_json`) VALUES
(12, 0, 0, 0, 'Percentage', 10, 3, NULL, NULL),
(17, 0, 50, 10, 'Percentage', 10, 3, '{\"subBrokerActions\":\"Yes\",\"payinAllowed\":\"No\",\"payoutAllowed\":\"No\",\"createClientsAllowed\":\"No\",\"clientTasksAllowed\":\"No\",\"tradeActivityAllowed\":\"No\",\"notificationsAllowed\":\"No\"}', '{\"segmentConfig\":{\"comex_commodity_future\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"exposureType\":\"Per Turnover Basis\",\"intraday\":\"\",\"holding\":\"\"},\"comex_currency_future\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"exposureType\":\"Per Turnover Basis\",\"intraday\":\"\",\"holding\":\"\"},\"comex_crypto_future\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"exposureType\":\"Per Turnover Basis\",\"intraday\":\"\",\"holding\":\"\"},\"nse_all_future\":{\"enabled\":false,\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"},\"nse_equity_opt_short\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"},\"nse_equity_opt\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"},\"nse_index_opt_short\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"},\"nse_index_opt\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"},\"nse_equity_spot\":{\"enabled\":false,\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"},\"mcx_all_future\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"exposureType\":\"Per Turnover Basis\",\"intraday\":\"\",\"holding\":\"\"},\"mcx_comm_opt\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"},\"mcx_comm_opt_short\":{\"enabled\":false,\"brokerageType\":\"Per Crore Basis\",\"brokerage\":\"\",\"intraday\":\"\",\"holding\":\"\"}},\"mcxMargins\":{\"ALUMINI\":{\"intraday\":\"\",\"holding\":\"\"},\"ALUMINIUM\":{\"intraday\":\"\",\"holding\":\"\"},\"COPPER\":{\"intraday\":\"\",\"holding\":\"\"},\"COTTON\":{\"intraday\":\"\",\"holding\":\"\"},\"CRUDEOIL\":{\"intraday\":\"\",\"holding\":\"\"},\"CRUDEOILM\":{\"intraday\":\"\",\"holding\":\"\"},\"GOLD\":{\"intraday\":\"\",\"holding\":\"\"},\"GOLDGUINEA\":{\"intraday\":\"\",\"holding\":\"\"},\"GOLDM\":{\"intraday\":\"\",\"holding\":\"\"},\"GOLDPETAL\":{\"intraday\":\"\",\"holding\":\"\"},\"LEAD\":{\"intraday\":\"\",\"holding\":\"\"},\"LEADMINI\":{\"intraday\":\"\",\"holding\":\"\"},\"MCXBULLDEX\":{\"intraday\":\"\",\"holding\":\"\"},\"NATGASMINI\":{\"intraday\":\"\",\"holding\":\"\"},\"NATURALGAS\":{\"intraday\":\"\",\"holding\":\"\"},\"NICKEL\":{\"intraday\":\"\",\"holding\":\"\"},\"SILVER\":{\"intraday\":\"\",\"holding\":\"\"},\"SILVERM\":{\"intraday\":\"\",\"holding\":\"\"},\"SILVERMIC\":{\"intraday\":\"\",\"holding\":\"\"},\"ZINC\":{\"intraday\":\"\",\"holding\":\"\"},\"ZINCMINI\":{\"intraday\":\"\",\"holding\":\"\"}},\"mcxBrokerage\":{\"ALUMINI\":\"\",\"ALUMINIUM\":\"\",\"COPPER\":\"\",\"COTTON\":\"\",\"CRUDEOIL\":\"\",\"CRUDEOILM\":\"\",\"GOLD\":\"\",\"GOLDGUINEA\":\"\",\"GOLDM\":\"\",\"GOLDPETAL\":\"\",\"LEAD\":\"\",\"LEADMINI\":\"\",\"MCXBULLDEX\":\"\",\"NATGASMINI\":\"\",\"NATURALGAS\":\"\",\"NICKEL\":\"\",\"SILVER\":\"\",\"SILVERM\":\"\",\"SILVERMIC\":\"\",\"ZINC\":\"\",\"ZINCMINI\":\"\"}}');

-- --------------------------------------------------------

--
-- Table structure for table `client_settings`
--

CREATE TABLE `client_settings` (
  `user_id` int(11) NOT NULL,
  `allow_fresh_entry` tinyint(1) DEFAULT 1,
  `allow_orders_between_hl` tinyint(1) DEFAULT 1,
  `trade_equity_units` tinyint(1) DEFAULT 0,
  `auto_close_at_m2m_pct` int(11) DEFAULT 90,
  `notify_at_m2m_pct` int(11) DEFAULT 70,
  `min_time_to_book_profit` int(11) DEFAULT 120,
  `scalping_sl_enabled` tinyint(1) DEFAULT 0,
  `config_json` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_settings`
--

INSERT INTO `client_settings` (`user_id`, `allow_fresh_entry`, `allow_orders_between_hl`, `trade_equity_units`, `auto_close_at_m2m_pct`, `notify_at_m2m_pct`, `min_time_to_book_profit`, `scalping_sl_enabled`, `config_json`) VALUES
(12, 1, 1, 0, 90, 70, 120, 0, NULL),
(16, 0, 1, 0, 90, 70, 120, 0, '{\"fullName\":\"trader\",\"mobile\":\"04545454555\",\"username\":\"trader\",\"city\":\"indore\",\"isDemoAccount\":true,\"allowFreshEntry\":false,\"allowOrdersBetweenHL\":true,\"tradeEquityUnits\":false,\"accountStatus\":true,\"autoCloseTrades\":false,\"autoClosePercentage\":\"90\",\"notifyPercentage\":\"70\",\"minTimeToBookProfit\":\"120\",\"scalpingStopLoss\":\"Disabled\",\"mcxTrading\":true,\"mcxMinLot\":\"1\",\"mcxMaxLot\":\"100\",\"mcxMaxLotScrip\":\"1000\",\"mcxMaxSizeAll\":\"5000\",\"mcxBrokerageType\":\"per_crore\",\"mcxBrokerage\":\"800\",\"mcxExposureType\":\"per_turnover\",\"mcxIntradayMargin\":\"500\",\"mcxHoldingMargin\":\"100\",\"mcxLotMargins\":{\"BULLDEX\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"GOLD\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"SILVER\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"CRUDEOIL\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"CRUDEOIL MINI\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"COPPER\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"NICKEL\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"ZINC\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"ZINCMINI\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"LEAD\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"LEADMINI\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"ALUMINIUM\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"ALUMINI\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"NATURALGAS\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"NATURALGAS MINI\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"MENTHAOIL\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"COTTON\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"GOLDM\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"SILVERM\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"},\"SILVER MIC\":{\"INTRADAY\":\"0\",\"HOLDING\":\"0\"}},\"mcxLotBrokerage\":{\"GOLDM\":\"0\",\"SILVERM\":\"0\",\"BULLDEX\":\"0\",\"GOLD\":\"0\",\"SILVER\":\"0\",\"CRUDEOIL\":\"0\",\"COPPER\":\"0\",\"NICKEL\":\"0\",\"ZINC\":\"0\",\"LEAD\":\"0\",\"NATURALGAS\":\"0\",\"NATURALGAS MINI\":\"0\",\"ALUMINIUM\":\"0\",\"MENTHAOIL\":\"0\",\"COTTON\":\"0\",\"SILVER MIC\":\"0\",\"ZINCMINI\":\"0\",\"ALUMINI\":\"0\",\"LEADMINI\":\"0\",\"CRUDEOIL MINI\":\"0\"},\"bidGaps\":{\"GOLDM\":\"1\",\"SILVERM\":\"1\",\"BULLDEX\":\"1\",\"GOLD\":\"1\",\"SILVER\":\"1\",\"CRUDEOIL\":\"1\",\"COPPER\":\"1\",\"NICKEL\":\"1\",\"ZINC\":\"1\",\"LEAD\":\"1\",\"NATURALGAS\":\"1\",\"NATURALGAS MINI\":\"1\",\"ALUMINIUM\":\"1\",\"MENTHAOIL\":\"1\",\"COTTON\":\"1\",\"SILVER MIC\":\"1\",\"ZINCMINI\":\"1\",\"ALUMINI\":\"1\",\"LEADMINI\":\"1\",\"CRUDEOIL MINI\":\"1\"},\"equityTrading\":true,\"equityBrokerage\":\"800\",\"equityMinQty\":\"0\",\"equityMaxQty\":\"50\",\"equityMinIndexQty\":\"0\",\"equityMaxIndexQty\":\"20\",\"equityMaxScrip\":\"500\",\"equityMaxIndexScrip\":\"500\",\"equityMaxSizeAll\":\"2000\",\"equityMaxSizeAllIndex\":\"2000\",\"equityIntradayMargin\":\"500\",\"equityHoldingMargin\":\"100\",\"equityOrdersAway\":\"5\",\"indexOptionsTrading\":true,\"equityOptionsTrading\":true,\"mcxOptionsTrading\":false,\"optionsIndexBrokerageType\":\"per_lot\",\"optionsIndexBrokerage\":\"20\",\"optionsEquityBrokerageType\":\"per_lot\",\"optionsEquityBrokerage\":\"20\",\"optionsMcxBrokerageType\":\"per_lot\",\"optionsMcxBrokerage\":\"20\",\"optionsMinBidPrice\":\"1\",\"optionsIndexShortSelling\":\"No\",\"optionsEquityShortSelling\":\"No\",\"optionsMcxShortSelling\":\"No\",\"optionsEquityMinLot\":\"0\",\"optionsEquityMaxLot\":\"50\",\"optionsIndexMinLot\":\"0\",\"optionsIndexMaxLot\":\"20\",\"optionsMcxMinLot\":\"0\",\"optionsMcxMaxLot\":\"50\",\"optionsEquityMaxScrip\":\"200\",\"optionsIndexMaxScrip\":\"200\",\"optionsMcxMaxScrip\":\"200\",\"optionsMaxEquitySizeAll\":\"200\",\"optionsMaxIndexSizeAll\":\"200\",\"optionsMaxMcxSizeAll\":\"200\",\"optionsIndexIntraday\":\"5\",\"optionsIndexHolding\":\"2\",\"optionsEquityIntraday\":\"5\",\"optionsEquityHolding\":\"2\",\"optionsMcxIntraday\":\"5\",\"optionsMcxHolding\":\"2\",\"optionsOrdersAway\":\"10\",\"notes\":\"test\",\"broker\":\"17 : broker\",\"transactionPassword\":\"1234\",\"equityMinLot\":\"1\",\"equityMaxLot\":\"100\",\"equityMinIndexLot\":\"1\",\"equityMaxIndexLot\":\"100\",\"autoSquareOff\":\"No\",\"expirySquareOffTime\":\"11:30\",\"allowExpiringScrip\":\"No\",\"daysBeforeExpiry\":\"0\"}'),
(17, 1, 1, 0, 90, 70, 120, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `forensic_logs`
--

CREATE TABLE `forensic_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `event_type` varchar(50) NOT NULL,
  `severity` enum('INFO','LOW','MEDIUM','HIGH','CRITICAL') DEFAULT 'INFO',
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `global_configs`
--

CREATE TABLE `global_configs` (
  `id` int(11) NOT NULL,
  `config_key` varchar(100) NOT NULL,
  `config_value` text DEFAULT NULL,
  `module` varchar(50) DEFAULT 'SYSTEM',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internal_transfers`
--

CREATE TABLE `internal_transfers` (
  `id` int(11) NOT NULL,
  `from_user_id` int(11) NOT NULL,
  `to_user_id` int(11) NOT NULL,
  `amount` decimal(18,4) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ip_clusters`
--

CREATE TABLE `ip_clusters` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_count` int(11) DEFAULT 0,
  `status` enum('WATCH','BLOCKED','SAFE') DEFAULT 'WATCH',
  `last_detected` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ip_logins`
--

CREATE TABLE `ip_logins` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `ip_address` varchar(100) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ip_logins`
--

INSERT INTO `ip_logins` (`id`, `user_id`, `username`, `ip_address`, `user_agent`, `timestamp`) VALUES
(27, 12, 'admin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-14 12:13:04'),
(28, 1, 'superadmin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-14 12:13:20'),
(29, 12, 'admin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-14 18:34:53'),
(30, 1, 'superadmin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-14 18:35:59'),
(31, 12, 'admin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-14 18:55:20'),
(32, 1, 'superadmin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-16 11:26:50');

-- --------------------------------------------------------

--
-- Table structure for table `ip_logs`
--

CREATE TABLE `ip_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `browser` varchar(255) DEFAULT NULL,
  `os` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `is_proxy` tinyint(1) DEFAULT 0,
  `risk_score` int(11) DEFAULT 0,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_center`
--

CREATE TABLE `learning_center` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `category` varchar(100) DEFAULT 'General',
  `video_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ledger`
--

CREATE TABLE `ledger` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(18,4) NOT NULL,
  `type` enum('DEPOSIT','WITHDRAW','TRADE_PNL','BROKERAGE','SWAP') NOT NULL,
  `balance_after` decimal(18,4) NOT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ledger`
--

INSERT INTO `ledger` (`id`, `user_id`, `amount`, `type`, `balance_after`, `remarks`, `created_at`) VALUES
(3, 13, 666.0000, 'DEPOSIT', 666.0000, 'hhh', '2026-03-14 08:58:10'),
(4, 16, 12.0000, 'DEPOSIT', 12.0000, '12', '2026-03-14 13:10:00');

-- --------------------------------------------------------

--
-- Table structure for table `new_client_bank`
--

CREATE TABLE `new_client_bank` (
  `id` int(11) NOT NULL,
  `account_holder` varchar(150) DEFAULT '',
  `account_number` varchar(50) DEFAULT '',
  `bank_name` varchar(100) DEFAULT '',
  `ifsc` varchar(20) DEFAULT '',
  `phone_pe` varchar(20) DEFAULT '',
  `google_pay` varchar(20) DEFAULT '',
  `paytm` varchar(20) DEFAULT '',
  `upi_id` varchar(100) DEFAULT '',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `new_client_bank`
--

INSERT INTO `new_client_bank` (`id`, `account_holder`, `account_number`, `bank_name`, `ifsc`, `phone_pe`, `google_pay`, `paytm`, `upi_id`, `updated_at`) VALUES
(1, 'demo', '343', '5656', '34', '5656', '4656', '5656', '5656', '2026-03-14 07:15:20');

-- --------------------------------------------------------

--
-- Table structure for table `payment_requests`
--

CREATE TABLE `payment_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(18,4) NOT NULL,
  `type` enum('DEPOSIT','WITHDRAW') NOT NULL,
  `status` enum('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',
  `screenshot_url` varchar(255) DEFAULT NULL,
  `admin_remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scrip_data`
--

CREATE TABLE `scrip_data` (
  `id` int(11) NOT NULL,
  `symbol` varchar(50) NOT NULL,
  `lot_size` int(11) NOT NULL DEFAULT 1,
  `margin_req` decimal(18,4) NOT NULL DEFAULT 100.0000,
  `status` enum('OPEN','CLOSED') DEFAULT 'OPEN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `scrip_data`
--

INSERT INTO `scrip_data` (`id`, `symbol`, `lot_size`, `margin_req`, `status`) VALUES
(1, 'CRUDEOIL', 1, 50000.0000, 'OPEN'),
(2, 'GOLD', 1, 100000.0000, 'OPEN'),
(3, 'SILVER', 1, 80000.0000, 'OPEN'),
(4, 'NIFTY', 50, 150000.0000, 'OPEN'),
(5, 'BANKNIFTY', 25, 130000.0000, 'OPEN'),
(6, 'RELIANCE', 250, 200000.0000, 'OPEN'),
(7, 'TCS', 175, 210000.0000, 'OPEN'),
(8, 'HDFCBANK', 550, 180000.0000, 'OPEN');

-- --------------------------------------------------------

--
-- Table structure for table `signals`
--

CREATE TABLE `signals` (
  `id` int(11) NOT NULL,
  `symbol` varchar(50) NOT NULL,
  `type` enum('BUY','SELL') NOT NULL,
  `entry_price` decimal(18,4) DEFAULT NULL,
  `target` decimal(18,4) DEFAULT NULL,
  `stop_loss` decimal(18,4) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `admin_reply` text DEFAULT NULL,
  `priority` enum('LOW','NORMAL','HIGH') DEFAULT 'NORMAL',
  `status` enum('PENDING','RESOLVED') DEFAULT 'PENDING',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tickers`
--

CREATE TABLE `tickers` (
  `id` int(11) NOT NULL,
  `text` text NOT NULL,
  `speed` int(11) DEFAULT 10,
  `is_active` tinyint(1) DEFAULT 1,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickers`
--

INSERT INTO `tickers` (`id`, `text`, `speed`, `is_active`, `start_time`, `end_time`) VALUES
(4, 'this is test ticket', 10, 1, '2026-03-14 01:03:00', '2026-03-14 07:43:00');

-- --------------------------------------------------------

--
-- Table structure for table `trades`
--

CREATE TABLE `trades` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `symbol` varchar(50) NOT NULL,
  `type` enum('BUY','SELL') NOT NULL,
  `order_type` enum('MARKET','LIMIT','STOP LOSS') DEFAULT 'MARKET',
  `qty` int(11) NOT NULL,
  `entry_price` decimal(18,4) NOT NULL,
  `exit_price` decimal(18,4) DEFAULT NULL,
  `stop_loss` decimal(18,4) DEFAULT NULL,
  `target_price` decimal(18,4) DEFAULT NULL,
  `status` enum('OPEN','CLOSED','CANCELLED','DELETED') NOT NULL DEFAULT 'OPEN',
  `is_pending` tinyint(1) DEFAULT 0,
  `entry_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `exit_time` timestamp NULL DEFAULT NULL,
  `pnl` decimal(18,4) DEFAULT 0.0000,
  `margin_used` decimal(18,4) DEFAULT 0.0000,
  `trade_ip` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trades`
--

INSERT INTO `trades` (`id`, `user_id`, `symbol`, `type`, `order_type`, `qty`, `entry_price`, `exit_price`, `stop_loss`, `target_price`, `status`, `is_pending`, `entry_time`, `exit_time`, `pnl`, `margin_used`, `trade_ip`) VALUES
(9, 13, 'CRUDEOIL', 'BUY', 'LIMIT', 45, 4545.0000, NULL, NULL, NULL, 'OPEN', 1, '2026-03-14 08:58:25', NULL, 0.0000, 20452.5000, '::1'),
(10, 13, 'GOLD', 'BUY', 'MARKET', 12, 72542.0800, NULL, NULL, NULL, 'OPEN', 0, '2026-03-14 08:59:40', NULL, 0.0000, 87050.4960, '::1'),
(11, 15, 'CRUDEOIL', 'SELL', 'MARKET', 12, 6572.4400, NULL, NULL, NULL, 'OPEN', 0, '2026-03-14 13:02:53', NULL, 0.0000, 7886.9280, '::1'),
(12, 15, 'CRUDEOIL', 'BUY', 'LIMIT', 12, 1212.0000, NULL, NULL, NULL, 'DELETED', 1, '2026-03-14 13:03:35', NULL, 0.0000, 1454.4000, '::ffff:127.0.0.1'),
(13, 16, 'CRUDEOIL', 'SELL', 'MARKET', 12, 6541.7800, NULL, NULL, NULL, 'OPEN', 0, '2026-03-14 13:07:16', NULL, 0.0000, 7850.1360, '::1'),
(14, 16, 'CRUDEOIL', 'BUY', 'LIMIT', 12, 12.0000, NULL, NULL, NULL, 'OPEN', 1, '2026-03-14 13:10:12', NULL, 0.0000, 14.4000, '::1');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `transaction_password` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `role` enum('SUPERADMIN','ADMIN','BROKER','TRADER') NOT NULL DEFAULT 'TRADER',
  `status` enum('Active','Inactive','Suspended') NOT NULL DEFAULT 'Active',
  `parent_id` int(11) DEFAULT NULL,
  `balance` decimal(18,4) DEFAULT 0.0000,
  `credit_limit` decimal(18,4) DEFAULT 0.0000,
  `exposure_multiplier` int(11) DEFAULT 1,
  `city` varchar(100) DEFAULT NULL,
  `is_demo` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `transaction_password`, `full_name`, `email`, `mobile`, `role`, `status`, `parent_id`, `balance`, `credit_limit`, `exposure_multiplier`, `city`, `is_demo`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', '$2b$10$HBBMTrsMI93rE7NnyflIR.3ydGtN2jATRzJF33K./BF/GDCp9VOOS', '$2b$10$tfnFVBUmdOuzrvyKCR5MwO2IjzSel584M1uGPvPnlhlwnSvfnTl8S', 'Super Admin User', NULL, NULL, 'SUPERADMIN', 'Active', NULL, 4544.0000, 0.0000, 1, NULL, 0, '2026-03-11 14:17:35', '2026-03-14 06:43:57'),
(12, 'admin', '$2b$10$oy1lOZJEhvLc8SHcPgSQweAvmTX/iqf7Z0Fb.wPpURrNOli5P1ZDy', NULL, 'admin', 'admin@gmail.com', '4545454555', 'ADMIN', 'Active', 1, 0.0000, 0.0000, 1, NULL, 0, '2026-03-14 06:39:48', '2026-03-14 06:42:52'),
(16, 'trader', '$2b$10$OmX8y3Cvf6y16DabOrdhEO5TGwo3qARdCS4elv/3oysdvXU64e6D6', '$2b$10$5PeP.EiFJkykBfk89G5tm.dk2Pi3uu6hhTp3ez2ApZ2oGXDyX7F9q', 'trader', NULL, '04545454555', 'TRADER', 'Active', 1, 12.0000, 0.0000, 1, 'indore', 1, '2026-03-14 13:06:53', '2026-03-16 05:59:02'),
(17, 'broker', '$2b$10$OXYNzBXRXGG/1ue6d/7wQON/9xpYrU1BJgfL62OYvoiFbsvifhUhy', '$2b$10$mQBeaY2wnvrGKaSuyIO.F.MObIEgCsDKzYLtP94MxQxa/fL/2fgTy', 'broker broker', 'broker@gmail.com', '04545454555', 'BROKER', 'Active', 1, 0.0000, 0.0000, 1, NULL, 0, '2026-03-14 13:08:19', '2026-03-14 13:08:20');

-- --------------------------------------------------------

--
-- Table structure for table `user_documents`
--

CREATE TABLE `user_documents` (
  `user_id` int(11) NOT NULL,
  `pan_number` varchar(20) DEFAULT NULL,
  `pan_screenshot` varchar(255) DEFAULT NULL,
  `aadhar_number` varchar(20) DEFAULT NULL,
  `aadhar_front` varchar(255) DEFAULT NULL,
  `aadhar_back` varchar(255) DEFAULT NULL,
  `bank_proof` varchar(255) DEFAULT NULL,
  `kyc_status` enum('PENDING','VERIFIED','REJECTED') DEFAULT 'PENDING',
  `verified_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_documents`
--

INSERT INTO `user_documents` (`user_id`, `pan_number`, `pan_screenshot`, `aadhar_number`, `aadhar_front`, `aadhar_back`, `bank_proof`, `kyc_status`, `verified_at`) VALUES
(16, NULL, 'https://ik.imagekit.io/vtguxspjr/traders/kyc/16/REQUIREMENTS_DOCUMENT__2__Oh_KKNu7a.pdf', NULL, 'https://ik.imagekit.io/vtguxspjr/traders/kyc/16/REQUIREMENTS_DOCUMENT__2__u-V1Xd-yc.pdf', 'https://ik.imagekit.io/vtguxspjr/traders/kyc/16/REQUIREMENTS_DOCUMENT__2__dBchiR8eU.pdf', 'https://ik.imagekit.io/vtguxspjr/traders/kyc/16/REQUIREMENTS_DOCUMENT__2__3CenAcWkZ.pdf', 'PENDING', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_segments`
--

CREATE TABLE `user_segments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `segment` enum('MCX','EQUITY','OPTIONS','COMEX','FOREX','CRYPTO') NOT NULL,
  `is_enabled` tinyint(1) DEFAULT 0,
  `brokerage_type` enum('PER_LOT','PER_CRORE') DEFAULT 'PER_LOT',
  `brokerage_value` decimal(10,2) DEFAULT 0.00,
  `leverage` decimal(10,2) DEFAULT 1.00,
  `max_lot_per_scrip` int(11) DEFAULT 10,
  `margin_type` enum('PER_LOT','PERCENTAGE','FIXED') DEFAULT 'PER_LOT',
  `exposure_multiplier` decimal(10,2) DEFAULT 1.00,
  `auto_square_off` tinyint(1) DEFAULT 0,
  `square_off_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_segments`
--

INSERT INTO `user_segments` (`id`, `user_id`, `segment`, `is_enabled`, `brokerage_type`, `brokerage_value`, `leverage`, `max_lot_per_scrip`, `margin_type`, `exposure_multiplier`, `auto_square_off`, `square_off_time`) VALUES
(19, 12, 'MCX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(20, 12, 'EQUITY', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(21, 12, 'OPTIONS', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(22, 12, 'COMEX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(23, 12, 'FOREX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(24, 12, 'CRYPTO', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(43, 16, 'MCX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(44, 16, 'EQUITY', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(45, 16, 'OPTIONS', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(46, 16, 'COMEX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(47, 16, 'FOREX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(48, 16, 'CRYPTO', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(49, 17, 'MCX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(50, 17, 'EQUITY', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(51, 17, 'OPTIONS', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(52, 17, 'COMEX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(53, 17, 'FOREX', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL),
(54, 17, 'CRYPTO', 0, 'PER_LOT', 0.00, 1.00, 10, 'PER_LOT', 1.00, 0, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `action_ledger`
--
ALTER TABLE `action_ledger`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank_details`
--
ALTER TABLE `bank_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banned_limit_orders`
--
ALTER TABLE `banned_limit_orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `broker_shares`
--
ALTER TABLE `broker_shares`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `client_settings`
--
ALTER TABLE `client_settings`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `forensic_logs`
--
ALTER TABLE `forensic_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `global_configs`
--
ALTER TABLE `global_configs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `config_key` (`config_key`);

--
-- Indexes for table `internal_transfers`
--
ALTER TABLE `internal_transfers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ip_clusters`
--
ALTER TABLE `ip_clusters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip_address` (`ip_address`);

--
-- Indexes for table `ip_logins`
--
ALTER TABLE `ip_logins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ip_logs`
--
ALTER TABLE `ip_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `ip_address` (`ip_address`);

--
-- Indexes for table `learning_center`
--
ALTER TABLE `learning_center`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ledger`
--
ALTER TABLE `ledger`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `new_client_bank`
--
ALTER TABLE `new_client_bank`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_requests`
--
ALTER TABLE `payment_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `scrip_data`
--
ALTER TABLE `scrip_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `symbol` (`symbol`);

--
-- Indexes for table `signals`
--
ALTER TABLE `signals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tickers`
--
ALTER TABLE `tickers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trades`
--
ALTER TABLE `trades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Indexes for table `user_documents`
--
ALTER TABLE `user_documents`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `user_segments`
--
ALTER TABLE `user_segments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_segment` (`user_id`,`segment`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `action_ledger`
--
ALTER TABLE `action_ledger`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bank_details`
--
ALTER TABLE `bank_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `banned_limit_orders`
--
ALTER TABLE `banned_limit_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `forensic_logs`
--
ALTER TABLE `forensic_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `global_configs`
--
ALTER TABLE `global_configs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `internal_transfers`
--
ALTER TABLE `internal_transfers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ip_clusters`
--
ALTER TABLE `ip_clusters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ip_logins`
--
ALTER TABLE `ip_logins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `ip_logs`
--
ALTER TABLE `ip_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `learning_center`
--
ALTER TABLE `learning_center`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ledger`
--
ALTER TABLE `ledger`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `new_client_bank`
--
ALTER TABLE `new_client_bank`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payment_requests`
--
ALTER TABLE `payment_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scrip_data`
--
ALTER TABLE `scrip_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `signals`
--
ALTER TABLE `signals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tickers`
--
ALTER TABLE `tickers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `trades`
--
ALTER TABLE `trades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `user_segments`
--
ALTER TABLE `user_segments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `broker_shares`
--
ALTER TABLE `broker_shares`
  ADD CONSTRAINT `fk_shares_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_settings`
--
ALTER TABLE `client_settings`
  ADD CONSTRAINT `fk_settings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_documents`
--
ALTER TABLE `user_documents`
  ADD CONSTRAINT `fk_kyc_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_segments`
--
ALTER TABLE `user_segments`
  ADD CONSTRAINT `user_segments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
