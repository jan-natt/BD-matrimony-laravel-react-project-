-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 19, 2025 at 05:28 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bb`
--

-- --------------------------------------------------------

--
-- Table structure for table `agent_requests`
--

CREATE TABLE `agent_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agent_requests`
--

INSERT INTO `agent_requests` (`id`, `user_id`, `name`, `email`, `phone`, `district_id`, `city_id`, `area_id`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 8, 'nupur', 'nupur@gmail.com', '01816158511', 1, 1, 1, 'vbnm', 'approved', '2025-09-27 15:28:12', '2025-09-27 15:28:47'),
(2, 10, 'jannat', 'j@gmail.com', '01816158511', 1, 1, 1, 'hiii', 'approved', '2025-09-29 10:22:24', '2025-09-29 10:25:06');

-- --------------------------------------------------------

--
-- Table structure for table `biodatas`
--

CREATE TABLE `biodatas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `biodata_for` enum('নিজের জন্য','ভাইয়ের জন্য','বোনের জন্য','আত্মীয়ের জন্য','অন্যের জন্য') NOT NULL,
  `biodata_type` enum('পাত্র','পাত্রী') NOT NULL,
  `gender` enum('পুরুষ','মহিলা') NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `age` int(11) NOT NULL,
  `marital_status` enum('অবিবাহিত','বিবাহিত','তালাকপ্রাপ্ত','বিধবা') NOT NULL,
  `birth_date` date NOT NULL,
  `height_feet` decimal(3,1) NOT NULL,
  `height_inches` decimal(3,1) NOT NULL,
  `height` int(11) DEFAULT NULL,
  `weight_kg` int(11) NOT NULL,
  `complexion` varchar(255) NOT NULL,
  `blood_group` varchar(255) DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `division_id` bigint(20) UNSIGNED NOT NULL,
  `district_id` bigint(20) UNSIGNED NOT NULL,
  `upazila_id` bigint(20) UNSIGNED NOT NULL,
  `union_id` bigint(20) UNSIGNED DEFAULT NULL,
  `area_name` varchar(255) NOT NULL,
  `grew_up_location` varchar(255) NOT NULL,
  `nationality` varchar(255) NOT NULL DEFAULT 'বাংলাদেশী',
  `religion` varchar(255) NOT NULL DEFAULT 'ইসলাম',
  `sect` varchar(255) NOT NULL DEFAULT 'সুন্নি',
  `prayer_status` enum('নিয়মিত','কদাচিৎ','বিরতিহীন') NOT NULL,
  `quran_recitation` enum('হাফিজ','পারদর্শী','মাধ্যমিক','প্রাথমিক') NOT NULL,
  `beard_status` enum('রাখি','রাখি না') DEFAULT NULL,
  `hijab_status` enum('পরি','পরি না') DEFAULT NULL,
  `education_system` enum('সাধারণ','কওমি','আলিয়া','ইংলিশ মিডিয়াম') NOT NULL,
  `educational_qualification` varchar(255) NOT NULL,
  `ssc_year` year(4) DEFAULT NULL,
  `ssc_subject` varchar(255) DEFAULT NULL,
  `ssc_result` varchar(255) DEFAULT NULL,
  `ssc_institute` varchar(255) DEFAULT NULL,
  `hsc_year` year(4) DEFAULT NULL,
  `hsc_subject` varchar(255) DEFAULT NULL,
  `hsc_result` varchar(255) DEFAULT NULL,
  `hsc_institute` varchar(255) DEFAULT NULL,
  `honors_year` year(4) DEFAULT NULL,
  `honors_subject` varchar(255) DEFAULT NULL,
  `honors_result` varchar(255) DEFAULT NULL,
  `honors_institute` varchar(255) DEFAULT NULL,
  `masters_year` year(4) DEFAULT NULL,
  `masters_subject` varchar(255) DEFAULT NULL,
  `masters_result` varchar(255) DEFAULT NULL,
  `masters_institute` varchar(255) DEFAULT NULL,
  `father_name` varchar(255) NOT NULL,
  `mother_name` varchar(255) NOT NULL,
  `is_father_alive` tinyint(1) NOT NULL DEFAULT 1,
  `father_occupation` varchar(255) NOT NULL,
  `siblings` int(11) NOT NULL DEFAULT 0,
  `family_type` enum('একক','যৌথ') NOT NULL,
  `family_status` enum('উচ্চ','উচ্চ মধ্যবিত্ত','মধ্যবিত্ত','নিম্ন মধ্যবিত্ত','নিম্নবিত্ত') NOT NULL,
  `family_religious_environment` enum('অত্যন্ত ধর্মনিষ্ঠ','ধর্মনিষ্ঠ','মধ্যপন্থী','নমনীয়') NOT NULL,
  `outside_clothing` enum('বুর্শা','নিকাব','হিজাব','সাধারণ') NOT NULL,
  `occupation` varchar(255) NOT NULL,
  `occupation_description` text DEFAULT NULL,
  `monthly_income` int(11) DEFAULT NULL,
  `about_myself` text DEFAULT NULL,
  `partner_expectations` text DEFAULT NULL,
  `preferred_complexion` varchar(255) DEFAULT NULL,
  `preferred_min_height` int(11) DEFAULT NULL,
  `preferred_max_height` int(11) DEFAULT NULL,
  `preferred_min_age` int(11) DEFAULT NULL,
  `preferred_max_age` int(11) DEFAULT NULL,
  `preferred_education` varchar(255) DEFAULT NULL,
  `specific_expectations` text DEFAULT NULL,
  `preferred_financial_status` enum('উচ্চ','উচ্চ মধ্যবিত্ত','মধ্যবিত্ত','নিম্ন মধ্যবিত্ত') DEFAULT NULL,
  `contact_person` varchar(255) NOT NULL,
  `contact_number` varchar(255) NOT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `admin_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `biodatas`
--

INSERT INTO `biodatas` (`id`, `user_id`, `biodata_for`, `biodata_type`, `gender`, `full_name`, `age`, `marital_status`, `birth_date`, `height_feet`, `height_inches`, `height`, `weight_kg`, `complexion`, `blood_group`, `country_id`, `division_id`, `district_id`, `upazila_id`, `union_id`, `area_name`, `grew_up_location`, `nationality`, `religion`, `sect`, `prayer_status`, `quran_recitation`, `beard_status`, `hijab_status`, `education_system`, `educational_qualification`, `ssc_year`, `ssc_subject`, `ssc_result`, `ssc_institute`, `hsc_year`, `hsc_subject`, `hsc_result`, `hsc_institute`, `honors_year`, `honors_subject`, `honors_result`, `honors_institute`, `masters_year`, `masters_subject`, `masters_result`, `masters_institute`, `father_name`, `mother_name`, `is_father_alive`, `father_occupation`, `siblings`, `family_type`, `family_status`, `family_religious_environment`, `outside_clothing`, `occupation`, `occupation_description`, `monthly_income`, `about_myself`, `partner_expectations`, `preferred_complexion`, `preferred_min_height`, `preferred_max_height`, `preferred_min_age`, `preferred_max_age`, `preferred_education`, `specific_expectations`, `preferred_financial_status`, `contact_person`, `contact_number`, `contact_email`, `photo_path`, `status`, `admin_notes`, `created_at`, `updated_at`) VALUES
(1, 1, 'অন্যের জন্য', 'পাত্র', 'পুরুষ', 'nvdrnv', 50, 'অবিবাহিত', '2000-06-06', 5.0, 10.0, 178, 50, 'ফর্সা', 'AB-', 1, 1, 1, 1, 1, 'njj', 'bjnk', 'বাংলাদেশী', 'ইসলাম', 'সুন্নি', 'কদাচিৎ', 'পারদর্শী', 'রাখি', 'পরি না', 'কওমি', 'bjbn', '2016', 'uuehfue', 'fehfu', 'jijrdiwjf', '2018', 'jnvje', 'nejvn', 'kckecf', '2022', 'ncdnv', 'dnv medn', 'ncjfn', '2024', 'njdnv', 'kefj', 'jnek', 'fwjenfj', 'ebehfb', 1, 'jndjwhnd', 1, 'একক', 'উচ্চ', 'অত্যন্ত ধর্মনিষ্ঠ', 'নিকাব', 'nfkej', 'jens', 2500, 'jscsfn', 'efbcjcb', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'nsjfsj', '595235', 'shilu8781@gmail.com', NULL, 'approved', NULL, '2025-09-26 07:22:06', '2025-09-26 08:27:51'),
(2, 3, 'নিজের জন্য', 'পাত্র', 'পুরুষ', 'আহমেদ হাসান', 28, 'অবিবাহিত', '1996-05-15', 5.0, 8.0, 173, 65, 'গৌরবর্ণ', 'B+', 1, 1, 1, 1, 1, 'মিরপুর ১০', 'ঢাকা', 'বাংলাদেশী', 'ইসলাম', 'সুন্নি', 'নিয়মিত', 'মাধ্যমিক', 'রাখি', NULL, 'সাধারণ', 'বিএসসি ইন কম্পিউটার সায়েন্স', '2012', 'বিজ্ঞান', '4.50', 'মিরপুর বাংলা উচ্চ বিদ্যালয়', '2014', 'বিজ্ঞান', '4.80', 'ঢাকা কলেজ', '2018', 'কম্পিউটার সায়েন্স', '3.25', 'ঢাকা বিশ্ববিদ্যালয়', NULL, NULL, NULL, NULL, 'মোঃ কামাল হোসেন', 'আয়েশা বেগম', 1, 'ব্যবসায়ী', 2, 'একক', 'মধ্যবিত্ত', 'ধর্মনিষ্ঠ', 'সাধারণ', 'সফটওয়্যার ডেভেলপার', 'প্রাইভেট কোম্পানিতে কাজ করি', 50000, 'আমি একজন ধর্মপ্রাণ মুসলিম যুবক। পড়ালেখা ও কাজের পাশাপাশি ধর্মীয় কাজে অংশগ্রহণ করি।', 'ধর্মপরায়ণ ও শিক্ষিতা পাত্রী চাই।', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'মোঃ কামাল হোসেন', '01711223344', 'ahmed@gmail.com', NULL, 'approved', NULL, NULL, NULL),
(3, 4, 'ভাইয়ের জন্য', 'পাত্রী', 'মহিলা', 'ফাতেমা বেগম', 24, 'অবিবাহিত', '2000-08-20', 5.0, 2.0, 157, 52, 'ফর্সা', 'O+', 1, 6, 7, 6, 4, 'সিলেট সদর', 'সিলেট', 'বাংলাদেশী', 'ইসলাম', 'সুন্নি', 'নিয়মিত', 'পারদর্শী', NULL, 'পরি', 'সাধারণ', 'এমএসসি ইন কেমিস্ট্রি', '2016', 'বিজ্ঞান', '5.00', 'সিলেট সরকারি বালিকা উচ্চ বিদ্যালয়', '2018', 'বিজ্ঞান', '5.00', 'সিলেট সরকারি মহিলা কলেজ', '2022', 'কেমিস্ট্রি', '3.75', 'শাহজালাল বিজ্ঞান ও প্রযুক্তি বিশ্ববিদ্যালয়', '2024', 'কেমিস্ট্রি', '3.80', 'শাহজালাল বিজ্ঞান ও প্রযুক্তি বিশ্ববিদ্যালয়', 'মোঃ আলী আহমেদ', 'সালমা বেগম', 1, 'অধ্যাপক', 3, 'একক', 'উচ্চ মধ্যবিত্ত', 'অত্যন্ত ধর্মনিষ্ঠ', 'হিজাব', 'রিসার্চ অ্যাসিসটেন্ট', 'বিশ্ববিদ্যালয়ে গবেষণা কাজ করি', 30000, 'আমি ধর্মপরায়ণ মহিলা, পড়ালেখা ও গবেষণার পাশাপাশি ধর্মীয় কাজ করি।', 'ধর্মপ্রাণ ও শিক্ষিত পাত্র চাই।', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'মোঃ আলী আহমেদ', '01811223344', 'fatema@gmail.com', NULL, 'approved', NULL, NULL, NULL),
(5, 7, 'নিজের জন্য', 'পাত্রী', 'পুরুষ', 'kdjfiej', 26, 'অবিবাহিত', '2000-01-01', 5.0, 7.0, 170, 54, 'উজ্জ্বল', 'B+', 1, 1, 1, 1, 1, 'fegfyeg', 'gfyegf', 'বাংলাদেশী', 'ইসলাম', 'সুন্নি', 'কদাচিৎ', 'হাফিজ', 'রাখি না', 'পরি না', 'সাধারণ', 'dchbqwvufedvievdjvndebnuhnfvedvnjdnvujvnhuud', '2014', 'jngrjdv', 'jjffdnvj', 'nvjdvd', '2016', 'jndvednvned', 'jbjdncjd', 'ndncjs', '2022', 'jdvndj', 'jjdncsna', 'isfcedncn', '2024', 'nvisdnvikdnrv', 'v dn', 'jjn cs cms', 'wcfunujsbvh', 'jvksdnvkdm', 1, 'bdvdnd', 1, 'একক', 'নিম্নবিত্ত', 'মধ্যপন্থী', 'হিজাব', 'nkncksncsn', 'jsc s nd', 5000, 'djvkdmvnf', 'erhrdhnvjfdn', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'hbchbhsb', '0568146452', 'j@gmail.com', NULL, 'approved', NULL, '2025-09-27 01:03:48', '2025-09-27 01:06:35'),
(6, 9, 'নিজের জন্য', 'পাত্রী', 'পুরুষ', 'as', 25, 'অবিবাহিত', '2000-03-03', 4.0, 7.0, 140, 57, 'উজ্জ্বল', 'B+', 1, 1, 1, 1, 1, 'mirpur', 'mirpur', 'বাংলাদেশী', 'ইসলাম', 'সুন্নি', 'নিয়মিত', 'মাধ্যমিক', NULL, NULL, 'সাধারণ', 'এসএসসি - ঢাকা বোর্ড (২০১৫), এইচএসসি - ঢাকা কলেজ (২০১৭), বিএসসি - ঢাকা বিশ্ববিদ্যালয় (২০২১)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ak', 'am', 1, 'job', 5, 'একক', 'মধ্যবিত্ত', 'ধর্মনিষ্ঠ', 'সাধারণ', 'teacher', NULL, NULL, 'na', 'ma', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'as', '01584675244', 'as@gmail.com', NULL, 'approved', NULL, '2025-09-27 17:49:46', '2025-09-27 17:50:27'),
(7, 10, 'নিজের জন্য', 'পাত্র', 'মহিলা', 'jannatul ferdous', 26, 'অবিবাহিত', '2000-03-06', 5.0, 2.0, 157, 54, 'শ্যামলা', 'B+', 1, 1, 1, 1, 1, 'mirpur', 'mirpur', 'বাংলাদেশী', 'ইসলাম', 'সুন্নি', 'নিয়মিত', 'মাধ্যমিক', NULL, 'পরি', 'সাধারণ', 'এসএসসি - ঢাকা বোর্ড (২০১৫), এইচএসসি - ঢাকা কলেজ (২০১৭), বিএসসি - ঢাকা বিশ্ববিদ্যালয় (২০২১)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'alim', 'rabeya', 1, 'buisness', 0, 'যৌথ', 'নিম্ন মধ্যবিত্ত', 'মধ্যপন্থী', 'সাধারণ', 'devoloper', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'jannat', '01816158511', NULL, NULL, 'approved', NULL, '2025-09-29 10:21:10', '2025-09-29 10:24:41');

-- --------------------------------------------------------

--
-- Table structure for table `biodata_purchase_requests`
--

CREATE TABLE `biodata_purchase_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `biodata_id` bigint(20) UNSIGNED NOT NULL,
  `payment_proof` varchar(255) DEFAULT NULL,
  `payment_number` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `biodata_purchase_requests`
