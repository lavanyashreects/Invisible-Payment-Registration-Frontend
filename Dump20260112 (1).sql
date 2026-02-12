-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: smartpay_db
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `biometrics`
--

DROP TABLE IF EXISTS `biometrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biometrics` (
  `biometric_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `fingerprint_hash` varchar(512) NOT NULL COMMENT 'SHA-512 hash of fingerprint template',
  `fingerprint_template` blob NOT NULL COMMENT 'Encrypted biometric template',
  `credential_id` varchar(255) DEFAULT NULL COMMENT 'WebAuthn credential ID',
  `public_key` blob,
  `device_type` varchar(100) DEFAULT NULL COMMENT 'Device used for enrollment (e.g., Android, Touch ID, USB Scanner)',
  `enrollment_method` varchar(50) DEFAULT NULL,
  `enrolled_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_verified_at` timestamp NULL DEFAULT NULL,
  `verification_count` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`biometric_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_credential_id` (`credential_id`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_device_type` (`device_type`),
  CONSTRAINT `biometrics_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Biometric authentication data';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biometrics`
--

LOCK TABLES `biometrics` WRITE;
/*!40000 ALTER TABLE `biometrics` DISABLE KEYS */;
INSERT INTO `biometrics` VALUES (18,23,'cd8e2929d269e5be13037b6aad3f89a03d987562d01e5308bf27b62ba5aba2c5','','LEdnKanvIAG7zqKh4pQTnJUexArCUNe1o5hqNTjWT7o=',_binary '0Y0*ÜH\Œ=*ÜH\Œ=B\0XD¨ÆZ~∂n\›-#_æì-hìgéî8Z:jAî=ÿê®\”8n¬ÄßO›ªÇT\¬b!¿\‘\Ì*(Mˆ˚ã\Ód\«ˆ8\\','Windows Hello','webauthn','2025-12-29 11:15:01','2026-01-09 01:57:07',11,1),(25,30,'5aca2d20b0266a5c7df900e0772c4dbbddc92941920d0b9048b116bf97a29d96','','zudXL9LUBR9WBtL9xYl2F60SjlfSgLIsunjIWGf0McU=',_binary '0Y0*ÜH\Œ=*ÜH\Œ=B\0TId3\÷\Îc≤M\n\Zú\"¯ö≤=yå)T\”%GH\n]˜	¥\÷m˚Úª\Îke\ÿﬁ≤†1\Á*Uˆ¬óÖ®G8§Szïã','Windows Hello','webauthn','2026-01-02 05:00:37','2026-01-11 11:24:00',130,1),(26,31,'befb5fc063527ab8a60bd657e9cc66753fa950e00adbf0890bcfbd0fe42c717a','','0AKe02wzVhGCDUy1zFv024371teRqOSKYUaxgYFP7ZA=',_binary '0Y0*ÜH\Œ=*ÜH\Œ=B\0¿Z4+\√an\‹\Ó¨_¨{\ﬂ\“^\‚∫i\Ë/>ù\‡?P\ÊVøÄ◊ëè\‰\Ê1ä¸2˝áC-!ˆîπB\‰˜\Z$à','Windows Hello','webauthn','2026-01-05 00:22:35','2026-01-12 01:55:30',177,1),(27,32,'4e9bd73f9c278f133d1e97e6bc2d05e0aa34d8803f9948dc657048bb7aacee55','','/n5f+G5jPFenXGL2nZcfzRzWKWAD7F9TtaraQ7CR8No=',_binary '0Y0*ÜH\Œ=*ÜH\Œ=B\0\\üA2Ω|WÚ∑<P≤±ØçhÖW\–#H\—\Ó…∞ç2/\Ê{\Â\»7ä¨e_Ö\„)Hü˛j\œDç=\ZÑπëv\œEPVgR\‘','Windows Hello','webauthn','2026-01-05 00:43:36','2026-01-12 00:48:10',34,1);
/*!40000 ALTER TABLE `biometrics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`cart_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_active` (`is_active`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='User shopping carts';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (19,23,'2026-01-02 05:54:08','2026-01-02 05:54:32',0),(22,30,'2026-01-03 05:33:25','2026-01-03 05:33:25',1),(23,31,'2026-01-05 06:01:40','2026-01-05 06:02:10',0),(24,32,'2026-01-05 06:17:20','2026-01-05 06:17:50',0),(25,32,'2026-01-05 06:29:10','2026-01-05 06:29:10',1),(26,31,'2026-01-05 11:18:29','2026-01-05 11:18:29',1);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `cart_item_id` bigint NOT NULL AUTO_INCREMENT,
  `cart_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_item_id`),
  KEY `idx_cart_id` (`cart_id`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_cart_items_cart_product` (`cart_id`,`product_id`),
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`cart_id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `cart_items_chk_1` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Cart item details';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES (25,25,1,1,120.00,120.00,'2026-01-05 06:29:10','2026-01-05 06:29:10'),(27,22,16,1,40.00,40.00,'2026-01-06 08:43:44','2026-01-06 17:40:12'),(40,22,1,1,2.45,2.45,'2026-01-10 06:22:42','2026-01-10 06:22:42'),(41,22,2,1,0.99,0.99,'2026-01-10 06:22:44','2026-01-10 06:22:44'),(42,22,3,1,3.99,3.99,'2026-01-10 06:22:44','2026-01-10 06:22:44'),(43,22,6,1,1.99,1.99,'2026-01-10 06:22:45','2026-01-10 06:22:45'),(47,26,1,8,2.45,19.60,'2026-01-11 16:48:17','2026-01-12 06:33:38'),(48,26,2,5,0.99,4.95,'2026-01-11 16:48:38','2026-01-12 07:15:17'),(49,26,6,18,1.99,35.82,'2026-01-11 16:52:15','2026-01-12 06:23:12'),(50,26,16,6,2.45,14.70,'2026-01-11 16:52:18','2026-01-12 06:35:37'),(51,26,11,4,3.89,15.56,'2026-01-11 16:52:31','2026-01-12 06:16:41'),(52,26,3,9,3.99,35.91,'2026-01-11 16:53:22','2026-01-12 07:15:37'),(53,25,6,1,1.99,1.99,'2026-01-12 06:18:18','2026-01-12 06:18:18');
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `description` text,
  `icon_url` varchar(255) DEFAULT NULL,
  `display_order` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`),
  KEY `idx_display_order` (`display_order`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Product categories';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Fruits','Fresh fruits and seasonal produce',NULL,1,1,'2025-12-08 09:33:23'),(2,'Vegetables','Fresh vegetables and greens',NULL,2,1,'2025-12-08 09:33:23'),(3,'Dairy','Milk, cheese, yogurt and dairy products',NULL,3,1,'2025-12-08 09:33:23'),(4,'Bakery','Bread, cakes, pastries and baked goods',NULL,4,1,'2025-12-08 09:33:23'),(5,'Beverages','Soft drinks, juices, tea, coffee',NULL,5,1,'2025-12-08 09:33:23'),(6,'Snacks','Chips, biscuits, namkeen and snacks',NULL,6,1,'2025-12-08 09:33:23'),(7,'Grocery','Rice, pulses, oil and staples',NULL,7,1,'2025-12-08 09:33:23'),(8,'Personal Care','Soaps, shampoos, cosmetics',NULL,8,1,'2025-12-08 09:33:23'),(9,'Household','Cleaning supplies and household items',NULL,9,1,'2025-12-08 09:33:23'),(10,'Frozen Foods','Frozen vegetables, ready-to-eat items',NULL,10,1,'2025-12-08 09:33:23');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `description` text,
  `mrp` decimal(10,2) NOT NULL COMMENT 'Maximum Retail Price',
  `selling_price` decimal(10,2) NOT NULL COMMENT 'Actual selling price',
  `discount_percentage` decimal(5,2) DEFAULT '0.00',
  `unit` varchar(20) DEFAULT 'piece',
  `weight` varchar(20) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `barcode` varchar(50) DEFAULT NULL,
  `stock_quantity` int DEFAULT '0',
  `min_stock_level` int DEFAULT '10' COMMENT 'Alert threshold for low stock',
  `is_available` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `category` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `barcode` (`barcode`),
  KEY `idx_category` (`category_id`),
  KEY `idx_availability` (`is_available`),
  KEY `idx_name` (`name`),
  KEY `idx_barcode` (`barcode`),
  KEY `idx_products_category_available` (`category_id`,`is_available`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `products_chk_1` CHECK ((`selling_price` <= `mrp`)),
  CONSTRAINT `products_chk_2` CHECK ((`stock_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Product catalog';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Fresh Apples','Farm Fresh',1,'Red delicious apples',3.00,2.45,0.00,'1 kg',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Fresh Apples.png','BAR001',0,10,1,'2026-01-08 14:50:53','2026-01-09 03:38:25',NULL,0.00),(2,'Bananas','Organic',1,'Ripe yellow bananas',1.20,0.99,0.00,'1 dozen',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Bananas.png','BAR002',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:52:09',NULL,0.00),(3,'Oranges','Citrus Fresh',1,'Juicy oranges',4.50,3.99,0.00,'1 kg',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Oranges.png','BAR003',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:52:09',NULL,0.00),(4,'Mangoes','Premium',1,'King of fruits',12.00,10.00,0.00,'1 dozen',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Mangoes.png','BAR004',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:52:09',NULL,0.00),(5,'Grapes','Green Valley',1,'Seedless green grapes',3.50,2.99,0.00,'500g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Grapes.png','BAR005',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:52:09',NULL,0.00),(6,'Tomatoes','Fresh Farm',2,'Fresh red tomatoes',2.50,1.99,0.00,'1 kg',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Tomatoes.png','BAR006',0,10,1,'2026-01-08 14:50:53','2026-01-09 04:07:07',NULL,0.00),(7,'Onions','Local',2,'Red onions',1.50,1.25,0.00,'1 kg',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Onions.png','BAR007',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:52:09',NULL,0.00),(8,'Potatoes','Farm Fresh',2,'Fresh potatoes',2.00,1.45,0.00,'1 kg',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Potatoes.png','BAR008',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:52:09',NULL,0.00),(9,'Carrots','Organic',2,'Fresh carrots',1.99,1.50,0.00,'500g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Carrots.png','BAR009',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(10,'Spinach','Green Leaf',2,'Fresh spinach leaves',1.50,1.20,0.00,'250g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Spinach.png','BAR010',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(11,'Full Cream Milk','Amul',3,'Fresh full cream milk',4.50,3.89,0.00,'1 liter',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Full Cream Milk.png','BAR011',0,10,1,'2026-01-08 14:50:53','2026-01-09 04:07:07',NULL,0.00),(12,'Paneer','Mother Dairy',3,'Fresh cottage cheese',5.50,4.95,0.00,'200g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Paneer.png','BAR012',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(13,'Curd','Nestle',3,'Fresh curd/yogurt',2.50,1.99,0.00,'400g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Curd.png','BAR013',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(14,'Butter','Amul',3,'Fresh butter',3.50,2.99,0.00,'100g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Butter.png','BAR014',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(15,'Cheese Slices','Britannia',3,'Processed cheese slices',6.00,5.50,0.00,'200g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Cheese Slices.png','BAR015',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(16,'White Bread','Britannia',4,'Fresh white bread',3.00,2.45,0.00,'400g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\White Bread.png','BAR016',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(17,'Brown Bread','Modern',4,'Whole wheat bread',3.50,2.99,0.00,'400g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Brown Bread.png','BAR017',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(18,'Butter Cookies','Parle',4,'Butter cookies',1.50,1.25,0.00,'200g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Butter Cookies.png','BAR018',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(19,'Cake Rusk','Britannia',4,'Crispy cake rusk',2.00,1.75,0.00,'200g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Cake Rusk.png','BAR019',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(20,'Chocolate Cake','Monginis',4,'Fresh chocolate cake',15.00,12.50,0.00,'500g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Chocolate Cake.png','BAR020',0,10,1,'2026-01-08 14:50:53','2026-01-09 06:56:55',NULL,0.00),(21,'Coca Cola','Coca Cola',5,'Carbonated soft drink',2.25,1.89,0.00,'750ml',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Coca Cola.png','BAR021',0,10,1,'2026-01-08 14:50:53','2026-01-09 07:00:16',NULL,0.00),(22,'Pepsi','Pepsi',5,'Carbonated soft drink',2.25,1.89,0.00,'750ml',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Pepsi.png','BAR022',0,10,1,'2026-01-08 14:50:53','2026-01-09 07:00:16',NULL,0.00),(23,'Orange Juice','Real',5,'Fresh orange juice',4.00,3.50,0.00,'1 liter',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Orange Juice.png','BAR023',0,10,1,'2026-01-08 14:50:53','2026-01-09 07:00:16',NULL,0.00),(24,'Green Tea','Lipton',5,'Green tea bags',6.00,5.50,0.00,'25 bags',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Green Tea.png','BAR024',0,10,1,'2026-01-08 14:50:53','2026-01-09 07:00:16',NULL,0.00),(25,'Coffee Powder','Nescafe',5,'Instant coffee',8.00,6.99,0.00,'50g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Coffee Powder.png','BAR025',0,10,1,'2026-01-08 14:50:53','2026-01-09 07:00:16',NULL,0.00),(26,'Lays Classic','Lays',6,'Potato chips',1.99,1.50,0.00,'50g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Lays Classic.png','BAR026',0,10,1,'2026-01-08 14:50:53','2026-01-09 07:00:16',NULL,0.00),(27,'Kurkure','Kurkure',6,'Masala munch snack',1.99,1.50,0.00,'50g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Kurkure.png','BAR027',0,10,1,'2026-01-08 14:50:53','2026-01-09 10:06:07',NULL,0.00),(28,'Parle-G Biscuits','Parle',6,'Glucose biscuits',0.99,0.75,0.00,'100g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Parle-G Biscuits.png','BAR028',0,10,1,'2026-01-08 14:50:53','2026-01-09 10:06:07',NULL,0.00),(29,'Good Day Biscuits','Britannia',6,'Butter cookies',1.50,1.20,0.00,'150g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Good Day Biscuits.png','BAR029',0,10,1,'2026-01-08 14:50:53','2026-01-09 10:06:07',NULL,0.00),(30,'Haldiram Namkeen','Haldiram',6,'Bhujia mix',1.99,1.50,0.00,'200g',NULL,'invisiblepayments_frontend-Dec05\\frontend\\public\\logo\\Haldiram Namkeen.png','BAR030',0,10,1,'2026-01-08 14:50:53','2026-01-09 10:06:07',NULL,0.00);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rfid_tags`
--

DROP TABLE IF EXISTS `rfid_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rfid_tags` (
  `rfid_id` bigint NOT NULL AUTO_INCREMENT,
  `rfid_tag` varchar(50) NOT NULL,
  `product_id` bigint NOT NULL,
  `assigned_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  `last_scanned_at` timestamp NULL DEFAULT NULL,
  `scan_count` int DEFAULT '0',
  PRIMARY KEY (`rfid_id`),
  UNIQUE KEY `rfid_tag` (`rfid_tag`),
  KEY `idx_rfid_tag` (`rfid_tag`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `rfid_tags_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='RFID tag assignments';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rfid_tags`
--

LOCK TABLES `rfid_tags` WRITE;
/*!40000 ALTER TABLE `rfid_tags` DISABLE KEYS */;
INSERT INTO `rfid_tags` VALUES (1,'RFID0001',1,'2026-01-08 14:50:53',1,NULL,0),(2,'RFID0002',2,'2026-01-08 14:50:53',1,NULL,0),(3,'RFID0003',3,'2026-01-08 14:50:53',1,NULL,0),(4,'RFID0004',4,'2026-01-08 14:50:53',1,NULL,0),(5,'RFID0005',5,'2026-01-08 14:50:53',1,NULL,0),(6,'RFID0006',6,'2026-01-08 14:50:53',1,NULL,0),(7,'RFID0007',7,'2026-01-08 14:50:53',1,NULL,0),(8,'RFID0008',8,'2026-01-08 14:50:53',1,NULL,0),(9,'RFID0009',9,'2026-01-08 14:50:53',1,NULL,0),(10,'RFID0010',10,'2026-01-08 14:50:53',1,NULL,0),(11,'RFID0011',11,'2026-01-08 14:50:53',1,NULL,0),(12,'RFID0012',12,'2026-01-08 14:50:53',1,NULL,0),(13,'RFID0013',13,'2026-01-08 14:50:53',1,NULL,0),(14,'RFID0014',14,'2026-01-08 14:50:53',1,NULL,0),(15,'RFID0015',15,'2026-01-08 14:50:53',1,NULL,0),(16,'RFID0016',16,'2026-01-08 14:50:53',1,NULL,0),(17,'RFID0017',17,'2026-01-08 14:50:53',1,NULL,0),(18,'RFID0018',18,'2026-01-08 14:50:53',1,NULL,0),(19,'RFID0019',19,'2026-01-08 14:50:53',1,NULL,0),(20,'RFID0020',20,'2026-01-08 14:50:53',1,NULL,0),(21,'RFID0021',21,'2026-01-08 14:50:53',1,NULL,0),(22,'RFID0022',22,'2026-01-08 14:50:53',1,NULL,0),(23,'RFID0023',23,'2026-01-08 14:50:53',1,NULL,0),(24,'RFID0024',24,'2026-01-08 14:50:53',1,NULL,0),(25,'RFID0025',25,'2026-01-08 14:50:53',1,NULL,0),(26,'RFID0026',26,'2026-01-08 14:50:53',1,NULL,0),(27,'RFID0027',27,'2026-01-08 14:50:53',1,NULL,0),(28,'RFID0028',28,'2026-01-08 14:50:53',1,NULL,0),(29,'RFID0029',29,'2026-01-08 14:50:53',1,NULL,0),(30,'RFID0030',30,'2026-01-08 14:50:53',1,NULL,0);
/*!40000 ALTER TABLE `rfid_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_logs`
--

DROP TABLE IF EXISTS `system_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_logs` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `log_level` enum('INFO','WARNING','ERROR','CRITICAL') DEFAULT 'INFO',
  `log_type` enum('AUTH','RFID_SCAN','PAYMENT','CART','SYSTEM') NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `message` text NOT NULL,
  `details` json DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `user_id` (`user_id`),
  KEY `idx_log_level` (`log_level`),
  KEY `idx_log_type` (`log_type`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `system_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='System audit logs';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_logs`
--

LOCK TABLES `system_logs` WRITE;
/*!40000 ALTER TABLE `system_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `system_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaction_items`
--

DROP TABLE IF EXISTS `transaction_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaction_items` (
  `transaction_item_id` bigint NOT NULL AUTO_INCREMENT,
  `transaction_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_brand` varchar(50) DEFAULT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `discount_per_item` decimal(10,2) DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`transaction_item_id`),
  KEY `product_id` (`product_id`),
  KEY `idx_transaction_id` (`transaction_id`),
  CONSTRAINT `transaction_items_ibfk_1` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Transaction line items';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaction_items`
--

LOCK TABLES `transaction_items` WRITE;
/*!40000 ALTER TABLE `transaction_items` DISABLE KEYS */;
INSERT INTO `transaction_items` VALUES (5,5,1,'Fresh Apples','Farm Fresh',2,120.00,0.00,240.00),(6,6,1,'Fresh Apples','Farm Fresh',1,120.00,0.00,120.00),(7,6,2,'Bananas','Organic',1,50.00,0.00,50.00);
/*!40000 ALTER TABLE `transaction_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` bigint NOT NULL AUTO_INCREMENT,
  `transaction_reference` varchar(50) NOT NULL,
  `user_id` bigint NOT NULL,
  `cart_id` bigint DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `discount_amount` decimal(10,2) DEFAULT '0.00',
  `tax_amount` decimal(10,2) DEFAULT '0.00',
  `final_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('WALLET','CARD','UPI','CASH') DEFAULT 'WALLET',
  `payment_status` enum('PENDING','SUCCESS','FAILED','REFUNDED') DEFAULT 'PENDING',
  `wallet_balance_before` decimal(10,2) DEFAULT NULL,
  `wallet_balance_after` decimal(10,2) DEFAULT NULL,
  `transaction_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `items_count` int DEFAULT NULL,
  `remarks` text,
  PRIMARY KEY (`transaction_id`),
  UNIQUE KEY `transaction_reference` (`transaction_reference`),
  KEY `cart_id` (`cart_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_transaction_ref` (`transaction_reference`),
  KEY `idx_status` (`payment_status`),
  KEY `idx_date` (`transaction_date`),
  KEY `idx_transactions_user_date` (`user_id`,`transaction_date`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`cart_id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Payment transactions';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (5,'TXN1767592930523',31,23,240.00,0.00,0.00,240.00,'WALLET','SUCCESS',5400.00,5160.00,'2026-01-05 06:02:10',1,NULL),(6,'TXN1767593870024',32,24,170.00,0.00,0.00,170.00,'WALLET','SUCCESS',3300.00,3130.00,'2026-01-05 06:17:50',2,NULL);
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `biometric_enabled` tinyint(1) DEFAULT '0',
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` varchar(20) DEFAULT NULL,
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email` (`email`),
  KEY `idx_status` (`status`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='User account information';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (23,'Akhil Sunkara','sunkaraakhil@gmail.com','9347627380',1,1,'2025-12-29 11:15:01','2025-12-29 11:15:01','ACTIVE',NULL),(30,'vinodh','vinodhg278@gmail.com','7795234766',1,1,'2026-01-02 05:00:37','2026-01-02 05:00:37','ACTIVE',NULL),(31,'kasu siri','sirikasu@gmail.com','7995234677',1,1,'2026-01-05 00:22:35','2026-01-05 00:22:35','ACTIVE',NULL),(32,'Akash r','akashpremr@gmail.com','9603008880',1,1,'2026-01-05 00:43:36','2026-01-05 00:43:36','ACTIVE',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_cart_summary`
--

DROP TABLE IF EXISTS `vw_cart_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_cart_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_cart_summary` AS SELECT 
 1 AS `cart_id`,
 1 AS `user_id`,
 1 AS `user_name`,
 1 AS `email`,
 1 AS `items_count`,
 1 AS `cart_total`,
 1 AS `last_updated`,
 1 AS `is_active`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_products_full`
--

DROP TABLE IF EXISTS `vw_products_full`;
/*!50001 DROP VIEW IF EXISTS `vw_products_full`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_products_full` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `brand`,
 1 AS `category_name`,
 1 AS `description`,
 1 AS `mrp`,
 1 AS `selling_price`,
 1 AS `discount_percentage`,
 1 AS `unit`,
 1 AS `stock_quantity`,
 1 AS `is_available`,
 1 AS `rfid_tag`,
 1 AS `barcode`,
 1 AS `image_url`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_users_wallet`
--

DROP TABLE IF EXISTS `vw_users_wallet`;
/*!50001 DROP VIEW IF EXISTS `vw_users_wallet`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_users_wallet` AS SELECT 
 1 AS `user_id`,
 1 AS `name`,
 1 AS `email`,
 1 AS `phone`,
 1 AS `biometric_enabled`,
 1 AS `status`,
 1 AS `created_at`,
 1 AS `last_login`,
 1 AS `wallet_balance`,
 1 AS `currency`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `wallet`
--

DROP TABLE IF EXISTS `wallet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet` (
  `wallet_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `balance` decimal(15,2) DEFAULT NULL,
  `currency` varchar(3) DEFAULT 'INR',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`wallet_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `wallet_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `wallet_chk_1` CHECK ((`balance` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='User digital wallets';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet`
--

LOCK TABLES `wallet` WRITE;
/*!40000 ALTER TABLE `wallet` DISABLE KEYS */;
INSERT INTO `wallet` VALUES (26,30,1.00,'USD','2026-01-02 05:00:37','2026-01-09 07:38:14'),(27,31,500.00,'USD','2026-01-05 00:22:35','2026-01-12 06:22:22'),(28,32,100.00,'USD','2026-01-05 00:43:36','2026-01-08 14:50:53');
/*!40000 ALTER TABLE `wallet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallet_transactions`
--

DROP TABLE IF EXISTS `wallet_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet_transactions` (
  `wallet_transaction_id` bigint NOT NULL AUTO_INCREMENT,
  `wallet_id` bigint NOT NULL,
  `transaction_type` enum('CREDIT','DEBIT','REFUND') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `balance_before` decimal(10,2) NOT NULL,
  `balance_after` decimal(10,2) NOT NULL,
  `reference_id` varchar(50) DEFAULT NULL,
  `reference_type` enum('PURCHASE','TOPUP','REFUND','ADJUSTMENT') DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`wallet_transaction_id`),
  KEY `idx_wallet_id` (`wallet_id`),
  KEY `idx_transaction_type` (`transaction_type`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_wallet_trans_wallet_type` (`wallet_id`,`transaction_type`),
  CONSTRAINT `FK8seu7b87ifqi09ghhssusmb0x` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`wallet_id`),
  CONSTRAINT `wallet_transactions_ibfk_1` FOREIGN KEY (`wallet_id`) REFERENCES `wallet` (`wallet_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Wallet transaction history';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet_transactions`
--

LOCK TABLES `wallet_transactions` WRITE;
/*!40000 ALTER TABLE `wallet_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `wallet_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallets`
--

DROP TABLE IF EXISTS `wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallets` (
  `wallet_id` bigint NOT NULL AUTO_INCREMENT,
  `balance` decimal(15,2) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `currency` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`wallet_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallets`
--

LOCK TABLES `wallets` WRITE;
/*!40000 ALTER TABLE `wallets` DISABLE KEYS */;
INSERT INTO `wallets` VALUES (1,500.00,'2025-12-25 19:41:13.573405','INR','2025-12-25 19:41:13.573405',22);
/*!40000 ALTER TABLE `wallets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `vw_cart_summary`
--

/*!50001 DROP VIEW IF EXISTS `vw_cart_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_cart_summary` AS select `c`.`cart_id` AS `cart_id`,`c`.`user_id` AS `user_id`,`u`.`name` AS `user_name`,`u`.`email` AS `email`,count(`ci`.`cart_item_id`) AS `items_count`,coalesce(sum(`ci`.`subtotal`),0) AS `cart_total`,`c`.`updated_at` AS `last_updated`,`c`.`is_active` AS `is_active` from ((`cart` `c` join `users` `u` on((`c`.`user_id` = `u`.`user_id`))) left join `cart_items` `ci` on((`c`.`cart_id` = `ci`.`cart_id`))) group by `c`.`cart_id`,`c`.`user_id`,`u`.`name`,`u`.`email`,`c`.`updated_at`,`c`.`is_active` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_products_full`
--

/*!50001 DROP VIEW IF EXISTS `vw_products_full`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_products_full` AS select `p`.`product_id` AS `product_id`,`p`.`name` AS `product_name`,`p`.`brand` AS `brand`,`c`.`category_name` AS `category_name`,`p`.`description` AS `description`,`p`.`mrp` AS `mrp`,`p`.`selling_price` AS `selling_price`,`p`.`discount_percentage` AS `discount_percentage`,`p`.`unit` AS `unit`,`p`.`stock_quantity` AS `stock_quantity`,`p`.`is_available` AS `is_available`,`r`.`rfid_tag` AS `rfid_tag`,`p`.`barcode` AS `barcode`,`p`.`image_url` AS `image_url` from ((`products` `p` left join `categories` `c` on((`p`.`category_id` = `c`.`category_id`))) left join `rfid_tags` `r` on((`p`.`product_id` = `r`.`product_id`))) where ((`p`.`is_available` = true) and (`r`.`is_active` = true)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_users_wallet`
--

/*!50001 DROP VIEW IF EXISTS `vw_users_wallet`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_users_wallet` AS select `u`.`user_id` AS `user_id`,`u`.`name` AS `name`,`u`.`email` AS `email`,`u`.`phone` AS `phone`,`u`.`biometric_enabled` AS `biometric_enabled`,`u`.`status` AS `status`,`u`.`created_at` AS `created_at`,`u`.`last_login` AS `last_login`,`w`.`balance` AS `wallet_balance`,`w`.`currency` AS `currency` from (`users` `u` left join `wallet` `w` on((`u`.`user_id` = `w`.`user_id`))) */;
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

-- Dump completed on 2026-01-12 13:42:48
