-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: LittleLemonDB
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Table structure for table `Bookings`
--

DROP TABLE IF EXISTS `Bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Bookings` (
  `BookingID` int NOT NULL AUTO_INCREMENT,
  `Booked_date` date NOT NULL,
  `Booked_Time` time NOT NULL,
  `TableNo` int NOT NULL,
  `CustomerID` int NOT NULL,
  `OrderID` int NOT NULL,
  PRIMARY KEY (`BookingID`),
  KEY `Bookings_Orders_FK` (`OrderID`),
  KEY `Bookings_Customers_FK` (`CustomerID`),
  CONSTRAINT `Bookings_Customers_FK` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `Bookings_Orders_FK` FOREIGN KEY (`OrderID`) REFERENCES `Orders` (`OrderID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Bookings`
--

LOCK TABLES `Bookings` WRITE;
/*!40000 ALTER TABLE `Bookings` DISABLE KEYS */;
INSERT INTO `Bookings` VALUES (1,'2026-11-02','12:15:00',5,1,1),(2,'2026-11-03','19:00:00',12,2,2),(3,'2026-11-08','19:45:00',8,4,4),(4,'2026-11-12','19:15:00',3,6,6),(5,'2026-11-15','12:00:00',7,7,7),(6,'2026-11-18','20:15:00',14,8,8),(7,'2026-11-22','18:45:00',2,10,10),(8,'2026-11-25','17:45:00',5,1,11),(10,'2026-12-06','18:15:00',4,4,15),(11,'2022-10-10','12:00:00',5,1,11),(12,'2022-11-12','12:00:00',3,2,12),(13,'2022-10-12','12:00:00',2,3,13),(14,'2022-10-13','12:00:00',2,4,14),(15,'2022-12-17','12:15:00',6,1,2),(16,'2022-12-30','12:00:00',5,3,6);
/*!40000 ALTER TABLE `Bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Customers`
--

DROP TABLE IF EXISTS `Customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Customers` (
  `CustomerID` int NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(255) NOT NULL,
  `Last_Name` varchar(255) NOT NULL,
  `Address_name` varchar(255) NOT NULL,
  `Postal_Code` varchar(10) NOT NULL,
  `Telephone` varchar(20) NOT NULL,
  `Email` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CustomerID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Customers`
--

LOCK TABLES `Customers` WRITE;
/*!40000 ALTER TABLE `Customers` DISABLE KEYS */;
INSERT INTO `Customers` VALUES (1,'Anna','Iversen','142 W Lake St, Chicago','60601','312-555-0101','anna.iversen@example.com'),(2,'Joakim','Iversen','142 W Lake St, Chicago','60601','312-555-0102','joakim.iversen@example.com'),(3,'Vanessa','McCarthy','89 N Clark St, Chicago','60602','312-555-0103','v.mccarthy@example.com'),(4,'Marcos','Romero','2210 S Halsted St, Chicago','60608','312-555-0104','marcos.romero@example.com'),(5,'Hiroki','Yamane','510 E Grand Ave, Chicago','60611','312-555-0105','hiroki.yamane@example.com'),(6,'Diana','Pinto','1330 N Milwaukee Ave, Chicago','60622','312-555-0106','diana.pinto@example.com'),(7,'Laney','Fadden','77 W Wacker Dr, Chicago','60601','312-555-0107',NULL),(8,'Giorgos','Dioudis','3015 N Broadway, Chicago','60657','312-555-0108','g.dioudis@example.com'),(9,'Priya','Sharma','645 S Wabash Ave, Chicago','60605','312-555-0109','priya.sharma@example.com'),(10,'Tom','Becker','1901 W Division St, Chicago','60622','312-555-0110','tom.becker@example.com');
/*!40000 ALTER TABLE `Customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Menu`
--

DROP TABLE IF EXISTS `Menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Menu` (
  `MenuID` int NOT NULL AUTO_INCREMENT,
  `Cuisine` varchar(100) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `MenuItemID` int NOT NULL,
  PRIMARY KEY (`MenuID`),
  KEY `Menu_MenuItems_FK` (`MenuItemID`),
  CONSTRAINT `Menu_MenuItems_FK` FOREIGN KEY (`MenuItemID`) REFERENCES `MenuItems` (`MenuItemID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Menu`
--

LOCK TABLES `Menu` WRITE;
/*!40000 ALTER TABLE `Menu` DISABLE KEYS */;
INSERT INTO `Menu` VALUES (1,'Greek','Classic Greek Lunch',1),(2,'Mediterranean','Hearty Bean Bowl',2),(3,'Italian','Pizza Night',3),(4,'Italian','Roman Carbonara Set',4),(5,'Greek','Moussaka Feast',5),(6,'Turkish','Anatolian Grill',6),(7,'Turkish','Istanbul Street Food',7),(8,'Italian','Lasagna Dinner',8),(9,'Spanish','Valencia Paella',9),(10,'Mediterranean','Catch of the Day',10);
/*!40000 ALTER TABLE `Menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MenuItems`
--

DROP TABLE IF EXISTS `MenuItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MenuItems` (
  `MenuItemID` int NOT NULL AUTO_INCREMENT,
  `CourseName` varchar(255) DEFAULT NULL,
  `StarterName` varchar(255) DEFAULT NULL,
  `DessertName` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`MenuItemID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MenuItems`
--

LOCK TABLES `MenuItems` WRITE;
/*!40000 ALTER TABLE `MenuItems` DISABLE KEYS */;
INSERT INTO `MenuItems` VALUES (1,'Greek Salad','Olives','Greek Yoghurt'),(2,'Bean Soup','Flatbread','Ice Cream'),(3,'Pizza Margherita','Minestrone','Cheesecake'),(4,'Carbonara','Tomato Bread','Affogato'),(5,'Moussaka','Falafel','Baklava'),(6,'Kabasa','Hummus','Turkish Delight'),(7,'Shwarma','Tabbouleh','Kunafa'),(8,'Lasagna','Bruschetta','Tiramisu'),(9,'Paella','Patatas Bravas','Churros'),(10,'Grilled Sea Bass','Tzatziki & Pita','Lemon Sorbet');
/*!40000 ALTER TABLE `MenuItems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `OrderStatus`
--

DROP TABLE IF EXISTS `OrderStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OrderStatus` (
  `OrderStatusID` int NOT NULL AUTO_INCREMENT,
  `Delivery_date` timestamp NOT NULL,
  `Status` varchar(255) NOT NULL,
  PRIMARY KEY (`OrderStatusID`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `OrderStatus`
--

LOCK TABLES `OrderStatus` WRITE;
/*!40000 ALTER TABLE `OrderStatus` DISABLE KEYS */;
INSERT INTO `OrderStatus` VALUES (1,'2026-11-02 11:10:00','Delivered'),(2,'2026-11-03 17:55:00','Delivered'),(3,'2026-11-05 11:35:00','Delivered'),(4,'2026-11-08 18:45:00','Delivered'),(5,'2026-11-10 17:25:00','Delivered'),(6,'2026-11-12 18:15:00','Delivered'),(7,'2026-11-15 10:50:00','Delivered'),(8,'2026-11-18 19:20:00','Delivered'),(9,'2026-11-20 12:20:00','Cancelled'),(10,'2026-11-22 17:40:00','Delivered'),(11,'2026-11-25 16:35:00','Delivered'),(12,'2026-11-28 19:00:00','Delivered'),(13,'2026-12-02 11:30:00','Delivered'),(14,'2026-12-05 18:30:00','Out for delivery'),(15,'2026-12-06 17:15:00','Preparing');
/*!40000 ALTER TABLE `OrderStatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Orders`
--

DROP TABLE IF EXISTS `Orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Orders` (
  `OrderID` int NOT NULL AUTO_INCREMENT,
  `Order_date` date NOT NULL,
  `Quantity` int DEFAULT '1',
  `Total_cost` decimal(10,2) DEFAULT '0.00',
  `Time` time NOT NULL,
  `Status` int NOT NULL,
  `StaffID` int NOT NULL,
  `CustomerID` int NOT NULL,
  `MenuID` int NOT NULL,
  PRIMARY KEY (`OrderID`),
  KEY `Orders_OrderStatus_FK` (`Status`),
  KEY `Orders_Staff_FK` (`StaffID`),
  KEY `Orders_Customers_FK` (`CustomerID`),
  KEY `Orders_Menu_FK` (`MenuID`),
  CONSTRAINT `Orders_Customers_FK` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `Orders_Menu_FK` FOREIGN KEY (`MenuID`) REFERENCES `Menu` (`MenuID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `Orders_OrderStatus_FK` FOREIGN KEY (`Status`) REFERENCES `OrderStatus` (`OrderStatusID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `Orders_Staff_FK` FOREIGN KEY (`StaffID`) REFERENCES `Staff` (`StaffID`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Orders`
--

LOCK TABLES `Orders` WRITE;
/*!40000 ALTER TABLE `Orders` DISABLE KEYS */;
INSERT INTO `Orders` VALUES (1,'2026-11-02',2,54.00,'12:30:00',1,3,1,1),(2,'2026-11-03',4,112.50,'19:15:00',2,3,2,3),(3,'2026-11-05',1,24.00,'13:00:00',3,6,3,2),(4,'2026-11-08',3,87.75,'20:00:00',4,4,4,5),(6,'2026-11-12',5,150.00,'19:30:00',6,3,6,6),(7,'2026-11-15',2,58.50,'12:15:00',7,4,7,7),(8,'2026-11-18',6,189.00,'20:30:00',8,3,8,8),(9,'2026-11-20',1,31.25,'13:45:00',9,6,9,9),(10,'2026-11-22',3,72.00,'19:00:00',10,4,10,10),(11,'2026-11-25',2,49.50,'18:00:00',11,3,1,2),(12,'2026-11-28',4,118.00,'20:15:00',12,4,3,1),(13,'2026-12-02',2,61.00,'12:45:00',13,6,5,3),(14,'2026-12-05',3,95.25,'19:45:00',14,6,2,6),(15,'2026-12-06',1,28.00,'18:30:00',15,4,4,8);
/*!40000 ALTER TABLE `Orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `OrdersView`
--

DROP TABLE IF EXISTS `OrdersView`;
/*!50001 DROP VIEW IF EXISTS `OrdersView`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `OrdersView` AS SELECT 
 1 AS `OrderID`,
 1 AS `Quantity`,
 1 AS `Cost`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Staff`
--

DROP TABLE IF EXISTS `Staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Staff` (
  `StaffID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(255) NOT NULL,
  `LastName` varchar(255) NOT NULL,
  `Role` varchar(20) NOT NULL,
  `Salary` decimal(10,2) NOT NULL,
  PRIMARY KEY (`StaffID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Staff`
--

LOCK TABLES `Staff` WRITE;
/*!40000 ALTER TABLE `Staff` DISABLE KEYS */;
INSERT INTO `Staff` VALUES (1,'Mario','Gollini','Manager',70000.00),(2,'Adrian','Gollini','Head Chef',65000.00),(3,'Giorgos','Kostas','Waiter',38000.00),(4,'Fatma','Kaya','Waiter',38000.00),(5,'Elena','Salvador','Sous Chef',48000.00),(6,'John','Millar','Delivery Driver',34000.00);
/*!40000 ALTER TABLE `Staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'LittleLemonDB'
--

--
-- Dumping routines for database 'LittleLemonDB'
--
/*!50003 DROP PROCEDURE IF EXISTS `AddBooking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `AddBooking`(IN booking_id INT, IN customer_id INT, IN booking_date DATE, IN tableno INT, IN order_id INT)
BEGIN
	INSERT INTO Bookings (BookingID, CustomerID, Booked_date, Booked_Time, TableNo, OrderID)
	VALUES (booking_id, customer_id, booking_date, '12:00:00', tableno, order_id);
    SELECT 'New booking added' AS Confirmation;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `AddValidBooking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `AddValidBooking`(IN in_book_date DATE, IN in_tableno INT, IN in_customer INT, IN in_ord INT)
BEGIN
	DECLARE res VARCHAR(100);
	DECLARE counter INT;
	SELECT COUNT(BookingID) INTO counter FROM Bookings WHERE Booked_date = in_book_date && TableNo = in_tableno;
	START TRANSACTION;
	INSERT INTO Bookings (Booked_date, Booked_Time, TableNo, CustomerID, OrderID) VALUES (in_book_date, '12:15:00', in_tableno, in_customer, in_ord);
	IF counter > 0
	THEN 
		SET res = CONCAT('Table ', in_tableno, ' is already booked - booking cancelled');
		ROLLBACK;
	ELSE 
		SET res = CONCAT('Table ', in_tableno, ' is booked');
		COMMIT;
	END IF;
    SELECT res;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CancelBooking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CancelBooking`(IN booking_id INT)
BEGIN
	DELETE FROM Bookings WHERE BookingID = booking_id;
    SELECT CONCAT("Booking ", booking_id, " deleted");
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CancelOrder` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CancelOrder`(ord_id INT)
BEGIN
	DELETE FROM Orders WHERE OrderID = ord_id;
	SELECT CONCAT("Order ", ord_id, "is cancelled");
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CheckBooking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `CheckBooking`(IN in_date DATE, IN in_tableno INT)
BEGIN
	DECLARE res VARCHAR(100);
	DECLARE counter INT;
	SELECT COUNT(BookingID) INTO counter FROM Bookings WHERE Booked_date = in_date && TableNo = in_tableno;
	IF counter > 0
	THEN 
		SET res = CONCAT('Table ', in_tableno, ' is already booked'); 
	ELSE 
		SET res = CONCAT('Table ', in_tableno, ' is free');
	END IF;
    SELECT res;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetMaxQuantity` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetMaxQuantity`()
BEGIN
	SELECT MAX(Quantity) AS "Max Quantity in Order" FROM Orders;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateBooking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `UpdateBooking`(IN booking_id INT, IN new_date DATE)
BEGIN
	UPDATE Bookings SET Booked_date = new_date WHERE BookingID = booking_id;
	SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `OrdersView`
--

/*!50001 DROP VIEW IF EXISTS `OrdersView`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `OrdersView` AS select `o`.`OrderID` AS `OrderID`,`o`.`Quantity` AS `Quantity`,`o`.`Total_cost` AS `Cost` from `Orders` `o` where (`o`.`Quantity` > 2) */;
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

-- Dump completed on 2026-12-11 10:47:42
