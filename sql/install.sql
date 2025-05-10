-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: pu
-- ------------------------------------------------------
-- Server version	8.0.36

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `pu`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `pu` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `pu`;

--
-- Table structure for table `artist`
--

DROP TABLE IF EXISTS `artist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artist` (
  `artist_id` int NOT NULL AUTO_INCREMENT,
  `artist_name` varchar(255) NOT NULL,
  `artist_nickname` varchar(255) DEFAULT NULL,
  `artist_birthdate` date DEFAULT NULL,
  `artist_website` varchar(2083) DEFAULT NULL,
  `artist_instagram` varchar(255) DEFAULT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`artist_id`),
  KEY `idx_artist_birthdate` (`artist_birthdate`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `artist_genre`
--

DROP TABLE IF EXISTS `artist_genre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artist_genre` (
  `artist_id` int NOT NULL,
  `genre_id` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`artist_id`,`genre_id`),
  KEY `idx_artist_genre_id` (`genre_id`),
  CONSTRAINT `artist_genre_ibfk_1` FOREIGN KEY (`artist_id`) REFERENCES `artist` (`artist_id`),
  CONSTRAINT `artist_genre_ibfk_2` FOREIGN KEY (`genre_id`) REFERENCES `genre` (`genre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `artist_subgenre`
--

DROP TABLE IF EXISTS `artist_subgenre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artist_subgenre` (
  `artist_id` int NOT NULL,
  `subgenre_id` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`artist_id`,`subgenre_id`),
  KEY `subgenre_id` (`subgenre_id`),
  CONSTRAINT `artist_subgenre_ibfk_1` FOREIGN KEY (`artist_id`) REFERENCES `artist` (`artist_id`),
  CONSTRAINT `artist_subgenre_ibfk_2` FOREIGN KEY (`subgenre_id`) REFERENCES `subgenre` (`subgenre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `band`
--

DROP TABLE IF EXISTS `band`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `band` (
  `band_id` int NOT NULL AUTO_INCREMENT,
  `band_name` varchar(255) NOT NULL,
  `band_formation_date` date NOT NULL,
  `band_website` varchar(255) DEFAULT NULL,
  `band_instagram_profile` varchar(255) DEFAULT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`band_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `band_artist`
--

DROP TABLE IF EXISTS `band_artist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `band_artist` (
  `band_id` int NOT NULL,
  `artist_id` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`band_id`,`artist_id`),
  KEY `artist_id` (`artist_id`),
  CONSTRAINT `band_artist_ibfk_1` FOREIGN KEY (`band_id`) REFERENCES `band` (`band_id`),
  CONSTRAINT `band_artist_ibfk_2` FOREIGN KEY (`artist_id`) REFERENCES `artist` (`artist_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `band_genre`
--

DROP TABLE IF EXISTS `band_genre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `band_genre` (
  `band_id` int NOT NULL,
  `genre_id` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`band_id`,`genre_id`),
  KEY `idx_band_genre_genre_id` (`genre_id`),
  CONSTRAINT `band_genre_ibfk_1` FOREIGN KEY (`band_id`) REFERENCES `band` (`band_id`),
  CONSTRAINT `band_genre_ibfk_2` FOREIGN KEY (`genre_id`) REFERENCES `genre` (`genre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `band_subgenre`
--

DROP TABLE IF EXISTS `band_subgenre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `band_subgenre` (
  `band_id` int NOT NULL,
  `subgenre_id` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`band_id`,`subgenre_id`),
  KEY `subgenre_id` (`subgenre_id`),
  CONSTRAINT `band_subgenre_ibfk_1` FOREIGN KEY (`band_id`) REFERENCES `band` (`band_id`),
  CONSTRAINT `band_subgenre_ibfk_2` FOREIGN KEY (`subgenre_id`) REFERENCES `subgenre` (`subgenre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `event_id` int NOT NULL AUTO_INCREMENT,
  `stage_id` int NOT NULL,
  `event_name` varchar(255) NOT NULL,
  `event_date` date NOT NULL,
  `start_time` time NOT NULL,
  `duration` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`event_id`),
  UNIQUE KEY `stage_id` (`stage_id`,`event_date`,`start_time`),
  KEY `idx_event_event_date` (`event_date`),
  KEY `idx_event_stage_id` (`stage_id`),
  CONSTRAINT `event_ibfk_2` FOREIGN KEY (`stage_id`) REFERENCES `stage` (`stage_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_event_delete` BEFORE DELETE ON `event` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000'
  SET MESSAGE_TEXT = 'Δεν επιτρέπεται η διαγραφή της παράστασης (event).';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `festival`
--

DROP TABLE IF EXISTS `festival`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `festival` (
  `festival_id` int NOT NULL AUTO_INCREMENT,
  `location_id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `festival_year` year NOT NULL,
  `festival_date` date NOT NULL,
  `festival_duration` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`festival_id`),
  UNIQUE KEY `location_id` (`location_id`),
  UNIQUE KEY `festival_year` (`festival_year`),
  KEY `idx_festival_year` (`festival_year`),
  KEY `idx_festival_location_id` (`location_id`),
  CONSTRAINT `festival_ibfk_1` FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_festival_delete` BEFORE DELETE ON `festival` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000'
  SET MESSAGE_TEXT = 'Δεν επιτρέπεται η διαγραφή του φεστιβάλ.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `genre`
--

DROP TABLE IF EXISTS `genre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genre` (
  `genre_id` int NOT NULL AUTO_INCREMENT,
  `genre_name` varchar(100) NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`genre_id`),
  UNIQUE KEY `genre_name` (`genre_name`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `location_id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `continent` varchar(255) NOT NULL,
  `geographic_latitude` double NOT NULL,
  `geographic_longitude` double NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`location_id`),
  KEY `idx_location_continent` (`continent`),
  CONSTRAINT `location_chk_1` CHECK ((`continent` in (_utf8mb4'Europe',_utf8mb4'Asia',_utf8mb4'Africa',_utf8mb4'North America',_utf8mb4'South America',_utf8mb4'Australia',_utf8mb4'Antarctica'))),
  CONSTRAINT `location_chk_2` CHECK ((`geographic_latitude` between -(90) and 90)),
  CONSTRAINT `location_chk_3` CHECK ((`geographic_longitude` between -(180) and 180))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `performance`
--

DROP TABLE IF EXISTS `performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `performance` (
  `performance_id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `artist_id` int DEFAULT NULL,
  `band_id` int DEFAULT NULL,
  `performance_type` varchar(255) NOT NULL,
  `performance_start_time` time NOT NULL,
  `performance_duration` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`performance_id`),
  KEY `band_id` (`band_id`),
  KEY `idx_performance_artist_id` (`artist_id`),
  KEY `idx_performance_event_id` (`event_id`),
  KEY `idx_performance_type` (`performance_type`),
  CONSTRAINT `performance_chk_1` CHECK ((((`artist_id` is not null) and (`band_id` is null)) or ((`artist_id` is null) and (`band_id` is not null)))),
  CONSTRAINT `performance_chk_2` CHECK ((`performance_type` in (_utf8mb4'warm-up',_utf8mb4'headline',_utf8mb4'special guest',_utf8mb4'closing act',_utf8mb4'dj set'))),
  CONSTRAINT `performance_chk_3` CHECK (((`performance_duration` > 0) and (`performance_duration` <= 180)))
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_last_performance_delete` BEFORE DELETE ON `performance` FOR EACH ROW BEGIN
  DECLARE remaining_performances INT;

  
  SELECT COUNT(*) INTO remaining_performances
  FROM Performance
  WHERE event_id = OLD.event_id;

  
  IF remaining_performances = 1 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Δεν επιτρέπεται η διαγραφή της μοναδικής εμφάνισης. Κάθε παράσταση πρέπει να έχει τουλάχιστον μία εμφάνιση.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `resale_buyer`
--

DROP TABLE IF EXISTS `resale_buyer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resale_buyer` (
  `buyer_id` int NOT NULL AUTO_INCREMENT,
  `visitor_id` int NOT NULL,
  `event_id` int DEFAULT NULL,
  `ticket_id` int DEFAULT NULL,
  `ticket_category` varchar(50) DEFAULT NULL,
  `interest_date` datetime NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  `matched` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`buyer_id`),
  KEY `visitor_id` (`visitor_id`),
  KEY `event_id` (`event_id`),
  KEY `resale_buyer_ibfk_3` (`ticket_id`),
  CONSTRAINT `resale_buyer_ibfk_1` FOREIGN KEY (`visitor_id`) REFERENCES `visitor` (`visitor_id`),
  CONSTRAINT `resale_buyer_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`),
  CONSTRAINT `resale_buyer_ibfk_3` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`),
  CONSTRAINT `resale_buyer_chk_1` CHECK ((((`ticket_id` is not null) and (`event_id` is null) and (`ticket_category` is null)) or ((`ticket_id` is null) and (`event_id` is not null) and (`ticket_category` is not null)))),
  CONSTRAINT `resale_buyer_chk_2` CHECK ((`ticket_category` in (_utf8mb4'general',_utf8mb4'VIP',_utf8mb4'backstage')))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `enqueue_buyer` AFTER INSERT ON `resale_buyer` FOR EACH ROW BEGIN
  IF NEW.ticket_id IS NOT NULL THEN
    INSERT INTO Resale_Match_Queue(ticket_id) VALUES (NEW.ticket_id);
  ELSE
    INSERT INTO Resale_Match_Queue(event_id, ticket_category)
    VALUES (NEW.event_id, NEW.ticket_category);
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `resale_history`
--

DROP TABLE IF EXISTS `resale_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resale_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `old_visitor_id` int NOT NULL,
  `new_visitor_id` int NOT NULL,
  `match_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`history_id`),
  KEY `old_visitor_id` (`old_visitor_id`),
  KEY `new_visitor_id` (`new_visitor_id`),
  KEY `fk_history_ticket` (`ticket_id`),
  CONSTRAINT `fk_history_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`),
  CONSTRAINT `resale_history_ibfk_2` FOREIGN KEY (`old_visitor_id`) REFERENCES `visitor` (`visitor_id`),
  CONSTRAINT `resale_history_ibfk_3` FOREIGN KEY (`new_visitor_id`) REFERENCES `visitor` (`visitor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resale_match`
--

DROP TABLE IF EXISTS `resale_match`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resale_match` (
  `match_id` int NOT NULL AUTO_INCREMENT,
  `seller_id` int DEFAULT NULL,
  `buyer_id` int DEFAULT NULL,
  `ticket_id` int DEFAULT NULL,
  `match_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`match_id`),
  KEY `fk_resale_match_ticket` (`ticket_id`),
  KEY `resale_match_ibfk_1` (`seller_id`),
  KEY `resale_match_ibfk_2` (`buyer_id`),
  CONSTRAINT `fk_resale_match_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`),
  CONSTRAINT `resale_match_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `resale_seller` (`seller_id`) ON DELETE SET NULL,
  CONSTRAINT `resale_match_ibfk_2` FOREIGN KEY (`buyer_id`) REFERENCES `resale_buyer` (`buyer_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resale_match_queue`
--

DROP TABLE IF EXISTS `resale_match_queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resale_match_queue` (
  `queue_id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int DEFAULT NULL,
  `event_id` int DEFAULT NULL,
  `ticket_category` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `processed` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`queue_id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `resale_match_queue_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`),
  CONSTRAINT `resale_match_queue_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `resale_seller`
