-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- مضيف: 127.0.0.1
-- وقت الجيل: 26 نوفمبر 2026 الساعة 15:17
-- إصدار الخادم: 10.11.19-MariaDB
-- نسخة PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- قاعدة بيانات: `real_estate_crm`
--
CREATE DATABASE IF NOT EXISTS `real_estate_crm` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `real_estate_crm`;

-- --------------------------------------------------------

--
-- بنية الجدول `employee`
--

DROP TABLE IF EXISTS `notification`;
DROP TABLE IF EXISTS `followup`;
DROP TABLE IF EXISTS `feedback`;
DROP TABLE IF EXISTS `client`;
DROP TABLE IF EXISTS `employee`;

CREATE TABLE `employee` (
  `EmployeeID` int(10) UNSIGNED NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `Role` varchar(30) NOT NULL DEFAULT 'Agent',
  `PhoneNumber` varchar(20) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `employee` (`EmployeeID`, `Name`, `Username`, `PasswordHash`, `Role`, `PhoneNumber`, `Email`) VALUES
(1, 'Mohamed Ali', 'mohamed.ali', '$2b$10$3TR94NPrgB6hY0HZbYAT7uEzeK0QASAhf0gTd90Fa5MC/VNK9UMpW', 'Admin', '01001112221', 'mohamed.ali@realestatecrm.com'),
(2, 'Sara Hassan', 'sara.hassan', '$2b$10$drzIGr63qUG.mDh7hO/vHe7lijjqeBABGWs9PeACqsVbOFUsen.jS', 'Manager', '01001112222', 'sara.hassan@realestatecrm.com'),
(3, 'Ahmed Samir', 'ahmed.samir', '$2b$10$nxdpzoz/Z9DX7URVE27xfeYmDWTHhIXcnE5N.JXc6ziTutKwuMxX.', 'Agent', '01001112223', 'ahmed.samir@realestatecrm.com'),
(4, 'Nour Khaled', 'nour.khaled', '$2b$10$ZKThyN.6Z3dIhKxXjwPOMOMqku7EVmG1MTBNqdhMNzXPqRqV0DpR2', 'Agent', '01001112224', 'nour.khaled@realestatecrm.com'),
(5, 'Karim Adel', 'karim.adel', '$2b$10$god9whZqy2KY26ehwepIqePSNVpd6./az8FkUupK0sujnEBuaz0l2', 'Agent', '01001112225', 'karim.adel@realestatecrm.com'),
(6, 'Mariam Tarek', 'mariam.tarek', '$2b$10$lvWemAaUvt3RgAyvGO4cPueGaL8W7WTgxeXh8OqSY607JwitDbkaC', 'Agent', '01001112226', 'mariam.tarek@realestatecrm.com'),
(7, 'Omar Elbaz', 'omar.elbaz', '$2b$10$CMg.xQDNUDpPIOk3FGsEQOYVabZpsi6pz1HoSTyLCj5ih8rhYmkoC', 'Agent', '01001112227', 'omar.elbaz@realestatecrm.com');

-- --------------------------------------------------------

--
-- بنية الجدول `client`
--

CREATE TABLE `client` (
  `ClientID` int(10) UNSIGNED NOT NULL,
  `EmployeeID` int(10) UNSIGNED NOT NULL,
  `ClientName` varchar(100) NOT NULL,
  `PhoneNumber` varchar(20) NOT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `Area` varchar(100) DEFAULT NULL,
  `PropertyType` varchar(50) DEFAULT NULL,
  `Budget` decimal(14,2) DEFAULT NULL,
  `DateAdded` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `client` (`ClientID`, `EmployeeID`, `ClientName`, `PhoneNumber`, `Email`, `Area`, `PropertyType`, `Budget`, `DateAdded`) VALUES
(1, 3, 'Khaled Mahmoud', '01012345601', 'khaled.mahmoud@example.com', 'New Damietta', 'Apartment', 1800000.00, '2026-11-15'),
(2, 3, 'Tarek Fawzy', '01012345602', 'tarek.fawzy@example.com', 'Fifth Settlement', 'Villa', 7500000.00, '2026-11-16'),
(3, 4, 'Omar Yassin', '01012345603', 'omar.yassin@example.com', 'Sheikh Zayed', 'Duplex', 5200000.00, '2026-11-17'),
(4, 4, 'Mona Adel', '01012345604', NULL, 'Nasr City', 'Apartment', 2100000.00, '2026-11-18'),
(5, 2, 'Hany Ibrahim', '01012345605', 'hany.ibrahim@example.com', 'Maadi', 'Office', 3400000.00, '2026-11-18'),
(6, 3, 'Laila Mostafa', '01012345606', 'laila.mostafa@example.com', '6th of October', 'Townhouse', 4600000.00, '2026-11-19'),
(7, 2, 'Youssef Nabil', '01012345607', NULL, 'New Cairo', 'Apartment', 2900000.00, '2026-11-20'),
(8, 4, 'Dina Sherif', '01012345608', 'dina.sherif@example.com', 'Sheikh Zayed', 'Villa', 9800000.00, '2026-11-21'),
(9, 5, 'Mostafa Kamal', '01012345609', 'mostafa.kamal@example.com', 'New Damietta', 'Apartment', 2200000.00, '2026-11-21'),
(10, 5, 'Salma Hisham', '01012345610', 'salma.hisham@example.com', 'Madinaty', 'Apartment', 3800000.00, '2026-11-21'),
(11, 6, 'Mahmoud Saeed', '01012345611', NULL, 'Heliopolis', 'Office', 4100000.00, '2026-11-22'),
(12, 6, 'Rania Fouad', '01012345612', 'rania.fouad@example.com', 'Fifth Settlement', 'Duplex', 6400000.00, '2026-11-22'),
(13, 7, 'Amr Diab', '01012345613', 'amr.diab@example.com', 'North Coast', 'Chalet', 5500000.00, '2026-11-22'),
(14, 7, 'Noha Ezzat', '01012345614', NULL, 'Nasr City', 'Apartment', 1650000.00, '2026-11-22'),
(15, 3, 'Wael Essam', '01012345615', 'wael.essam@example.com', 'New Administrative Capital', 'Shop', 4900000.00, '2026-11-23'),
(16, 4, 'Heba Magdy', '01012345616', 'heba.magdy@example.com', '6th of October', 'Apartment', 2450000.00, '2026-11-23'),
(17, 5, 'Sherif Lotfy', '01012345617', 'sherif.lotfy@example.com', 'New Damietta', 'Villa', 8200000.00, '2026-11-23'),
(18, 6, 'Yasmin Reda', '01012345618', NULL, 'Maadi', 'Apartment', 3100000.00, '2026-11-23'),
(19, 7, 'Adel Shaker', '01012345619', 'adel.shaker@example.com', 'Ain Sokhna', 'Chalet', 3600000.00, '2026-11-24'),
(20, 2, 'Samira Tawfik', '01012345620', 'samira.tawfik@example.com', 'Smouha', 'Apartment', 2750000.00, '2026-11-24'),
(21, 3, 'Bassem Mansour', '01012345621', 'bassem.mansour@example.com', 'New Cairo', 'Townhouse', 6900000.00, '2026-11-24'),
(22, 4, 'Farah Osama', '01012345622', NULL, 'Dokki', 'Office', 3300000.00, '2026-11-24'),
(23, 5, 'Tamer Hosny', '01012345623', 'tamer.hosny@example.com', 'Sheikh Zayed', 'Villa', 11500000.00, '2026-11-25'),
(24, 6, 'Nada Ashraf', '01012345624', 'nada.ashraf@example.com', 'New Damietta', 'Apartment', 1500000.00, '2026-11-25'),
(25, 7, 'Hazem Emam', '01012345625', 'hazem.emam@example.com', 'Mohandessin', 'Duplex', 5800000.00, '2026-11-25'),
(26, 3, 'Menna Shalaby', '01012345626', NULL, 'Rehab City', 'Apartment', 3500000.00, '2026-11-25'),
(27, 4, 'Ziad Tarek', '01012345627', 'ziad.tarek@example.com', 'Fifth Settlement', 'Apartment', 2800000.00, '2026-11-25'),
(28, 5, 'Aya Gamal', '01012345628', 'aya.gamal@example.com', '6th of October', 'Apartment', 1400000.00, '2026-11-25'),
(29, 3, 'Ibrahim Fathy', '01012345629', 'ibrahim.fathy@example.com', 'New Damietta', 'Apartment', 2350000.00, '2026-11-26'),
(30, 4, 'Sara Nader', '01012345630', 'sara.nader@example.com', 'New Cairo', 'Duplex', 5400000.00, '2026-11-26'),
(31, 5, 'Walid Soliman', '01012345631', NULL, 'Nasr City', 'Apartment', 1950000.00, '2026-11-26'),
(32, 6, 'Eman Sayed', '01012345632', 'eman.sayed@example.com', 'Sheikh Zayed', 'Townhouse', 6200000.00, '2026-11-26'),
(33, 7, 'Essam El-Hadary', '01012345633', 'essam.hadary@example.com', 'New Damietta', 'Villa', 8900000.00, '2026-11-26'),
(34, 3, 'Ramy Sabry', '01012345634', 'ramy.sabry@example.com', 'Maadi', 'Office', 3700000.00, '2026-11-26'),
(35, 7, 'Gamal Hamza', '01012345635', NULL, '6th of October', 'Apartment', 1200000.00, '2026-11-26');

-- --------------------------------------------------------

--
-- بنية الجدول `feedback`
--

CREATE TABLE `feedback` (
  `FeedbackID` int(10) UNSIGNED NOT NULL,
  `EmployeeID` int(10) UNSIGNED NOT NULL,
  `ClientID` int(10) UNSIGNED NOT NULL,
  `Status` varchar(30) NOT NULL,
  `Notes` text DEFAULT NULL,
  `FeedbackDate` date NOT NULL,
  CONSTRAINT `chk_feedback_status` CHECK (`Status` IN ('Follow-up', 'Not Interested', 'Interested Call Later', 'Cannot Afford'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `feedback` (`FeedbackID`, `EmployeeID`, `ClientID`, `Status`, `Notes`, `FeedbackDate`) VALUES
(1, 3, 1, 'Interested Call Later', 'Client requested brochure and payment plan details.', '2026-11-20'),
(2, 3, 2, 'Follow-up', 'Busy right now, asked to call back tomorrow afternoon.', '2026-11-21'),
(3, 4, 3, 'Follow-up', 'Tried calling twice, no response.', '2026-11-22'),
(4, 4, 4, 'Interested Call Later', 'Wants a 3-bedroom unit with a garden view.', '2026-11-22'),
(5, 2, 5, 'Interested Call Later', 'Office viewing agreed for the end of the week.', '2026-11-23'),
(6, 3, 6, 'Not Interested', 'Budget is below the available units.', '2026-11-23'),
(7, 2, 7, 'Interested Call Later', 'Asked for available units close to the metro.', '2026-11-24'),
(8, 4, 8, 'Follow-up', 'Will decide after discussing with family.', '2026-11-24'),
(9, 3, 1, 'Interested Call Later', 'Second call, agreed to visit the sample apartment.', '2026-11-24'),
(10, 4, 3, 'Interested Call Later', 'Answered this time and asked for duplex floor plans.', '2026-11-24'),
(11, 5, 9, 'Interested Call Later', 'Looking for immediate delivery in New Damietta.', '2026-11-22'),
(12, 5, 10, 'Follow-up', 'Requested installment simulation over 8 years.', '2026-11-22'),
(13, 6, 11, 'Cannot Afford', 'Down payment required exceeds client current liquidity.', '2026-11-23'),
(14, 6, 12, 'Interested Call Later', 'Scheduled site visit in Fifth Settlement.', '2026-11-23'),
(15, 7, 13, 'Interested Call Later', 'Interested in sea-view chalet phase 2.', '2026-11-23'),
(16, 7, 14, 'Cannot Afford', 'Prices in Nasr City exceeded client maximum budget of 1.65M.', '2026-11-23'),
(17, 3, 15, 'Follow-up', 'Comparing commercial ROI with another project.', '2026-11-24'),
(18, 4, 16, 'Interested Call Later', 'Asked for corner apartment near central park.', '2026-11-24'),
(19, 5, 17, 'Interested Call Later', 'Will bring family to inspect the standalone villa.', '2026-11-24'),
(20, 6, 18, 'Follow-up', 'Phone switched off, will retry tomorrow.', '2026-11-24'),
(21, 7, 19, 'Interested Call Later', 'Prefers ground floor chalet with private garden.', '2026-11-25'),
(22, 2, 20, 'Not Interested', 'Already purchased a unit through another broker.', '2026-11-25'),
(23, 3, 21, 'Follow-up', 'Waiting for bank loan approval update.', '2026-11-25'),
(24, 4, 22, 'Cannot Afford', 'Monthly installments are too high for current budget.', '2026-11-25'),
(25, 5, 23, 'Interested Call Later', 'VIP tour arranged for Sheikh Zayed compound.', '2026-11-25'),
(26, 6, 24, 'Cannot Afford', 'Looking for subsidized housing; current units out of reach.', '2026-11-25'),
(27, 7, 25, 'Interested Call Later', 'Asked for WhatsApp location and floor layout.', '2026-11-25'),
(28, 3, 26, 'Follow-up', 'Travelling until weekend, call back Sunday.', '2026-11-25'),
(29, 4, 27, 'Interested Call Later', 'Likes the 165 sqm layout in Fifth Settlement.', '2026-11-26'),
(30, 5, 28, 'Cannot Afford', 'Cannot afford the 15% down payment right now.', '2026-11-26'),
(31, 3, 29, 'Interested Call Later', 'Called today, very serious about New Damietta apartment.', '2026-11-26'),
(32, 4, 30, 'Follow-up', 'Requested comparison sheet between two duplexes.', '2026-11-26'),
(33, 5, 31, 'Follow-up', 'First call attempt today, left a WhatsApp message.', '2026-11-26'),
(34, 6, 32, 'Interested Call Later', 'Booked viewing for townhouse tomorrow afternoon.', '2026-11-26'),
(35, 7, 33, 'Interested Call Later', 'Wants corner villa with pool option in New Damietta.', '2026-11-26'),
(36, 3, 34, 'Follow-up', 'Needs commercial unit license details before deciding.', '2026-11-26'),
(37, 7, 35, 'Cannot Afford', 'Budget of 1.2M is not enough for 6th of October units.', '2026-11-26'),
(38, 6, 18, 'Interested Call Later', 'Second call: client answered and requested payment plan.', '2026-11-26'),
(39, 4, 8, 'Interested Call Later', 'Family approved, scheduled viewing for Saturday.', '2026-11-26'),
(40, 5, 10, 'Interested Call Later', 'Approved the 8-year plan, preparing reservation.', '2026-11-26');

-- --------------------------------------------------------

--
-- بنية الجدول `followup`
--

CREATE TABLE `followup` (
  `FollowUpID` int(10) UNSIGNED NOT NULL,
  `FeedbackID` int(10) UNSIGNED NOT NULL,
  `FollowUpDate` date NOT NULL,
  `FollowUpTime` time NOT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  CONSTRAINT `chk_followup_status` CHECK (`Status` IN ('Pending', 'Done', 'Cancelled'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `followup` (`FollowUpID`, `FeedbackID`, `FollowUpDate`, `FollowUpTime`, `Status`) VALUES
(1, 2, '2026-11-26', '14:00:00', 'Pending'),
(2, 3, '2026-11-26', '11:00:00', 'Pending'),
(3, 1, '2026-11-25', '16:30:00', 'Done'),
(4, 5, '2026-11-27', '10:00:00', 'Pending'),
(5, 4, '2026-11-24', '13:00:00', 'Done'),
(6, 6, '2026-11-24', '10:00:00', 'Cancelled'),
(7, 9, '2026-11-28', '15:00:00', 'Pending'),
(8, 10, '2026-11-26', '17:00:00', 'Pending'),
(9, 11, '2026-11-26', '16:00:00', 'Pending'),
(10, 12, '2026-11-26', '18:30:00', 'Pending'),
(11, 14, '2026-11-27', '12:00:00', 'Pending'),
(12, 15, '2026-11-27', '14:30:00', 'Pending'),
(13, 17, '2026-11-26', '19:00:00', 'Pending'),
(14, 18, '2026-11-28', '11:30:00', 'Pending'),
(15, 19, '2026-11-27', '16:00:00', 'Pending'),
(16, 21, '2026-11-28', '13:00:00', 'Pending'),
(17, 23, '2026-11-29', '12:00:00', 'Pending'),
(18, 25, '2026-11-27', '15:00:00', 'Pending'),
(19, 27, '2026-11-28', '17:00:00', 'Pending'),
(20, 28, '2026-11-29', '11:00:00', 'Pending'),
(21, 29, '2026-11-27', '13:30:00', 'Pending'),
(22, 31, '2026-11-26', '20:00:00', 'Pending'),
(23, 32, '2026-11-27', '11:00:00', 'Pending'),
(24, 33, '2026-11-26', '21:00:00', 'Pending'),
(25, 34, '2026-11-27', '16:30:00', 'Pending'),
(26, 35, '2026-11-28', '14:00:00', 'Pending'),
(27, 36, '2026-11-28', '16:00:00', 'Pending'),
(28, 39, '2026-11-28', '12:30:00', 'Pending');

-- --------------------------------------------------------

--
-- بنية الجدول `notification`
--

CREATE TABLE `notification` (
  `NotificationID` int(10) UNSIGNED NOT NULL,
  `FollowUpID` int(10) UNSIGNED NOT NULL,
  `EmployeeID` int(10) UNSIGNED NOT NULL,
  `Message` varchar(500) NOT NULL,
  `ScheduledTime` datetime NOT NULL,
  `IsSent` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `notification` (`NotificationID`, `FollowUpID`, `EmployeeID`, `Message`, `ScheduledTime`, `IsSent`) VALUES
(1, 1, 3, 'Upcoming (in 15 mins): Follow up with Tarek Fawzy regarding Villa in Fifth Settlement.', '2026-11-26 13:45:00', 1),
(2, 1, 3, 'Due Now: Follow up with Tarek Fawzy regarding Villa in Fifth Settlement.', '2026-11-26 14:00:00', 1),
(3, 2, 4, 'Upcoming (in 15 mins): Follow up with Omar Yassin regarding Duplex in Sheikh Zayed.', '2026-11-26 10:45:00', 1),
(4, 2, 4, 'Due Now: Follow up with Omar Yassin regarding Duplex in Sheikh Zayed.', '2026-11-26 11:00:00', 1),
(5, 3, 3, 'Upcoming (in 15 mins): Follow up with Khaled Mahmoud regarding Apartment in New Damietta.', '2026-11-25 16:15:00', 1),
(6, 3, 3, 'Due Now: Follow up with Khaled Mahmoud regarding Apartment in New Damietta.', '2026-11-25 16:30:00', 1),
(7, 4, 2, 'Upcoming (in 15 mins): Follow up with Hany Ibrahim regarding Office in Maadi.', '2026-11-27 09:45:00', 0),
(8, 4, 2, 'Due Now: Follow up with Hany Ibrahim regarding Office in Maadi.', '2026-11-27 10:00:00', 0),
(9, 5, 4, 'Upcoming (in 15 mins): Follow up with Mona Adel regarding Apartment in Nasr City.', '2026-11-24 12:45:00', 1),
(10, 5, 4, 'Due Now: Follow up with Mona Adel regarding Apartment in Nasr City.', '2026-11-24 13:00:00', 1),
(11, 6, 3, 'Upcoming (in 15 mins): Follow up with Laila Mostafa regarding Townhouse in 6th of October.', '2026-11-24 09:45:00', 1),
(12, 6, 3, 'Due Now: Follow up with Laila Mostafa regarding Townhouse in 6th of October.', '2026-11-24 10:00:00', 1),
(13, 7, 3, 'Upcoming (in 15 mins): Follow up with Khaled Mahmoud regarding Apartment in New Damietta.', '2026-11-28 14:45:00', 0),
(14, 7, 3, 'Due Now: Follow up with Khaled Mahmoud regarding Apartment in New Damietta.', '2026-11-28 15:00:00', 0),
(15, 8, 4, 'Upcoming (in 15 mins): Follow up with Omar Yassin regarding Duplex in Sheikh Zayed.', '2026-11-26 16:45:00', 0),
(16, 8, 4, 'Due Now: Follow up with Omar Yassin regarding Duplex in Sheikh Zayed.', '2026-11-26 17:00:00', 0),
(17, 9, 5, 'Upcoming (in 15 mins): Follow up with Mostafa Kamal regarding Apartment in New Damietta.', '2026-11-26 15:45:00', 0),
(18, 9, 5, 'Due Now: Follow up with Mostafa Kamal regarding Apartment in New Damietta.', '2026-11-26 16:00:00', 0),
(19, 10, 5, 'Upcoming (in 15 mins): Follow up with Salma Hisham regarding Apartment in Madinaty.', '2026-11-26 18:15:00', 0),
(20, 10, 5, 'Due Now: Follow up with Salma Hisham regarding Apartment in Madinaty.', '2026-11-26 18:30:00', 0),
(21, 11, 6, 'Upcoming (in 15 mins): Follow up with Rania Fouad regarding Duplex in Fifth Settlement.', '2026-11-27 11:45:00', 0),
(22, 11, 6, 'Due Now: Follow up with Rania Fouad regarding Duplex in Fifth Settlement.', '2026-11-27 12:00:00', 0),
(23, 12, 7, 'Upcoming (in 15 mins): Follow up with Amr Diab regarding Chalet in North Coast.', '2026-11-27 14:15:00', 0),
(24, 12, 7, 'Due Now: Follow up with Amr Diab regarding Chalet in North Coast.', '2026-11-27 14:30:00', 0),
(25, 13, 3, 'Upcoming (in 15 mins): Follow up with Wael Essam regarding Shop in New Administrative Capital.', '2026-11-26 18:45:00', 0),
(26, 13, 3, 'Due Now: Follow up with Wael Essam regarding Shop in New Administrative Capital.', '2026-11-26 19:00:00', 0),
(27, 14, 4, 'Upcoming (in 15 mins): Follow up with Heba Magdy regarding Apartment in 6th of October.', '2026-11-28 11:15:00', 0),
(28, 14, 4, 'Due Now: Follow up with Heba Magdy regarding Apartment in 6th of October.', '2026-11-28 11:30:00', 0),
(29, 15, 5, 'Upcoming (in 15 mins): Follow up with Sherif Lotfy regarding Villa in New Damietta.', '2026-11-27 15:45:00', 0),
(30, 15, 5, 'Due Now: Follow up with Sherif Lotfy regarding Villa in New Damietta.', '2026-11-27 16:00:00', 0),
(31, 16, 7, 'Upcoming (in 15 mins): Follow up with Adel Shaker regarding Chalet in Ain Sokhna.', '2026-11-28 12:45:00', 0),
(32, 16, 7, 'Due Now: Follow up with Adel Shaker regarding Chalet in Ain Sokhna.', '2026-11-28 13:00:00', 0),
(33, 17, 3, 'Upcoming (in 15 mins): Follow up with Bassem Mansour regarding Townhouse in New Cairo.', '2026-11-29 11:45:00', 0),
(34, 17, 3, 'Due Now: Follow up with Bassem Mansour regarding Townhouse in New Cairo.', '2026-11-29 12:00:00', 0),
(35, 18, 5, 'Upcoming (in 15 mins): Follow up with Tamer Hosny regarding Villa in Sheikh Zayed.', '2026-11-27 14:45:00', 0),
(36, 18, 5, 'Due Now: Follow up with Tamer Hosny regarding Villa in Sheikh Zayed.', '2026-11-27 15:00:00', 0),
(37, 19, 7, 'Upcoming (in 15 mins): Follow up with Hazem Emam regarding Duplex in Mohandessin.', '2026-11-28 16:45:00', 0),
(38, 19, 7, 'Due Now: Follow up with Hazem Emam regarding Duplex in Mohandessin.', '2026-11-28 17:00:00', 0),
(39, 20, 3, 'Upcoming (in 15 mins): Follow up with Menna Shalaby regarding Apartment in Rehab City.', '2026-11-29 10:45:00', 0),
(40, 20, 3, 'Due Now: Follow up with Menna Shalaby regarding Apartment in Rehab City.', '2026-11-29 11:00:00', 0),
(41, 21, 4, 'Upcoming (in 15 mins): Follow up with Ziad Tarek regarding Apartment in Fifth Settlement.', '2026-11-27 13:15:00', 0),
(42, 21, 4, 'Due Now: Follow up with Ziad Tarek regarding Apartment in Fifth Settlement.', '2026-11-27 13:30:00', 0),
(43, 22, 3, 'Upcoming (in 15 mins): Follow up with Ibrahim Fathy regarding Apartment in New Damietta.', '2026-11-26 19:45:00', 0),
(44, 22, 3, 'Due Now: Follow up with Ibrahim Fathy regarding Apartment in New Damietta.', '2026-11-26 20:00:00', 0),
(45, 23, 4, 'Upcoming (in 15 mins): Follow up with Sara Nader regarding Duplex in New Cairo.', '2026-11-27 10:45:00', 0),
(46, 23, 4, 'Due Now: Follow up with Sara Nader regarding Duplex in New Cairo.', '2026-11-27 11:00:00', 0),
(47, 24, 5, 'Upcoming (in 15 mins): Follow up with Walid Soliman regarding Apartment in Nasr City.', '2026-11-26 20:45:00', 0),
(48, 24, 5, 'Due Now: Follow up with Walid Soliman regarding Apartment in Nasr City.', '2026-11-26 21:00:00', 0),
(49, 25, 6, 'Upcoming (in 15 mins): Follow up with Eman Sayed regarding Townhouse in Sheikh Zayed.', '2026-11-27 16:15:00', 0),
(50, 25, 6, 'Due Now: Follow up with Eman Sayed regarding Townhouse in Sheikh Zayed.', '2026-11-27 16:30:00', 0),
(51, 26, 7, 'Upcoming (in 15 mins): Follow up with Essam El-Hadary regarding Villa in New Damietta.', '2026-11-28 13:45:00', 0),
(52, 26, 7, 'Due Now: Follow up with Essam El-Hadary regarding Villa in New Damietta.', '2026-11-28 14:00:00', 0),
(53, 27, 3, 'Upcoming (in 15 mins): Follow up with Ramy Sabry regarding Office in Maadi.', '2026-11-28 15:45:00', 0),
(54, 27, 3, 'Due Now: Follow up with Ramy Sabry regarding Office in Maadi.', '2026-11-28 16:00:00', 0),
(55, 28, 4, 'Upcoming (in 15 mins): Follow up with Dina Sherif regarding Villa in Sheikh Zayed.', '2026-11-28 12:15:00', 0),
(56, 28, 4, 'Due Now: Follow up with Dina Sherif regarding Villa in Sheikh Zayed.', '2026-11-28 12:30:00', 0);

--
-- Indexes for dumped tables
--

ALTER TABLE `employee`
  ADD PRIMARY KEY (`EmployeeID`),
  ADD UNIQUE KEY `uq_employee_username` (`Username`),
  ADD UNIQUE KEY `uq_employee_email` (`Email`);

ALTER TABLE `client`
  ADD PRIMARY KEY (`ClientID`),
  ADD UNIQUE KEY `uq_client_phone` (`PhoneNumber`),
  ADD KEY `fk_client_employee` (`EmployeeID`),
  ADD KEY `idx_client_name` (`ClientName`),
  ADD KEY `idx_client_date_added` (`DateAdded`);

ALTER TABLE `feedback`
  ADD PRIMARY KEY (`FeedbackID`),
  ADD KEY `fk_feedback_employee` (`EmployeeID`),
  ADD KEY `idx_feedback_client_date` (`ClientID`,`FeedbackDate`);

ALTER TABLE `followup`
  ADD PRIMARY KEY (`FollowUpID`),
  ADD KEY `fk_followup_feedback` (`FeedbackID`),
  ADD KEY `idx_followup_due` (`FollowUpDate`,`FollowUpTime`,`Status`);

ALTER TABLE `notification`
  ADD PRIMARY KEY (`NotificationID`),
  ADD KEY `fk_notification_followup` (`FollowUpID`),
  ADD KEY `fk_notification_employee` (`EmployeeID`),
  ADD KEY `idx_notification_pending` (`IsSent`,`ScheduledTime`);

--
-- AUTO_INCREMENT for dumped tables
--

ALTER TABLE `employee`
  MODIFY `EmployeeID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

ALTER TABLE `client`
  MODIFY `ClientID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

ALTER TABLE `feedback`
  MODIFY `FeedbackID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

ALTER TABLE `followup`
  MODIFY `FollowUpID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

ALTER TABLE `notification`
  MODIFY `NotificationID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- القيود المفروضة على الجداول الملقاة
--

ALTER TABLE `client`
  ADD CONSTRAINT `fk_client_employee` FOREIGN KEY (`EmployeeID`) REFERENCES `employee` (`EmployeeID`) ON UPDATE CASCADE;

ALTER TABLE `feedback`
  ADD CONSTRAINT `fk_feedback_client` FOREIGN KEY (`ClientID`) REFERENCES `client` (`ClientID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_feedback_employee` FOREIGN KEY (`EmployeeID`) REFERENCES `employee` (`EmployeeID`) ON UPDATE CASCADE;

ALTER TABLE `followup`
  ADD CONSTRAINT `fk_followup_feedback` FOREIGN KEY (`FeedbackID`) REFERENCES `feedback` (`FeedbackID`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `notification`
  ADD CONSTRAINT `fk_notification_employee` FOREIGN KEY (`EmployeeID`) REFERENCES `employee` (`EmployeeID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notification_followup` FOREIGN KEY (`FollowUpID`) REFERENCES `followup` (`FollowUpID`) ON DELETE CASCADE ON UPDATE CASCADE;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