--

INSERT INTO `biodata_purchase_requests` (`id`, `user_id`, `biodata_id`, `payment_proof`, `payment_number`, `status`, `created_at`, `updated_at`) VALUES
(1, 6, 5, 'payment-proofs/OPNaVpnBKNYalcZkizCPnKu0TaDqcPDRm8J37nQP.png', 'ncjwcnfjeuh', 'approved', '2025-09-27 01:23:24', '2025-09-27 01:23:57'),
(2, 9, 2, 'payment-proofs/wIi3aS3ud1DhL98QXmHxuMxFJDzRRAlAQaFp259I.png', '01248458544', 'approved', '2025-09-27 18:59:59', '2025-09-27 19:05:25'),
(3, 9, 3, 'payment-proofs/7Fx2zZ0ULiv3yUur6Lk5ASDNnGhKn18zelNLOVOo.png', '01234567899', 'approved', '2025-09-27 19:03:30', '2025-09-27 19:03:52');

-- --------------------------------------------------------

--
-- Table structure for table `commission_rates`
--

CREATE TABLE `commission_rates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `min_points` int(11) NOT NULL,
  `max_points` int(11) NOT NULL,
  `commission_points` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `commission_rates`
--

INSERT INTO `commission_rates` (`id`, `min_points`, `max_points`, `commission_points`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 0, 100, 10, 1, NULL, NULL),
(2, 101, 500, 50, 1, NULL, NULL),
(3, 502, 1000, 100, 1, NULL, '2025-09-29 10:56:45'),
(4, 1001, 999999, 200, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `commission_requests`
--

CREATE TABLE `commission_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `points_requested` int(11) NOT NULL,
  `proof` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `commission_requests`