--

DROP TABLE IF EXISTS `resale_seller`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resale_seller` (
  `seller_id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `visitor_id` int NOT NULL,
  `resale_price` decimal(10,2) NOT NULL,
  `interest_date` datetime NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  `matched` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`seller_id`),
  UNIQUE KEY `ticket_id` (`ticket_id`),
  KEY `fk_resale_visitor` (`visitor_id`),
  CONSTRAINT `fk_resale_visitor` FOREIGN KEY (`visitor_id`) REFERENCES `visitor` (`visitor_id`),
  CONSTRAINT `resale_seller_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `validate_resale_ticket` BEFORE INSERT ON `resale_seller` FOR EACH ROW BEGIN
  DECLARE ticket_state_check VARCHAR(50);
  DECLARE original_price DECIMAL(10,2);
  DECLARE ticket_purchase_date DATETIME;
  DECLARE actual_owner INT;
  DECLARE original_owner INT;
  DECLARE history_exists INT;

  
  IF NOT EXISTS (
    SELECT 1 FROM Ticket WHERE ticket_id = NEW.ticket_id
  ) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Το εισιτήριο δεν υπάρχει.';
  END IF;

  
  SELECT ticket_state, ticket_price, ticket_purchase_date, visitor_id
  INTO ticket_state_check, original_price, ticket_purchase_date, actual_owner
  FROM Ticket
  WHERE ticket_id = NEW.ticket_id;

  
  IF ticket_state_check != 'unused' THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Το εισιτήριο έχει ήδη χρησιμοποιηθεί και δεν μπορεί να μεταπωληθεί.';
  END IF;

  
  SELECT COUNT(*) INTO history_exists
  FROM Resale_History
  WHERE ticket_id = NEW.ticket_id;

  
  IF history_exists = 0 THEN
    
    SET original_owner = actual_owner;
  ELSE
    
    SELECT old_visitor_id INTO original_owner
    FROM Resale_History
    WHERE ticket_id = NEW.ticket_id
    ORDER BY match_date ASC
    LIMIT 1;
  END IF;

  
  IF NEW.visitor_id != original_owner THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Μόνο ο αρχικός κάτοχος μπορεί να διαθέσει το εισιτήριο προς μεταπώληση.';
  END IF;

  
  IF NEW.resale_price != original_price THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Η τιμή μεταπώλησης πρέπει να είναι ίση με την αρχική τιμή.';
  END IF;

  
  IF NEW.interest_date < ticket_purchase_date THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Η μεταπώληση δεν μπορεί να ξεκινήσει πριν την αγορά του εισιτηρίου.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `enqueue_seller` AFTER INSERT ON `resale_seller` FOR EACH ROW BEGIN
  INSERT INTO Resale_Match_Queue(ticket_id) VALUES (NEW.ticket_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `resale_seller_staging`
--

DROP TABLE IF EXISTS `resale_seller_staging`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resale_seller_staging` (
  `ticket_id` int NOT NULL DEFAULT '0',
  `visitor_id` int NOT NULL,
  `resale_price` decimal(10,2) NOT NULL,
  `interest_date` datetime DEFAULT NULL,
  `image_url` varchar(59) DEFAULT NULL,
  `image_description` varchar(21) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `performance_id` int NOT NULL,
  `interpretation_rating` int NOT NULL,
  `sound_light_rating` int NOT NULL,
  `stage_presence_rating` int NOT NULL,
  `organization_rating` int NOT NULL,
  `overall_rating` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `ticket_id` (`ticket_id`,`performance_id`),
  KEY `idx_review_performance_id` (`performance_id`),
  KEY `idx_review_ticket_id` (`ticket_id`),
  CONSTRAINT `review_chk_1` CHECK ((`interpretation_rating` between 1 and 5)),
  CONSTRAINT `review_chk_2` CHECK ((`sound_light_rating` between 1 and 5)),
  CONSTRAINT `review_chk_3` CHECK ((`stage_presence_rating` between 1 and 5)),
  CONSTRAINT `review_chk_4` CHECK ((`organization_rating` between 1 and 5)),
  CONSTRAINT `review_chk_5` CHECK ((`overall_rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_valid_review_submission` BEFORE INSERT ON `review` FOR EACH ROW BEGIN
  DECLARE ticket_status VARCHAR(50);
  DECLARE ticket_event_id INT;
  DECLARE performance_event_id INT;

  
  SELECT ticket_state, event_id
  INTO ticket_status, ticket_event_id
  FROM Ticket
  WHERE ticket_id = NEW.ticket_id;

  
  IF ticket_status != 'used' THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Μόνο χρησιμοποιημένα εισιτήρια μπορούν να υποβάλουν αξιολόγηση.';
  END IF;

  
  SELECT event_id INTO performance_event_id
  FROM Performance
  WHERE performance_id = NEW.performance_id;

  
  IF ticket_event_id != performance_event_id THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Η εμφάνιση που προσπαθείτε να αξιολογήσετε δεν αντιστοιχεί στο event του εισιτηρίου σας.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `employee_name` varchar(255) NOT NULL,
  `employee_age` int NOT NULL,
  `employee_role` varchar(50) NOT NULL,
  `employee_experience_level` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`employee_id`),
  KEY `idx_staff_role` (`employee_role`),
  KEY `idx_staff_event_id` (`event_id`),
  CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`),
  CONSTRAINT `staff_chk_1` CHECK ((`employee_age` >= 18)),
  CONSTRAINT `staff_chk_2` CHECK ((`employee_role` in (_utf8mb4'technical',_utf8mb4'security',_utf8mb4'support'))),
  CONSTRAINT `staff_chk_3` CHECK ((`employee_experience_level` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=296 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `stage`
--

DROP TABLE IF EXISTS `stage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stage` (
  `stage_id` int NOT NULL AUTO_INCREMENT,
  `festival_id` int NOT NULL,
  `stage_name` varchar(255) NOT NULL,
  `stage_description` text,
  `maximum_capacity` int NOT NULL,
  `technical_equipment` text,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`stage_id`),
  KEY `idx_stage_festival_id` (`festival_id`),
  CONSTRAINT `stage_ibfk_1` FOREIGN KEY (`festival_id`) REFERENCES `festival` (`festival_id`),
  CONSTRAINT `stage_chk_1` CHECK ((`maximum_capacity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subgenre`
--

DROP TABLE IF EXISTS `subgenre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subgenre` (
  `subgenre_id` int NOT NULL AUTO_INCREMENT,
  `subgenre_name` varchar(100) NOT NULL,
  `genre_id` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`subgenre_id`),
  UNIQUE KEY `name` (`subgenre_name`),
  UNIQUE KEY `subgenre_name` (`subgenre_name`),
  KEY `genre_id` (`genre_id`),
  CONSTRAINT `subgenre_ibfk_1` FOREIGN KEY (`genre_id`) REFERENCES `genre` (`genre_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket`
--

DROP TABLE IF EXISTS `ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket` (
  `ticket_id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `visitor_id` int NOT NULL,
  `ticket_category` varchar(50) NOT NULL,
  `ticket_purchase_date` datetime NOT NULL,
  `ticket_price` decimal(10,2) NOT NULL,
  `ticket_payment_method` varchar(50) NOT NULL,
  `ticket_state` varchar(50) NOT NULL,
  `ticket_barcode` varchar(255) NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`ticket_id`),
  UNIQUE KEY `ticket_barcode` (`ticket_barcode`),
  UNIQUE KEY `visitor_id` (`visitor_id`,`event_id`),
  KEY `idx_ticket_event_id` (`event_id`),
  KEY `idx_ticket_payment_method` (`ticket_payment_method`),
  KEY `idx_ticket_visitor_id` (`visitor_id`),
  CONSTRAINT `ticket_chk_1` CHECK ((`ticket_category` in (_utf8mb4'general',_utf8mb4'VIP',_utf8mb4'backstage'))),
  CONSTRAINT `ticket_chk_2` CHECK ((`ticket_payment_method` in (_utf8mb4'credit',_utf8mb4'debit',_utf8mb4'bank_transfer'))),
  CONSTRAINT `ticket_chk_3` CHECK ((`ticket_state` in (_utf8mb4'used',_utf8mb4'unused',_utf8mb4'resold'))),
  CONSTRAINT `ticket_chk_4` CHECK ((`ticket_price` >= 0)),
  CONSTRAINT `ticket_chk_5` CHECK (regexp_like(`ticket_barcode`,_utf8mb4'^[0-9]{13}$'))
) ENGINE=InnoDB AUTO_INCREMENT=235 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_ticket_capacity_and_vip_limit` BEFORE INSERT ON `ticket` FOR EACH ROW BEGIN
  DECLARE total_tickets INT;
  DECLARE vip_tickets INT;
  DECLARE max_capacity INT;

  
  SELECT s.maximum_capacity INTO max_capacity
  FROM Event e
  JOIN Stage s ON e.stage_id = s.stage_id
  WHERE e.event_id = NEW.event_id;

  
  SELECT COUNT(*) INTO total_tickets
  FROM Ticket
  WHERE event_id = NEW.event_id;

  
  SELECT COUNT(*) INTO vip_tickets
  FROM Ticket
  WHERE event_id = NEW.event_id AND ticket_category = 'VIP';

  
  IF total_tickets + 1> max_capacity THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Η χωρητικότητα της σκηνής έχει καλυφθεί.';
  END IF;

  
  IF NEW.ticket_category = 'VIP' AND vip_tickets + 1 > CEIL(max_capacity * 0.10) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Ο αριθμός VIP εισιτηρίων ξεπερνά το επιτρεπόμενο όριο (10% της χωρητικότητας).';
  END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_ean13_insert` BEFORE INSERT ON `ticket` FOR EACH ROW BEGIN
  IF NEW.ticket_barcode NOT REGEXP '^[0-9]{13}$'
     OR RIGHT(NEW.ticket_barcode,1) != ean13_check_digit(LEFT(NEW.ticket_barcode,12))
  THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Invalid EAN-13 barcode on INSERT';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_ticket_reuse` BEFORE UPDATE ON `ticket` FOR EACH ROW BEGIN
  IF OLD.ticket_state = 'used' AND NEW.ticket_state = 'unused' THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Το εισιτήριο έχει ήδη χρησιμοποιηθεί και δεν μπορεί να επανενεργοποιηθεί.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_ean13_update` BEFORE UPDATE ON `ticket` FOR EACH ROW BEGIN
  IF NEW.ticket_barcode NOT REGEXP '^[0-9]{13}$'
     OR RIGHT(NEW.ticket_barcode,1) != ean13_check_digit(LEFT(NEW.ticket_barcode,12))
  THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Invalid EAN-13 barcode on UPDATE';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `valid_resale_buyer_choices`
--

DROP TABLE IF EXISTS `valid_resale_buyer_choices`;
/*!50001 DROP VIEW IF EXISTS `valid_resale_buyer_choices`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `valid_resale_buyer_choices` AS SELECT 
 1 AS `visitor_id`,
 1 AS `event_id`,
 1 AS `ticket_category`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `valid_resale_buyer_ticket_choices`
--

DROP TABLE IF EXISTS `valid_resale_buyer_ticket_choices`;
/*!50001 DROP VIEW IF EXISTS `valid_resale_buyer_ticket_choices`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `valid_resale_buyer_ticket_choices` AS SELECT 
 1 AS `visitor_id`,
 1 AS `ticket_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `valid_resale_seller_choices`
