-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2025 at 10:55 AM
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
-- Database: `coaching_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_registration`
--

CREATE TABLE `admin_registration` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `reg_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_registration`
--

INSERT INTO `admin_registration` (`id`, `username`, `email`, `password`, `reg_time`) VALUES
(1, 'tamim', 'tamim@gmail.com', '$2y$10$6bZtFLuVhdzhkJsyFcicb.SYu9muNjoy31jfGMYJllOWTkbmI5J4G', '2025-12-13 10:55:52');

-- --------------------------------------------------------

--
-- Table structure for table `user_role_login`
--

CREATE TABLE `user_role_login` (
  `#` int(11) NOT NULL,
  `role` enum('teacher','staff','editor','admin') DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `login_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_role_reg`
--

CREATE TABLE `user_role_reg` (
  `id` int(11) NOT NULL,
  `role` enum('teacher','staff','editor','admin') DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `reg_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_role_reg`
--

INSERT INTO `user_role_reg` (`id`, `role`, `username`, `email`, `password`, `reg_time`) VALUES
(1, 'admin', 'tamim', 'tamim@gmail.com', '$2y$10$SB9NmkbQeLs5wE93eB4FEeq6f4YGPq7SzV3UZ63Edutg1GGsqO4p2', '2025-12-15 16:17:59'),
(2, 'teacher', 'kawsar', 'kawsar@gmail.com', '$2y$10$LnfvXSHdPJHgVt..0w0Ez.3elxtJVYNEWlKgH9/1RPrtWug5vsmDO', '2025-12-15 17:02:23'),
(3, 'staff', 'rahim', 'rahim@gmail.com', '$2y$10$qyBY650Nex0MSQJosaLnVuDcJsvnPl3OwqGw76V3SS4R0X49HRo7e', '2025-12-15 17:03:11'),
(4, 'staff', 'karim', 'karim@gmail.com', '$2y$10$6vYnHsRpEPADjYY1bl7.EuwTH4X1s5BTNU3W4izx2AffJD9Q1YhLK', '2025-12-15 17:03:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_registration`
--
ALTER TABLE `admin_registration`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_role_login`
--
ALTER TABLE `user_role_login`
  ADD PRIMARY KEY (`#`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_role_reg`
--
ALTER TABLE `user_role_reg`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_2` (`role`,`email`),
  ADD UNIQUE KEY `role` (`role`,`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_registration`
--
ALTER TABLE `admin_registration`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_role_login`
--
ALTER TABLE `user_role_login`
  MODIFY `#` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_role_reg`
--
ALTER TABLE `user_role_reg`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
