-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 07 يونيو 2026 الساعة 06:08
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `airline_api_task5`
--

-- --------------------------------------------------------

--
-- بنية الجدول `aircraft`
--

CREATE TABLE `aircraft` (
  `aircraft_id` int(11) NOT NULL,
  `model` varchar(100) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `airline_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `aircraft`
--

INSERT INTO `aircraft` (`aircraft_id`, `model`, `capacity`, `airline_id`) VALUES
(3, 'Boeing 777', 350, 2),
(4, 'Airbus A380', 500, 3),
(5, 'wow 999', 299, 6);

-- --------------------------------------------------------

--
-- بنية الجدول `aircraft_routes`
--

CREATE TABLE `aircraft_routes` (
  `id` int(11) NOT NULL,
  `aircraft_id` int(11) NOT NULL,
  `route_id` int(11) NOT NULL,
  `departure_datetime` datetime DEFAULT NULL,
  `arrival_datetime` datetime DEFAULT NULL,
  `passengers_num` int(11) DEFAULT NULL,
  `ticket_price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `aircraft_routes`
--

INSERT INTO `aircraft_routes` (`id`, `aircraft_id`, `route_id`, `departure_datetime`, `arrival_datetime`, `passengers_num`, `ticket_price`) VALUES
(3, 3, 3, '2026-06-12 07:00:00', '2026-06-12 14:00:00', 300, 15000.00),
(4, 4, 4, '2026-06-13 09:00:00', '2026-06-13 16:00:00', 420, 18000.00),
(7, 5, 2, '2026-07-01 08:00:00', '2026-07-01 10:00:00', 150, 2500.00);

-- --------------------------------------------------------

--
-- بنية الجدول `airlines`
--

CREATE TABLE `airlines` (
  `airline_id` int(11) NOT NULL,
  `airline_name` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `current_balance` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `airlines`
--

INSERT INTO `airlines` (`airline_id`, `airline_name`, `address`, `contact_person`, `phone_number`, `current_balance`) VALUES
(2, 'Egypt Air Updated', 'Cairo', 'Ahmed', '01012345678', 75000.00),
(3, 'Qatar Airways', 'Doha', 'Mohammed Ali', '01111111111', 125000.00),
(5, 'Turkish Airlines', 'Istanbul', 'Ali', '0123456789', 100000.00),
(6, 'Mazen AIR', 'Giza', 'Mazen', '01095181157', 99999999.00);

-- --------------------------------------------------------

--
-- بنية الجدول `crew`
--

CREATE TABLE `crew` (
  `crew_id` int(11) NOT NULL,
  `major_pilot` varchar(100) DEFAULT NULL,
  `assistant_pilot` varchar(100) DEFAULT NULL,
  `hostess_1` varchar(100) DEFAULT NULL,
  `hostess_2` varchar(100) DEFAULT NULL,
  `aircraft_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `crew`
--

INSERT INTO `crew` (`crew_id`, `major_pilot`, `assistant_pilot`, `hostess_1`, `hostess_2`, `aircraft_id`) VALUES
(3, 'Captain Omar', 'Ahmed Samir', 'Laila', 'Heba', 3),
(4, 'Captain Khaled', 'Ali Tarek', 'Noha', 'Mariam', 4);

-- --------------------------------------------------------

--
-- بنية الجدول `employees`
--

CREATE TABLE `employees` (
  `e_id` int(11) NOT NULL,
  `e_name` varchar(100) NOT NULL,
  `birth_date` date DEFAULT NULL,
  `gender` enum('Male','Female') DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `airline_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `employees`
--

INSERT INTO `employees` (`e_id`, `e_name`, `birth_date`, `gender`, `position`, `airline_id`) VALUES
(3, 'Mazen', '2005-06-24', 'Male', 'Operations Officer', 2),
(4, 'Nour Ghareeb', '1997-11-05', 'Female', 'Customer Service', 3),
(6, 'Mohamed Salah', '1995-05-10', 'Male', 'Manager', 6);

-- --------------------------------------------------------

--
-- بنية الجدول `financial_transactions`
--

CREATE TABLE `financial_transactions` (
  `transaction_id` int(11) NOT NULL,
  `transaction_type` enum('buy','sell') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `description` text DEFAULT NULL,
  `transaction_date` date DEFAULT NULL,
  `airline_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `financial_transactions`
--

INSERT INTO `financial_transactions` (`transaction_id`, `transaction_type`, `amount`, `description`, `transaction_date`, `airline_id`) VALUES
(3, 'sell', 40000.00, 'VIP booking', '2026-06-03', 2),
(4, 'buy', 10000.00, 'Maintenance', '2026-06-04', 3),
(6, 'sell', 5000.00, 'Ticket Sales', '2026-06-07', 3);

-- --------------------------------------------------------

--
-- بنية الجدول `routes`
--

CREATE TABLE `routes` (
  `route_id` int(11) NOT NULL,
  `origin` varchar(100) DEFAULT NULL,
  `destination` varchar(100) DEFAULT NULL,
  `distance` decimal(10,2) DEFAULT NULL,
  `classification` enum('domestic','international') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `routes`
--

INSERT INTO `routes` (`route_id`, `origin`, `destination`, `distance`, `classification`) VALUES
(1, 'Cairo', 'Alexandria', 220.00, 'domestic'),
(2, 'Cairo', 'Dubai', 2400.00, 'international'),
(3, 'Doha', 'London', 5200.00, 'international'),
(4, 'Dubai', 'Paris', 5250.00, 'international'),
(5, 'Matrouh', 'USA', 2100.00, 'international');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aircraft`
--
ALTER TABLE `aircraft`
  ADD PRIMARY KEY (`aircraft_id`),
  ADD KEY `airline_id` (`airline_id`);

--
-- Indexes for table `aircraft_routes`
--
ALTER TABLE `aircraft_routes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `aircraft_id` (`aircraft_id`),
  ADD KEY `route_id` (`route_id`);

--
-- Indexes for table `airlines`
--
ALTER TABLE `airlines`
  ADD PRIMARY KEY (`airline_id`);

--
-- Indexes for table `crew`
--
ALTER TABLE `crew`
  ADD PRIMARY KEY (`crew_id`),
  ADD UNIQUE KEY `aircraft_id` (`aircraft_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`e_id`),
  ADD KEY `airline_id` (`airline_id`);

--
-- Indexes for table `financial_transactions`
--
ALTER TABLE `financial_transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `airline_id` (`airline_id`);

--
-- Indexes for table `routes`
--
ALTER TABLE `routes`
  ADD PRIMARY KEY (`route_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aircraft`
--
ALTER TABLE `aircraft`
  MODIFY `aircraft_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `aircraft_routes`
--
ALTER TABLE `aircraft_routes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `airlines`
--
ALTER TABLE `airlines`
  MODIFY `airline_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `crew`
--
ALTER TABLE `crew`
  MODIFY `crew_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `e_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `financial_transactions`
--
ALTER TABLE `financial_transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `routes`
--
ALTER TABLE `routes`
  MODIFY `route_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `aircraft`
--
ALTER TABLE `aircraft`
  ADD CONSTRAINT `aircraft_ibfk_1` FOREIGN KEY (`airline_id`) REFERENCES `airlines` (`airline_id`) ON DELETE CASCADE;

--
-- قيود الجداول `aircraft_routes`
--
ALTER TABLE `aircraft_routes`
  ADD CONSTRAINT `aircraft_routes_ibfk_1` FOREIGN KEY (`aircraft_id`) REFERENCES `aircraft` (`aircraft_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `aircraft_routes_ibfk_2` FOREIGN KEY (`route_id`) REFERENCES `routes` (`route_id`) ON DELETE CASCADE;

--
-- قيود الجداول `crew`
--
ALTER TABLE `crew`
  ADD CONSTRAINT `crew_ibfk_1` FOREIGN KEY (`aircraft_id`) REFERENCES `aircraft` (`aircraft_id`) ON DELETE CASCADE;

--
-- قيود الجداول `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`airline_id`) REFERENCES `airlines` (`airline_id`) ON DELETE CASCADE;

--
-- قيود الجداول `financial_transactions`
--
ALTER TABLE `financial_transactions`
  ADD CONSTRAINT `financial_transactions_ibfk_1` FOREIGN KEY (`airline_id`) REFERENCES `airlines` (`airline_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
