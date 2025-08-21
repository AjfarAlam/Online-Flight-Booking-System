-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 24, 2023 at 09:03 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `flight1269`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `admin_uname` varchar(20) NOT NULL,
  `admin_email` varchar(50) NOT NULL,
  `admin_pwd` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `admin_uname`, `admin_email`, `admin_pwd`) VALUES
(1, 'Maria Islam', 'mariaislam@mail.com', '$2y$10$3a4aTCbkO2DgyRZ5fHAqkOSsrGd.mZIw/EHeUiryorhWEUD7Dgz5G');

-- --------------------------------------------------------

--
-- Table structure for table `airline`
--

CREATE TABLE `airline` (
  `airline_id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `seats` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `airline`
--

INSERT INTO `airline` (`airline_id`, `name`, `seats`) VALUES
(1, 'Biman Bangladesh Air', 165),
(2, 'United Airways', 220),
(3, 'Air Bangladesh', 125),
(4, 'US-Bangla Airlines', 210),
(5, 'Novo Air', 185),
(9, 'Regent Airways', 200),
(10, 'Charter Airlines', 205),
(11, 'Bangladesh Biman', 158),
(12, 'Fly Biman', 210),
(13, 'Biman Bangla Air', 215);

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `flight_id` int(11) NOT NULL,
  `type` varchar(10) NOT NULL,
  `passengers` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `return_date` date NOT NULL,
  `class` varchar(1) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `user_id`, `flight_id`, `type`, `passengers`, `price`, `return_date`, `class`, `timestamp`) VALUES
(1, 7, 1, 'round', 1, 350.00, '2023-08-27', 'E', '2023-08-24 16:34:22'),
(2, 7, 1, 'round', 1, 350.00, '2023-08-27', 'E', '2023-08-24 16:35:37');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `city` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`city`) VALUES
('Dhaka'),
('Chittagong'),
('Sylhet'),
('Saidpur'),
('Rajshahi'),
('Khulna'),
('Jessore'),
('Coxs Bazar'),
('Saintmartin'),
('Kolkata'),
('Nepal'),
('Bhutan'),
('Delhi'),
('Dubai'),
('Russia'),
('U.S.A'),
('Philipine'),
('Brazil');

-- --------------------------------------------------------

--
-- Table structure for table `flight`
--

CREATE TABLE `flight` (
  `flight_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `arrivale` datetime NOT NULL,
  `departure` datetime NOT NULL,
  `Destination` varchar(20) NOT NULL,
  `source` varchar(20) NOT NULL,
  `airline` varchar(20) NOT NULL,
  `Seats` varchar(110) NOT NULL,
  `duration` varchar(20) NOT NULL,
  `Price` int(11) NOT NULL,
  `status` varchar(6) DEFAULT NULL,
  `issue` varchar(50) DEFAULT NULL,
  `last_seat` varchar(5) DEFAULT '',
  `bus_seats` int(11) DEFAULT 20,
  `last_bus_seat` varchar(5) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `flight`
--

INSERT INTO `flight` (`flight_id`, `admin_id`, `arrivale`, `departure`, `Destination`, `source`, `airline`, `Seats`, `duration`, `Price`, `status`, `issue`, `last_seat`, `bus_seats`, `last_bus_seat`) VALUES
(1, 1, '2023-08-27 10:03:00', '2023-08-20 09:01:00', 'Chittagong', 'Dhaka', 'Novo Air', '63', '1', 175, '', '', '21B', 20, ''),
(2, 1, '2023-08-30 11:15:00', '2022-08-29 10:05:00', 'Dhaka', 'Sylhet', 'United Airways', '61', '1', 185, 'arr', '', '21D', 20, ''),
(6, 1, '2023-08-28 17:55:00', '2023-08-30 15:30:00', 'Kolkata', 'Dhaka', 'Novo Air', '125', '2', 285, '', '', '', 20, ''),
(7, 1, '2023-09-06 20:50:00', '2023-09-01 18:50:00', 'Dhaka', 'Russia', 'Biman Bangladesh Air', '125', '2', 265, '', '', '', 20, ''),
(9, 1, '2023-08-31 17:09:00', '2023-08-29 16:05:00', 'Dhaka', 'Chittagong', 'Novo Air', '210', '1', 155, '', '', '', 20, ''),
(10, 1, '2023-09-25 13:10:00', '2023-09-23 11:05:00', 'Dhaka', 'Delhi', 'Novo Air', '165', '2', 200, '', '', '', 20, ''),
(11, 1, '2023-09-10 19:10:00', '2023-09-06 18:05:00', 'Oriaridge', 'Flerough', 'Echo Airline', '220', '1', 165, '', '', '', 20, ''),
(12, 1, '2023-09-05 21:10:00', '2023-09-03 19:05:00', 'Chicago', 'Yleigh', 'Peak Airways', '210', '2', 320, '', '', '', 20, ''),
(13, 1, '2023-09-01 13:50:00', '2023-08-31 12:56:00', 'Olisphis', 'Chicago', 'Core Airways', '165', '1', 110, 'issue', '110', '', 20, ''),
(15, 1, '2023-08-29 10:10:00', '2023-08-31 08:10:00', 'Weling', 'Chicago', 'Peak Airways', '210', '2', 125, 'issue', '120', '', 20, ''),
(16, 1, '2023-09-02 18:10:00', '2023-09-04 16:09:00', 'Flerough', 'San', 'Homelander Airways', '185', '2', 220, 'dep', '', '', 20, ''),
(17, 1, '2023-09-21 17:10:00', '2023-09-19 16:10:00', 'San', 'Chiby', 'Echo Airline', '220', '1', 125, 'arr', '', '', 20, ''),
(18, 1, '2023-10-10 19:15:00', '2023-10-09 16:12:00', 'San', 'Flerough', 'Core Airways', '165', '3', 275, 'dep', '', '', 20, ''),
(19, 1, '2023-10-23 23:40:00', '2023-09-20 20:31:00', 'Shiburn', 'Oyladnard', 'Aero Airways', '210', '3', 295, '', '', '', 20, ''),
(20, 1, '2023-09-05 23:58:00', '2023-09-02 22:14:00', 'Zhotrora', 'Trerdence', 'Aero Airways', '208', '1', 185, 'dep', '', '21B', 20, ''),
(21, 1, '2023-09-18 10:14:00', '2023-09-16 23:15:00', 'Odonhull', 'Otiginia', 'Blue Airlines', '200', '11', 965, '', '', '', 20, ''),
(22, 1, '2023-08-20 23:34:00', '2023-08-18 22:34:00', 'Chittagong', 'Dhaka', 'Biman Bangladesh Air', '165', '2 hours', 2500, '', '', '', 20, '');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`) VALUES
(6, 'Ajfar Alam', 'ajfar@gmail.com', '$2y$10$A8rfu0wRadRl2Bd/w0DLM.XkeCWpoCAO2SGwJxYYinijSoWKc4FZS'),
(7, 'Maria Islam', 'maria@gmail.com', '$2y$10$5hSj/7QVikG2dCdACHKrTeO6ebVIeUl649XBxCHFRdDS7ofzIqr8m'),
(8, 'Swoperjita', 'swoperjita@gmai.com', '$2y$10$i6ALbUAKF7kdUtweVqDvW.HM3QMm2yIGBIoGGmfHazqN/g0m32/bK'),
(9, 'Ronaldo', 'rolando@gmail.com', '$2y$10$JA3SwMicRAHCsxm9QMxlAeYVZ5RAsuW7X.BR8MyifkJxX.zrQiZva'),
(10, 'Messi', 'messi@gmail.com', '$2y$10$bBxl6bVNbFf.5qdFJybwv.hv8THK.RnsUbj1rwJYEz84VVnu0G82u'),
(11, 'Nowshin', 'nowshin@gmail.com', '$2y$10$cbc66iF1SH5FMCZ6WT.JI.Jz8Vkl5R/ShTV9ZtCTCdDLbO5BnQ4hm');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `airline`
--
ALTER TABLE `airline`
  ADD PRIMARY KEY (`airline_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `flight_id` (`flight_id`);

--
-- Indexes for table `flight`
--
ALTER TABLE `flight`
  ADD PRIMARY KEY (`flight_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `airline`
--
ALTER TABLE `airline`
  MODIFY `airline_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `flight`
--
ALTER TABLE `flight`
  MODIFY `flight_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