--

INSERT INTO `commission_requests` (`id`, `user_id`, `agent_id`, `points_requested`, `proof`, `status`, `created_at`, `updated_at`) VALUES
(1, 9, 8, 10, 'n,,', 'approved', '2025-09-27 19:57:38', '2025-09-27 19:57:56');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_bn` varchar(255) NOT NULL,
  `code` varchar(10) NOT NULL,
  `phone_code` varchar(10) NOT NULL,
  `currency` varchar(50) DEFAULT NULL,
  `currency_code` varchar(10) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `name`, `name_bn`, `code`, `phone_code`, `currency`, `currency_code`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Bangladesh', 'বাংলাদেশ', 'BD', '+880', 'Taka', 'BDT', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(2, 'India', 'ভারত', 'IN', '+91', 'Rupee', 'INR', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(3, 'Saudi Arabia', 'সৌদি আরব', 'SA', '+966', 'Riyal', 'SAR', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(4, 'United Arab Emirates', 'সংযুক্ত আরব আমিরাত', 'AE', '+971', 'Dirham', 'AED', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(5, 'United States', 'যুক্তরাষ্ট্র', 'US', '+1', 'Dollar', 'USD', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51');

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `division_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_bn` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `division_id`, `name`, `name_bn`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dhaka', 'ঢাকা', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(2, 1, 'Gazipur', 'গাজীপুর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(3, 1, 'Narayanganj', 'নারায়ণগঞ্জ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(4, 1, 'Tangail', 'টাঙ্গাইল', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(5, 1, 'Manikganj', 'মানিকগঞ্জ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(6, 2, 'Chattogram', 'চট্টগ্রাম', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(7, 2, 'Cox\'s Bazar', 'কক্সবাজার', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(8, 2, 'Rangamati', 'রাঙ্গামাটি', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(9, 2, 'Bandarban', 'বান্দরবান', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(10, 3, 'Rajshahi', 'রাজশাহী', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(11, 3, 'Natore', 'নাটোর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(12, 3, 'Naogaon', 'নওগাঁ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(13, 6, 'Sylhet', 'সিলেট', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(14, 6, 'Moulvibazar', 'মৌলভীবাজার', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(15, 6, 'Habiganj', 'হবিগঞ্জ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(16, 5, 'Barishal', 'বরিশাল', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(17, 5, 'Patuakhali', 'পটুয়াখালী', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(18, 5, 'Bhola', 'ভোলা', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52');

-- --------------------------------------------------------

--
-- Table structure for table `divisions`
--

CREATE TABLE `divisions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_bn` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `divisions`
--

INSERT INTO `divisions` (`id`, `country_id`, `name`, `name_bn`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dhaka', 'ঢাকা', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(2, 1, 'Chattogram', 'চট্টগ্রাম', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(3, 1, 'Rajshahi', 'রাজশাহী', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(4, 1, 'Khulna', 'খুলনা', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(5, 1, 'Barishal', 'বরিশাল', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(6, 1, 'Sylhet', 'সিলেট', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(7, 1, 'Rangpur', 'রংপুর', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51'),
(8, 1, 'Mymensingh', 'ময়মনসিংহ', 1, '2025-09-26 03:33:51', '2025-09-26 03:33:51');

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
(5, '2025_09_15_152924_create_proposals_table', 2),
(6, '2025_09_15_152957_create_products_table', 2),
(7, '2025_09_16_000000_add_assigned_agent_to_proposals_table', 2),
(8, '2025_09_16_162326_create_settings_table', 2),
(9, '2025_09_16_162550_add_biodata_unlocked_to_users_table', 2),
(10, '2025_09_10_000001_create_countries_table', 3),
(11, '2025_09_10_000002_create_divisions_table', 3),
(12, '2025_09_10_000003_create_districts_table', 3),
(13, '2025_09_10_000004_create_upazilas_table', 3),
(14, '2025_09_10_000005_create_unions_table', 3),
(15, '2025_09_10_000006_create_biodatas_table', 3),
(16, '2025_09_16_180115_create_agent_requests_table', 3),
(17, '2025_09_18_203928_create_biodata_purchase_requests_table', 4),
(18, '2025_09_18_204231_add_free_views_used_to_users_table', 4),
(19, '2025_09_18_215625_add_viewed_biodata_ids_to_users_table', 4),
(20, '2025_09_20_161132_add_agent_code_to_users_table', 4),
(21, '2025_09_20_164219_add_location_fields_to_users_table', 5),
(22, '2025_09_20_164232_add_city_to_biodata_table', 3),
(23, '2025_09_21_000000_create_product_purchase_requests_table', 6),
(24, '2025_09_22_154207_update_product_purchase_requests_for_points_only', 6),
(25, '2025_09_23_213919_fix_agent_requests_table_structure', 6),
(26, '2025_09_23_220104_create_commission_requests_table', 6),
(27, '2025_09_23_221703_create_commission_rates_table', 6),
(28, '2025_09_23_225350_create_point_conversion_requests_table', 6),
(29, '2025_09_23_230000_create_point_conversion_withdrawals_table', 6),
(30, '2025_09_24_000000_add_indexes_to_point_conversion_optimization', 6),
(31, '2025_09_26_105740_create_notifications_table', 7),
(32, '2025_09_26_120824_fix_biodatas_table_columns', 8),
(33, '2025_09_26_122043_add_height_to_biodatas_table', 9),
(34, '2025_09_27_190614_add_attachment_path_to_proposals_table', 10);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('1274a932-2b47-4e74-aa84-017c311af586', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 6, '{\"title\":\"Points Earned!\",\"message\":\"You earned 10 points for welcome bonus\",\"points\":10,\"reason\":\"welcome bonus\",\"total_points\":10,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-27 00:00:02', '2025-09-27 00:00:02'),
('1869c706-ccb9-469c-b249-6176d595c2d3', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 8, '{\"title\":\"Points Earned!\",\"message\":\"You earned 100 points for referral\",\"points\":100,\"reason\":\"referral\",\"total_points\":200,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-27 15:47:42', '2025-09-27 15:47:42'),
('33ceea6b-9ee1-4a25-a6d1-9fff0a8f9e9a', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 7, '{\"title\":\"Points Earned!\",\"message\":\"You earned 50 points for referral bonus\",\"points\":50,\"reason\":\"referral bonus\",\"total_points\":100,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-27 00:49:09', '2025-09-27 00:49:09'),
('3d1d7b9c-bebd-46d2-a359-238078c3dc0f', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 8, '{\"title\":\"Points Earned!\",\"message\":\"You earned 50 points for referral bonus\",\"points\":50,\"reason\":\"referral bonus\",\"total_points\":100,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-27 15:06:17', '2025-09-27 15:06:17'),
('47a51ccf-9f99-4fb0-9c1b-3c1a4669216c', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 9, '{\"title\":\"Points Earned!\",\"message\":\"You earned 50 points for referral bonus\",\"points\":50,\"reason\":\"referral bonus\",\"total_points\":100,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-27 15:47:42', '2025-09-27 15:47:42'),
('49a18a4e-84c9-4641-b3f8-3f2dfdf84a11', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 6, '{\"title\":\"Points Earned!\",\"message\":\"You earned 100 points for referral\",\"points\":100,\"reason\":\"referral\",\"total_points\":110,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-27 00:49:09', '2025-09-27 00:49:09'),
('a6e34b71-be78-4ec0-af11-c60b69304402', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 10, '{\"title\":\"Points Earned!\",\"message\":\"You earned 10 points for welcome bonus\",\"points\":10,\"reason\":\"welcome bonus\",\"total_points\":10,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-29 09:54:46', '2025-09-29 09:54:46'),
('c6ac76bc-46b5-45e7-bccc-82ca9774f43a', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 1, '{\"title\":\"Points Earned!\",\"message\":\"You earned 100 points for referral\",\"points\":100,\"reason\":\"referral\",\"total_points\":110,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', NULL, '2025-09-27 15:06:17', '2025-09-27 15:06:17'),
('ce0f530c-21db-4b3e-be30-8ce7db701802', 'App\\Notifications\\PointsEarnedNotification', 'App\\Models\\User', 2, '{\"title\":\"Points Earned!\",\"message\":\"You earned 10 points for welcome bonus\",\"points\":10,\"reason\":\"welcome bonus\",\"total_points\":10,\"action_url\":\"\\/dashboard\",\"type\":\"points_earned\"}', '2025-09-26 08:27:40', '2025-09-26 08:07:11', '2025-09-26 08:27:40'),
('ce0f530c-21db-4b3e-be30-8ce7db701803', 'App\\Notifications\\ProposalReceived', 'App\\Models\\User', 4, '{\"title\":\"New Proposal Received\",\"message\":\"You have received a new marriage proposal\",\"proposal_id\":1,\"action_url\":\"\\/proposals\\/1\"}', NULL, '2025-09-26 04:00:00', NULL),
('ce0f530c-21db-4b3e-be30-8ce7db701804', 'App\\Notifications\\BiodataApproved', 'App\\Models\\User', 3, '{\"title\":\"Biodata Approved\",\"message\":\"Your biodata has been approved by admin\",\"biodata_id\":2,\"action_url\":\"\\/biodata\\/2\"}', NULL, '2025-09-26 03:30:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `point_conversion_requests`
--

CREATE TABLE `point_conversion_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `points_to_convert` int(11) NOT NULL,
  `tk_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `admin_notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `point_conversion_requests`
