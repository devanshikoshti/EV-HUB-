-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ev_hub
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `tbl_advertisement`
--

DROP TABLE IF EXISTS `tbl_advertisement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_advertisement` (
  `advt_id` int NOT NULL AUTO_INCREMENT,
  `cpo_id` int DEFAULT NULL,
  `plan_id` int DEFAULT NULL,
  `title` varchar(50) NOT NULL,
  `advt_upload` varchar(255) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','expired','deactivated','pending') DEFAULT NULL,
  `advt_registered_on` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`advt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_advt_pay`
--

DROP TABLE IF EXISTS `tbl_advt_pay`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_advt_pay` (
  `advt_pay_id` int NOT NULL,
  `advt_id` int DEFAULT NULL,
  `cpo_id` int DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_mode` enum('upi','card','netbanking') NOT NULL,
  `transaction_id` varchar(50) NOT NULL,
  `pay_datetime` datetime DEFAULT CURRENT_TIMESTAMP,
  `pay_status` enum('pending','success','failed') DEFAULT NULL,
  `remarks` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`advt_pay_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_advt_plan`
--

DROP TABLE IF EXISTS `tbl_advt_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_advt_plan` (
  `plan_id` int NOT NULL AUTO_INCREMENT,
  `plan_name` varchar(30) NOT NULL,
  `advt_format` enum('image','gif','video') NOT NULL,
  `advt_location` enum('home page','while searching','Charging Stations Page','other') NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `plan_status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_on` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`plan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_chargingpoints`
--

DROP TABLE IF EXISTS `tbl_chargingpoints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_chargingpoints` (
  `cp_id` int NOT NULL AUTO_INCREMENT,
  `cpo_id` int DEFAULT NULL,
  `station_name` varchar(50) NOT NULL,
  `latitude` decimal(9,6) NOT NULL,
  `longitude` decimal(9,6) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(50) NOT NULL,
  `pincode` char(6) NOT NULL,
  `consumer_num` varchar(30) NOT NULL,
  `bill_owner_name` varchar(30) NOT NULL,
  `electricity_bil_url` varchar(255) NOT NULL,
  `charger_brand` varchar(50) NOT NULL,
  `serial_num` varchar(50) NOT NULL,
  `connector_type` varchar(30) NOT NULL,
  `power_kwh` decimal(5,2) NOT NULL,
  `verify_status` enum('verified','pending','rejected') NOT NULL,
  `admin_remarks` varchar(60) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`cp_id`),
  KEY `cpo_id` (`cpo_id`),
  CONSTRAINT `tbl_chargingpoints_ibfk_1` FOREIGN KEY (`cpo_id`) REFERENCES `tbl_cpo` (`cpo_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_complaint`
--

DROP TABLE IF EXISTS `tbl_complaint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_complaint` (
  `complaint_id` int NOT NULL AUTO_INCREMENT,
  `member_id` int DEFAULT NULL,
  `cpo_id` int DEFAULT NULL,
  `subject` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `status` enum('open','in_progress','resolved') NOT NULL DEFAULT 'open',
  `admin_response` text,
  `raised_on` datetime DEFAULT CURRENT_TIMESTAMP,
  `resolved_on` datetime DEFAULT NULL,
  PRIMARY KEY (`complaint_id`),
  KEY `member_id` (`member_id`),
  KEY `cpo_id` (`cpo_id`),
  CONSTRAINT `tbl_complaint_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `tbl_member` (`member_id`),
  CONSTRAINT `tbl_complaint_ibfk_2` FOREIGN KEY (`cpo_id`) REFERENCES `tbl_cpo` (`cpo_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_cp_img`
--

DROP TABLE IF EXISTS `tbl_cp_img`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_cp_img` (
  `cp_img_id` int NOT NULL AUTO_INCREMENT,
  `cp_id` int DEFAULT NULL,
  `img_url` varchar(255) NOT NULL,
  `uploaded_on` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cp_img_id`),
  KEY `cp_id` (`cp_id`),
  CONSTRAINT `tbl_cp_img_ibfk_1` FOREIGN KEY (`cp_id`) REFERENCES `tbl_chargingpoints` (`cp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_cpo`
--

DROP TABLE IF EXISTS `tbl_cpo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_cpo` (
  `cpo_id` int NOT NULL AUTO_INCREMENT,
  `owner_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone_no` varchar(13) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(30) NOT NULL,
  `state` varchar(30) NOT NULL,
  `pincode` char(6) NOT NULL,
  `id_proof_type` enum('aadhaar','pan') NOT NULL,
  `id_proof_num` varchar(30) NOT NULL,
  `id_proof_doc` varchar(255) NOT NULL,
  `security_ques` varchar(60) NOT NULL,
  `security_ans` varchar(255) NOT NULL,
  `account_status` enum('active','deactivated') NOT NULL DEFAULT 'active',
  `deactivation_reason` varchar(60) DEFAULT NULL,
  `registered_on` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_on` datetime DEFAULT NULL,
  PRIMARY KEY (`cpo_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone_no` (`phone_no`),
  UNIQUE KEY `id_proof_num` (`id_proof_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_feedback`
--

DROP TABLE IF EXISTS `tbl_feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `member_id` int DEFAULT NULL,
  `cpo_id` int DEFAULT NULL,
  `ratings` int NOT NULL,
  `comments` varchar(200) DEFAULT NULL,
  `uploaded_on` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_on` datetime DEFAULT NULL,
  PRIMARY KEY (`feedback_id`),
  KEY `member_id` (`member_id`),
  KEY `cpo_id` (`cpo_id`),
  CONSTRAINT `tbl_feedback_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `tbl_member` (`member_id`),
  CONSTRAINT `tbl_feedback_ibfk_2` FOREIGN KEY (`cpo_id`) REFERENCES `tbl_cpo` (`cpo_id`),
  CONSTRAINT `tbl_feedback_chk_1` CHECK ((`ratings` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_member`
--

DROP TABLE IF EXISTS `tbl_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_member` (
  `member_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone_no` varchar(13) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(30) NOT NULL,
  `state` varchar(30) NOT NULL,
  `pincode` char(6) NOT NULL,
  `security_ques` varchar(60) NOT NULL,
  `security_ans` varchar(255) NOT NULL,
  `account_status` enum('active','deactivated') NOT NULL DEFAULT 'active',
  `deactivation_reason` varchar(60) DEFAULT NULL,
  `registered_on` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_on` datetime DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_vehi_pay`
--

DROP TABLE IF EXISTS `tbl_vehi_pay`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_vehi_pay` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `vehicle_id` int DEFAULT NULL,
  `buyer_id` int DEFAULT NULL,
  `seller_id` int DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_mode` enum('upi','card','net banking','cash') NOT NULL,
  `transaction_id` varchar(50) DEFAULT NULL,
  `pay_date_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `payment_status` enum('pending','success','failed','refunded') DEFAULT NULL,
  `payment_remarks` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `transaction_id` (`transaction_id`),
  KEY `vehicle_id` (`vehicle_id`),
  KEY `buyer_id` (`buyer_id`),
  KEY `seller_id` (`seller_id`),
  CONSTRAINT `tbl_vehi_pay_ibfk_1` FOREIGN KEY (`vehicle_id`) REFERENCES `tbl_vehicles` (`vehicle_id`),
  CONSTRAINT `tbl_vehi_pay_ibfk_2` FOREIGN KEY (`buyer_id`) REFERENCES `tbl_member` (`member_id`),
  CONSTRAINT `tbl_vehi_pay_ibfk_3` FOREIGN KEY (`seller_id`) REFERENCES `tbl_member` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_vehicle_img`
--

DROP TABLE IF EXISTS `tbl_vehicle_img`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_vehicle_img` (
  `vehi_img_id` int NOT NULL AUTO_INCREMENT,
  `vehicle_id` int DEFAULT NULL,
  `img_url` varchar(255) NOT NULL,
  `uploaded_on` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`vehi_img_id`),
  KEY `vehicle_id` (`vehicle_id`),
  CONSTRAINT `tbl_vehicle_img_ibfk_1` FOREIGN KEY (`vehicle_id`) REFERENCES `tbl_vehicles` (`vehicle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_vehicles`
--

DROP TABLE IF EXISTS `tbl_vehicles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_vehicles` (
  `vehicle_id` int NOT NULL AUTO_INCREMENT,
  `member_id` int DEFAULT NULL,
  `vehicle_type` enum('scooter','bike','car','e_rickshaw') NOT NULL,
  `brand` varchar(50) NOT NULL,
  `model` varchar(50) NOT NULL,
  `manufacture_year` year NOT NULL,
  `battery_capacity_kwh` decimal(5,2) NOT NULL,
  `range_km` int DEFAULT NULL,
  `charging_port_type` varchar(20) NOT NULL,
  `batteryHealth_percent` int DEFAULT NULL,
  `odometer_reading` int NOT NULL,
  `num_of_owners` int NOT NULL,
  `rc_available` enum('yes','no') DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL,
  `home_charging_time` decimal(5,2) NOT NULL,
  `top_speed` decimal(5,2) DEFAULT NULL,
  `weight` decimal(6,2) DEFAULT NULL,
  `power_consump_pr_charge` decimal(7,2) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `city` varchar(30) NOT NULL,
  `description` varchar(100) DEFAULT NULL,
  `verify_status` enum('pending','rejected','approved','sold','deactivated','deleted') NOT NULL,
  `rejection_reason` varchar(40) DEFAULT NULL,
  `listed_on` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_on` datetime DEFAULT NULL,
  PRIMARY KEY (`vehicle_id`),
  KEY `member_id` (`member_id`),
  CONSTRAINT `tbl_vehicles_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `tbl_member` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbl_wishlist`
--

DROP TABLE IF EXISTS `tbl_wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_wishlist` (
  `wishlist_id` int NOT NULL AUTO_INCREMENT,
  `member_id` int NOT NULL,
  `vehicle_id` int NOT NULL,
  `added_on` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`wishlist_id`),
  KEY `member_id` (`member_id`),
  KEY `vehicle_id` (`vehicle_id`),
  CONSTRAINT `tbl_wishlist_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `tbl_member` (`member_id`),
  CONSTRAINT `tbl_wishlist_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `tbl_vehicles` (`vehicle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-30 10:29:18
