-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: smartparkingdb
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
-- Table structure for table `parking_lot`
--

DROP TABLE IF EXISTS `parking_lot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_lot` (
  `Lot_Id` int NOT NULL AUTO_INCREMENT,
  `Lot_Name` varchar(100) NOT NULL,
  `Street` varchar(100) DEFAULT NULL,
  `City` varchar(60) DEFAULT NULL,
  `State` varchar(60) DEFAULT NULL,
  `Pincode` char(6) DEFAULT NULL,
  `Total_Spaces` int NOT NULL,
  `Operating_Hours` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Lot_Id`),
  CONSTRAINT `parking_lot_chk_1` CHECK ((`Total_Spaces` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_lot`
--

LOCK TABLES `parking_lot` WRITE;
/*!40000 ALTER TABLE `parking_lot` DISABLE KEYS */;
INSERT INTO `parking_lot` VALUES (1,'City Centre Parking','Sector 17','Chandigarh','Punjab','160017',100,'06:00 AM - 11:00 PM'),(2,'Mall Parking','Sector 22','Chandigarh','Punjab','160022',150,'08:00 AM - 12:00 AM');
/*!40000 ALTER TABLE `parking_lot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parking_sensor`
--

DROP TABLE IF EXISTS `parking_sensor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_sensor` (
  `Sensor_Id` int NOT NULL AUTO_INCREMENT,
  `Spot_Id` int NOT NULL,
  `Sensor_Type` varchar(50) NOT NULL,
  `Installation_Date` date DEFAULT NULL,
  `Sensor_Status` varchar(30) NOT NULL,
  PRIMARY KEY (`Sensor_Id`),
  KEY `Spot_Id` (`Spot_Id`),
  CONSTRAINT `parking_sensor_ibfk_1` FOREIGN KEY (`Spot_Id`) REFERENCES `parking_spot` (`Spot_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_sensor`
--

LOCK TABLES `parking_sensor` WRITE;
/*!40000 ALTER TABLE `parking_sensor` DISABLE KEYS */;
INSERT INTO `parking_sensor` VALUES (1,1,'Ultrasonic','2026-12-10','Active'),(2,2,'Infrared','2026-12-11','Active'),(3,3,'Ultrasonic','2026-12-12','Active'),(4,4,'Infrared','2026-12-13','Inactive');
/*!40000 ALTER TABLE `parking_sensor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parking_session`
--

DROP TABLE IF EXISTS `parking_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_session` (
  `Session_Id` int NOT NULL AUTO_INCREMENT,
  `Vehicle_Id` int NOT NULL,
  `Spot_Id` int NOT NULL,
  `Entry_DateTime` datetime NOT NULL,
  `Exit_DateTime` datetime DEFAULT NULL,
  `Session_Status` varchar(30) NOT NULL,
  PRIMARY KEY (`Session_Id`),
  KEY `Vehicle_Id` (`Vehicle_Id`),
  KEY `Spot_Id` (`Spot_Id`),
  CONSTRAINT `parking_session_ibfk_1` FOREIGN KEY (`Vehicle_Id`) REFERENCES `vehicle` (`Vehicle_Id`),
  CONSTRAINT `parking_session_ibfk_2` FOREIGN KEY (`Spot_Id`) REFERENCES `parking_spot` (`Spot_Id`),
  CONSTRAINT `parking_session_chk_1` CHECK (((`Exit_DateTime` is null) or (`Exit_DateTime` > `Entry_DateTime`)))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_session`
--

LOCK TABLES `parking_session` WRITE;
/*!40000 ALTER TABLE `parking_session` DISABLE KEYS */;
INSERT INTO `parking_session` VALUES (1,1,1,'2026-12-15 09:05:00','2026-12-15 10:55:00','Completed'),(2,2,3,'2026-12-15 10:05:00',NULL,'Active'),(3,1,2,'2026-12-15 11:00:00','2026-12-15 12:00:00','Completed');
/*!40000 ALTER TABLE `parking_session` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `AfterParkingSessionInsert` AFTER INSERT ON `parking_session` FOR EACH ROW BEGIN
    UPDATE PARKING_SPOT
    SET Spot_Status = 'Occupied'
    WHERE Spot_Id = NEW.Spot_Id;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `AfterParkingSessionUpdate` AFTER UPDATE ON `parking_session` FOR EACH ROW BEGIN
    IF NEW.Session_Status = 'Completed'
       AND OLD.Session_Status <> 'Completed' THEN

        UPDATE PARKING_SPOT
        SET Spot_Status = 'Available'
        WHERE Spot_Id = NEW.Spot_Id;

    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `parking_spot`
--

DROP TABLE IF EXISTS `parking_spot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parking_spot` (
  `Spot_Id` int NOT NULL AUTO_INCREMENT,
  `Lot_Id` int NOT NULL,
  `Spot_Number` varchar(20) NOT NULL,
  `Floor_No` int DEFAULT NULL,
  `Spot_Type` varchar(40) NOT NULL,
  `Spot_Status` varchar(30) NOT NULL,
  PRIMARY KEY (`Spot_Id`),
  UNIQUE KEY `Lot_Id` (`Lot_Id`,`Spot_Number`),
  CONSTRAINT `parking_spot_ibfk_1` FOREIGN KEY (`Lot_Id`) REFERENCES `parking_lot` (`Lot_Id`),
  CONSTRAINT `parking_spot_chk_1` CHECK ((`Spot_Status` in (_utf8mb4'Available',_utf8mb4'Occupied',_utf8mb4'Reserved',_utf8mb4'Out_of_Service')))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parking_spot`
--

LOCK TABLES `parking_spot` WRITE;
/*!40000 ALTER TABLE `parking_spot` DISABLE KEYS */;
INSERT INTO `parking_spot` VALUES (1,1,'A101',1,'Car','Available'),(2,1,'A102',1,'Car','Available'),(3,2,'B201',2,'Bike','Available'),(4,2,'B202',2,'Bike','Available');
/*!40000 ALTER TABLE `parking_spot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `Payment_Id` int NOT NULL AUTO_INCREMENT,
  `Session_Id` int NOT NULL,
  `Payment_Date` datetime NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `Payment_Method` varchar(40) NOT NULL,
  `Payment_Status` varchar(30) NOT NULL,
  PRIMARY KEY (`Payment_Id`),
  KEY `Session_Id` (`Session_Id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`Session_Id`) REFERENCES `parking_session` (`Session_Id`),
  CONSTRAINT `payment_chk_1` CHECK ((`Amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,'2026-12-15 10:55:00',100.00,'UPI','Paid'),(2,2,'2026-12-15 10:05:00',50.00,'Card','Pending');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation`
--

DROP TABLE IF EXISTS `reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation` (
  `Reservation_Id` int NOT NULL AUTO_INCREMENT,
  `User_Id` int NOT NULL,
  `Vehicle_Id` int NOT NULL,
  `Spot_Id` int NOT NULL,
  `Start_DateTime` datetime NOT NULL,
  `End_DateTime` datetime NOT NULL,
  `Booking_Date` date NOT NULL,
  `Reservation_Status` varchar(30) NOT NULL,
  PRIMARY KEY (`Reservation_Id`),
  KEY `User_Id` (`User_Id`),
  KEY `Vehicle_Id` (`Vehicle_Id`),
  KEY `Spot_Id` (`Spot_Id`),
  CONSTRAINT `reservation_ibfk_1` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`),
  CONSTRAINT `reservation_ibfk_2` FOREIGN KEY (`Vehicle_Id`) REFERENCES `vehicle` (`Vehicle_Id`),
  CONSTRAINT `reservation_ibfk_3` FOREIGN KEY (`Spot_Id`) REFERENCES `parking_spot` (`Spot_Id`),
  CONSTRAINT `reservation_chk_1` CHECK ((`End_DateTime` > `Start_DateTime`))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation`
--

LOCK TABLES `reservation` WRITE;
/*!40000 ALTER TABLE `reservation` DISABLE KEYS */;
INSERT INTO `reservation` VALUES (1,1,1,1,'2026-12-15 09:00:00','2026-12-15 11:00:00','2026-12-14','Confirmed'),(2,2,2,3,'2026-12-15 10:00:00','2026-12-15 12:00:00','2026-12-14','Confirmed');
/*!40000 ALTER TABLE `reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `User_Id` int NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(60) NOT NULL,
  `Last_Name` varchar(60) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Registration_Date` date DEFAULT NULL,
  PRIMARY KEY (`User_Id`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Aarav','Sharma','aarav@gmail.com','2026-12-14'),(2,'Priya','Verma','priya@gmail.com','2026-12-14');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_contact`
--

DROP TABLE IF EXISTS `user_contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_contact` (
  `User_Id` int NOT NULL,
  `Contact_Number` varchar(15) NOT NULL,
  PRIMARY KEY (`User_Id`,`Contact_Number`),
  CONSTRAINT `user_contact_ibfk_1` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_contact`
--

LOCK TABLES `user_contact` WRITE;
/*!40000 ALTER TABLE `user_contact` DISABLE KEYS */;
INSERT INTO `user_contact` VALUES (1,'9876543210'),(2,'9876501234');
/*!40000 ALTER TABLE `user_contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_lot_access`
--

DROP TABLE IF EXISTS `user_lot_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_lot_access` (
  `User_Id` int NOT NULL,
  `Lot_Id` int NOT NULL,
  `Access_Date` date DEFAULT NULL,
  PRIMARY KEY (`User_Id`,`Lot_Id`),
  KEY `Lot_Id` (`Lot_Id`),
  CONSTRAINT `user_lot_access_ibfk_1` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`),
  CONSTRAINT `user_lot_access_ibfk_2` FOREIGN KEY (`Lot_Id`) REFERENCES `parking_lot` (`Lot_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_lot_access`
--

LOCK TABLES `user_lot_access` WRITE;
/*!40000 ALTER TABLE `user_lot_access` DISABLE KEYS */;
INSERT INTO `user_lot_access` VALUES (1,1,'2026-12-14'),(1,2,'2026-12-14'),(2,2,'2026-12-14');
/*!40000 ALTER TABLE `user_lot_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicle`
--

DROP TABLE IF EXISTS `vehicle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicle` (
  `Vehicle_Id` int NOT NULL AUTO_INCREMENT,
  `User_Id` int NOT NULL,
  `License_Plate` varchar(20) NOT NULL,
  `Vehicle_Type` varchar(50) NOT NULL,
  `Make` varchar(60) DEFAULT NULL,
  `Model` varchar(60) DEFAULT NULL,
  `EV_Flag` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`Vehicle_Id`),
  UNIQUE KEY `License_Plate` (`License_Plate`),
  KEY `User_Id` (`User_Id`),
  CONSTRAINT `vehicle_ibfk_1` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicle`
--

LOCK TABLES `vehicle` WRITE;
/*!40000 ALTER TABLE `vehicle` DISABLE KEYS */;
INSERT INTO `vehicle` VALUES (1,1,'CH01AB1234','Car','Hyundai','Creta',0),(2,2,'CH01CD5678','Bike','Honda','Activa',0);
/*!40000 ALTER TABLE `vehicle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'smartparkingdb'
--
/*!50003 DROP FUNCTION IF EXISTS `CalculateParkingFee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `CalculateParkingFee`(
    p_Hours DECIMAL(10,2)
) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE v_Fee DECIMAL(10,2);

    IF p_Hours <= 0 THEN
        RETURN 0;
    END IF;

    SET v_Fee = CEIL(p_Hours) * 50;

    RETURN v_Fee;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `CalculateParkingHours` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `CalculateParkingHours`(
    p_Entry DATETIME,
    p_Exit DATETIME
) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE v_Hours DECIMAL(10,2);

    IF p_Exit IS NULL OR p_Exit <= p_Entry THEN
        RETURN 0;
    END IF;

    SET v_Hours = TIMESTAMPDIFF(
        MINUTE, p_Entry, p_Exit
    ) / 60.0;

    RETURN v_Hours;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CalculateTotalPayments` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CalculateTotalPayments`()
BEGIN
    DECLARE v_Amount DECIMAL(10,2);
    DECLARE v_Total DECIMAL(10,2) DEFAULT 0;
    DECLARE finished INT DEFAULT 0;

    DECLARE payment_cursor CURSOR FOR
        SELECT Amount FROM PAYMENT;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET finished = 1;

    OPEN payment_cursor;

    read_loop: LOOP
        FETCH payment_cursor INTO v_Amount;

        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        SET v_Total = v_Total + v_Amount;
    END LOOP;

    CLOSE payment_cursor;

    SELECT v_Total AS Total_Payments;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CheckUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CheckUser`(IN p_User_Id INT)
BEGIN
    DECLARE v_Count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO v_Count
    FROM `USER`
    WHERE User_Id = p_User_Id;

    IF v_Count = 0 THEN
        SELECT 'User does not exist' AS Message;
    ELSE
        SELECT 'User exists' AS Message;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `DisplayAllUsers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `DisplayAllUsers`()
BEGIN
    DECLARE v_Id INT;
    DECLARE v_Name VARCHAR(120);
    DECLARE finished INT DEFAULT 0;

    DECLARE user_cursor CURSOR FOR
        SELECT User_Id,
               CONCAT(First_Name, ' ', Last_Name)
        FROM `USER`;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET finished = 1;

    DROP TEMPORARY TABLE IF EXISTS TempUsers;

    CREATE TEMPORARY TABLE TempUsers (
        User_Id INT,
        User_Name VARCHAR(120)
    );

    OPEN user_cursor;

    read_loop: LOOP
        FETCH user_cursor INTO v_Id, v_Name;

        IF finished = 1 THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO TempUsers
        VALUES (v_Id, v_Name);
    END LOOP;

    CLOSE user_cursor;

    SELECT * FROM TempUsers;

    DROP TEMPORARY TABLE TempUsers;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetAvailableSpots` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetAvailableSpots`(IN p_Lot_Id INT)
BEGIN
    SELECT
        Spot_Id,
        Spot_Number,
        Floor_No,
        Spot_Type,
        Spot_Status
    FROM PARKING_SPOT
    WHERE Lot_Id = p_Lot_Id
    AND Spot_Status = 'Available';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetUserVehicleDetails` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetUserVehicleDetails`(IN p_User_Id INT)
BEGIN
    SELECT
        u.User_Id,
        u.First_Name,
        u.Last_Name,
        v.License_Plate,
        v.Vehicle_Type
    FROM `USER` u
    INNER JOIN VEHICLE v
    ON u.User_Id = v.User_Id
    WHERE u.User_Id = p_User_Id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `SafePaymentInsert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `SafePaymentInsert`(
    IN p_Session_Id INT,
    IN p_Amount DECIMAL(10,2),
    IN p_Method VARCHAR(40)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Payment insertion failed' AS Message;
    END;

    START TRANSACTION;

    INSERT INTO PAYMENT
    (Session_Id, Payment_Date, Amount, Payment_Method, Payment_Status)
    VALUES
    (p_Session_Id, NOW(), p_Amount, p_Method, 'Pending');

    COMMIT;

    SELECT 'Payment inserted successfully' AS Message;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 14:00:29
