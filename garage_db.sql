/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.2.2-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: garage_db
-- ------------------------------------------------------
-- Server version	12.2.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `Customers`
--

DROP TABLE IF EXISTS `Customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Customers` (
  `Customer_ID` int(11) NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(50) DEFAULT NULL,
  `Last_Name` varchar(50) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Address` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`Customer_ID`),
  UNIQUE KEY `Phone` (`Phone`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Customers`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Customers` WRITE;
/*!40000 ALTER TABLE `Customers` DISABLE KEYS */;
INSERT INTO `Customers` VALUES
(1,'John','Doe','0700123456','john.doe@gmail.com','Kampala',1),
(2,'Sarah','Namusoke','0701987654','sarah.n@gmail.com','Entebbe',1),
(3,'David','Okello','0755123456','david.okello@yahoo.com','Gulu',1),
(4,'Amina','Kato','0777123987','amina.kato@gmail.com','Jinja',1),
(5,'Peter','Mugisha','0788456123','peter.m@gmail.com','Mbarara',1);
/*!40000 ALTER TABLE `Customers` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Ownership_History`
--

DROP TABLE IF EXISTS `Ownership_History`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Ownership_History` (
  `History_ID` int(11) NOT NULL AUTO_INCREMENT,
  `VIN` varchar(17) DEFAULT NULL,
  `Customer_ID` int(11) DEFAULT NULL,
  `Start_Date` date DEFAULT NULL,
  `End_Date` date DEFAULT NULL,
  PRIMARY KEY (`History_ID`),
  KEY `VIN` (`VIN`),
  KEY `Customer_ID` (`Customer_ID`),
  CONSTRAINT `1` FOREIGN KEY (`VIN`) REFERENCES `Vehicles` (`VIN`),
  CONSTRAINT `2` FOREIGN KEY (`Customer_ID`) REFERENCES `Customers` (`Customer_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Ownership_History`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Ownership_History` WRITE;
/*!40000 ALTER TABLE `Ownership_History` DISABLE KEYS */;
INSERT INTO `Ownership_History` VALUES
(1,'1HGCM82633A123456',1,'2020-01-10',NULL),
(2,'2HGCM82633A654321',2,'2021-03-15','2023-06-01'),
(3,'2HGCM82633A654321',3,'2023-06-02',NULL),
(4,'3HGCM82633A789012',4,'2019-07-20',NULL),
(5,'4HGCM82633A345678',5,'2022-01-05','2024-01-01'),
(6,'4HGCM82633A345678',1,'2024-01-02',NULL),
(7,'5HGCM82633A567890',2,'2020-09-10',NULL);
/*!40000 ALTER TABLE `Ownership_History` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Vehicle_Models`
--

DROP TABLE IF EXISTS `Vehicle_Models`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Vehicle_Models` (
  `Model_ID` int(11) NOT NULL AUTO_INCREMENT,
  `Make` varchar(50) DEFAULT NULL,
  `Model_Name` varchar(50) DEFAULT NULL,
  `Vehicle_Type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Model_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Vehicle_Models`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Vehicle_Models` WRITE;
/*!40000 ALTER TABLE `Vehicle_Models` DISABLE KEYS */;
INSERT INTO `Vehicle_Models` VALUES
(1,'Toyota','Corolla','Sedan'),
(2,'Toyota','Hilux','Pickup'),
(3,'Honda','Civic','Sedan'),
(4,'Ford','Ranger','Pickup'),
(5,'Nissan','X-Trail','SUV');
/*!40000 ALTER TABLE `Vehicle_Models` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Vehicles`
--

DROP TABLE IF EXISTS `Vehicles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Vehicles` (
  `VIN` varchar(17) NOT NULL,
  `Model_ID` int(11) DEFAULT NULL,
  `License_Plate` varchar(20) DEFAULT NULL,
  `Manufacture_Year` int(11) DEFAULT NULL,
  `Mileage` int(11) DEFAULT NULL,
  PRIMARY KEY (`VIN`),
  UNIQUE KEY `License_Plate` (`License_Plate`),
  KEY `Model_ID` (`Model_ID`),
  CONSTRAINT `1` FOREIGN KEY (`Model_ID`) REFERENCES `Vehicle_Models` (`Model_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Vehicles`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Vehicles` WRITE;
/*!40000 ALTER TABLE `Vehicles` DISABLE KEYS */;
INSERT INTO `Vehicles` VALUES
('1HGCM82633A123456',1,'UBA123A',2018,85000),
('2HGCM82633A654321',2,'UBB456B',2020,45000),
('3HGCM82633A789012',3,'UBC789C',2017,92000),
('4HGCM82633A345678',4,'UBD234D',2021,30000),
('5HGCM82633A567890',5,'UBE567E',2019,60000);
/*!40000 ALTER TABLE `Vehicles` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-05-06 13:50:20