--

INSERT INTO `point_conversion_requests` (`id`, `user_id`, `points_to_convert`, `tk_amount`, `status`, `admin_notes`, `created_at`, `updated_at`) VALUES
(1, 8, 20000, 2000.00, 'approved', 'Approved on 2025-09-28 01:33:33', '2025-09-27 19:33:05', '2025-09-27 19:33:33');

-- --------------------------------------------------------

--
-- Table structure for table `point_conversion_withdrawals`
--

CREATE TABLE `point_conversion_withdrawals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversion_request_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `account_number` varchar(255) NOT NULL,
  `payment_system` enum('bkash','nagad','rocket','bank') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('pending','processing','completed','rejected') NOT NULL DEFAULT 'pending',
  `admin_notes` text DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `point_conversion_withdrawals`
--

INSERT INTO `point_conversion_withdrawals` (`id`, `conversion_request_id`, `user_id`, `message`, `account_number`, `payment_system`, `amount`, `status`, `admin_notes`, `processed_at`, `created_at`, `updated_at`) VALUES
(1, 1, 8, '018465811', '123456789', 'bkash', 2000.00, 'completed', NULL, '2025-09-27 19:35:32', '2025-09-27 19:34:15', '2025-09-27 19:35:47');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `category` varchar(255) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `category`, `image_path`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Premium Membership 1 Month', '1 মাসের প্রিমিয়াম মেম্বারশিপ', 5000.00, 'membership', NULL, 999, 1, NULL, '2025-09-26 16:04:02'),
(2, 'Gold Membership 3 Months', '3 মাসের গোল্ড মেম্বারশিপ', 1200.00, 'membership', NULL, 999, 1, NULL, NULL),
(3, 'Biodata View Pack (10 views)', '১০টি বায়োডাটা দেখার সুযোগ', 300.00, 'biodata_views', NULL, 999, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_purchase_requests`
--