--

DROP TABLE IF EXISTS `valid_resale_seller_choices`;
/*!50001 DROP VIEW IF EXISTS `valid_resale_seller_choices`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `valid_resale_seller_choices` AS SELECT 
 1 AS `ticket_id`,
 1 AS `visitor_id`,
 1 AS `ticket_price`,
 1 AS `ticket_purchase_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `valid_review_choices`
--

DROP TABLE IF EXISTS `valid_review_choices`;
/*!50001 DROP VIEW IF EXISTS `valid_review_choices`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `valid_review_choices` AS SELECT 
 1 AS `ticket_id`,
 1 AS `performance_id`,
 1 AS `event_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `visitor`
--

DROP TABLE IF EXISTS `visitor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitor` (
  `visitor_id` int NOT NULL AUTO_INCREMENT,
  `visitor_first_name` varchar(255) NOT NULL,
  `visitor_last_name` varchar(255) NOT NULL,
  `visitor_number` varchar(10) NOT NULL,
  `visitor_age` int NOT NULL,
  `image_url` varchar(2083) DEFAULT NULL,
  `image_description` text,
  PRIMARY KEY (`visitor_id`),
  UNIQUE KEY `visitor_number` (`visitor_number`),
  CONSTRAINT `visitor_chk_1` CHECK ((`visitor_age` >= 0)),
  CONSTRAINT `visitor_chk_2` CHECK (((char_length(`visitor_number`) = 10) and regexp_like(`visitor_number`,_utf8mb4'^[0-9]{10}$')))
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'pu'
--
/*!50003 DROP FUNCTION IF EXISTS `ean13_check_digit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `ean13_check_digit`(code12 CHAR(12)) RETURNS char(1) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
  DECLARE sum_odd  INT DEFAULT 0;
  DECLARE sum_even INT DEFAULT 0;
  DECLARE i        INT DEFAULT 1;
  DECLARE d        INT;

  WHILE i <= 12 DO
    SET d = CAST(SUBSTRING(code12, i, 1) AS UNSIGNED);
    IF (i % 2) = 1 THEN
      SET sum_odd  = sum_odd  + d;
    ELSE
      SET sum_even = sum_even + d;
    END IF;
    SET i = i + 1;
  END WHILE;

  RETURN CHAR(((10 - (sum_odd + sum_even * 3) % 10) % 10) + 48);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_performance` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_performance`(
  IN in_event_id INT,
  IN in_artist_id INT,
  IN in_band_id INT,
  IN in_type VARCHAR(255),
  IN in_start TIME,
  IN in_duration INT,
  IN in_image_url VARCHAR(2083),
  IN in_image_description TEXT
)
BEGIN
  DECLARE new_start TIME;
  DECLARE new_end TIME;
  DECLARE stage_id_ref INT;
  DECLARE overlap_count INT;
  DECLARE previous_end TIME;
  DECLARE next_start TIME;
  DECLARE diff_before INT;
  DECLARE diff_after INT;
  DECLARE fest_year INT;

  
  SET new_start = in_start;
  SET new_end = ADDTIME(in_start, SEC_TO_TIME(in_duration * 60));

  
  SELECT stage_id INTO stage_id_ref FROM Event WHERE event_id = in_event_id;

  
  SELECT COUNT(*) INTO overlap_count
  FROM Performance p
  JOIN Event e ON p.event_id = e.event_id
  WHERE e.stage_id = stage_id_ref
    AND (
      p.performance_start_time < new_end AND
      ADDTIME(p.performance_start_time, SEC_TO_TIME(p.performance_duration * 60)) > new_start
    );

  IF overlap_count > 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Η νέα εμφάνιση επικαλύπτεται χρονικά με άλλη εμφάνιση.';
  END IF;

  
  SELECT MAX(ADDTIME(p.performance_start_time, SEC_TO_TIME(p.performance_duration * 60)))
  INTO previous_end
  FROM Performance p
  JOIN Event e ON p.event_id = e.event_id
  WHERE e.stage_id = stage_id_ref AND p.performance_start_time < in_start;

  IF previous_end IS NOT NULL THEN
    SET diff_before = TIMESTAMPDIFF(MINUTE, previous_end, in_start);
    IF diff_before < 5 OR diff_before > 30 THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Το διάλειμμα πριν την εμφάνιση πρέπει να είναι 5 έως 30 λεπτά.';
    END IF;
  END IF;

  
  SELECT MIN(p.performance_start_time)
  INTO next_start
  FROM Performance p
  JOIN Event e ON p.event_id = e.event_id
  WHERE e.stage_id = stage_id_ref AND p.performance_start_time > in_start;

  IF next_start IS NOT NULL THEN
    SET diff_after = TIMESTAMPDIFF(MINUTE, new_end, next_start);
    IF diff_after < 5 OR diff_after > 30 THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Το διάλειμμα μετά την εμφάνιση πρέπει να είναι 5 έως 30 λεπτά.';
    END IF;
  END IF;

  
  SELECT f.festival_year INTO fest_year
  FROM Event e
  JOIN Stage s ON e.stage_id = s.stage_id
  JOIN Festival f ON s.festival_id = f.festival_id
  WHERE e.event_id = in_event_id;

  
  IF in_artist_id IS NOT NULL THEN
    IF EXISTS (
      SELECT 1
      FROM (
        SELECT DISTINCT f.festival_year
        FROM Performance p
        JOIN Event e ON p.event_id = e.event_id
        JOIN Stage s ON e.stage_id = s.stage_id
        JOIN Festival f ON s.festival_id = f.festival_id
        WHERE p.artist_id = in_artist_id
        UNION
        SELECT fest_year
      ) AS years
      WHERE fest_year - 3 IN (SELECT DISTINCT f.festival_year FROM Performance p JOIN Event e ON p.event_id = e.event_id JOIN Stage s ON e.stage_id = s.stage_id JOIN Festival f ON s.festival_id = f.festival_id WHERE p.artist_id = in_artist_id)
        AND fest_year - 2 IN (SELECT DISTINCT f.festival_year FROM Performance p JOIN Event e ON p.event_id = e.event_id JOIN Stage s ON e.stage_id = s.stage_id JOIN Festival f ON s.festival_id = f.festival_id WHERE p.artist_id = in_artist_id)
        AND fest_year - 1 IN (SELECT DISTINCT f.festival_year FROM Performance p JOIN Event e ON p.event_id = e.event_id JOIN Stage s ON e.stage_id = s.stage_id JOIN Festival f ON s.festival_id = f.festival_id WHERE p.artist_id = in_artist_id)
    ) THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Ο καλλιτέχνης έχει ήδη συμμετάσχει σε 3 συνεχόμενα έτη.';
    END IF;

  
  ELSEIF in_band_id IS NOT NULL THEN
    IF EXISTS (
      SELECT 1
      FROM (
        SELECT DISTINCT f.festival_year
        FROM Performance p
        JOIN Event e ON p.event_id = e.event_id
        JOIN Stage s ON e.stage_id = s.stage_id
        JOIN Festival f ON s.festival_id = f.festival_id
        WHERE p.band_id = in_band_id
        UNION
        SELECT fest_year
      ) AS years
      WHERE fest_year - 3 IN (SELECT DISTINCT f.festival_year FROM Performance p JOIN Event e ON p.event_id = e.event_id JOIN Stage s ON e.stage_id = s.stage_id JOIN Festival f ON s.festival_id = f.festival_id WHERE p.band_id = in_band_id)
        AND fest_year - 2 IN (SELECT DISTINCT f.festival_year FROM Performance p JOIN Event e ON p.event_id = e.event_id JOIN Stage s ON e.stage_id = s.stage_id JOIN Festival f ON s.festival_id = f.festival_id WHERE p.band_id = in_band_id)
        AND fest_year - 1 IN (SELECT DISTINCT f.festival_year FROM Performance p JOIN Event e ON p.event_id = e.event_id JOIN Stage s ON e.stage_id = s.stage_id JOIN Festival f ON s.festival_id = f.festival_id WHERE p.band_id = in_band_id)
    ) THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Το συγκρότημα έχει ήδη συμμετάσχει σε 3 συνεχόμενα έτη.';
    END IF;
  END IF;

  
  INSERT INTO Performance (
    event_id, artist_id, band_id, performance_type,
    performance_start_time, performance_duration,
    image_url, image_description
  )
  VALUES (
    in_event_id, in_artist_id, in_band_id, in_type,
    in_start, in_duration,
    in_image_url, in_image_description
  );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `MatchResaleTicket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `MatchResaleTicket`(IN ticket INT)
BEGIN
  DECLARE matched_buyer_id INT DEFAULT NULL;
  DECLARE ticket_event INT;
  DECLARE ticket_category_var VARCHAR(50);
  DECLARE ticket_state_check VARCHAR(50);
  DECLARE old_owner_id INT;
  DECLARE new_owner_id INT;
  DECLARE ticket_purchase_date DATETIME;
  DECLARE buyer_interest_date DATETIME;
  DECLARE buyer_ticket_id INT;

  
  IF NOT EXISTS (SELECT 1 FROM Ticket WHERE ticket_id = ticket) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Το εισιτήριο δεν υπάρχει.';
  END IF;

  
  SELECT event_id, ticket_category, ticket_state, visitor_id, ticket_purchase_date
  INTO ticket_event, ticket_category_var, ticket_state_check, old_owner_id, ticket_purchase_date
  FROM Ticket
  WHERE ticket_id = ticket;

  
  IF ticket_state_check != 'unused' THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Το εισιτήριο δεν είναι διαθέσιμο προς μεταπώληση.';
  END IF;

  
  IF EXISTS (SELECT 1 FROM Resale_Match WHERE ticket_id = ticket) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Το εισιτήριο έχει ήδη μεταπωληθεί.';
  END IF;

  
  SELECT buyer_id INTO matched_buyer_id
  FROM Resale_Buyer
  WHERE ticket_id = ticket AND matched = FALSE
  ORDER BY interest_date ASC
  LIMIT 1;

  
  IF matched_buyer_id IS NULL THEN
    SELECT buyer_id INTO matched_buyer_id
    FROM Resale_Buyer
    WHERE event_id = ticket_event AND ticket_category = ticket_category_var
      AND ticket_id IS NULL AND matched = FALSE
    ORDER BY interest_date ASC
    LIMIT 1;
  END IF;

  
  IF matched_buyer_id IS NOT NULL THEN
    SELECT visitor_id, interest_date, ticket_id
    INTO new_owner_id, buyer_interest_date, buyer_ticket_id
    FROM Resale_Buyer
    WHERE buyer_id = matched_buyer_id;

    
    IF new_owner_id = old_owner_id THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Ο αγοραστής δεν μπορεί να είναι το ίδιο άτομο με τον πωλητή.';
    END IF;

    
    IF buyer_ticket_id IS NOT NULL AND ticket_purchase_date < buyer_interest_date THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Ημερομηνία αγοράς εισιτηρίου πριν από το ενδιαφέρον του αγοραστή.';
    END IF;

    
    INSERT INTO Resale_Match (seller_id, buyer_id, ticket_id)
    SELECT seller_id, matched_buyer_id, ticket
    FROM Resale_Seller
    WHERE ticket_id = ticket;

    
    UPDATE Ticket
    SET visitor_id = new_owner_id,
        ticket_state = 'resold'
    WHERE ticket_id = ticket;

    
    INSERT INTO Resale_History (ticket_id, old_visitor_id, new_visitor_id)
    VALUES (ticket, old_owner_id, new_owner_id);

    
    UPDATE Resale_Seller SET matched = TRUE WHERE ticket_id = ticket;
    UPDATE Resale_Buyer  SET matched = TRUE WHERE buyer_id = matched_buyer_id;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ProcessResaleQueue` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `ProcessResaleQueue`()
BEGIN
  DECLARE done           BOOLEAN DEFAULT FALSE;
  DECLARE q_id           INT;
  DECLARE q_ticket       INT;
  DECLARE q_event        INT;
  DECLARE q_category     VARCHAR(50);
  DECLARE actual_ticket  INT;

  DECLARE cur CURSOR FOR
    SELECT queue_id, ticket_id, event_id, ticket_category
    FROM Resale_Match_Queue
    WHERE processed = FALSE
    ORDER BY created_at;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

  OPEN cur;
  read_loop: LOOP
    FETCH cur INTO q_id, q_ticket, q_event, q_category;
    IF done THEN 
      LEAVE read_loop;
    END IF;

    IF q_ticket IS NOT NULL THEN
      
      CALL MatchResaleTicket(q_ticket);
    ELSE
      
      SET actual_ticket = NULL;

      SELECT r.ticket_id
      INTO actual_ticket
      FROM Resale_Seller AS r
      JOIN Ticket AS t ON r.ticket_id = t.ticket_id
      WHERE r.matched = FALSE
        AND t.event_id = q_event
        AND t.ticket_category = q_category
      ORDER BY r.interest_date
      LIMIT 1;

      IF actual_ticket IS NOT NULL THEN
        CALL MatchResaleTicket(actual_ticket);
      END IF;
    END IF;

    UPDATE Resale_Match_Queue
    SET processed = TRUE
    WHERE queue_id = q_id;

  END LOOP;
  CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `validate_staff` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `validate_staff`()
BEGIN
  SELECT 
    s.stage_id,
    e.event_id,
    st.maximum_capacity,
    
    COUNT(CASE WHEN f.employee_role = 'security' THEN 1 END) AS security_count,
    CEIL(st.maximum_capacity * 0.05) AS required_security,
    
    COUNT(CASE WHEN f.employee_role = 'support' THEN 1 END) AS support_count,
    CEIL(st.maximum_capacity * 0.02) AS required_support,
    
    CASE
      WHEN COUNT(CASE WHEN f.employee_role = 'security' THEN 1 END) >= CEIL(st.maximum_capacity * 0.05)
      THEN 'OK' ELSE 'NOT ENOUGH SECURITY' END AS security_status,
      
    CASE
      WHEN COUNT(CASE WHEN f.employee_role = 'support' THEN 1 END) >= CEIL(st.maximum_capacity * 0.02)
      THEN 'OK' ELSE 'NOT ENOUGH SUPPORT' END AS support_status

  FROM Event e
  JOIN Stage s ON e.stage_id = s.stage_id
  JOIN Stage st ON st.stage_id = s.stage_id
  LEFT JOIN Staff f ON f.event_id = e.event_id

  GROUP BY s.stage_id, e.event_id, st.maximum_capacity
  ORDER BY s.stage_id, e.event_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `pu`
--

USE `pu`;

--
-- Final view structure for view `valid_resale_buyer_choices`
--

/*!50001 DROP VIEW IF EXISTS `valid_resale_buyer_choices`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `valid_resale_buyer_choices` AS select distinct `v`.`visitor_id` AS `visitor_id`,`t`.`event_id` AS `event_id`,`t`.`ticket_category` AS `ticket_category` from (`ticket` `t` join `visitor` `v` on((`v`.`visitor_id` <> `t`.`visitor_id`))) where (`t`.`ticket_state` = 'unused') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `valid_resale_buyer_ticket_choices`
--

/*!50001 DROP VIEW IF EXISTS `valid_resale_buyer_ticket_choices`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `valid_resale_buyer_ticket_choices` AS select distinct `v`.`visitor_id` AS `visitor_id`,`t`.`ticket_id` AS `ticket_id` from (`ticket` `t` join `visitor` `v` on((`v`.`visitor_id` <> `t`.`visitor_id`))) where (`t`.`ticket_state` = 'unused') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `valid_resale_seller_choices`
--

/*!50001 DROP VIEW IF EXISTS `valid_resale_seller_choices`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `valid_resale_seller_choices` AS select `t`.`ticket_id` AS `ticket_id`,`t`.`visitor_id` AS `visitor_id`,`t`.`ticket_price` AS `ticket_price`,`t`.`ticket_purchase_date` AS `ticket_purchase_date` from (`ticket` `t` left join `resale_seller` `rs` on((`t`.`ticket_id` = `rs`.`ticket_id`))) where ((`t`.`ticket_state` = 'unused') and (`rs`.`ticket_id` is null)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `valid_review_choices`
--

/*!50001 DROP VIEW IF EXISTS `valid_review_choices`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `valid_review_choices` AS select `t`.`ticket_id` AS `ticket_id`,`p`.`performance_id` AS `performance_id`,`t`.`event_id` AS `event_id` from (`ticket` `t` join `performance` `p` on((`t`.`event_id` = `p`.`event_id`))) where (`t`.`ticket_state` = 'used') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-10 14:29:57
