CREATE DATABASE  IF NOT EXISTS `team_finder` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `team_finder`;
-- MySQL dump 10.13  Distrib 8.0.46, for macos15 (arm64)
--
-- Host: localhost    Database: team_finder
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
-- Table structure for table `availability`
--

DROP TABLE IF EXISTS `availability`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `availability` (
  `player_id` int NOT NULL,
  `game_id` int NOT NULL,
  `time_slot_id` int NOT NULL,
  PRIMARY KEY (`player_id`,`game_id`,`time_slot_id`),
  KEY `fk_availability_game_idx` (`game_id`),
  KEY `fk_availability_time_slot_idx` (`time_slot_id`),
  CONSTRAINT `fk_availability_game` FOREIGN KEY (`game_id`) REFERENCES `game` (`game_id`),
  CONSTRAINT `fk_availability_player` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`),
  CONSTRAINT `fk_availability_player_game` FOREIGN KEY (`player_id`, `game_id`) REFERENCES `player_game` (`player_id`, `game_id`),
  CONSTRAINT `fk_availability_time_slot` FOREIGN KEY (`time_slot_id`) REFERENCES `time_slot` (`time_slot_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `availability`
--

LOCK TABLES `availability` WRITE;
/*!40000 ALTER TABLE `availability` DISABLE KEYS */;
INSERT INTO `availability` VALUES (2,1,6),(2,1,15),(2,1,18),(4,1,6),(4,1,14),(4,1,15),(7,1,3),(7,1,8),(7,1,11),(7,1,12),(7,1,14),(12,1,1),(12,1,2),(12,1,6),(12,1,8),(12,1,12),(12,1,16),(13,1,4),(13,1,6),(13,1,13),(13,1,16),(13,1,18),(15,1,2),(15,1,4),(15,1,6),(15,1,8),(15,1,11),(15,1,12),(16,1,2),(16,1,6),(16,1,12),(16,1,14),(16,1,16),(19,1,4),(19,1,6),(19,1,7),(19,1,10),(19,1,11),(19,1,13),(19,1,14),(20,1,2),(20,1,4),(20,1,8),(22,1,2),(22,1,4),(22,1,6),(22,1,8),(22,1,12),(22,1,13),(22,1,18),(27,1,1),(27,1,10),(27,1,17),(28,1,2),(28,1,8),(28,1,13),(28,1,16),(29,1,6),(29,1,7),(29,1,14),(35,1,4),(35,1,6),(35,1,7),(35,1,15),(36,1,4),(36,1,10),(36,1,12),(37,1,2),(37,1,4),(37,1,6),(37,1,8),(37,1,10),(37,1,11),(37,1,14),(40,1,2),(40,1,8),(40,1,10),(40,1,14),(40,1,16),(41,1,10),(41,1,15),(41,1,17),(42,1,2),(42,1,4),(42,1,7),(42,1,11),(42,1,15),(46,1,1),(46,1,6),(46,1,8),(46,1,10),(46,1,12),(47,1,8),(47,1,15),(47,1,16),(47,1,18),(50,1,2),(50,1,9),(50,1,11),(50,1,16),(51,1,3),(51,1,8),(51,1,16),(54,1,6),(54,1,10),(54,1,11),(54,1,12),(54,1,14),(54,1,16),(55,1,4),(55,1,16),(55,1,18),(56,1,4),(56,1,8),(56,1,14),(56,1,16),(57,1,8),(57,1,9),(57,1,10),(57,1,12),(57,1,13),(57,1,16),(60,1,4),(60,1,8),(60,1,13),(62,1,4),(62,1,6),(62,1,11),(63,1,4),(63,1,7),(63,1,10),(63,1,12),(63,1,14),(63,1,16),(64,1,3),(64,1,6),(64,1,14),(64,1,16),(68,1,3),(68,1,6),(68,1,10),(68,1,12),(69,1,2),(69,1,3),(69,1,4),(69,1,7),(69,1,10),(69,1,16),(2,2,6),(2,2,12),(2,2,15),(2,2,16),(2,2,18),(3,2,4),(3,2,8),(3,2,16),(6,2,2),(6,2,4),(6,2,9),(6,2,12),(6,2,14),(8,2,2),(8,2,4),(8,2,10),(8,2,18),(12,2,1),(12,2,6),(12,2,12),(14,2,2),(14,2,3),(14,2,13),(14,2,14),(15,2,2),(15,2,4),(15,2,16),(16,2,2),(16,2,4),(16,2,6),(16,2,12),(16,2,14),(16,2,16),(18,2,8),(18,2,11),(18,2,14),(18,2,16),(18,2,18),(20,2,2),(20,2,4),(20,2,8),(20,2,10),(21,2,2),(21,2,4),(21,2,14),(23,2,1),(23,2,16),(23,2,18),(27,2,1),(27,2,10),(27,2,15),(27,2,17),(28,2,1),(28,2,2),(28,2,8),(28,2,14),(28,2,16),(29,2,2),(29,2,6),(29,2,7),(29,2,14),(29,2,16),(30,2,2),(30,2,4),(30,2,6),(30,2,12),(30,2,13),(30,2,18),(33,2,2),(33,2,4),(33,2,8),(33,2,10),(33,2,16),(35,2,4),(35,2,6),(35,2,7),(35,2,15),(38,2,2),(38,2,7),(38,2,16),(38,2,18),(45,2,6),(45,2,8),(45,2,12),(45,2,14),(46,2,1),(46,2,6),(46,2,8),(46,2,10),(46,2,12),(48,2,3),(48,2,4),(48,2,11),(48,2,14),(49,2,6),(49,2,12),(49,2,14),(49,2,16),(49,2,18),(50,2,6),(50,2,9),(50,2,12),(50,2,16),(53,2,2),(53,2,4),(53,2,14),(53,2,17),(55,2,10),(55,2,15),(55,2,16),(55,2,18),(56,2,4),(56,2,8),(56,2,14),(58,2,2),(58,2,3),(58,2,10),(59,2,1),(59,2,2),(59,2,4),(59,2,14),(59,2,17),(62,2,6),(62,2,10),(62,2,11),(63,2,7),(63,2,10),(63,2,12),(63,2,14),(63,2,18),(65,2,2),(65,2,5),(65,2,6),(65,2,14),(69,2,8),(69,2,10),(69,2,16),(1,3,1),(1,3,4),(1,3,8),(1,3,14),(1,3,18),(6,3,2),(6,3,6),(6,3,9),(11,3,2),(11,3,6),(11,3,12),(12,3,1),(12,3,2),(12,3,6),(12,3,8),(12,3,10),(12,3,12),(12,3,16),(13,3,6),(13,3,13),(13,3,16),(13,3,18),(17,3,4),(17,3,6),(17,3,18),(19,3,4),(19,3,6),(19,3,7),(19,3,10),(19,3,13),(19,3,14),(23,3,1),(23,3,2),(23,3,18),(26,3,2),(26,3,4),(26,3,8),(26,3,10),(26,3,15),(27,3,1),(27,3,10),(27,3,15),(27,3,17),(28,3,1),(28,3,2),(28,3,13),(32,3,8),(32,3,10),(32,3,12),(32,3,15),(34,3,1),(34,3,3),(34,3,6),(34,3,7),(34,3,14),(41,3,10),(41,3,12),(41,3,15),(41,3,16),(41,3,17),(41,3,18),(44,3,2),(44,3,5),(44,3,6),(44,3,10),(44,3,12),(44,3,18),(50,3,2),(50,3,6),(50,3,11),(50,3,12),(50,3,16),(53,3,2),(53,3,10),(53,3,17),(61,3,2),(61,3,9),(61,3,16),(63,3,4),(63,3,10),(63,3,14),(63,3,18),(66,3,2),(66,3,6),(66,3,10),(66,3,14),(69,3,2),(69,3,7),(69,3,8),(69,3,16),(70,3,2),(70,3,6),(70,3,7),(3,4,4),(3,4,8),(3,4,15),(3,4,16),(4,4,6),(4,4,10),(4,4,12),(4,4,14),(4,4,15),(9,4,3),(9,4,12),(9,4,14),(9,4,18),(10,4,2),(10,4,4),(10,4,8),(10,4,9),(10,4,10),(10,4,14),(13,4,13),(13,4,16),(13,4,18),(16,4,4),(16,4,6),(16,4,16),(17,4,4),(17,4,6),(17,4,10),(18,4,8),(18,4,11),(18,4,14),(18,4,16),(18,4,18),(22,4,2),(22,4,4),(22,4,12),(22,4,13),(22,4,18),(24,4,2),(24,4,4),(24,4,8),(24,4,13),(25,4,5),(25,4,8),(25,4,10),(25,4,16),(25,4,18),(37,4,2),(37,4,6),(37,4,11),(38,4,2),(38,4,8),(38,4,16),(39,4,5),(39,4,10),(39,4,12),(39,4,16),(39,4,18),(40,4,2),(40,4,10),(40,4,16),(42,4,2),(42,4,4),(42,4,7),(42,4,11),(42,4,15),(43,4,2),(43,4,12),(43,4,15),(43,4,16),(48,4,8),(48,4,11),(48,4,15),(51,4,3),(51,4,8),(51,4,14),(51,4,16),(58,4,2),(58,4,3),(58,4,10),(58,4,12),(58,4,16),(59,4,1),(59,4,2),(59,4,4),(59,4,10),(59,4,12),(59,4,17),(60,4,4),(60,4,6),(60,4,10),(60,4,13),(62,4,4),(62,4,6),(62,4,10),(62,4,11),(68,4,3),(68,4,6),(68,4,12),(71,4,4),(71,4,6),(71,4,10),(71,4,13),(72,4,6),(72,4,8),(72,4,12),(72,4,13),(72,4,15),(72,4,16),(3,5,4),(3,5,8),(3,5,15),(5,5,5),(5,5,16),(5,5,18),(6,5,2),(6,5,4),(6,5,6),(6,5,9),(6,5,12),(8,5,1),(8,5,2),(8,5,4),(8,5,6),(8,5,10),(8,5,16),(10,5,4),(10,5,8),(10,5,9),(10,5,10),(10,5,14),(14,5,3),(14,5,13),(14,5,14),(20,5,2),(20,5,4),(20,5,10),(24,5,2),(24,5,4),(24,5,7),(24,5,8),(24,5,16),(31,5,4),(31,5,12),(31,5,16),(37,5,2),(37,5,4),(37,5,6),(37,5,8),(37,5,11),(37,5,14),(40,5,2),(40,5,8),(40,5,10),(40,5,14),(40,5,16),(43,5,2),(43,5,6),(43,5,12),(43,5,15),(43,5,16),(43,5,18),(44,5,2),(44,5,4),(44,5,5),(44,5,6),(44,5,12),(45,5,8),(45,5,12),(45,5,14),(49,5,6),(49,5,14),(49,5,16),(49,5,18),(52,5,2),(52,5,7),(52,5,8),(52,5,16),(52,5,18),(53,5,2),(53,5,4),(53,5,6),(53,5,10),(53,5,14),(53,5,17),(54,5,6),(54,5,11),(54,5,14),(54,5,15),(54,5,16),(64,5,6),(64,5,14),(64,5,16),(66,5,2),(66,5,6),(66,5,14),(67,5,2),(67,5,4),(67,5,9),(71,5,1),(71,5,4),(71,5,9),(71,5,10),(72,5,6),(72,5,8),(72,5,13),(72,5,15);
/*!40000 ALTER TABLE `availability` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `game`
--

DROP TABLE IF EXISTS `game`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `game` (
  `game_id` int NOT NULL AUTO_INCREMENT,
  `game_title` varchar(100) NOT NULL,
  PRIMARY KEY (`game_id`),
  UNIQUE KEY `game_title_UNIQUE` (`game_title`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `game`
--

LOCK TABLES `game` WRITE;
/*!40000 ALTER TABLE `game` DISABLE KEYS */;
INSERT INTO `game` VALUES (5,'Apex Legends'),(2,'League of Legends'),(6,'Minecraft'),(4,'Overwatch 2'),(3,'Rocket League'),(1,'Valorant');
/*!40000 ALTER TABLE `game` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lobby`
--

DROP TABLE IF EXISTS `lobby`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lobby` (
  `lobby_id` int NOT NULL AUTO_INCREMENT,
  `game_id` int NOT NULL,
  `region_id` int NOT NULL,
  `time_slot_id` int NOT NULL,
  `max_size` int NOT NULL,
  `game_started` datetime DEFAULT NULL,
  `game_ended` datetime DEFAULT NULL,
  PRIMARY KEY (`lobby_id`),
  KEY `fk_lobby_region_idx` (`region_id`),
  KEY `fk_lobby_game_idx` (`game_id`),
  KEY `fk_lobby_time_slot_idx` (`time_slot_id`),
  CONSTRAINT `fk_lobby_game` FOREIGN KEY (`game_id`) REFERENCES `game` (`game_id`),
  CONSTRAINT `fk_lobby_region` FOREIGN KEY (`region_id`) REFERENCES `region` (`region_id`),
  CONSTRAINT `fk_lobby_time_slot` FOREIGN KEY (`time_slot_id`) REFERENCES `time_slot` (`time_slot_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lobby`
--

LOCK TABLES `lobby` WRITE;
/*!40000 ALTER TABLE `lobby` DISABLE KEYS */;
INSERT INTO `lobby` VALUES (1,1,1,6,5,'2026-11-25 20:10:00','2026-11-25 21:35:00'),(2,1,4,16,5,'2026-11-29 14:09:00','2026-11-29 15:20:00'),(3,1,4,16,5,NULL,NULL),(4,2,1,2,5,'2026-11-09 20:09:00','2026-11-09 21:24:00'),(5,2,1,2,5,'2026-11-16 20:09:00','2026-11-16 21:36:00'),(6,2,1,2,5,'2026-11-23 20:10:00','2026-11-23 21:39:00'),(7,2,1,4,5,'2026-11-10 20:11:00','2026-11-10 21:23:00'),(8,2,1,4,5,'2026-11-17 20:02:00','2026-11-17 21:24:00'),(9,2,1,4,5,'2026-11-24 20:06:00','2026-11-24 21:17:00'),(10,1,4,8,5,'2026-11-26 20:00:00','2026-11-26 21:26:00'),(11,1,4,8,5,NULL,NULL),(12,2,4,14,5,'2026-11-28 20:10:00','2026-11-28 21:34:00'),(13,3,1,6,3,'2026-11-25 20:07:00','2026-11-25 21:12:00'),(14,3,1,6,3,'2026-12-02 20:04:00','2026-12-02 20:48:00'),(15,1,3,10,5,'2026-11-20 20:07:00','2026-11-20 20:57:00'),(16,1,3,10,5,'2026-11-27 20:10:00','2026-11-27 20:58:00'),(17,2,3,2,5,'2026-11-09 20:07:00','2026-11-09 21:21:00'),(18,2,3,2,5,'2026-11-16 20:10:00','2026-11-16 20:36:00'),(19,2,3,2,5,'2026-11-23 20:02:00','2026-11-23 21:24:00'),(20,3,3,10,3,'2026-11-20 20:01:00','2026-11-20 21:30:00'),(21,3,3,10,3,'2026-11-27 20:09:00','2026-11-27 20:49:00'),(22,4,3,2,5,'2026-11-23 20:03:00','2026-11-23 21:20:00'),(23,2,4,4,5,'2026-11-24 20:00:00','2026-11-24 21:34:00'),(24,3,2,2,3,'2026-11-23 20:15:00','2026-11-23 21:39:00'),(25,4,2,6,5,'2026-11-18 20:11:00','2026-11-18 20:57:00'),(26,4,2,6,5,'2026-11-25 20:07:00','2026-11-25 21:22:00'),(27,1,2,3,5,'2026-11-24 18:06:00','2026-11-24 19:13:00'),(28,1,2,3,5,'2026-12-01 18:15:00','2026-12-01 18:43:00'),(29,1,2,4,5,'2026-11-24 20:15:00','2026-11-24 21:11:00');
/*!40000 ALTER TABLE `lobby` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lobby_member`
--

DROP TABLE IF EXISTS `lobby_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lobby_member` (
  `lobby_id` int NOT NULL,
  `player_id` int NOT NULL,
  `joined_at` datetime NOT NULL,
  PRIMARY KEY (`lobby_id`,`player_id`),
  KEY `fk_lobby_member_player_idx` (`player_id`),
  CONSTRAINT `fk_lobby_member_lobby` FOREIGN KEY (`lobby_id`) REFERENCES `lobby` (`lobby_id`),
  CONSTRAINT `fk_lobby_member_player` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lobby_member`
--

LOCK TABLES `lobby_member` WRITE;
/*!40000 ALTER TABLE `lobby_member` DISABLE KEYS */;
INSERT INTO `lobby_member` VALUES (1,2,'2026-11-24 15:34:00'),(1,4,'2026-11-24 15:36:00'),(1,16,'2026-11-24 16:35:00'),(1,19,'2026-11-24 16:47:00'),(2,47,'2026-11-29 14:05:00'),(2,54,'2026-11-29 13:29:00'),(2,55,'2026-11-29 14:08:00'),(2,56,'2026-11-29 14:06:00'),(2,57,'2026-11-29 14:05:00'),(3,47,'2026-12-02 06:30:00'),(3,54,'2026-12-02 05:19:00'),(3,55,'2026-12-02 07:16:00'),(3,56,'2026-12-02 05:46:00'),(3,57,'2026-12-02 05:30:00'),(4,15,'2026-11-08 23:47:00'),(4,16,'2026-11-09 00:13:00'),(4,20,'2026-11-09 01:09:00'),(4,21,'2026-11-08 22:46:00'),(5,15,'2026-11-16 04:26:00'),(5,16,'2026-11-16 05:18:00'),(5,21,'2026-11-16 03:20:00'),(6,15,'2026-11-22 22:25:00'),(6,16,'2026-11-22 23:16:00'),(6,20,'2026-11-22 23:30:00'),(6,21,'2026-11-22 21:04:00'),(7,15,'2026-11-09 22:05:00'),(7,16,'2026-11-09 22:50:00'),(7,21,'2026-11-09 20:38:00'),(8,15,'2026-11-16 23:26:00'),(8,16,'2026-11-16 23:54:00'),(8,20,'2026-11-17 00:38:00'),(8,21,'2026-11-16 22:24:00'),(9,15,'2026-11-23 10:18:00'),(9,16,'2026-11-23 11:37:00'),(9,20,'2026-11-23 13:03:00'),(9,21,'2026-11-23 09:30:00'),(10,46,'2026-11-25 16:18:00'),(10,47,'2026-11-25 17:56:00'),(10,56,'2026-11-25 16:52:00'),(10,57,'2026-11-25 15:39:00'),(10,60,'2026-11-25 19:12:00'),(11,46,'2026-12-02 21:25:00'),(11,47,'2026-12-02 21:53:00'),(11,56,'2026-12-02 21:48:00'),(11,57,'2026-12-02 21:06:00'),(11,60,'2026-12-02 22:56:00'),(12,45,'2026-11-27 12:11:00'),(12,49,'2026-11-27 14:38:00'),(12,53,'2026-11-27 12:39:00'),(12,56,'2026-11-27 13:57:00'),(13,11,'2026-11-25 10:45:00'),(13,12,'2026-11-25 11:32:00'),(13,13,'2026-11-25 10:26:00'),(14,11,'2026-12-02 10:55:00'),(14,12,'2026-12-02 11:02:00'),(14,13,'2026-12-02 10:05:00'),(15,27,'2026-11-19 22:23:00'),(15,37,'2026-11-19 22:35:00'),(16,27,'2026-11-27 05:15:00'),(16,37,'2026-11-27 05:49:00'),(16,41,'2026-11-27 06:47:00'),(17,29,'2026-11-08 15:22:00'),(17,30,'2026-11-08 15:27:00'),(17,33,'2026-11-08 14:18:00'),(18,29,'2026-11-15 15:04:00'),(18,30,'2026-11-15 15:18:00'),(18,33,'2026-11-15 13:58:00'),(18,38,'2026-11-15 15:29:00'),(19,29,'2026-11-23 01:23:00'),(19,30,'2026-11-23 02:37:00'),(19,33,'2026-11-23 01:20:00'),(20,32,'2026-11-20 15:21:00'),(20,41,'2026-11-20 15:23:00'),(20,44,'2026-11-20 15:18:00'),(21,32,'2026-11-27 12:38:00'),(21,41,'2026-11-27 13:12:00'),(21,44,'2026-11-27 11:22:00'),(22,37,'2026-11-22 23:20:00'),(22,42,'2026-11-22 23:27:00'),(23,53,'2026-11-24 11:11:00'),(23,56,'2026-11-24 11:31:00'),(24,66,'2026-11-23 04:53:00'),(24,69,'2026-11-23 05:14:00'),(24,70,'2026-11-23 04:21:00'),(25,68,'2026-11-18 14:33:00'),(25,71,'2026-11-18 14:18:00'),(25,72,'2026-11-18 15:05:00'),(26,68,'2026-11-25 00:18:00'),(26,71,'2026-11-24 23:42:00'),(26,72,'2026-11-25 00:54:00'),(27,64,'2026-11-23 21:15:00'),(27,69,'2026-11-23 21:06:00'),(28,64,'2026-11-30 19:51:00'),(28,69,'2026-11-30 19:26:00'),(29,63,'2026-11-24 03:53:00'),(29,69,'2026-11-24 04:26:00');
/*!40000 ALTER TABLE `lobby_member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player`
--

DROP TABLE IF EXISTS `player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player` (
  `player_id` int NOT NULL AUTO_INCREMENT,
  `region_id` int NOT NULL,
  `username` varchar(30) NOT NULL,
  `tag` char(4) NOT NULL,
  PRIMARY KEY (`player_id`),
  UNIQUE KEY `region_id_username_tag_UNIQUE` (`region_id`,`username`,`tag`),
  CONSTRAINT `fk_player_region` FOREIGN KEY (`region_id`) REFERENCES `region` (`region_id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player`
--

LOCK TABLES `player` WRITE;
/*!40000 ALTER TABLE `player` DISABLE KEYS */;
INSERT INTO `player` VALUES (6,1,'Bandit','2877'),(18,1,'Bandit','8693'),(14,1,'CrimsonAce','0616'),(17,1,'CrimsonAce','3201'),(3,1,'Drift','1234'),(1,1,'Drift','2616'),(2,1,'Drift','6125'),(11,1,'EchoRider','0427'),(21,1,'Ember','3797'),(12,1,'FrostByte','7607'),(16,1,'Glitch','5605'),(10,1,'IronWolf','9158'),(8,1,'Kodiak','6276'),(5,1,'Mochi','4010'),(19,1,'Mochi','8121'),(15,1,'NightOwl','0254'),(13,1,'Nimbus','5274'),(4,1,'Phoenix','0283'),(7,1,'Phoenix','6040'),(23,1,'Phoenix','9095'),(22,1,'PixelPanda','4478'),(9,1,'Riptide','9551'),(24,1,'SilentStorm','3147'),(20,1,'Viper','7444'),(63,2,'Ghost','4106'),(64,2,'Glitch','5387'),(62,2,'Havoc','6767'),(67,2,'Kodiak','2725'),(66,2,'Maverick','6171'),(68,2,'Nimbus','6099'),(65,2,'Onyx','3127'),(71,2,'PixelPanda','8942'),(61,2,'SilentStorm','2587'),(70,2,'SilentStorm','7923'),(72,2,'Titan','4289'),(69,2,'ZeroCool','8404'),(41,3,'Cobalt','3055'),(37,3,'Cobalt','9916'),(25,3,'Drift','2616'),(38,3,'Drift','7584'),(34,3,'FrostByte','1624'),(31,3,'Ghost','1642'),(33,3,'Kodiak','9319'),(40,3,'Phoenix','0410'),(43,3,'Phoenix','6127'),(44,3,'QuickSilver','8879'),(27,3,'Raven','5044'),(30,3,'Raven','5498'),(26,3,'Raven','7538'),(36,3,'Raven','9912'),(39,3,'Riptide','3026'),(28,3,'Riptide','3487'),(29,3,'Sakura','1163'),(42,3,'ShadowFox','2809'),(35,3,'SilentStorm','9262'),(32,3,'ZeroCool','2612'),(60,4,'Blaze','4937'),(46,4,'Comet','3629'),(55,4,'Ghost','1087'),(50,4,'Ghost','7400'),(51,4,'IronWolf','4814'),(53,4,'IronWolf','8831'),(59,4,'Jinx','3371'),(52,4,'Mochi','7454'),(57,4,'Nimbus','4315'),(47,4,'NovaKnight','7345'),(45,4,'Phoenix','7723'),(48,4,'Phoenix','8409'),(56,4,'PixelPanda','3207'),(54,4,'Sakura','6453'),(58,4,'Spectre','6752'),(49,4,'Tempest','0369');
/*!40000 ALTER TABLE `player` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_game`
--

DROP TABLE IF EXISTS `player_game`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_game` (
  `player_id` int NOT NULL,
  `game_id` int NOT NULL,
  `rank_id` int NOT NULL,
  `priority_id` int NOT NULL,
  PRIMARY KEY (`player_id`,`game_id`),
  KEY `fk_player_game_game_idx` (`game_id`),
  KEY `fk_player_game_rank_tier_idx` (`rank_id`,`game_id`),
  KEY `fk_player_game_priority_idx` (`priority_id`),
  CONSTRAINT `fk_player_game_game` FOREIGN KEY (`game_id`) REFERENCES `game` (`game_id`),
  CONSTRAINT `fk_player_game_player` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`),
  CONSTRAINT `fk_player_game_priority` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`priority_id`),
  CONSTRAINT `fk_player_game_rank_tier` FOREIGN KEY (`rank_id`, `game_id`) REFERENCES `rank_tier` (`rank_id`, `game_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_game`
--

LOCK TABLES `player_game` WRITE;
/*!40000 ALTER TABLE `player_game` DISABLE KEYS */;
INSERT INTO `player_game` VALUES (1,3,22,2),(2,1,6,2),(2,2,14,2),(3,2,14,2),(3,4,31,1),(3,5,41,1),(4,1,6,1),(4,4,34,1),(5,5,37,1),(6,2,11,2),(6,3,22,1),(6,5,39,1),(7,1,1,3),(8,2,19,1),(8,5,44,3),(9,4,31,1),(10,4,35,2),(10,5,43,2),(11,3,21,1),(12,1,3,1),(12,2,12,1),(12,3,21,1),(13,1,1,2),(13,3,20,2),(13,4,28,1),(14,2,14,2),(14,5,40,3),(15,1,9,2),(15,2,17,2),(16,1,7,1),(16,2,17,1),(16,4,35,1),(17,3,23,2),(17,4,32,1),(18,2,13,2),(18,4,29,2),(19,1,7,2),(19,3,24,1),(20,1,8,2),(20,2,18,1),(20,5,42,1),(21,2,16,2),(22,1,4,2),(22,4,30,1),(23,2,16,1),(23,3,25,1),(24,4,33,1),(24,5,42,1),(25,4,30,2),(26,3,24,2),(27,1,5,2),(27,2,14,1),(27,3,25,2),(28,1,4,1),(28,2,13,2),(28,3,22,2),(29,1,8,1),(29,2,16,1),(30,2,17,2),(31,5,43,1),(32,3,23,1),(33,2,15,1),(34,3,24,2),(35,1,3,1),(35,2,11,1),(36,1,1,3),(37,1,5,2),(37,4,32,3),(37,5,42,1),(38,2,17,2),(38,4,35,1),(39,4,36,1),(40,1,9,1),(40,4,35,1),(40,5,44,2),(41,1,5,2),(41,3,23,1),(42,1,5,2),(42,4,32,1),(43,4,29,1),(43,5,38,1),(44,3,22,1),(44,5,38,2),(45,2,13,1),(45,5,37,1),(46,1,5,2),(46,2,15,1),(47,1,6,2),(48,2,17,1),(48,4,36,1),(49,2,15,1),(49,5,43,2),(50,1,2,1),(50,2,12,1),(50,3,22,2),(51,1,7,1),(51,4,33,2),(52,5,39,3),(53,2,13,1),(53,3,24,1),(53,5,40,1),(54,1,4,2),(54,5,38,1),(55,1,6,1),(55,2,17,2),(56,1,5,1),(56,2,14,2),(57,1,4,1),(58,2,16,1),(58,4,34,1),(59,2,17,2),(59,4,34,2),(60,1,6,3),(60,4,33,2),(61,3,23,2),(62,1,4,2),(62,2,15,3),(62,4,32,2),(63,1,7,1),(63,2,16,3),(63,3,26,2),(64,1,8,2),(64,5,42,2),(65,2,17,1),(66,3,26,1),(66,5,42,1),(67,5,38,1),(68,1,2,1),(68,4,29,2),(69,1,7,1),(69,2,19,2),(69,3,26,3),(70,3,25,1),(71,4,28,1),(71,5,39,2),(72,4,29,2),(72,5,40,2);
/*!40000 ALTER TABLE `player_game` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `priority`
--

DROP TABLE IF EXISTS `priority`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `priority` (
  `priority_id` int NOT NULL AUTO_INCREMENT,
  `priority_label` varchar(30) NOT NULL,
  PRIMARY KEY (`priority_id`),
  UNIQUE KEY `priority_label_UNIQUE` (`priority_label`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `priority`
--

LOCK TABLES `priority` WRITE;
/*!40000 ALTER TABLE `priority` DISABLE KEYS */;
INSERT INTO `priority` VALUES (2,'Casual'),(1,'Competitive'),(3,'Practice'),(4,'Tournament');
/*!40000 ALTER TABLE `priority` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rank_tier`
--

DROP TABLE IF EXISTS `rank_tier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rank_tier` (
  `rank_id` int NOT NULL AUTO_INCREMENT,
  `game_id` int NOT NULL,
  `rank_name` varchar(50) NOT NULL,
  `rank_order` int NOT NULL,
  PRIMARY KEY (`rank_id`),
  UNIQUE KEY `game_id_rank_name_UNIQUE` (`game_id`,`rank_name`),
  UNIQUE KEY `game_id_rank_order_UNIQUE` (`game_id`,`rank_order`),
  UNIQUE KEY `rank_id_game_id_UNIQUE` (`rank_id`,`game_id`),
  CONSTRAINT `fk_rank_tier_game` FOREIGN KEY (`game_id`) REFERENCES `game` (`game_id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rank_tier`
--

LOCK TABLES `rank_tier` WRITE;
/*!40000 ALTER TABLE `rank_tier` DISABLE KEYS */;
INSERT INTO `rank_tier` VALUES (1,1,'Iron',1),(2,1,'Bronze',2),(3,1,'Silver',3),(4,1,'Gold',4),(5,1,'Platinum',5),(6,1,'Diamond',6),(7,1,'Ascendant',7),(8,1,'Immortal',8),(9,1,'Radiant',9),(10,2,'Iron',1),(11,2,'Bronze',2),(12,2,'Silver',3),(13,2,'Gold',4),(14,2,'Platinum',5),(15,2,'Emerald',6),(16,2,'Diamond',7),(17,2,'Master',8),(18,2,'Grandmaster',9),(19,2,'Challenger',10),(20,3,'Bronze',1),(21,3,'Silver',2),(22,3,'Gold',3),(23,3,'Platinum',4),(24,3,'Diamond',5),(25,3,'Champion',6),(26,3,'Grand Champion',7),(27,3,'Supersonic Legend',8),(28,4,'Bronze',1),(29,4,'Silver',2),(30,4,'Gold',3),(31,4,'Platinum',4),(32,4,'Diamond',5),(33,4,'Master',6),(34,4,'Grandmaster',7),(35,4,'Champion',8),(36,4,'Top 500',9),(37,5,'Rookie',1),(38,5,'Bronze',2),(39,5,'Silver',3),(40,5,'Gold',4),(41,5,'Platinum',5),(42,5,'Diamond',6),(43,5,'Master',7),(44,5,'Apex Predator',8),(45,6,'Unranked',1);
/*!40000 ALTER TABLE `rank_tier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `region`
--

DROP TABLE IF EXISTS `region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `region` (
  `region_id` int NOT NULL AUTO_INCREMENT,
  `region_code` varchar(10) NOT NULL,
  PRIMARY KEY (`region_id`),
  UNIQUE KEY `region_code_UNIQUE` (`region_code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `region`
--

LOCK TABLES `region` WRITE;
/*!40000 ALTER TABLE `region` DISABLE KEYS */;
INSERT INTO `region` VALUES (4,'ASIA'),(3,'EU'),(1,'NA'),(5,'OCE'),(2,'SA');
/*!40000 ALTER TABLE `region` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `time_slot`
--

DROP TABLE IF EXISTS `time_slot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `time_slot` (
  `time_slot_id` int NOT NULL AUTO_INCREMENT,
  `day_of_week` tinyint NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  PRIMARY KEY (`time_slot_id`),
  UNIQUE KEY `day_of_week_start_time_end_time_UNIQUE` (`day_of_week`,`start_time`,`end_time`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `time_slot`
--

LOCK TABLES `time_slot` WRITE;
/*!40000 ALTER TABLE `time_slot` DISABLE KEYS */;
INSERT INTO `time_slot` VALUES (1,1,'18:00:00','20:00:00'),(2,1,'20:00:00','22:00:00'),(3,2,'18:00:00','20:00:00'),(4,2,'20:00:00','22:00:00'),(19,3,'06:00:00','08:00:00'),(5,3,'18:00:00','20:00:00'),(6,3,'20:00:00','22:00:00'),(7,4,'18:00:00','20:00:00'),(8,4,'20:00:00','22:00:00'),(9,5,'18:00:00','20:00:00'),(10,5,'20:00:00','22:00:00'),(11,6,'12:00:00','14:00:00'),(12,6,'14:00:00','16:00:00'),(13,6,'16:00:00','18:00:00'),(14,6,'20:00:00','22:00:00'),(15,7,'12:00:00','14:00:00'),(16,7,'14:00:00','16:00:00'),(17,7,'16:00:00','18:00:00'),(18,7,'20:00:00','22:00:00');
/*!40000 ALTER TABLE `time_slot` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 18:48:57
