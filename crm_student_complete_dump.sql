CREATE DATABASE  IF NOT EXISTS `crm_student` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `crm_student`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: crm_student
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `engagement_logs`
--

DROP TABLE IF EXISTS `engagement_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `engagement_logs` (
  `student_id` int NOT NULL,
  `login_count` int DEFAULT '0',
  `attendance_rate` decimal(5,2) DEFAULT NULL,
  `assignment_submission_rate` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  CONSTRAINT `engagement_logs_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `engagement_logs_chk_1` CHECK ((`attendance_rate` between 0 and 100)),
  CONSTRAINT `engagement_logs_chk_2` CHECK ((`assignment_submission_rate` between 0 and 100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `engagement_logs`
--

LOCK TABLES `engagement_logs` WRITE;
/*!40000 ALTER TABLE `engagement_logs` DISABLE KEYS */;
INSERT INTO `engagement_logs` VALUES (1,45,89.81,85.95),(2,75,95.25,82.20),(3,65,78.58,93.97),(4,67,85.70,72.17),(5,64,94.93,75.27),(6,59,97.70,72.37),(7,43,79.40,89.30),(8,67,87.88,85.24),(9,79,86.33,78.39),(10,41,83.88,89.77),(11,62,85.66,83.13),(12,76,80.92,83.60),(13,49,79.29,75.04),(14,66,77.94,87.27),(15,61,97.46,97.50),(16,53,78.16,89.60),(17,75,86.98,91.98),(18,49,98.25,99.18),(19,42,86.30,71.15),(20,73,76.50,93.85),(21,62,85.63,83.63),(22,79,90.49,73.28),(23,67,77.62,83.95),(24,75,92.34,94.06),(25,40,91.45,77.75),(26,71,89.84,87.40),(27,52,95.35,73.49),(28,44,96.45,97.92),(29,45,83.75,79.90),(30,77,80.95,82.09),(31,52,82.53,87.99),(32,64,75.33,77.92),(33,43,90.15,93.74),(34,51,90.22,76.11),(35,47,83.75,75.21),(36,45,82.98,75.42),(37,77,79.58,72.45),(38,72,89.22,81.68),(39,43,91.86,72.63),(40,74,76.14,89.62),(41,49,75.91,83.79),(42,56,95.35,94.72),(43,67,97.87,86.25),(44,47,89.20,78.15),(45,78,79.97,72.98),(46,75,80.04,79.25),(47,77,93.93,99.33),(48,66,86.42,79.63),(49,49,80.19,80.07),(50,64,78.64,96.44),(51,78,80.10,73.36),(52,42,81.83,75.95),(53,77,85.03,74.91),(54,46,81.60,94.14),(55,64,89.60,72.23),(56,45,92.54,73.31),(57,64,96.86,85.40),(58,49,93.54,70.43),(59,77,79.55,72.32),(60,73,79.81,82.62),(61,57,97.53,74.98),(62,45,78.46,79.30),(63,73,99.14,79.30),(64,45,93.60,79.48),(65,53,94.73,97.10),(66,45,75.96,92.29),(67,63,94.16,71.06),(68,61,84.26,78.19),(69,50,86.24,84.61),(70,66,83.37,91.44),(71,62,92.50,93.82),(72,74,99.18,76.81),(73,43,99.17,87.35),(74,79,80.42,73.41),(75,75,81.98,92.97),(76,49,87.13,91.81),(77,47,92.81,70.77),(78,79,91.35,78.98),(79,61,94.44,78.46),(80,76,81.15,84.34),(81,43,88.56,84.38),(82,79,97.04,82.96),(83,60,82.01,95.69),(84,66,95.64,75.14),(85,55,84.77,94.35),(86,57,90.82,95.29),(87,75,99.75,78.87),(88,60,91.30,92.08),(89,68,85.33,96.82),(90,52,76.28,79.22),(91,70,85.21,92.04),(92,55,99.93,95.06),(93,57,75.80,94.58),(94,47,85.34,85.52),(95,53,79.34,94.99),(96,65,93.07,90.42),(97,49,78.25,98.41),(98,53,97.14,81.74),(99,49,86.68,89.38),(100,51,83.12,91.76),(101,40,88.64,91.75),(102,66,77.11,83.99),(103,73,80.11,86.11),(104,43,99.76,91.56),(105,79,94.14,95.90),(106,64,98.82,96.96),(107,40,87.80,84.95),(108,65,86.95,84.57),(109,42,93.67,85.58),(110,78,82.19,87.06),(111,79,79.85,70.91),(112,62,93.93,72.30),(113,44,83.28,79.58),(114,54,80.64,71.74),(115,64,97.20,88.09),(116,79,87.83,87.51),(117,55,78.56,87.28),(118,54,98.66,90.35),(119,64,76.35,83.89),(120,46,84.37,82.48),(121,39,63.21,69.40),(122,29,63.48,58.39),(123,25,53.69,71.34),(124,31,68.24,74.71),(125,21,57.38,57.39),(126,35,70.15,69.16),(127,36,63.96,58.01),(128,31,51.80,64.61),(129,28,69.26,65.27),(130,34,72.02,54.39),(131,38,66.80,64.51),(132,34,69.48,69.41),(133,37,67.19,69.50),(134,24,66.25,63.59),(135,36,71.24,68.36),(136,22,60.25,67.06),(137,30,59.79,58.16),(138,29,57.52,53.40),(139,35,55.25,68.65),(140,22,56.60,50.46),(141,35,61.99,51.62),(142,25,61.05,57.81),(143,23,71.53,69.03),(144,24,70.73,61.95),(145,24,55.94,62.10),(146,38,51.94,67.04),(147,37,55.89,63.01),(148,34,51.98,56.95),(149,37,72.77,71.78),(150,23,70.69,65.37),(151,23,73.25,54.78),(152,23,56.41,69.61),(153,31,52.70,69.21),(154,23,60.26,64.82),(155,34,72.30,56.42),(156,30,57.17,71.95),(157,30,50.42,62.34),(158,32,56.87,63.68),(159,28,65.13,69.36),(160,38,72.82,70.80),(161,28,65.27,69.74),(162,21,74.05,65.98),(163,32,62.68,66.58),(164,22,55.22,67.43),(165,26,65.82,55.83),(166,25,66.06,60.16),(167,35,74.53,63.08),(168,37,55.20,61.51),(169,22,57.71,55.62),(170,33,50.28,50.52),(171,23,58.03,50.23),(172,33,69.88,73.91),(173,27,52.85,59.52),(174,21,57.18,55.64),(175,31,66.72,66.43),(176,21,59.57,66.69),(177,25,60.64,57.25),(178,25,66.47,62.30),(179,23,74.91,61.55),(180,23,73.59,53.77),(181,26,55.44,53.13),(182,29,73.59,56.66),(183,30,67.62,50.55),(184,38,54.14,51.42),(185,35,69.06,61.31),(186,39,62.97,66.69),(187,39,72.76,64.17),(188,35,72.66,54.67),(189,22,70.37,69.12),(190,24,62.82,73.01),(191,21,63.96,65.00),(192,27,65.10,72.01),(193,39,62.38,63.85),(194,25,68.97,73.52),(195,26,70.52,53.31),(196,28,57.93,57.56),(197,31,72.39,69.93),(198,23,64.94,59.77),(199,31,57.84,69.86),(200,20,69.38,69.53),(201,23,65.89,67.31),(202,25,52.46,64.95),(203,31,67.50,70.83),(204,33,67.03,58.01),(205,31,70.78,62.01),(206,21,70.85,74.24),(207,26,70.50,51.59),(208,31,63.92,51.08),(209,30,64.99,59.01),(210,38,52.47,69.27),(211,20,73.36,66.55),(212,30,63.78,55.82),(213,30,71.44,68.87),(214,37,52.47,73.00),(215,31,61.77,67.10),(216,20,74.67,72.78),(217,31,56.03,60.53),(218,27,66.25,52.52),(219,24,68.57,52.72),(220,26,56.29,57.78),(221,6,42.71,46.24),(222,16,22.12,48.55),(223,11,34.16,40.86),(224,2,46.65,24.02),(225,1,26.44,46.79),(226,16,32.73,39.79),(227,10,46.26,42.13),(228,0,24.39,39.69),(229,16,27.39,41.05),(230,15,42.35,32.46),(231,0,38.71,23.11),(232,1,23.04,29.56),(233,12,47.70,40.26),(234,5,34.71,37.49),(235,12,20.38,27.18),(236,3,22.35,47.43),(237,16,48.88,28.63),(238,11,46.65,43.73),(239,5,22.40,35.84),(240,8,34.23,21.14),(241,6,48.14,40.46),(242,15,41.52,28.66),(243,11,47.94,46.13),(244,5,37.61,21.89),(245,7,32.38,45.99),(246,1,45.97,21.47),(247,11,37.52,27.67),(248,10,46.07,42.89),(249,4,42.62,24.31),(250,9,45.48,46.35),(251,12,22.92,36.18),(252,11,25.63,27.73),(253,14,45.67,23.03),(254,18,31.64,23.78),(255,16,37.48,31.47),(256,8,32.24,44.72),(257,3,40.22,46.33),(258,9,48.49,30.55),(259,18,34.75,41.92),(260,7,25.86,46.42),(261,3,41.01,48.98),(262,17,20.28,30.73),(263,16,33.21,42.59),(264,8,48.83,34.16),(265,15,41.88,30.96),(266,9,49.22,33.08),(267,14,42.47,36.69),(268,5,49.49,24.19),(269,12,22.90,37.04),(270,10,21.35,37.26),(271,14,29.83,31.73),(272,19,40.47,34.96),(273,14,49.59,41.10),(274,10,20.11,32.44),(275,11,40.40,41.78),(276,11,43.23,22.99),(277,1,22.00,24.43),(278,8,42.07,30.19),(279,9,33.03,40.99),(280,3,37.46,31.42),(281,10,27.44,38.75),(282,3,39.36,42.64),(283,16,47.57,22.56),(284,3,46.39,44.31),(285,8,39.13,48.42),(286,13,22.86,33.95),(287,0,44.12,47.03),(288,7,20.94,20.39),(289,1,42.76,35.51),(290,6,49.68,20.67),(291,2,39.53,44.73),(292,19,44.41,24.71),(293,6,27.51,26.55),(294,6,21.56,27.08),(295,0,32.24,49.13),(296,3,31.15,30.52),(297,16,28.16,46.74),(298,12,36.00,42.28),(299,12,27.18,29.17),(300,2,30.06,30.17);
/*!40000 ALTER TABLE `engagement_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `performance`
--

DROP TABLE IF EXISTS `performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `performance` (
  `student_id` int NOT NULL,
  `avg_score` decimal(5,2) DEFAULT NULL,
  `test_score` decimal(5,2) DEFAULT NULL,
  `dropout_flag` tinyint DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  KEY `idx_dropout_flag` (`dropout_flag`),
  CONSTRAINT `performance_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `performance_chk_1` CHECK ((`avg_score` between 0 and 100)),
  CONSTRAINT `performance_chk_2` CHECK ((`test_score` between 0 and 100)),
  CONSTRAINT `performance_chk_3` CHECK ((`dropout_flag` in (0,1)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performance`
--

LOCK TABLES `performance` WRITE;
/*!40000 ALTER TABLE `performance` DISABLE KEYS */;
INSERT INTO `performance` VALUES (1,90.26,73.37,0),(2,90.32,78.34,0),(3,80.32,77.65,0),(4,78.33,71.58,0),(5,73.58,70.76,0),(6,82.89,80.35,0),(7,79.81,70.34,0),(8,80.28,79.63,0),(9,77.60,81.12,0),(10,75.63,74.76,0),(11,83.62,91.14,0),(12,80.81,79.52,0),(13,90.17,75.17,0),(14,79.42,77.82,0),(15,75.69,90.97,0),(16,81.28,80.34,0),(17,78.24,82.64,0),(18,74.54,77.22,0),(19,85.81,81.57,0),(20,87.44,75.90,1),(21,92.23,85.69,0),(22,81.73,93.35,0),(23,82.84,89.45,0),(24,70.89,86.19,0),(25,80.34,70.47,0),(26,88.18,79.37,0),(27,75.37,82.79,0),(28,78.54,85.69,0),(29,70.85,80.73,1),(30,87.83,74.30,0),(31,72.08,76.42,1),(32,93.25,82.97,0),(33,87.19,72.39,0),(34,81.62,92.79,0),(35,72.06,93.06,0),(36,89.64,87.12,1),(37,77.03,75.13,0),(38,71.41,74.69,0),(39,80.13,93.03,0),(40,77.37,93.20,0),(41,77.11,72.82,0),(42,74.57,88.64,0),(43,86.59,89.43,0),(44,75.49,94.06,0),(45,73.71,71.36,0),(46,94.26,79.31,0),(47,85.77,77.63,0),(48,91.97,93.36,1),(49,79.46,89.56,0),(50,76.32,79.07,1),(51,74.71,89.39,0),(52,83.38,78.67,0),(53,75.94,76.26,0),(54,85.01,85.45,0),(55,93.52,72.20,0),(56,94.84,87.52,0),(57,90.71,77.17,0),(58,84.75,72.10,0),(59,92.13,84.45,0),(60,94.89,70.75,0),(61,82.80,94.81,0),(62,73.76,81.88,0),(63,80.89,81.92,1),(64,74.96,75.46,0),(65,90.71,86.29,0),(66,92.74,75.73,0),(67,79.94,88.42,0),(68,88.13,73.41,0),(69,73.17,72.80,0),(70,93.83,83.40,0),(71,82.36,70.26,0),(72,90.26,78.66,0),(73,84.10,76.99,0),(74,87.39,78.93,0),(75,76.08,88.59,0),(76,81.74,81.08,0),(77,87.53,72.19,0),(78,87.79,84.83,0),(79,79.33,79.34,0),(80,80.67,70.88,0),(81,85.68,92.18,0),(82,80.27,71.25,1),(83,93.42,85.82,0),(84,79.35,74.53,0),(85,79.52,83.72,0),(86,91.63,76.70,0),(87,79.02,70.01,0),(88,84.93,75.65,0),(89,70.39,71.57,0),(90,92.89,78.68,0),(91,72.65,91.75,1),(92,92.46,83.19,0),(93,83.79,86.50,0),(94,73.34,90.95,0),(95,80.83,89.96,0),(96,71.51,75.74,0),(97,73.53,90.21,0),(98,86.65,81.90,0),(99,73.60,93.00,0),(100,82.00,76.36,0),(101,76.26,77.85,0),(102,79.97,82.43,0),(103,72.12,92.92,0),(104,93.88,92.71,0),(105,73.79,77.55,1),(106,86.31,75.90,0),(107,79.24,87.06,0),(108,80.07,78.68,0),(109,92.52,82.83,0),(110,81.68,80.71,0),(111,80.28,90.97,0),(112,77.09,83.45,0),(113,84.58,79.95,0),(114,89.43,77.39,0),(115,91.07,89.43,0),(116,84.91,80.00,0),(117,91.21,85.32,0),(118,81.30,74.73,0),(119,70.17,77.86,0),(120,90.24,79.90,0),(121,61.39,53.84,1),(122,65.07,54.28,0),(123,63.74,63.54,0),(124,57.77,53.36,0),(125,57.93,61.22,0),(126,67.46,56.77,1),(127,61.80,69.54,1),(128,57.72,51.79,1),(129,57.06,60.89,0),(130,63.71,58.73,1),(131,62.96,67.84,0),(132,53.63,50.73,0),(133,68.18,69.87,1),(134,56.37,54.32,1),(135,54.42,57.68,1),(136,52.65,67.85,1),(137,51.69,60.11,1),(138,67.04,58.80,0),(139,69.55,60.24,0),(140,62.03,52.49,0),(141,68.01,61.39,1),(142,64.27,52.33,0),(143,62.83,50.34,1),(144,65.03,55.52,1),(145,67.17,69.37,1),(146,65.96,62.29,0),(147,50.46,63.51,0),(148,58.60,56.96,0),(149,60.39,63.38,0),(150,61.03,64.41,0),(151,54.15,63.71,0),(152,69.47,58.99,0),(153,61.52,50.75,0),(154,55.70,58.88,0),(155,59.95,57.81,0),(156,53.68,60.85,1),(157,53.47,57.73,0),(158,52.54,55.13,0),(159,67.98,55.18,0),(160,64.77,69.73,0),(161,62.64,50.10,1),(162,54.40,56.04,0),(163,68.61,55.80,0),(164,62.59,65.20,0),(165,56.83,53.17,0),(166,57.33,60.53,0),(167,58.38,52.44,0),(168,55.62,63.36,0),(169,51.81,67.01,0),(170,59.58,68.10,1),(171,57.09,66.57,1),(172,57.89,68.32,0),(173,54.77,69.99,1),(174,64.49,57.18,0),(175,58.29,54.47,0),(176,68.19,56.20,0),(177,64.15,68.19,0),(178,50.62,55.79,0),(179,57.98,64.38,0),(180,53.64,58.84,0),(181,66.66,69.40,0),(182,68.06,59.05,0),(183,58.26,58.04,0),(184,69.88,69.55,0),(185,62.00,55.61,0),(186,53.32,50.53,0),(187,63.01,68.75,0),(188,51.79,60.91,0),(189,67.43,52.95,1),(190,63.19,68.40,0),(191,56.98,67.59,0),(192,53.44,59.80,0),(193,66.94,53.63,0),(194,55.64,56.29,0),(195,52.23,60.16,1),(196,63.85,55.62,0),(197,65.84,69.57,0),(198,59.99,67.68,0),(199,54.15,54.60,0),(200,68.96,53.13,0),(201,69.12,50.30,1),(202,63.00,63.96,0),(203,69.89,56.97,0),(204,62.15,58.34,1),(205,51.22,60.34,0),(206,65.03,59.56,1),(207,54.95,66.57,0),(208,54.61,56.63,0),(209,66.79,55.95,0),(210,59.23,52.00,1),(211,69.09,67.28,0),(212,63.89,51.99,0),(213,65.56,62.87,0),(214,60.28,57.42,0),(215,55.51,50.66,0),(216,61.86,68.98,0),(217,69.75,50.75,1),(218,50.13,57.24,0),(219,59.68,65.45,0),(220,64.61,58.47,0),(221,43.53,39.50,1),(222,40.85,30.88,1),(223,56.04,59.01,1),(224,36.10,39.75,1),(225,37.74,47.81,1),(226,35.80,41.45,1),(227,36.52,57.09,0),(228,44.88,44.85,0),(229,43.54,38.83,1),(230,51.29,35.79,0),(231,32.95,43.45,0),(232,48.31,43.81,1),(233,41.57,32.69,1),(234,59.15,43.38,1),(235,35.69,32.21,0),(236,53.18,44.04,1),(237,47.91,44.37,0),(238,47.54,33.32,0),(239,49.83,57.26,1),(240,37.22,37.69,1),(241,51.04,43.33,1),(242,30.82,43.75,1),(243,37.52,57.12,0),(244,50.23,52.28,0),(245,32.41,51.55,1),(246,47.90,57.96,0),(247,36.71,31.41,1),(248,50.41,51.27,1),(249,41.71,43.25,1),(250,55.79,35.65,1),(251,46.59,34.68,1),(252,33.80,39.89,1),(253,40.64,59.03,0),(254,58.94,45.07,0),(255,37.34,34.12,0),(256,34.12,39.70,1),(257,40.58,57.16,1),(258,47.48,31.78,1),(259,47.08,35.93,1),(260,48.67,51.27,0),(261,54.22,35.88,1),(262,31.65,49.78,1),(263,37.94,38.63,0),(264,40.74,55.74,1),(265,50.46,30.43,1),(266,45.13,56.25,0),(267,36.18,40.59,1),(268,50.56,55.20,1),(269,32.60,40.67,1),(270,45.70,31.86,0),(271,35.99,47.02,1),(272,44.52,51.25,1),(273,45.43,40.56,1),(274,50.39,58.64,0),(275,30.75,44.29,1),(276,33.21,48.41,0),(277,54.21,54.99,0),(278,39.70,40.43,0),(279,53.92,50.49,1),(280,56.86,37.05,1),(281,36.57,55.95,0),(282,52.12,36.64,0),(283,54.32,41.05,1),(284,31.92,37.55,1),(285,47.43,51.11,0),(286,58.29,44.59,0),(287,46.57,58.64,1),(288,52.22,51.07,1),(289,51.57,37.35,1),(290,48.22,54.93,1),(291,35.16,55.81,0),(292,40.23,55.06,1),(293,38.05,56.29,1),(294,37.68,46.48,0),(295,37.28,38.38,0),(296,40.52,41.83,0),(297,52.94,44.94,1),(298,44.61,55.38,0),(299,45.05,45.13,1),(300,39.18,36.71,1);
/*!40000 ALTER TABLE `performance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `student_analytics`
--

DROP TABLE IF EXISTS `student_analytics`;
/*!50001 DROP VIEW IF EXISTS `student_analytics`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `student_analytics` AS SELECT 
 1 AS `student_id`,
 1 AS `age`,
 1 AS `course_type`,
 1 AS `enrollment_date`,
 1 AS `login_count`,
 1 AS `attendance_rate`,
 1 AS `assignment_submission_rate`,
 1 AS `avg_score`,
 1 AS `test_score`,
 1 AS `dropout_flag`,
 1 AS `engagement_score`,
 1 AS `academic_score`,
 1 AS `days_since_enrollment`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `student_risk_output`
--

DROP TABLE IF EXISTS `student_risk_output`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_risk_output` (
  `student_id` int NOT NULL,
  `risk_score` float DEFAULT NULL,
  `predicted_label` int DEFAULT NULL,
  `risk_category` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  CONSTRAINT `student_risk_output_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_risk_output`
--

LOCK TABLES `student_risk_output` WRITE;
/*!40000 ALTER TABLE `student_risk_output` DISABLE KEYS */;
INSERT INTO `student_risk_output` VALUES (1,1,0,'Low Risk'),(2,7,0,'Low Risk'),(3,5,0,'Low Risk'),(4,0,0,'Low Risk'),(5,2,0,'Low Risk'),(6,2,0,'Low Risk'),(7,0,0,'Low Risk'),(8,4,0,'Low Risk'),(9,4,0,'Low Risk'),(10,1,0,'Low Risk'),(11,1,0,'Low Risk'),(12,2,0,'Low Risk'),(13,3,0,'Low Risk'),(14,3,0,'Low Risk'),(15,15,0,'Low Risk'),(16,2,0,'Low Risk'),(17,7,0,'Low Risk'),(18,6,0,'Low Risk'),(19,7,0,'Low Risk'),(20,70,1,'High Risk'),(21,7,0,'Low Risk'),(22,18,0,'Low Risk'),(23,4,0,'Low Risk'),(24,8,0,'Low Risk'),(25,0,0,'Low Risk'),(26,1,0,'Low Risk'),(27,0,0,'Low Risk'),(28,2,0,'Low Risk'),(29,64,1,'Medium Risk'),(30,1,0,'Low Risk'),(31,12,0,'Low Risk'),(32,3,0,'Low Risk'),(33,7,0,'Low Risk'),(34,1,0,'Low Risk'),(35,2,0,'Low Risk'),(36,67,1,'Medium Risk'),(37,3,0,'Low Risk'),(38,2,0,'Low Risk'),(39,4,0,'Low Risk'),(40,10,0,'Low Risk'),(41,7,0,'Low Risk'),(42,4,0,'Low Risk'),(43,8,0,'Low Risk'),(44,11,0,'Low Risk'),(45,1,0,'Low Risk'),(46,0,0,'Low Risk'),(47,17,0,'Low Risk'),(48,67,1,'Medium Risk'),(49,7,0,'Low Risk'),(50,61,1,'Medium Risk'),(51,1,0,'Low Risk'),(52,2,0,'Low Risk'),(53,1,0,'Low Risk'),(54,4,0,'Low Risk'),(55,5,0,'Low Risk'),(56,17,0,'Low Risk'),(57,2,0,'Low Risk'),(58,0,0,'Low Risk'),(59,14,0,'Low Risk'),(60,1,0,'Low Risk'),(61,20,0,'Low Risk'),(62,7,0,'Low Risk'),(63,60,1,'Medium Risk'),(64,2,0,'Low Risk'),(65,13,0,'Low Risk'),(66,12,0,'Low Risk'),(67,5,0,'Low Risk'),(68,0,0,'Low Risk'),(69,0,0,'Low Risk'),(70,4,0,'Low Risk'),(71,8,0,'Low Risk'),(72,7,0,'Low Risk'),(73,7,0,'Low Risk'),(74,3,0,'Low Risk'),(75,13,0,'Low Risk'),(76,1,0,'Low Risk'),(77,1,0,'Low Risk'),(78,1,0,'Low Risk'),(79,0,0,'Low Risk'),(80,4,0,'Low Risk'),(81,8,0,'Low Risk'),(82,64,1,'Medium Risk'),(83,21,0,'Low Risk'),(84,2,0,'Low Risk'),(85,2,0,'Low Risk'),(86,6,0,'Low Risk'),(87,18,0,'Low Risk'),(88,1,0,'Low Risk'),(89,15,0,'Low Risk'),(90,4,0,'Low Risk'),(91,65,1,'Medium Risk'),(92,9,0,'Low Risk'),(93,4,0,'Low Risk'),(94,0,0,'Low Risk'),(95,1,0,'Low Risk'),(96,2,0,'Low Risk'),(97,13,0,'Low Risk'),(98,0,0,'Low Risk'),(99,0,0,'Low Risk'),(100,0,0,'Low Risk'),(101,1,0,'Low Risk'),(102,3,0,'Low Risk'),(103,4,0,'Low Risk'),(104,12,0,'Low Risk'),(105,80,1,'High Risk'),(106,9,0,'Low Risk'),(107,0,0,'Low Risk'),(108,0,0,'Low Risk'),(109,0,0,'Low Risk'),(110,7,0,'Low Risk'),(111,3,0,'Low Risk'),(112,0,0,'Low Risk'),(113,7,0,'Low Risk'),(114,4,0,'Low Risk'),(115,2,0,'Low Risk'),(116,6,0,'Low Risk'),(117,18,0,'Low Risk'),(118,5,0,'Low Risk'),(119,5,0,'Low Risk'),(120,1,0,'Low Risk'),(121,18,0,'Low Risk'),(122,7,0,'Low Risk'),(123,11,0,'Low Risk'),(124,23,0,'Low Risk'),(125,4,0,'Low Risk'),(126,80,1,'High Risk'),(127,67,1,'Medium Risk'),(128,77,1,'High Risk'),(129,8,0,'Low Risk'),(130,71,1,'High Risk'),(131,11,0,'Low Risk'),(132,39,0,'Low Risk'),(133,14,0,'Low Risk'),(134,10,0,'Low Risk'),(135,65,1,'Medium Risk'),(136,65,1,'Medium Risk'),(137,12,0,'Low Risk'),(138,11,0,'Low Risk'),(139,11,0,'Low Risk'),(140,19,0,'Low Risk'),(141,72,1,'High Risk'),(142,8,0,'Low Risk'),(143,88,1,'High Risk'),(144,71,1,'High Risk'),(145,24,0,'Low Risk'),(146,24,0,'Low Risk'),(147,7,0,'Low Risk'),(148,13,0,'Low Risk'),(149,14,0,'Low Risk'),(150,7,0,'Low Risk'),(151,6,0,'Low Risk'),(152,5,0,'Low Risk'),(153,27,0,'Low Risk'),(154,9,0,'Low Risk'),(155,32,0,'Low Risk'),(156,72,1,'High Risk'),(157,17,0,'Low Risk'),(158,3,0,'Low Risk'),(159,9,0,'Low Risk'),(160,9,0,'Low Risk'),(161,76,1,'High Risk'),(162,14,0,'Low Risk'),(163,4,0,'Low Risk'),(164,6,0,'Low Risk'),(165,14,0,'Low Risk'),(166,9,0,'Low Risk'),(167,15,0,'Low Risk'),(168,5,0,'Low Risk'),(169,12,0,'Low Risk'),(170,79,1,'High Risk'),(171,72,1,'High Risk'),(172,10,0,'Low Risk'),(173,67,1,'Medium Risk'),(174,6,0,'Low Risk'),(175,2,0,'Low Risk'),(176,14,0,'Low Risk'),(177,11,0,'Low Risk'),(178,4,0,'Low Risk'),(179,20,0,'Low Risk'),(180,13,0,'Low Risk'),(181,25,0,'Low Risk'),(182,3,0,'Low Risk'),(183,9,0,'Low Risk'),(184,19,0,'Low Risk'),(185,24,0,'Low Risk'),(186,24,0,'Low Risk'),(187,13,0,'Low Risk'),(188,10,0,'Low Risk'),(189,70,1,'High Risk'),(190,5,0,'Low Risk'),(191,31,0,'Low Risk'),(192,8,0,'Low Risk'),(193,5,0,'Low Risk'),(194,6,0,'Low Risk'),(195,70,1,'High Risk'),(196,1,0,'Low Risk'),(197,4,0,'Low Risk'),(198,11,0,'Low Risk'),(199,7,0,'Low Risk'),(200,18,0,'Low Risk'),(201,88,1,'High Risk'),(202,24,0,'Low Risk'),(203,6,0,'Low Risk'),(204,74,1,'High Risk'),(205,3,0,'Low Risk'),(206,64,1,'Medium Risk'),(207,18,0,'Low Risk'),(208,6,0,'Low Risk'),(209,15,0,'Low Risk'),(210,70,1,'High Risk'),(211,2,0,'Low Risk'),(212,21,0,'Low Risk'),(213,17,0,'Low Risk'),(214,13,0,'Low Risk'),(215,36,0,'Low Risk'),(216,4,0,'Low Risk'),(217,72,1,'High Risk'),(218,8,0,'Low Risk'),(219,6,0,'Low Risk'),(220,2,0,'Low Risk'),(221,84,1,'High Risk'),(222,45,0,'Medium Risk'),(223,81,1,'High Risk'),(224,94,1,'High Risk'),(225,77,1,'High Risk'),(226,86,1,'High Risk'),(227,19,0,'Low Risk'),(228,33,0,'Low Risk'),(229,92,1,'High Risk'),(230,36,0,'Low Risk'),(231,61,1,'Medium Risk'),(232,85,1,'High Risk'),(233,89,1,'High Risk'),(234,81,1,'High Risk'),(235,79,1,'High Risk'),(236,91,1,'High Risk'),(237,33,0,'Low Risk'),(238,31,0,'Low Risk'),(239,80,1,'High Risk'),(240,89,1,'High Risk'),(241,94,1,'High Risk'),(242,82,1,'High Risk'),(243,18,0,'Low Risk'),(244,20,0,'Low Risk'),(245,91,1,'High Risk'),(246,16,0,'Low Risk'),(247,92,1,'High Risk'),(248,83,1,'High Risk'),(249,73,1,'High Risk'),(250,70,1,'High Risk'),(251,76,1,'High Risk'),(252,93,1,'High Risk'),(253,20,0,'Low Risk'),(254,23,0,'Low Risk'),(255,79,1,'High Risk'),(256,76,1,'High Risk'),(257,71,1,'High Risk'),(258,86,1,'High Risk'),(259,88,1,'High Risk'),(260,30,0,'Low Risk'),(261,82,1,'High Risk'),(262,84,1,'High Risk'),(263,28,0,'Low Risk'),(264,75,1,'High Risk'),(265,82,1,'High Risk'),(266,22,0,'Low Risk'),(267,91,1,'High Risk'),(268,53,1,'Medium Risk'),(269,81,1,'High Risk'),(270,34,0,'Low Risk'),(271,85,1,'High Risk'),(272,87,1,'High Risk'),(273,84,1,'High Risk'),(274,59,1,'Medium Risk'),(275,90,1,'High Risk'),(276,83,1,'High Risk'),(277,25,0,'Low Risk'),(278,20,0,'Low Risk'),(279,47,0,'Medium Risk'),(280,65,1,'Medium Risk'),(281,25,0,'Low Risk'),(282,78,1,'High Risk'),(283,84,1,'High Risk'),(284,91,1,'High Risk'),(285,29,0,'Low Risk'),(286,19,0,'Low Risk'),(287,37,0,'Low Risk'),(288,77,1,'High Risk'),(289,83,1,'High Risk'),(290,81,1,'High Risk'),(291,13,0,'Low Risk'),(292,82,1,'High Risk'),(293,79,1,'High Risk'),(294,79,1,'High Risk'),(295,27,0,'Low Risk'),(296,27,0,'Low Risk'),(297,81,1,'High Risk'),(298,46,0,'Medium Risk'),(299,86,1,'High Risk'),(300,82,1,'High Risk');
/*!40000 ALTER TABLE `student_risk_output` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `student_id` int NOT NULL,
  `age` int NOT NULL,
  `course_type` varchar(50) NOT NULL,
  `enrollment_date` date NOT NULL,
  PRIMARY KEY (`student_id`),
  KEY `idx_course_type` (`course_type`),
  CONSTRAINT `students_chk_1` CHECK ((`age` between 18 and 50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,20,'Data Science','2025-08-09'),(2,24,'Data Science','2025-04-08'),(3,18,'Digital Marketing','2025-09-18'),(4,29,'Web Development','2025-05-31'),(5,18,'Data Science','2025-04-20'),(6,24,'Data Science','2025-06-03'),(7,27,'Web Development','2025-03-05'),(8,28,'Web Development','2025-03-05'),(9,21,'Web Development','2025-11-20'),(10,18,'Web Development','2025-11-11'),(11,29,'Digital Marketing','2025-06-29'),(12,24,'Digital Marketing','2025-10-18'),(13,21,'Web Development','2026-01-12'),(14,26,'Data Science','2025-08-26'),(15,19,'Data Science','2025-09-09'),(16,27,'Web Development','2026-01-26'),(17,29,'Web Development','2025-08-15'),(18,20,'Web Development','2025-04-30'),(19,25,'Web Development','2026-02-06'),(20,24,'Web Development','2025-10-03'),(21,27,'Digital Marketing','2025-04-22'),(22,25,'Digital Marketing','2025-09-09'),(23,20,'Digital Marketing','2025-06-27'),(24,25,'Data Science','2025-10-15'),(25,29,'Digital Marketing','2025-07-16'),(26,21,'Web Development','2025-05-28'),(27,20,'Digital Marketing','2025-04-19'),(28,20,'Web Development','2025-06-02'),(29,20,'Digital Marketing','2025-12-21'),(30,29,'Data Science','2026-01-22'),(31,28,'Data Science','2026-02-07'),(32,27,'Digital Marketing','2025-02-27'),(33,21,'Web Development','2025-05-19'),(34,20,'Digital Marketing','2025-09-26'),(35,25,'Digital Marketing','2025-03-16'),(36,23,'Web Development','2026-01-19'),(37,29,'Web Development','2025-03-24'),(38,28,'Digital Marketing','2025-03-05'),(39,25,'Data Science','2025-07-20'),(40,18,'Web Development','2025-11-09'),(41,29,'Digital Marketing','2025-02-24'),(42,18,'Data Science','2025-06-11'),(43,18,'Data Science','2026-01-13'),(44,23,'Digital Marketing','2025-04-20'),(45,26,'Data Science','2025-09-28'),(46,25,'Data Science','2025-10-31'),(47,22,'Data Science','2026-01-25'),(48,20,'Digital Marketing','2025-05-31'),(49,18,'Digital Marketing','2025-11-15'),(50,27,'Data Science','2025-03-13'),(51,24,'Data Science','2025-10-09'),(52,27,'Digital Marketing','2025-12-21'),(53,19,'Data Science','2025-05-16'),(54,27,'Digital Marketing','2026-02-15'),(55,18,'Data Science','2025-07-06'),(56,26,'Web Development','2026-02-11'),(57,21,'Data Science','2025-10-23'),(58,29,'Digital Marketing','2025-05-27'),(59,28,'Data Science','2025-11-05'),(60,29,'Digital Marketing','2025-05-31'),(61,24,'Web Development','2025-09-06'),(62,22,'Web Development','2026-01-17'),(63,23,'Data Science','2025-11-01'),(64,18,'Web Development','2026-01-08'),(65,20,'Web Development','2025-10-06'),(66,19,'Web Development','2025-03-02'),(67,23,'Web Development','2026-02-21'),(68,24,'Digital Marketing','2025-05-13'),(69,28,'Digital Marketing','2025-11-01'),(70,25,'Data Science','2025-08-05'),(71,24,'Data Science','2025-07-26'),(72,27,'Data Science','2025-10-31'),(73,20,'Digital Marketing','2025-11-06'),(74,24,'Digital Marketing','2026-01-22'),(75,24,'Web Development','2025-05-27'),(76,21,'Data Science','2025-12-30'),(77,19,'Data Science','2025-05-15'),(78,19,'Web Development','2025-04-01'),(79,18,'Web Development','2025-06-28'),(80,25,'Digital Marketing','2025-12-07'),(81,18,'Web Development','2026-01-03'),(82,26,'Data Science','2026-01-26'),(83,21,'Data Science','2025-11-29'),(84,24,'Digital Marketing','2025-07-17'),(85,24,'Digital Marketing','2025-05-12'),(86,21,'Data Science','2025-10-02'),(87,27,'Digital Marketing','2026-02-02'),(88,24,'Digital Marketing','2025-05-26'),(89,25,'Digital Marketing','2026-02-01'),(90,21,'Data Science','2025-10-08'),(91,19,'Web Development','2025-10-25'),(92,18,'Data Science','2026-01-04'),(93,24,'Web Development','2025-05-19'),(94,21,'Data Science','2025-10-14'),(95,18,'Data Science','2026-02-14'),(96,18,'Data Science','2025-03-16'),(97,18,'Data Science','2025-08-05'),(98,27,'Data Science','2025-08-20'),(99,18,'Digital Marketing','2025-05-12'),(100,24,'Data Science','2025-03-28'),(101,25,'Web Development','2025-11-21'),(102,29,'Data Science','2025-05-19'),(103,22,'Digital Marketing','2025-11-02'),(104,23,'Data Science','2025-06-10'),(105,29,'Web Development','2026-01-19'),(106,26,'Data Science','2025-10-28'),(107,26,'Web Development','2025-03-04'),(108,29,'Data Science','2025-12-30'),(109,25,'Digital Marketing','2025-09-12'),(110,24,'Web Development','2025-07-17'),(111,25,'Web Development','2026-02-19'),(112,28,'Web Development','2025-10-23'),(113,23,'Web Development','2025-09-02'),(114,20,'Digital Marketing','2025-05-30'),(115,25,'Digital Marketing','2025-02-24'),(116,18,'Data Science','2025-06-09'),(117,18,'Data Science','2025-08-11'),(118,21,'Digital Marketing','2025-06-22'),(119,21,'Web Development','2025-12-26'),(120,25,'Web Development','2025-08-16'),(121,20,'Web Development','2025-10-03'),(122,18,'Data Science','2025-03-29'),(123,27,'Web Development','2025-06-09'),(124,20,'Digital Marketing','2026-02-20'),(125,20,'Data Science','2025-10-30'),(126,29,'Digital Marketing','2026-02-20'),(127,26,'Web Development','2025-05-14'),(128,19,'Data Science','2025-03-13'),(129,29,'Digital Marketing','2025-05-01'),(130,21,'Digital Marketing','2025-10-13'),(131,22,'Web Development','2025-03-08'),(132,18,'Data Science','2026-01-01'),(133,29,'Web Development','2025-11-05'),(134,19,'Digital Marketing','2025-03-16'),(135,18,'Web Development','2026-01-15'),(136,19,'Web Development','2025-04-08'),(137,29,'Data Science','2025-11-19'),(138,25,'Data Science','2025-12-20'),(139,21,'Digital Marketing','2025-02-27'),(140,29,'Digital Marketing','2025-02-22'),(141,18,'Data Science','2025-11-21'),(142,19,'Digital Marketing','2025-10-24'),(143,23,'Web Development','2025-06-20'),(144,19,'Web Development','2026-01-20'),(145,18,'Digital Marketing','2025-02-26'),(146,24,'Web Development','2025-07-08'),(147,20,'Data Science','2025-10-15'),(148,20,'Digital Marketing','2025-09-26'),(149,26,'Data Science','2026-02-06'),(150,24,'Web Development','2025-11-02'),(151,27,'Digital Marketing','2025-11-04'),(152,26,'Digital Marketing','2025-05-07'),(153,24,'Web Development','2025-08-13'),(154,21,'Digital Marketing','2025-06-28'),(155,24,'Digital Marketing','2026-01-28'),(156,19,'Web Development','2025-06-26'),(157,19,'Web Development','2025-03-04'),(158,24,'Digital Marketing','2025-04-17'),(159,20,'Web Development','2025-03-18'),(160,19,'Digital Marketing','2025-05-30'),(161,20,'Digital Marketing','2025-09-16'),(162,27,'Web Development','2026-02-21'),(163,25,'Data Science','2025-09-06'),(164,23,'Digital Marketing','2025-03-23'),(165,18,'Web Development','2026-01-16'),(166,19,'Web Development','2025-12-30'),(167,19,'Data Science','2026-02-18'),(168,20,'Digital Marketing','2025-05-08'),(169,22,'Web Development','2025-12-04'),(170,26,'Digital Marketing','2025-03-20'),(171,20,'Web Development','2025-11-12'),(172,20,'Data Science','2025-12-29'),(173,21,'Data Science','2025-09-08'),(174,18,'Digital Marketing','2025-09-27'),(175,21,'Data Science','2026-01-12'),(176,29,'Web Development','2025-02-23'),(177,20,'Data Science','2025-07-11'),(178,29,'Digital Marketing','2025-08-02'),(179,19,'Data Science','2025-04-04'),(180,20,'Web Development','2025-03-07'),(181,20,'Data Science','2025-12-31'),(182,21,'Digital Marketing','2025-08-11'),(183,18,'Digital Marketing','2025-05-03'),(184,25,'Web Development','2025-12-29'),(185,29,'Web Development','2026-02-01'),(186,19,'Web Development','2025-09-23'),(187,18,'Digital Marketing','2025-05-31'),(188,26,'Web Development','2025-11-09'),(189,29,'Digital Marketing','2025-12-07'),(190,25,'Web Development','2026-01-08'),(191,27,'Web Development','2026-02-09'),(192,27,'Digital Marketing','2025-08-10'),(193,22,'Data Science','2025-03-23'),(194,29,'Data Science','2026-01-04'),(195,29,'Web Development','2025-05-10'),(196,21,'Data Science','2025-08-16'),(197,22,'Data Science','2025-12-10'),(198,20,'Web Development','2026-01-17'),(199,27,'Digital Marketing','2025-10-27'),(200,22,'Digital Marketing','2026-01-17'),(201,29,'Web Development','2025-02-22'),(202,20,'Data Science','2025-10-15'),(203,19,'Web Development','2025-09-17'),(204,23,'Data Science','2026-02-12'),(205,28,'Data Science','2025-09-19'),(206,24,'Web Development','2025-09-11'),(207,18,'Web Development','2025-11-01'),(208,24,'Digital Marketing','2025-07-06'),(209,24,'Digital Marketing','2026-01-11'),(210,26,'Data Science','2026-01-19'),(211,22,'Digital Marketing','2025-12-21'),(212,28,'Digital Marketing','2025-12-19'),(213,25,'Digital Marketing','2025-07-18'),(214,28,'Web Development','2025-02-25'),(215,22,'Data Science','2025-12-29'),(216,24,'Data Science','2025-12-27'),(217,22,'Data Science','2025-11-14'),(218,24,'Data Science','2025-07-06'),(219,29,'Digital Marketing','2026-01-08'),(220,20,'Digital Marketing','2025-07-10'),(221,23,'Web Development','2025-09-14'),(222,23,'Digital Marketing','2025-10-08'),(223,18,'Data Science','2025-02-28'),(224,28,'Web Development','2025-08-14'),(225,22,'Data Science','2025-09-01'),(226,19,'Data Science','2025-04-25'),(227,19,'Digital Marketing','2025-09-20'),(228,21,'Data Science','2025-08-11'),(229,27,'Data Science','2025-12-05'),(230,19,'Data Science','2025-04-06'),(231,20,'Web Development','2025-07-11'),(232,26,'Digital Marketing','2025-07-23'),(233,26,'Web Development','2025-12-08'),(234,18,'Digital Marketing','2025-07-04'),(235,28,'Web Development','2025-10-06'),(236,26,'Web Development','2025-12-31'),(237,22,'Data Science','2025-10-07'),(238,18,'Data Science','2026-01-02'),(239,24,'Data Science','2025-03-15'),(240,27,'Digital Marketing','2025-07-20'),(241,18,'Web Development','2026-01-28'),(242,18,'Digital Marketing','2025-11-07'),(243,28,'Web Development','2025-08-03'),(244,23,'Digital Marketing','2025-07-13'),(245,25,'Data Science','2025-03-20'),(246,20,'Data Science','2025-06-02'),(247,27,'Digital Marketing','2025-04-17'),(248,26,'Digital Marketing','2025-09-01'),(249,25,'Digital Marketing','2026-02-06'),(250,27,'Digital Marketing','2025-08-21'),(251,24,'Data Science','2025-10-22'),(252,19,'Web Development','2026-01-08'),(253,19,'Web Development','2025-07-09'),(254,28,'Web Development','2025-06-26'),(255,29,'Digital Marketing','2025-05-20'),(256,25,'Data Science','2025-12-29'),(257,26,'Digital Marketing','2025-09-08'),(258,25,'Web Development','2025-09-21'),(259,19,'Web Development','2025-11-29'),(260,24,'Digital Marketing','2025-12-22'),(261,29,'Web Development','2025-12-25'),(262,24,'Data Science','2025-10-14'),(263,20,'Digital Marketing','2025-12-11'),(264,19,'Digital Marketing','2025-12-06'),(265,22,'Data Science','2025-06-14'),(266,29,'Digital Marketing','2025-08-02'),(267,18,'Web Development','2025-03-25'),(268,26,'Digital Marketing','2026-01-22'),(269,28,'Data Science','2025-02-23'),(270,25,'Data Science','2025-10-07'),(271,27,'Digital Marketing','2025-11-04'),(272,21,'Digital Marketing','2025-05-24'),(273,24,'Data Science','2025-03-11'),(274,28,'Web Development','2025-04-19'),(275,26,'Data Science','2025-04-23'),(276,24,'Data Science','2025-03-27'),(277,21,'Web Development','2025-12-23'),(278,18,'Digital Marketing','2025-06-29'),(279,29,'Digital Marketing','2025-07-26'),(280,20,'Data Science','2025-07-19'),(281,21,'Web Development','2026-02-09'),(282,23,'Data Science','2025-06-11'),(283,28,'Data Science','2026-02-12'),(284,27,'Digital Marketing','2026-01-14'),(285,28,'Digital Marketing','2025-04-08'),(286,26,'Data Science','2026-02-07'),(287,18,'Data Science','2025-07-09'),(288,25,'Web Development','2025-04-19'),(289,19,'Data Science','2025-04-09'),(290,24,'Data Science','2025-03-30'),(291,20,'Data Science','2025-10-06'),(292,22,'Web Development','2026-01-17'),(293,25,'Web Development','2025-08-14'),(294,25,'Web Development','2025-11-10'),(295,23,'Web Development','2025-09-11'),(296,23,'Data Science','2025-12-02'),(297,26,'Digital Marketing','2025-06-19'),(298,19,'Digital Marketing','2025-11-19'),(299,18,'Web Development','2025-10-26'),(300,19,'Digital Marketing','2026-02-06');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'crm_student'
--
/*!50003 DROP PROCEDURE IF EXISTS `insert_students` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_students`()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 300 DO
        INSERT INTO students (
            student_id,
            age,
            course_type,
            enrollment_date
        )
        VALUES (
            i,
            FLOOR(18 + RAND()*12), -- Age 18–30
            ELT(FLOOR(1 + RAND()*3), 'Data Science', 'Web Development', 'Digital Marketing'),
            DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND()*365) DAY)
        );

        SET i = i + 1;
    END WHILE;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `student_analytics`
--

/*!50001 DROP VIEW IF EXISTS `student_analytics`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `student_analytics` AS select `s`.`student_id` AS `student_id`,`s`.`age` AS `age`,`s`.`course_type` AS `course_type`,`s`.`enrollment_date` AS `enrollment_date`,coalesce(`e`.`login_count`,0) AS `login_count`,coalesce(`e`.`attendance_rate`,0) AS `attendance_rate`,coalesce(`e`.`assignment_submission_rate`,0) AS `assignment_submission_rate`,coalesce(`p`.`avg_score`,0) AS `avg_score`,coalesce(`p`.`test_score`,0) AS `test_score`,coalesce(`p`.`dropout_flag`,0) AS `dropout_flag`,round((((coalesce(`e`.`login_count`,0) * 0.30) + (coalesce(`e`.`attendance_rate`,0) * 0.35)) + (coalesce(`e`.`assignment_submission_rate`,0) * 0.35)),2) AS `engagement_score`,round(((coalesce(`p`.`avg_score`,0) * 0.50) + (coalesce(`p`.`test_score`,0) * 0.50)),2) AS `academic_score`,(to_days(curdate()) - to_days(`s`.`enrollment_date`)) AS `days_since_enrollment` from ((`students` `s` left join `engagement_logs` `e` on((`s`.`student_id` = `e`.`student_id`))) left join `performance` `p` on((`s`.`student_id` = `p`.`student_id`))) */;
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

-- Dump completed on 2026-02-21 13:28:34
