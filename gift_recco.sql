-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: gift_recommendation_db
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
-- Table structure for table `giftitem`
--

DROP TABLE IF EXISTS `giftitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `giftitem` (
  `GiftID` int NOT NULL AUTO_INCREMENT,
  `GiftName` varchar(120) NOT NULL,
  `Category` varchar(50) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `StockQuantity` int NOT NULL,
  `SuitableFor` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`GiftID`),
  KEY `idx_gift_category` (`Category`),
  CONSTRAINT `giftitem_chk_1` CHECK ((`Price` > 0)),
  CONSTRAINT `giftitem_chk_2` CHECK ((`StockQuantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `giftitem`
--

LOCK TABLES `giftitem` WRITE;
/*!40000 ALTER TABLE `giftitem` DISABLE KEYS */;
INSERT INTO `giftitem` VALUES (1,'Indoor Succulent Terrarium','Home Decor',799.00,141,'Couples'),(2,'Self-Help Book Combo','Books & Stationery',749.00,142,'Teens'),(3,'Custom Photo Mug','Personalized',349.00,31,'Men'),(4,'Stuffed Panda Plush','Toys & Games',749.00,201,'Parents'),(5,'E-Book Reader','Electronics',8999.00,44,'Couples'),(6,'Rose Flavoured Macarons Set','Chocolates & Sweets',999.00,25,'Couples'),(7,'Hair Care Kit','Beauty & Wellness',1299.00,134,'Men'),(8,'Makeup Brush Set','Beauty & Wellness',999.00,227,'Teens'),(9,'Smart Fitness Band','Electronics',2499.00,55,'Anyone'),(10,'Essential Oil Starter Kit','Beauty & Wellness',1099.00,220,'Anyone'),(11,'Organic Jaggery Hamper','Food & Drinks',599.00,66,'Friends'),(12,'Gift Cake Jar Set','Chocolates & Sweets',449.00,121,'Parents'),(13,'Decorative Table Fountain','Home Decor',1599.00,46,'Elders'),(14,'Rose Gold Bracelet','Jewellery',1899.00,11,'Teens'),(15,'Mini Projector','Electronics',7499.00,250,'Parents'),(16,'Premium Olive Oil & Pasta Set','Food & Drinks',1399.00,33,'Parents'),(17,'Analog Wrist Watch','Fashion & Accessories',2799.00,40,'Couples'),(18,'Silk Scarf','Fashion & Accessories',999.00,63,'Women'),(19,'Gold-Plated Anklet','Jewellery',699.00,27,'Friends'),(20,'Designer Sling Bag','Fashion & Accessories',1799.00,107,'Teens'),(21,'Winter Woollen Gloves & Cap Set','Fashion & Accessories',649.00,41,'Teens'),(22,'Instant Photo Printer','Electronics',5999.00,76,'Women'),(23,'Single Origin Coffee Hamper','Food & Drinks',1199.00,143,'Anyone'),(24,'Couple Caricature Frame','Personalized',1199.00,211,'Women'),(25,'Men\'s Grooming Kit','Beauty & Wellness',1399.00,160,'Couples'),(26,'Sketching & Art Kit','Books & Stationery',1299.00,61,'Kids'),(27,'Cold Brew Coffee Kit','Food & Drinks',999.00,66,'Women'),(28,'Mithai Festive Assorted Box','Chocolates & Sweets',1099.00,102,'Teens'),(29,'Polarized Sunglasses','Fashion & Accessories',1499.00,21,'Couples'),(30,'Gourmet Cheese Board Set','Food & Drinks',2199.00,247,'Men'),(31,'Custom Photo Cushion','Personalized',599.00,159,'Teens'),(32,'Herbal Spa Hamper','Beauty & Wellness',1499.00,121,'Women'),(33,'Luxury Skincare Gift Set','Beauty & Wellness',2199.00,33,'Teens'),(34,'Scented Candle Trio','Home Decor',699.00,95,'Couples'),(35,'Couple Name Ring Set','Jewellery',999.00,40,'Men'),(36,'Illustrated Children\'s Story Book','Books & Stationery',349.00,107,'Parents'),(37,'Remote Control Racing Car','Toys & Games',1499.00,157,'Men'),(38,'Perfume Gift Pack 100ml','Beauty & Wellness',1799.00,116,'Kids'),(39,'Personalized Name Keychain','Personalized',249.00,96,'Parents'),(40,'Artisanal Honey Trio','Food & Drinks',649.00,240,'Women'),(41,'Ceramic Flower Vase','Home Decor',549.00,176,'Teens'),(42,'Birthstone Necklace','Jewellery',1599.00,113,'Women'),(43,'Portable Power Bank 10000mAh','Electronics',1299.00,112,'Couples'),(44,'Custom Star Map Poster','Personalized',999.00,142,'Men'),(45,'Handpainted Madhubani Coaster Set','Home Decor',449.00,220,'Women'),(46,'Card Game Party Pack','Toys & Games',499.00,197,'Teens'),(47,'Assorted Belgian Chocolate Box','Chocolates & Sweets',899.00,231,'Parents'),(48,'Aroma Diffuser with Oils','Home Decor',1199.00,61,'Parents'),(49,'Dark Chocolate Gift Hamper','Chocolates & Sweets',1199.00,226,'Men'),(50,'Fairy Light Photo Clip String','Home Decor',399.00,102,'Teens'),(51,'Calligraphy Pen Gift Set','Books & Stationery',1099.00,114,'Friends'),(52,'Gourmet Cookie Tin','Chocolates & Sweets',549.00,202,'Teens'),(53,'Mini Bluetooth Speaker','Electronics',1499.00,119,'Friends'),(54,'Jigsaw Puzzle 1000 Pieces','Toys & Games',649.00,140,'Teens'),(55,'Wall Hanging Macrame','Home Decor',899.00,184,'Men'),(56,'Noise Cancelling Headphones','Electronics',6999.00,92,'Teens'),(57,'Magic Tricks Kit','Toys & Games',799.00,146,'Women'),(58,'Handmade Chocolate Truffles','Chocolates & Sweets',649.00,185,'Men'),(59,'Men\'s Leather Cuff Bracelet','Jewellery',849.00,178,'Anyone'),(60,'Face Roller & Gua Sha Set','Beauty & Wellness',699.00,44,'Parents'),(61,'Premium Tie and Cufflink Set','Fashion & Accessories',1099.00,229,'Parents'),(62,'Gourmet Tea Sampler','Food & Drinks',799.00,200,'Kids'),(63,'Educational Science Kit','Toys & Games',1299.00,179,'Men'),(64,'Board Game - Strategy Edition','Toys & Games',1199.00,103,'Colleagues'),(65,'Handmade Soap Collection','Beauty & Wellness',599.00,249,'Teens'),(66,'Oxidised Jhumka Earrings','Jewellery',599.00,12,'Men'),(67,'Initial Letter Charm Bracelet','Jewellery',1199.00,134,'Friends'),(68,'Silver Heart Pendant','Jewellery',1499.00,168,'Men'),(69,'Soft Teddy Bear 3ft','Toys & Games',999.00,157,'Elders'),(70,'Custom Message Bottle Lamp','Personalized',1299.00,80,'Friends'),(71,'Pearl Stud Earrings','Jewellery',1299.00,67,'Couples'),(72,'Brass Diya Set','Home Decor',499.00,160,'Kids'),(73,'Healthy Snack Box','Food & Drinks',749.00,229,'Teens'),(74,'Photo Collage Calendar','Personalized',499.00,25,'Anyone'),(75,'Premium Dry Fruit Hamper','Chocolates & Sweets',1499.00,152,'Couples'),(76,'LED Desk Lamp with Wireless Charger','Electronics',1799.00,199,'Kids'),(77,'Ladies Hand Clutch','Fashion & Accessories',899.00,106,'Elders'),(78,'Bookmark and Reading Light Combo','Books & Stationery',449.00,135,'Elders'),(79,'Canvas Backpack','Fashion & Accessories',1399.00,59,'Elders'),(80,'Wooden Wall Clock','Home Decor',1299.00,241,'Anyone'),(81,'Leather Wallet for Men','Fashion & Accessories',1299.00,211,'Parents'),(82,'Roasted Nuts Premium Pack','Chocolates & Sweets',699.00,46,'Parents'),(83,'Name Engraved Pen Set','Personalized',899.00,191,'Elders'),(84,'Manga Box Set','Books & Stationery',2499.00,44,'Kids'),(85,'Personalized Leather Wallet','Personalized',1099.00,241,'Colleagues'),(86,'Handloom Cotton Stole','Fashion & Accessories',799.00,238,'Friends'),(87,'Rubik\'s Cube Speed Edition','Toys & Games',399.00,179,'Anyone'),(88,'Fountain Pen with Ink Set','Books & Stationery',1599.00,28,'Women'),(89,'Kaju Katli Gift Box','Chocolates & Sweets',799.00,16,'Couples'),(90,'Engraved Wooden Photo Frame','Personalized',799.00,102,'Men'),(91,'Lego Style Building Blocks Set','Toys & Games',1999.00,207,'Colleagues'),(92,'Bestselling Fiction Novel Set','Books & Stationery',899.00,195,'Anyone'),(93,'Massage Oil & Candle Set','Beauty & Wellness',899.00,133,'Kids'),(94,'Wine Glass and Accessories Set','Food & Drinks',1599.00,130,'Women'),(95,'Smart Watch Series S','Electronics',4999.00,183,'Colleagues'),(96,'Monthly Planner Journal','Books & Stationery',399.00,225,'Men'),(97,'Diamond-Cut Silver Chain','Jewellery',2499.00,60,'Couples'),(98,'Premium Leather Diary','Books & Stationery',599.00,196,'Friends'),(99,'Craft Spice Gift Box','Food & Drinks',549.00,158,'Parents'),(100,'Wireless Bluetooth Earbuds','Electronics',1999.00,11,'Anyone');
/*!40000 ALTER TABLE `giftitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `occasion`
--

DROP TABLE IF EXISTS `occasion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `occasion` (
  `OccasionID` int NOT NULL AUTO_INCREMENT,
  `OccasionName` varchar(80) NOT NULL,
  `OccasionType` varchar(30) NOT NULL,
  `TypicalMonth` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`OccasionID`),
  UNIQUE KEY `OccasionName` (`OccasionName`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `occasion`
--

LOCK TABLES `occasion` WRITE;
/*!40000 ALTER TABLE `occasion` DISABLE KEYS */;
INSERT INTO `occasion` VALUES (1,'Birthday','Personal','Any'),(2,'Wedding Anniversary','Personal','Any'),(3,'First Anniversary','Personal','Any'),(4,'25th Silver Anniversary','Personal','Any'),(5,'50th Golden Anniversary','Personal','Any'),(6,'Wedding','Personal','Any'),(7,'Engagement','Personal','Any'),(8,'Housewarming','Personal','Any'),(9,'Baby Shower','Personal','Any'),(10,'Newborn Welcome','Personal','Any'),(11,'Graduation','Academic','May'),(12,'Farewell','Professional','Any'),(13,'Retirement','Professional','Any'),(14,'Promotion','Professional','Any'),(15,'New Job','Professional','Any'),(16,'Work Anniversary','Professional','Any'),(17,'Get Well Soon','Personal','Any'),(18,'Thank You','Personal','Any'),(19,'Congratulations','Personal','Any'),(20,'Apology','Personal','Any'),(21,'Just Because','Personal','Any'),(22,'Valentine\'s Day','Global','February'),(23,'Rose Day','Global','February'),(24,'Propose Day','Global','February'),(25,'Chocolate Day','Global','February'),(26,'Teddy Day','Global','February'),(27,'Promise Day','Global','February'),(28,'Hug Day','Global','February'),(29,'Kiss Day','Global','February'),(30,'Women\'s Day','Global','March'),(31,'Mother\'s Day','Global','May'),(32,'Father\'s Day','Global','June'),(33,'Friendship Day','Global','August'),(34,'Siblings Day','Global','April'),(35,'Teachers\' Day','Global','September'),(36,'Children\'s Day','Global','November'),(37,'Grandparents Day','Global','September'),(38,'Boss\'s Day','Professional','October'),(39,'Christmas','Festival','December'),(40,'New Year','Festival','January'),(41,'Easter','Festival','April'),(42,'Diwali','Festival','October'),(43,'Holi','Festival','March'),(44,'Raksha Bandhan','Festival','August'),(45,'Bhai Dooj','Festival','November'),(46,'Karwa Chauth','Festival','October'),(47,'Dhanteras','Festival','October'),(48,'Navratri','Festival','October'),(49,'Dussehra','Festival','October'),(50,'Ganesh Chaturthi','Festival','September'),(51,'Janmashtami','Festival','August'),(52,'Makar Sankranti','Festival','January'),(53,'Pongal','Festival','January'),(54,'Lohri','Festival','January'),(55,'Baisakhi','Festival','April'),(56,'Onam','Festival','August'),(57,'Ugadi','Festival','April'),(58,'Gudi Padwa','Festival','April'),(59,'Durga Puja','Festival','October'),(60,'Maha Shivratri','Festival','February'),(61,'Eid al-Fitr','Festival','April'),(62,'Eid al-Adha','Festival','June'),(63,'Guru Nanak Jayanti','Festival','November'),(64,'Mahavir Jayanti','Festival','April'),(65,'Buddha Purnima','Festival','May'),(66,'Independence Day','National','August'),(67,'Republic Day','National','January'),(68,'Gandhi Jayanti','National','October'),(69,'Anniversary of First Date','Personal','Any'),(70,'Anniversary of Proposal','Personal','Any'),(71,'Pet Adoption Day','Personal','Any'),(72,'Gotcha Day','Personal','Any'),(73,'Exam Success','Academic','Any'),(74,'Admission to College','Academic','Any'),(75,'Scholarship Win','Academic','Any'),(76,'Convocation','Academic','Any'),(77,'School Farewell','Academic','March'),(78,'Sports Victory','Personal','Any'),(79,'Trophy Win','Personal','Any'),(80,'Secret Santa','Professional','December'),(81,'Team Outing','Professional','Any'),(82,'Client Appreciation','Professional','Any'),(83,'Corporate Onboarding','Professional','Any'),(84,'Sorry for Being Late','Personal','Any'),(85,'Long Distance Surprise','Personal','Any'),(86,'Best Friend\'s Birthday','Personal','Any'),(87,'Sibling\'s Birthday','Personal','Any'),(88,'Parent\'s Anniversary','Personal','Any'),(89,'Grandparent\'s Birthday','Personal','Any'),(90,'Kid\'s Birthday','Personal','Any'),(91,'Sweet Sixteen','Personal','Any'),(92,'18th Birthday','Personal','Any'),(93,'21st Birthday','Personal','Any'),(94,'30th Birthday','Personal','Any'),(95,'50th Birthday','Personal','Any'),(96,'60th Birthday','Personal','Any'),(97,'Naming Ceremony','Personal','Any'),(98,'Mundan Ceremony','Personal','Any'),(99,'Return Gift','Personal','Any'),(100,'Wedding Return Gift','Personal','Any');
/*!40000 ALTER TABLE `occasion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase`
--

DROP TABLE IF EXISTS `purchase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase` (
  `PurchaseID` int NOT NULL AUTO_INCREMENT,
  `UserID` int NOT NULL,
  `GiftID` int NOT NULL,
  `Quantity` int NOT NULL,
  `TotalAmount` decimal(10,2) NOT NULL,
  `PurchaseDate` date NOT NULL,
  `Status` enum('Placed','Shipped','Delivered','Cancelled') NOT NULL,
  PRIMARY KEY (`PurchaseID`),
  KEY `GiftID` (`GiftID`),
  KEY `idx_purchase_user` (`UserID`),
  CONSTRAINT `purchase_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE,
  CONSTRAINT `purchase_ibfk_2` FOREIGN KEY (`GiftID`) REFERENCES `giftitem` (`GiftID`) ON DELETE CASCADE,
  CONSTRAINT `purchase_chk_1` CHECK ((`Quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase`
--

LOCK TABLES `purchase` WRITE;
/*!40000 ALTER TABLE `purchase` DISABLE KEYS */;
INSERT INTO `purchase` VALUES (1,40,46,1,499.00,'2026-09-15','Delivered'),(2,28,20,3,5397.00,'2026-06-09','Shipped'),(3,14,45,3,1347.00,'2026-02-12','Placed'),(4,98,36,3,1047.00,'2025-09-20','Delivered'),(5,72,99,3,1647.00,'2026-10-22','Cancelled'),(6,83,72,1,499.00,'2026-10-17','Cancelled'),(7,89,35,1,999.00,'2025-08-04','Delivered'),(8,90,98,2,1198.00,'2026-01-14','Delivered'),(9,1,24,1,1199.00,'2026-09-03','Cancelled'),(10,52,9,1,2499.00,'2025-03-04','Placed'),(11,96,68,1,1499.00,'2026-02-21','Delivered'),(12,59,44,1,999.00,'2026-02-14','Delivered'),(13,93,42,3,4797.00,'2026-10-04','Placed'),(14,7,20,1,1799.00,'2025-03-23','Cancelled'),(15,11,35,2,1998.00,'2026-04-11','Delivered'),(16,78,57,2,1598.00,'2025-11-07','Shipped'),(17,97,66,1,599.00,'2026-01-20','Delivered'),(18,15,37,3,4497.00,'2026-10-01','Delivered'),(19,68,86,2,1598.00,'2025-03-19','Shipped'),(20,51,77,1,899.00,'2025-02-08','Shipped'),(21,39,28,1,1099.00,'2025-10-20','Delivered'),(22,42,16,1,1399.00,'2026-06-25','Cancelled'),(23,56,23,1,1199.00,'2026-02-25','Delivered'),(24,91,30,3,6597.00,'2026-08-27','Cancelled'),(25,46,10,2,2198.00,'2025-03-16','Delivered'),(26,3,59,1,849.00,'2025-12-18','Delivered'),(27,55,74,2,998.00,'2026-04-04','Delivered'),(28,15,52,1,549.00,'2025-12-30','Shipped'),(29,80,59,3,2547.00,'2026-02-06','Placed'),(30,56,14,1,1899.00,'2026-04-23','Delivered'),(31,52,68,1,1499.00,'2026-03-13','Delivered'),(32,96,44,1,999.00,'2026-01-08','Shipped'),(33,10,66,3,1797.00,'2025-05-28','Delivered'),(34,66,25,2,2798.00,'2026-01-26','Cancelled'),(35,83,19,1,699.00,'2025-05-17','Shipped'),(36,33,26,1,1299.00,'2026-10-10','Shipped'),(37,98,98,3,1797.00,'2025-04-19','Shipped'),(38,99,81,2,2598.00,'2026-05-22','Delivered'),(39,98,75,2,2998.00,'2026-09-02','Cancelled'),(40,82,80,2,2598.00,'2025-12-21','Shipped'),(41,57,9,2,4998.00,'2026-04-29','Cancelled'),(42,39,36,3,1047.00,'2025-03-30','Delivered'),(43,65,10,2,2198.00,'2026-05-19','Delivered'),(44,5,8,2,1998.00,'2025-11-21','Placed'),(45,83,12,3,1347.00,'2026-10-02','Delivered'),(46,50,60,3,2097.00,'2026-08-22','Cancelled'),(47,6,58,3,1947.00,'2025-08-12','Delivered'),(48,78,61,3,3297.00,'2025-07-05','Placed'),(49,58,14,2,3798.00,'2025-04-28','Delivered'),(50,83,23,1,1199.00,'2025-10-12','Cancelled'),(51,57,57,3,2397.00,'2026-07-21','Delivered'),(52,21,47,2,1798.00,'2025-11-17','Delivered'),(53,53,100,2,3998.00,'2026-10-06','Placed'),(54,81,83,2,1798.00,'2025-04-09','Delivered'),(55,13,72,3,1497.00,'2026-03-03','Delivered'),(56,33,93,3,2697.00,'2026-10-11','Shipped'),(57,43,11,3,1797.00,'2025-06-25','Delivered'),(58,40,84,3,7497.00,'2026-03-09','Shipped'),(59,77,91,1,1999.00,'2025-12-15','Delivered'),(60,49,83,2,1798.00,'2025-06-11','Cancelled'),(61,90,95,3,14997.00,'2026-07-25','Placed'),(62,83,86,2,1598.00,'2026-07-06','Delivered'),(63,3,47,2,1798.00,'2025-08-04','Shipped'),(64,44,99,2,1098.00,'2025-08-16','Shipped'),(65,18,20,1,1799.00,'2025-11-30','Placed'),(66,65,99,3,1647.00,'2026-07-25','Placed'),(67,85,44,3,2997.00,'2025-06-15','Delivered'),(68,49,20,1,1799.00,'2025-08-05','Cancelled'),(69,99,80,1,1299.00,'2026-04-25','Placed'),(70,53,47,3,2697.00,'2025-10-02','Delivered'),(71,79,37,3,4497.00,'2026-05-06','Shipped'),(72,69,31,2,1198.00,'2026-05-27','Shipped'),(73,48,87,3,1197.00,'2026-04-28','Delivered'),(74,99,37,2,2998.00,'2026-06-30','Delivered'),(75,54,21,1,649.00,'2026-10-13','Shipped'),(76,33,7,3,3897.00,'2026-06-08','Delivered'),(77,71,14,3,5697.00,'2026-07-14','Placed'),(78,37,11,1,599.00,'2025-11-07','Delivered'),(79,66,19,2,1398.00,'2025-05-05','Shipped'),(80,58,45,1,449.00,'2026-04-01','Placed'),(81,51,65,2,1198.00,'2025-09-30','Delivered'),(82,11,48,1,1199.00,'2025-03-01','Delivered'),(83,13,92,3,2697.00,'2026-01-10','Shipped'),(84,18,5,2,17998.00,'2026-05-30','Cancelled'),(85,18,98,3,1797.00,'2026-05-27','Delivered'),(86,79,1,1,799.00,'2025-02-20','Delivered'),(87,28,20,3,5397.00,'2026-10-17','Delivered'),(88,55,15,2,14998.00,'2025-10-02','Delivered'),(89,16,7,1,1299.00,'2026-04-06','Cancelled'),(90,80,59,1,849.00,'2025-05-25','Delivered'),(91,77,69,1,999.00,'2026-07-13','Delivered'),(92,31,92,1,899.00,'2025-11-26','Delivered'),(93,1,79,2,2798.00,'2025-10-05','Delivered'),(94,54,24,3,3597.00,'2025-04-29','Delivered'),(95,47,9,3,7497.00,'2026-08-12','Delivered'),(96,65,71,1,1299.00,'2026-03-07','Delivered'),(97,6,82,2,1398.00,'2026-02-18','Delivered'),(98,96,3,2,698.00,'2025-04-11','Delivered'),(99,31,94,3,4797.00,'2025-05-18','Delivered'),(100,95,97,2,4998.00,'2025-06-17','Placed');
/*!40000 ALTER TABLE `purchase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recommendation`
--

DROP TABLE IF EXISTS `recommendation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recommendation` (
  `RecID` int NOT NULL AUTO_INCREMENT,
  `UserID` int NOT NULL,
  `OccasionID` int NOT NULL,
  `MatchPercentage` decimal(5,2) NOT NULL,
  `DateGenerated` date NOT NULL,
  PRIMARY KEY (`RecID`),
  KEY `OccasionID` (`OccasionID`),
  KEY `idx_rec_user` (`UserID`),
  CONSTRAINT `recommendation_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE CASCADE,
  CONSTRAINT `recommendation_ibfk_2` FOREIGN KEY (`OccasionID`) REFERENCES `occasion` (`OccasionID`),
  CONSTRAINT `recommendation_chk_1` CHECK ((`MatchPercentage` between 0 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recommendation`
--

LOCK TABLES `recommendation` WRITE;
/*!40000 ALTER TABLE `recommendation` DISABLE KEYS */;
INSERT INTO `recommendation` VALUES (1,20,73,96.76,'2025-03-29'),(2,32,16,79.56,'2026-03-03'),(3,78,77,89.79,'2025-08-20'),(4,100,67,71.74,'2026-03-30'),(5,39,76,98.56,'2025-11-09'),(6,73,80,57.65,'2025-04-12'),(7,98,27,82.52,'2025-09-28'),(8,85,11,61.91,'2025-06-27'),(9,71,10,61.89,'2026-02-23'),(10,58,89,81.13,'2025-10-26'),(11,5,30,67.68,'2025-10-17'),(12,90,59,58.13,'2025-08-28'),(13,34,81,80.95,'2025-07-22'),(14,55,15,78.96,'2025-06-02'),(15,35,19,58.14,'2025-06-19'),(16,40,77,87.95,'2026-08-06'),(17,37,57,60.47,'2025-11-08'),(18,90,52,96.48,'2026-05-28'),(19,70,64,74.26,'2026-09-05'),(20,6,56,87.32,'2026-09-11'),(21,33,4,59.02,'2026-08-13'),(22,76,3,98.98,'2025-10-03'),(23,74,6,88.58,'2025-06-29'),(24,61,67,83.67,'2025-10-12'),(25,24,75,74.18,'2026-05-19'),(26,12,61,70.31,'2025-12-08'),(27,42,86,59.60,'2025-06-14'),(28,43,53,85.52,'2025-10-23'),(29,85,52,90.80,'2026-07-18'),(30,5,59,58.87,'2025-09-16'),(31,42,15,97.69,'2026-02-18'),(32,66,1,83.94,'2026-07-10'),(33,60,53,57.38,'2026-06-15'),(34,47,80,88.28,'2026-10-03'),(35,57,98,57.27,'2025-10-01'),(36,71,17,95.82,'2026-03-25'),(37,90,63,60.34,'2026-10-08'),(38,78,31,86.23,'2025-11-15'),(39,71,2,79.30,'2025-04-06'),(40,29,15,75.30,'2025-05-01'),(41,83,20,76.93,'2025-10-26'),(42,66,91,67.03,'2026-05-10'),(43,61,32,75.10,'2025-05-29'),(44,50,25,95.56,'2026-06-05'),(45,96,18,93.02,'2025-10-10'),(46,99,54,69.95,'2026-06-04'),(47,35,1,67.44,'2025-11-02'),(48,76,75,98.95,'2026-05-17'),(49,20,58,78.70,'2025-12-20'),(50,43,71,88.57,'2026-01-22'),(51,59,42,93.26,'2025-09-02'),(52,74,50,65.28,'2026-02-25'),(53,6,41,87.77,'2026-01-26'),(54,50,85,89.87,'2025-06-05'),(55,64,5,60.55,'2026-08-28'),(56,43,13,93.46,'2026-03-27'),(57,13,68,95.06,'2025-01-16'),(58,93,19,73.04,'2025-06-08'),(59,10,61,89.39,'2025-09-29'),(60,44,80,85.48,'2025-03-24'),(61,43,87,92.81,'2026-01-25'),(62,41,81,86.62,'2026-05-15'),(63,70,5,82.17,'2025-08-29'),(64,81,88,95.52,'2025-08-21'),(65,96,12,74.09,'2025-04-11'),(66,98,82,85.97,'2025-04-13'),(67,57,22,85.54,'2025-01-30'),(68,6,42,90.03,'2025-10-28'),(69,46,48,73.95,'2025-09-08'),(70,68,53,79.90,'2025-07-04'),(71,22,23,58.47,'2026-01-27'),(72,80,88,65.60,'2026-08-21'),(73,19,30,75.29,'2025-09-18'),(74,59,33,84.34,'2026-04-22'),(75,37,87,79.05,'2025-03-17'),(76,57,45,98.46,'2025-11-03'),(77,82,55,85.37,'2026-04-13'),(78,39,26,98.97,'2026-05-10'),(79,14,31,71.78,'2026-01-03'),(80,74,38,98.68,'2025-10-30'),(81,3,85,72.42,'2025-01-09'),(82,73,88,89.25,'2025-02-20'),(83,78,96,76.86,'2025-10-21'),(84,100,30,81.71,'2025-12-27'),(85,29,82,63.37,'2025-09-14'),(86,87,97,86.72,'2025-05-21'),(87,81,13,94.75,'2025-02-10'),(88,40,57,56.47,'2026-01-09'),(89,94,17,58.97,'2025-10-30'),(90,42,96,73.28,'2025-07-25'),(91,17,70,93.56,'2026-01-10'),(92,68,65,95.19,'2025-06-18'),(93,33,62,97.56,'2025-10-30'),(94,96,44,90.39,'2026-04-25'),(95,10,19,88.18,'2025-08-20'),(96,87,93,84.67,'2026-02-11'),(97,72,47,58.97,'2026-02-09'),(98,2,34,78.61,'2026-04-11'),(99,48,87,87.96,'2025-09-26'),(100,75,49,91.19,'2026-01-16');
/*!40000 ALTER TABLE `recommendation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recommendation_gift`
--

DROP TABLE IF EXISTS `recommendation_gift`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recommendation_gift` (
  `RecGiftID` int NOT NULL AUTO_INCREMENT,
  `RecID` int NOT NULL,
  `GiftID` int NOT NULL,
  `RankPosition` int NOT NULL,
  PRIMARY KEY (`RecGiftID`),
  UNIQUE KEY `RecID` (`RecID`,`GiftID`),
  KEY `GiftID` (`GiftID`),
  CONSTRAINT `recommendation_gift_ibfk_1` FOREIGN KEY (`RecID`) REFERENCES `recommendation` (`RecID`) ON DELETE CASCADE,
  CONSTRAINT `recommendation_gift_ibfk_2` FOREIGN KEY (`GiftID`) REFERENCES `giftitem` (`GiftID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recommendation_gift`
--

LOCK TABLES `recommendation_gift` WRITE;
/*!40000 ALTER TABLE `recommendation_gift` DISABLE KEYS */;
INSERT INTO `recommendation_gift` VALUES (1,1,14,2),(2,2,61,1),(3,3,80,5),(4,4,42,5),(5,5,29,1),(6,6,82,4),(7,7,90,3),(8,8,84,4),(9,9,15,2),(10,10,6,1),(11,11,39,4),(12,12,15,1),(13,13,31,5),(14,14,18,4),(15,15,59,3),(16,16,86,5),(17,17,54,5),(18,18,96,2),(19,19,54,1),(20,20,63,5),(21,21,53,3),(22,22,5,3),(23,23,28,4),(24,24,57,2),(25,25,47,1),(26,26,88,3),(27,27,70,3),(28,28,8,4),(29,29,36,2),(30,30,16,4),(31,31,12,2),(32,32,83,5),(33,33,3,1),(34,34,43,2),(35,35,17,5),(36,36,27,1),(37,37,98,5),(38,38,27,5),(39,39,28,2),(40,40,43,2),(41,41,77,1),(42,42,36,2),(43,43,17,5),(44,44,33,2),(45,45,15,1),(46,46,17,1),(47,47,46,2),(48,48,76,3),(49,49,3,2),(50,50,34,1),(51,51,17,4),(52,52,68,1),(53,53,96,1),(54,54,61,4),(55,55,100,3),(56,56,66,5),(57,57,14,4),(58,58,65,2),(59,59,79,1),(60,60,94,5),(61,61,39,4),(62,62,83,1),(63,63,8,4),(64,64,52,4),(65,65,88,1),(66,66,63,4),(67,67,10,1),(68,68,42,5),(69,69,19,1),(70,70,17,3),(71,71,80,5),(72,72,71,3),(73,73,49,5),(74,74,68,3),(75,75,59,5),(76,76,78,4),(77,77,13,1),(78,78,84,5),(79,79,93,2),(80,80,56,4),(81,81,30,4),(82,82,44,4),(83,83,52,4),(84,84,94,1),(85,85,41,4),(86,86,41,3),(87,87,48,2),(88,88,88,4),(89,89,9,1),(90,90,11,1),(91,91,56,1),(92,92,96,3),(93,93,17,5),(94,94,8,5),(95,95,72,5),(96,96,43,1),(97,97,53,3),(98,98,86,4),(99,99,93,1),(100,100,37,5);
/*!40000 ALTER TABLE `recommendation_gift` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `UserID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(120) NOT NULL,
  `Preferences` varchar(255) DEFAULT NULL,
  `Budget` decimal(10,2) NOT NULL,
  `City` varchar(60) DEFAULT NULL,
  `CreatedAt` date NOT NULL,
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `Email` (`Email`),
  CONSTRAINT `users_chk_1` CHECK ((`Budget` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Krishna Kapoor','krishna.kapoor1@example.com','Cooking, Home decor',3000.00,'Pune','2024-03-01'),(2,'Isha Nair','isha.nair2@example.com','Art, Photography',3000.00,'Kochi','2025-04-10'),(3,'Nisha Bhosale','nisha.bhosale3@example.com','Cooking, Home decor',1500.00,'Bengaluru','2025-05-13'),(4,'Krishna Patil','krishna.patil4@example.com','Coffee, Reading',7500.00,'Pune','2025-08-16'),(5,'Nisha Reddy','nisha.reddy5@example.com','Books, Travel',10000.00,'Chennai','2024-02-28'),(6,'Kavya Pawar','kavya.pawar6@example.com','Books, Travel',7500.00,'Mumbai','2024-06-10'),(7,'Reyansh Deshmukh','reyansh.deshmukh7@example.com','Tech gadgets, Gaming',1500.00,'Delhi','2025-09-01'),(8,'Arjun Chavan','arjun.chavan8@example.com','Cricket, Sports',10000.00,'Pune','2024-09-09'),(9,'Pooja Deshmukh','pooja.deshmukh9@example.com','Jewellery, Fashion',10000.00,'Ahmedabad','2025-03-05'),(10,'Kavya Reddy','kavya.reddy10@example.com','Fitness, Music',2500.00,'Nagpur','2024-09-24'),(11,'Rohan Kapoor','rohan.kapoor11@example.com','Jewellery, Fashion',2000.00,'Chennai','2024-05-14'),(12,'Ananya Deshmukh','ananya.deshmukh12@example.com','Movies, Board games',10000.00,'Ahmedabad','2024-01-10'),(13,'Arjun Deshmukh','arjun.deshmukh13@example.com','Fitness, Music',7500.00,'Bengaluru','2025-07-04'),(14,'Sai Singh','sai.singh14@example.com','Stationery, Journaling',1500.00,'Hyderabad','2024-03-11'),(15,'Kabir Mehta','kabir.mehta15@example.com','Yoga, Skincare',7500.00,'Kochi','2025-03-24'),(16,'Kabir Kale','kabir.kale16@example.com','Books, Travel',7500.00,'Bengaluru','2025-06-25'),(17,'Sneha Kulkarni','sneha.kulkarni17@example.com','Art, Photography',800.00,'Mumbai','2024-05-17'),(18,'Sai Nair','sai.nair18@example.com','Cricket, Sports',1500.00,'Kochi','2024-10-15'),(19,'Ananya Gupta','ananya.gupta19@example.com','Yoga, Skincare',2000.00,'Kolkata','2025-10-11'),(20,'Neha Nair','neha.nair20@example.com','Tech gadgets, Gaming',3000.00,'Bengaluru','2024-02-22'),(21,'Vivaan Sharma','vivaan.sharma21@example.com','Anime, Collectibles',1000.00,'Jaipur','2024-12-07'),(22,'Rohan Mehta','rohan.mehta22@example.com','Gardening, Wellness',3000.00,'Kolkata','2025-03-28'),(23,'Aarav Kulkarni','aarav.kulkarni23@example.com','Stationery, Journaling',1000.00,'Kolkata','2024-03-18'),(24,'Vivaan Singh','vivaan.singh24@example.com','Gardening, Wellness',1000.00,'Delhi','2025-08-19'),(25,'Sai Patil','sai.patil25@example.com','Fashion, Beauty',500.00,'Hyderabad','2024-11-11'),(26,'Krishna Verma','krishna.verma26@example.com','Fashion, Beauty',7500.00,'Delhi','2024-04-15'),(27,'Pooja Joshi','pooja.joshi27@example.com','Yoga, Skincare',1000.00,'Nashik','2024-08-30'),(28,'Saanvi Sharma','saanvi.sharma28@example.com','Coffee, Reading',2500.00,'Delhi','2024-07-02'),(29,'Sneha Verma','sneha.verma29@example.com','Cooking, Home decor',800.00,'Delhi','2024-09-30'),(30,'Vivaan More','vivaan.more30@example.com','Fitness, Music',5000.00,'Hyderabad','2024-08-15'),(31,'Kabir Verma','kabir.verma31@example.com','Books, Travel',1500.00,'Delhi','2024-08-16'),(32,'Ananya Nair','ananya.nair32@example.com','Anime, Collectibles',2000.00,'Hyderabad','2024-03-12'),(33,'Avani Pawar','avani.pawar33@example.com','Jewellery, Fashion',7500.00,'Hyderabad','2025-02-13'),(34,'Meera Nair','meera.nair34@example.com','Tech gadgets, Gaming',10000.00,'Delhi','2024-02-09'),(35,'Diya Reddy','diya.reddy35@example.com','Cricket, Sports',7500.00,'Mumbai','2025-03-22'),(36,'Isha Chavan','isha.chavan36@example.com','Art, Photography',500.00,'Kochi','2024-07-13'),(37,'Kavya Bhosale','kavya.bhosale37@example.com','Fashion, Beauty',3000.00,'Mumbai','2024-07-20'),(38,'Sneha Reddy','sneha.reddy38@example.com','Fashion, Beauty',800.00,'Kochi','2025-09-30'),(39,'Kabir Pawar','kabir.pawar39@example.com','Jewellery, Fashion',3000.00,'Hyderabad','2024-11-12'),(40,'Isha Iyer','isha.iyer40@example.com','Cooking, Home decor',1500.00,'Delhi','2025-07-21'),(41,'Sneha Kapoor','sneha.kapoor41@example.com','Cricket, Sports',10000.00,'Bengaluru','2024-06-27'),(42,'Isha Bhosale','isha.bhosale42@example.com','Art, Photography',2000.00,'Nagpur','2024-01-01'),(43,'Saanvi Chavan','saanvi.chavan43@example.com','Jewellery, Fashion',2500.00,'Chennai','2025-09-13'),(44,'Priya Jadhav','priya.jadhav44@example.com','Gardening, Wellness',5000.00,'Kochi','2024-08-06'),(45,'Sneha Kale','sneha.kale45@example.com','Tech gadgets, Gaming',1500.00,'Jaipur','2024-12-09'),(46,'Krishna Joshi','krishna.joshi46@example.com','Books, Travel',1500.00,'Chennai','2024-01-26'),(47,'Priya Shah','priya.shah47@example.com','Cricket, Sports',1500.00,'Kochi','2025-10-06'),(48,'Tanvi Kapoor','tanvi.kapoor48@example.com','Chocolates, Baking',1500.00,'Nashik','2025-05-21'),(49,'Avani Sharma','avani.sharma49@example.com','Anime, Collectibles',3000.00,'Nagpur','2024-04-19'),(50,'Reyansh Pawar','reyansh.pawar50@example.com','Books, Travel',7500.00,'Nagpur','2025-04-20'),(51,'Arjun Jadhav','arjun.jadhav51@example.com','Anime, Collectibles',5000.00,'Jaipur','2024-05-16'),(52,'Pooja Reddy','pooja.reddy52@example.com','Cricket, Sports',7500.00,'Delhi','2025-03-29'),(53,'Riya Jadhav','riya.jadhav53@example.com','Coffee, Reading',5000.00,'Chennai','2024-06-11'),(54,'Rohan Verma','rohan.verma54@example.com','Anime, Collectibles',7500.00,'Chennai','2024-10-10'),(55,'Avani Verma','avani.verma55@example.com','Movies, Board games',800.00,'Kochi','2024-10-08'),(56,'Rohan Reddy','rohan.reddy56@example.com','Stationery, Journaling',7500.00,'Mumbai','2024-11-23'),(57,'Sai Joshi','sai.joshi57@example.com','Chocolates, Baking',1000.00,'Kochi','2024-08-24'),(58,'Krishna Deshmukh','krishna.deshmukh58@example.com','Chocolates, Baking',2500.00,'Kolkata','2025-02-28'),(59,'Vivaan Gupta','vivaan.gupta59@example.com','Chocolates, Baking',10000.00,'Kochi','2025-03-06'),(60,'Aarav Chavan','aarav.chavan60@example.com','Movies, Board games',500.00,'Hyderabad','2025-01-24'),(61,'Kabir Kapoor','kabir.kapoor61@example.com','Gardening, Wellness',7500.00,'Ahmedabad','2025-03-05'),(62,'Ishaan More','ishaan.more62@example.com','Art, Photography',3000.00,'Chennai','2024-08-12'),(63,'Aarav Kapoor','aarav.kapoor63@example.com','Jewellery, Fashion',3000.00,'Kochi','2024-12-10'),(64,'Reyansh Jadhav','reyansh.jadhav64@example.com','Cricket, Sports',7500.00,'Pune','2024-05-10'),(65,'Meera Sharma','meera.sharma65@example.com','Jewellery, Fashion',3000.00,'Nashik','2024-03-26'),(66,'Priya Mehta','priya.mehta66@example.com','Art, Photography',3000.00,'Hyderabad','2024-02-21'),(67,'Krishna Jadhav','krishna.jadhav67@example.com','Fashion, Beauty',3000.00,'Bengaluru','2024-11-30'),(68,'Rahul Shah','rahul.shah68@example.com','Yoga, Skincare',800.00,'Chennai','2024-09-15'),(69,'Aarav Bhosale','aarav.bhosale69@example.com','Fashion, Beauty',1500.00,'Jaipur','2024-02-23'),(70,'Aditya Patil','aditya.patil70@example.com','Fitness, Music',1500.00,'Pune','2024-02-01'),(71,'Ishaan Joshi','ishaan.joshi71@example.com','Jewellery, Fashion',800.00,'Ahmedabad','2025-04-29'),(72,'Tanvi Nair','tanvi.nair72@example.com','Cooking, Home decor',10000.00,'Ahmedabad','2025-01-12'),(73,'Nisha Kulkarni','nisha.kulkarni73@example.com','Art, Photography',800.00,'Ahmedabad','2024-06-16'),(74,'Aarav Iyer','aarav.iyer74@example.com','Jewellery, Fashion',3000.00,'Delhi','2025-08-12'),(75,'Tanvi Gupta','tanvi.gupta75@example.com','Cricket, Sports',1500.00,'Mumbai','2024-03-18'),(76,'Tanvi Iyer','tanvi.iyer76@example.com','Anime, Collectibles',800.00,'Ahmedabad','2025-09-06'),(77,'Riya Shah','riya.shah77@example.com','Tech gadgets, Gaming',7500.00,'Jaipur','2025-01-14'),(78,'Ananya Sharma','ananya.sharma78@example.com','Yoga, Skincare',5000.00,'Mumbai','2025-03-06'),(79,'Saanvi Singh','saanvi.singh79@example.com','Stationery, Journaling',5000.00,'Kochi','2025-10-12'),(80,'Sai Shah','sai.shah80@example.com','Coffee, Reading',7500.00,'Jaipur','2024-06-29'),(81,'Rohan Kale','rohan.kale81@example.com','Anime, Collectibles',5000.00,'Chennai','2025-07-05'),(82,'Ishaan Deshmukh','ishaan.deshmukh82@example.com','Stationery, Journaling',5000.00,'Nagpur','2024-10-12'),(83,'Rahul Jadhav','rahul.jadhav83@example.com','Cricket, Sports',3000.00,'Hyderabad','2025-08-06'),(84,'Aarav More','aarav.more84@example.com','Cooking, Home decor',5000.00,'Nagpur','2024-11-28'),(85,'Diya Nair','diya.nair85@example.com','Art, Photography',10000.00,'Kochi','2024-12-14'),(86,'Rohan Bhosale','rohan.bhosale86@example.com','Gardening, Wellness',1500.00,'Mumbai','2024-01-11'),(87,'Ishaan Shah','ishaan.shah87@example.com','Gardening, Wellness',1500.00,'Kochi','2025-05-15'),(88,'Neha More','neha.more88@example.com','Anime, Collectibles',500.00,'Mumbai','2025-04-03'),(89,'Isha Verma','isha.verma89@example.com','Jewellery, Fashion',10000.00,'Hyderabad','2024-11-09'),(90,'Neha Bhosale','neha.bhosale90@example.com','Fashion, Beauty',3000.00,'Kochi','2025-06-27'),(91,'Riya Reddy','riya.reddy91@example.com','Coffee, Reading',5000.00,'Bengaluru','2024-12-26'),(92,'Kabir Nair','kabir.nair92@example.com','Tech gadgets, Gaming',1500.00,'Hyderabad','2024-08-24'),(93,'Arjun Bhosale','arjun.bhosale93@example.com','Fitness, Music',1500.00,'Kochi','2024-07-08'),(94,'Nisha Chavan','nisha.chavan94@example.com','Cricket, Sports',2000.00,'Mumbai','2025-06-21'),(95,'Krishna Iyer','krishna.iyer95@example.com','Fashion, Beauty',1000.00,'Bengaluru','2024-08-20'),(96,'Vivaan Patil','vivaan.patil96@example.com','Art, Photography',1000.00,'Jaipur','2025-07-20'),(97,'Rahul More','rahul.more97@example.com','Yoga, Skincare',500.00,'Ahmedabad','2024-04-15'),(98,'Kabir More','kabir.more98@example.com','Movies, Board games',2500.00,'Nashik','2025-05-05'),(99,'Vivaan Nair','vivaan.nair99@example.com','Tech gadgets, Gaming',800.00,'Delhi','2025-05-04'),(100,'Neha Deshmukh','neha.deshmukh100@example.com','Jewellery, Fashion',500.00,'Nashik','2025-08-13');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22 23:15:50