CREATE TABLE `product_purchase_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `points_cost` int(11) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `proposals`
--

CREATE TABLE `proposals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `receiver_id` bigint(20) UNSIGNED NOT NULL,
  `sender_biodata_id` bigint(20) UNSIGNED NOT NULL,
  `receiver_biodata_id` bigint(20) UNSIGNED NOT NULL,
  `message` text DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  `status` enum('pending','accepted','rejected') NOT NULL DEFAULT 'pending',
  `assigned_agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `proposals`
--

INSERT INTO `proposals` (`id`, `sender_id`, `receiver_id`, `sender_biodata_id`, `receiver_biodata_id`, `message`, `attachment_path`, `status`, `assigned_agent_id`, `created_at`, `updated_at`) VALUES
(1, 3, 4, 2, 3, 'আপনার বায়োডাটা দেখে খুবই ভালো লেগেছে। বিস্তারিত আলোচনার জন্য যোগাযোগ করতে চাই।', NULL, 'pending', NULL, NULL, NULL),
(2, 1, 4, 1, 3, 'আপনার প্রোফাইলটি আমার পছন্দ হয়েছে। আলোচনার সুযোগ দিন।', NULL, 'rejected', NULL, NULL, '2025-09-26 15:56:42'),
(3, 1, 1, 1, 1, 'nlkm;,;,', NULL, 'rejected', NULL, '2025-09-27 14:00:42', '2025-09-27 14:02:01'),
(4, 1, 7, 1, 5, NULL, NULL, 'pending', NULL, '2025-09-27 14:45:25', '2025-09-27 14:45:25'),
(5, 9, 1, 6, 1, 'dff', NULL, 'pending', NULL, '2025-09-27 17:53:16', '2025-09-27 17:53:16'),
(6, 9, 4, 6, 3, 'hii', NULL, 'pending', NULL, '2025-09-27 17:55:00', '2025-09-27 17:55:00'),
(7, 9, 3, 6, 2, 'plz', NULL, 'pending', NULL, '2025-09-27 19:05:39', '2025-09-27 19:05:39');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'free_biodata_views', '3', NULL, NULL),
(2, 'biodata_view_cost', '10', NULL, NULL),
(3, 'referral_bonus_points', '20', NULL, NULL),
(4, 'welcome_bonus_points', '10', NULL, NULL),
(5, 'free_user_biodata_limit', '3', '2025-09-26 22:20:12', '2025-09-26 22:20:12'),
(6, 'biodata_unlock_price', '100', '2025-09-26 22:20:12', '2025-09-26 22:20:12'),
(7, 'biodata_unlock_price_money', '100', '2025-09-26 22:20:12', '2025-09-28 11:59:41'),
(8, 'max_referral_points_limit', '100', '2025-09-26 22:20:12', '2025-09-26 22:20:12'),
(9, 'point_price_points', '1000', '2025-09-26 22:20:12', '2025-09-26 22:20:12'),
(10, 'point_price_tk', '100', '2025-09-26 22:20:12', '2025-09-26 22:20:12'),
(11, 'website_title', 'ইসলামিক নিকাহ সেবা', '2025-09-26 22:20:12', '2025-09-26 22:20:53'),
(12, 'hero_slide_1_title', 'আপনার জীবনসাথী খুঁজুন', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(13, 'hero_slide_1_subtitle', 'বাংলাদেশের সবচেয়ে বিশ্বস্ত মুসলিম ম্যাট্রিমনি সেবা', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(14, 'hero_slide_1_button1_text', 'বায়োডাটা খুঁজুন', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(15, 'hero_slide_1_button1_url', 'http://127.0.0.1:8000/biodata', '2025-09-27 10:40:48', '2025-09-27 10:58:10'),
(16, 'hero_slide_1_button1_icon', 'fas fa-search', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(17, 'hero_slide_1_button2_text', 'যোগ দিন', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(18, 'hero_slide_1_button2_url', 'http://127.0.0.1:8000/login', '2025-09-27 10:40:48', '2025-09-27 10:59:18'),
(19, 'hero_slide_1_button2_icon', 'fas fa-user-plus', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(20, 'hero_slide_1_image_url', 'http://127.0.0.1:8000/storage/hero-slides/NBiOgIl15REJVpdhYbAmivk5fq2SRJ7TGdERtptw.jpg', '2025-09-27 10:40:48', '2025-09-27 10:50:25'),
(21, 'hero_slide_1_image_alt', 'Happy Couple', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(22, 'hero_slide_2_title', 'আপনার জীবনসাথী খুঁজুন', '2025-09-27 10:40:48', '2025-09-27 10:41:50'),
(23, 'hero_slide_2_subtitle', 'বাংলাদেশের সবচেয়ে বিশ্বস্ত মুসলিম ম্যাট্রিমনি সেবা', '2025-09-27 10:40:48', '2025-09-27 10:41:50'),
(24, 'hero_slide_2_button1_text', 'বায়োডাটা খুঁজুন', '2025-09-27 10:40:48', '2025-09-27 10:41:50'),
(25, 'hero_slide_2_button1_url', '#', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(26, 'hero_slide_2_button1_icon', 'fas fa-search', '2025-09-27 10:40:48', '2025-09-27 10:41:50'),
(27, 'hero_slide_2_button2_text', 'যোগ দিন', '2025-09-27 10:40:48', '2025-09-27 10:41:50'),
(28, 'hero_slide_2_button2_url', '#', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(29, 'hero_slide_2_button2_icon', 'fas fa-user-plus', '2025-09-27 10:40:48', '2025-09-27 10:41:50'),
(30, 'hero_slide_2_image_url', 'http://127.0.0.1:8000/storage/hero-slides/drkPuKJTIbMpV5jhF6ZDv9Z43QGpJFC2VLgaw1Hz.png', '2025-09-27 10:40:48', '2025-09-27 10:48:46'),
(31, 'hero_slide_2_image_alt', 'Happy Couple', '2025-09-27 10:40:48', '2025-09-27 10:41:50'),
(32, 'hero_slide_3_title', 'আপনার জীবনসাথী খুঁজুন', '2025-09-27 10:40:48', '2025-09-27 10:42:59'),
(33, 'hero_slide_3_subtitle', 'বাংলাদেশের সবচেয়ে বিশ্বস্ত মুসলিম ম্যাট্রিমনি সেবা', '2025-09-27 10:40:48', '2025-09-27 10:42:59'),
(34, 'hero_slide_3_button1_text', 'বায়োডাটা খুঁজুন', '2025-09-27 10:40:48', '2025-09-27 10:42:59'),
(35, 'hero_slide_3_button1_url', '#', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(36, 'hero_slide_3_button1_icon', 'fas fa-search', '2025-09-27 10:40:48', '2025-09-27 10:42:59'),
(37, 'hero_slide_3_button2_text', 'যোগ দিন', '2025-09-27 10:40:48', '2025-09-27 10:42:59'),
(38, 'hero_slide_3_button2_url', '#', '2025-09-27 10:40:48', '2025-09-27 10:40:48'),
(39, 'hero_slide_3_button2_icon', 'fas fa-user-plus', '2025-09-27 10:40:48', '2025-09-27 10:42:59'),
(40, 'hero_slide_3_image_url', 'http://127.0.0.1:8000/storage/hero-slides/CzTJMGiuEn3Ru3PHkKf23pM3mTn4ntNS5AsghmGy.jpg', '2025-09-27 10:40:48', '2025-09-27 10:49:55'),
(41, 'hero_slide_3_image_alt', 'Happy Couple', '2025-09-27 10:40:48', '2025-09-27 10:42:59'),
(42, 'hero_slide_4_title', 'আপনার জীবনসাথী খুঁজুন', '2025-09-27 10:41:50', '2025-09-27 10:44:47'),
(43, 'hero_slide_4_subtitle', 'বাংলাদেশের সবচেয়ে বিশ্বস্ত মুসলিম ম্যাট্রিমনি সেবা', '2025-09-27 10:41:50', '2025-09-27 10:44:47'),
(44, 'hero_slide_4_button1_text', 'বায়োডাটা খুঁজুন', '2025-09-27 10:41:50', '2025-09-27 10:44:47'),
(45, 'hero_slide_4_button1_url', '#', '2025-09-27 10:41:50', '2025-09-27 10:41:50'),
(46, 'hero_slide_4_button1_icon', 'fas fa-search', '2025-09-27 10:41:50', '2025-09-27 10:44:47'),
(47, 'hero_slide_4_button2_text', 'যোগ দিন', '2025-09-27 10:41:50', '2025-09-27 10:44:47'),
(48, 'hero_slide_4_button2_url', '#', '2025-09-27 10:41:50', '2025-09-27 10:41:50'),
(49, 'hero_slide_4_button2_icon', 'fas fa-user-plus', '2025-09-27 10:41:50', '2025-09-27 10:44:47'),
(50, 'hero_slide_4_image_url', 'http://127.0.0.1:8000/storage/hero-slides/BlWkDhQhoMWvsJcRdw5nlutYPD8oLqPte93eDLvg.jpg', '2025-09-27 10:41:50', '2025-09-27 10:49:05'),
(51, 'hero_slide_4_image_alt', 'Happy Couple', '2025-09-27 10:41:50', '2025-09-27 10:44:47');

-- --------------------------------------------------------

--
-- Table structure for table `unions`
--

CREATE TABLE `unions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upazila_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_bn` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unions`
--

INSERT INTO `unions` (`id`, `upazila_id`, `name`, `name_bn`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Mirpur Section 1', 'মিরপুর সেকশন ১', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(2, 1, 'Mirpur Section 2', 'মিরপুর সেকশন ২', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(3, 1, 'Mirpur Section 10', 'মিরপুর সেকশন ১০', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(4, 1, 'Mirpur Section 11', 'মিরপুর সেকশন ১১', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(5, 1, 'Mirpur Section 12', 'মিরপুর সেকশন ১২', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(6, 7, 'Patiya Sadar', 'পটিয়া সদর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(7, 7, 'Bara Uthan', 'বড় উত্তান', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(8, 7, 'Bhatikhain', 'ভাটিখাইন', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(9, 7, 'Kachuai', 'কাচুয়াই', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(10, 11, 'Charghat Sadar', 'চারঘাট সদর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(11, 11, 'Saranjai', 'সরঞ্জাই', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(12, 11, 'Sardah', 'সরদাহ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(13, 11, 'Alampur', 'আলামপুর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(14, 14, 'Jaintapur', 'জৈন্তাপুর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(15, 14, 'Chiknagul', 'চিকনাগুল', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(16, 14, 'Darbast', 'দরবস্ত', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(17, 17, 'Bakerganj Sadar', 'বাকেরগঞ্জ সদর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(18, 17, 'Charamandi', 'চরামন্দি', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(19, 17, 'Garuria', 'গারুরিয়া', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52');

-- --------------------------------------------------------

--
-- Table structure for table `upazilas`
--

CREATE TABLE `upazilas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `district_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_bn` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `upazilas`
--

INSERT INTO `upazilas` (`id`, `district_id`, `name`, `name_bn`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Mirpur', 'মিরপুর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(2, 1, 'Gulshan', 'গুলশান', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(3, 1, 'Uttara', 'উত্তরা', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(4, 1, 'Dhanmondi', 'ধানমন্ডি', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(5, 1, 'Motijheel', 'মতিঝিল', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(6, 1, 'Savar', 'সাভার', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(7, 6, 'Patiya', 'পটিয়া', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(8, 6, 'Satkania', 'সাতকানিয়া', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(9, 6, 'Lohagara', 'লোহাগাড়া', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(10, 6, 'Hathazari', 'হাটহাজারী', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(11, 10, 'Charghat', 'চারঘাট', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(12, 10, 'Paba', 'পবা', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(13, 10, 'Bagha', 'বাঘা', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(14, 13, 'Jaintiapur', 'জৈন্তাপুর', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(15, 13, 'Kanaighat', 'কানাইঘাট', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(16, 13, 'Golapganj', 'গোলাপগঞ্জ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(17, 16, 'Bakerganj', 'বাকেরগঞ্জ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(18, 16, 'Babuganj', 'বাবুগঞ্জ', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52'),
(19, 16, 'Agailjhara', 'আগৈলঝাড়া', 1, '2025-09-26 03:33:52', '2025-09-26 03:33:52');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `membership_type` enum('free','premium','gold') NOT NULL DEFAULT 'free',
  `points` int(11) NOT NULL DEFAULT 0,
  `referred_by` bigint(20) UNSIGNED DEFAULT NULL,
  `is_agent` tinyint(1) NOT NULL DEFAULT 0,
  `agent_code` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unlocked_biodata_count` int(11) NOT NULL DEFAULT 3,
  `free_views_used` int(11) NOT NULL DEFAULT 0,
  `viewed_biodata_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '[]' CHECK (json_valid(`viewed_biodata_ids`)),
  `district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `area_id` bigint(20) UNSIGNED DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED DEFAULT NULL,
  `division_id` bigint(20) UNSIGNED DEFAULT NULL,
  `upazila_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `phone`, `is_admin`, `is_verified`, `membership_type`, `points`, `referred_by`, `is_agent`, `agent_code`, `remember_token`, `created_at`, `updated_at`, `unlocked_biodata_count`, `free_views_used`, `viewed_biodata_ids`, `district_id`, `city_id`, `area_id`, `country_id`, `division_id`, `upazila_id`) VALUES
(1, 'aa', 'a@gmail.com', NULL, '$2y$12$taTK0Ep0gSzxct15msNdFeUafwIpeIiU88KnsdC3PiaVQV7XksjhO', '21659626845', 0, 1, 'free', 11000, NULL, 0, 'AGT68D67155AAFF6', 'mTk4b92alJ0fI4AEsmbYj7rzn3ZM9HA3XdgFmoQt59edgGpVN7fVCWs1gzGa', '2025-09-26 04:56:21', '2025-09-27 15:06:16', 3, 3, '[\"2\",\"3\",\"5\"]', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'admin', 'admin@gmail.com', NULL, '$2y$12$BrFVucjmyJ.BdrpfwXqeqOhdpkfezuE0f1BtQhcvIFsADeci7IPYK', '016875333', 1, 1, 'gold', 10, NULL, 0, 'AGT68D69E0F0ED77', NULL, '2025-09-26 08:07:11', '2025-09-26 22:19:45', 3, 0, '[]', NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'আহমেদ হাসান', 'ahmed@gmail.com', NULL, '$2y$12$taTK0Ep0gSzxct15msNdFeUafwIpeIiU88KnsdC3PiaVQV7XksjhO', '01711223344', 0, 1, 'premium', 50, NULL, 0, 'AGT68D67155BBFF7', '3KJvaBkgoMWW9M9jqEjQ9mhd3N5erBebBAQtmAA4qpLrUIaO8zTB1lSwMp7G', NULL, NULL, 3, 0, '[]', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'ফাতেমা বেগম', 'fatema@gmail.com', NULL, '$2y$12$taTK0Ep0gSzxct15msNdFeUafwIpeIiU88KnsdC3PiaVQV7XksjhO', '01811223344', 0, 1, 'gold', 100, NULL, 1, 'AGT68D67155CCFF8', NULL, NULL, NULL, 3, 0, '[]', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'রashedা আক্তার', 'rashida@gmail.com', NULL, '$2y$12$taTK0Ep0gSzxct15msNdFeUafwIpeIiU88KnsdC3PiaVQV7XksjhO', '01911223344', 0, 0, 'free', 10, NULL, 0, 'AGT68D67155DDFF9', NULL, NULL, NULL, 3, 0, '[]', NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'jannat', 'jannat@gmail.com', NULL, '$2y$12$4/UCMzhCLFqCRgt.rDGXPu85fVD7qKLQBpYwufLgEKx7v.uEIzime', '01816158511', 0, 0, 'free', 110, NULL, 0, 'AGT68D77D5E57DB9', NULL, '2025-09-26 23:59:58', '2025-09-27 01:07:03', 3, 3, '[\"1\",\"2\",\"3\"]', NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'jihad', 'jahid@gmail.com', NULL, '$2y$12$mXGR/SFVLjiPuA0dYcUa/.9MKqDvvgSNYPsOjiF0Nj5b6vhonxAMG', '56449494', 0, 0, 'free', 100, 6, 0, 'AGT68D788E583399', NULL, '2025-09-27 00:49:09', '2025-09-27 00:49:09', 3, 0, '[]', NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'nupur', 'nupur@gmail.com', NULL, '$2y$12$JsnBM0MOsj7XdTJ7cHyELuW55Yez82KXxWLBoLSNdwj3Shm97YclO', '01816158511', 0, 0, 'free', 10, 1, 1, 'AGT68D851C8EB47C', NULL, '2025-09-27 15:06:16', '2025-09-27 19:57:56', 3, 0, '[]', NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'as', 'as@gmail.com', NULL, '$2y$12$nQ6i4rmNlZphjnNCNcNOi.vaFS5JsFAPOnfg21whCviqJUB8uqS0a', '01584675244', 0, 0, 'free', 100, 8, 0, 'AGT68D85B7E566C1', NULL, '2025-09-27 15:47:42', '2025-09-27 18:59:27', 3, 3, '[]', NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'jannat', 'j@gmail.com', NULL, '$2y$12$u1g8nXxeJfcGwni9daZ8oeYq.NH3YlI.N6uVpXmw.n6X.fnv1c4ba', '01816158511', 0, 0, 'free', 10, NULL, 1, 'AGT68DAABC5A803E', NULL, '2025-09-29 09:54:45', '2025-09-29 10:25:06', 3, 0, '[]', 1, NULL, 1, NULL, NULL, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agent_requests`
--
ALTER TABLE `agent_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agent_requests_user_id_foreign` (`user_id`);

--
-- Indexes for table `biodatas`
--
ALTER TABLE `biodatas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biodatas_union_id_foreign` (`union_id`),
  ADD KEY `biodatas_user_id_index` (`user_id`),
  ADD KEY `biodatas_biodata_type_index` (`biodata_type`),
  ADD KEY `biodatas_gender_index` (`gender`),
  ADD KEY `biodatas_marital_status_index` (`marital_status`),
  ADD KEY `biodatas_country_id_index` (`country_id`),
  ADD KEY `biodatas_division_id_index` (`division_id`),
  ADD KEY `biodatas_district_id_index` (`district_id`),
  ADD KEY `biodatas_upazila_id_index` (`upazila_id`),
  ADD KEY `biodatas_status_index` (`status`);

--
-- Indexes for table `biodata_purchase_requests`
--
ALTER TABLE `biodata_purchase_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `biodata_purchase_requests_user_id_biodata_id_unique` (`user_id`,`biodata_id`),
  ADD KEY `biodata_purchase_requests_biodata_id_foreign` (`biodata_id`);

--
-- Indexes for table `commission_rates`
--
ALTER TABLE `commission_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `commission_requests`
--
ALTER TABLE `commission_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `commission_requests_user_id_foreign` (`user_id`),
  ADD KEY `commission_requests_agent_id_foreign` (`agent_id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `countries_code_unique` (`code`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `districts_division_id_index` (`division_id`);

--
-- Indexes for table `divisions`
--
ALTER TABLE `divisions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `divisions_country_id_index` (`country_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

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
-- Indexes for table `point_conversion_requests`
--
ALTER TABLE `point_conversion_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `point_conversion_requests_user_id_index` (`user_id`),
  ADD KEY `point_conversion_requests_status_index` (`status`),
  ADD KEY `point_conversion_requests_user_id_status_index` (`user_id`,`status`),
  ADD KEY `point_conversion_requests_created_at_index` (`created_at`);

--
-- Indexes for table `point_conversion_withdrawals`
--
ALTER TABLE `point_conversion_withdrawals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `point_conversion_withdrawals_conversion_request_id_foreign` (`conversion_request_id`),
  ADD KEY `point_conversion_withdrawals_user_id_index` (`user_id`),
  ADD KEY `point_conversion_withdrawals_status_index` (`status`),
  ADD KEY `point_conversion_withdrawals_user_id_status_index` (`user_id`,`status`),
  ADD KEY `point_conversion_withdrawals_created_at_index` (`created_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_purchase_requests`
--
ALTER TABLE `product_purchase_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_purchase_requests_user_id_foreign` (`user_id`),
  ADD KEY `product_purchase_requests_product_id_foreign` (`product_id`);

--
-- Indexes for table `proposals`
--
ALTER TABLE `proposals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `proposals_assigned_agent_id_foreign` (`assigned_agent_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indexes for table `unions`
--
ALTER TABLE `unions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unions_upazila_id_index` (`upazila_id`);

--
-- Indexes for table `upazilas`
--
ALTER TABLE `upazilas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `upazilas_district_id_index` (`district_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_agent_code_unique` (`agent_code`),
  ADD KEY `users_referred_by_foreign` (`referred_by`),
  ADD KEY `users_district_id_foreign` (`district_id`),
  ADD KEY `users_country_id_foreign` (`country_id`),
  ADD KEY `users_division_id_foreign` (`division_id`),
  ADD KEY `users_upazila_id_foreign` (`upazila_id`),
  ADD KEY `users_points_index` (`points`),
  ADD KEY `users_is_agent_index` (`is_agent`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agent_requests`
--
ALTER TABLE `agent_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `biodatas`
--
ALTER TABLE `biodatas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `biodata_purchase_requests`
--
ALTER TABLE `biodata_purchase_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `commission_rates`
--
ALTER TABLE `commission_rates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `commission_requests`
--
ALTER TABLE `commission_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `divisions`
--
ALTER TABLE `divisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `point_conversion_requests`
--
ALTER TABLE `point_conversion_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `point_conversion_withdrawals`
--
ALTER TABLE `point_conversion_withdrawals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `product_purchase_requests`
--
ALTER TABLE `product_purchase_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `proposals`
--
ALTER TABLE `proposals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `unions`
--
ALTER TABLE `unions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `upazilas`
--
ALTER TABLE `upazilas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `agent_requests`
--
ALTER TABLE `agent_requests`
  ADD CONSTRAINT `agent_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `biodatas`
--
ALTER TABLE `biodatas`
  ADD CONSTRAINT `biodatas_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  ADD CONSTRAINT `biodatas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`),
  ADD CONSTRAINT `biodatas_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`),
  ADD CONSTRAINT `biodatas_union_id_foreign` FOREIGN KEY (`union_id`) REFERENCES `unions` (`id`),
  ADD CONSTRAINT `biodatas_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`),
  ADD CONSTRAINT `biodatas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `biodata_purchase_requests`
--
ALTER TABLE `biodata_purchase_requests`
  ADD CONSTRAINT `biodata_purchase_requests_biodata_id_foreign` FOREIGN KEY (`biodata_id`) REFERENCES `biodatas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `biodata_purchase_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `commission_requests`
--
ALTER TABLE `commission_requests`
  ADD CONSTRAINT `commission_requests_agent_id_foreign` FOREIGN KEY (`agent_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `commission_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `districts`
--
ALTER TABLE `districts`
  ADD CONSTRAINT `districts_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `divisions`
--
ALTER TABLE `divisions`
  ADD CONSTRAINT `divisions_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `point_conversion_requests`
--
ALTER TABLE `point_conversion_requests`
  ADD CONSTRAINT `point_conversion_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `point_conversion_withdrawals`
--
ALTER TABLE `point_conversion_withdrawals`
  ADD CONSTRAINT `point_conversion_withdrawals_conversion_request_id_foreign` FOREIGN KEY (`conversion_request_id`) REFERENCES `point_conversion_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `point_conversion_withdrawals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_purchase_requests`
--
ALTER TABLE `product_purchase_requests`
  ADD CONSTRAINT `product_purchase_requests_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_purchase_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `proposals`
--
ALTER TABLE `proposals`
  ADD CONSTRAINT `proposals_assigned_agent_id_foreign` FOREIGN KEY (`assigned_agent_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `unions`
--
ALTER TABLE `unions`
  ADD CONSTRAINT `unions_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `upazilas`
--
ALTER TABLE `upazilas`
  ADD CONSTRAINT `upazilas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_referred_by_foreign` FOREIGN KEY (`referred_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `users_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
