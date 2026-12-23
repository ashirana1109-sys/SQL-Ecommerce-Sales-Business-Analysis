CREATE DATABASE  IF NOT EXISTS `shopkart` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `shopkart`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: shopkart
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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `category_description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Electronics','Electronic devices and gadgets'),(2,'Fashion','Clothing and fashion accessories'),(3,'Home & Kitchen','Home appliances and kitchen products'),(4,'Beauty','Beauty and personal care products'),(5,'Sports','Sports and fitness products');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `registration_date` date DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Aarav','Sharma','aarav@gmail.com','9876543210','Delhi','Delhi','2025-01-10'),(2,'Priya','Verma','priya@gmail.com','9876543211','Mumbai','Maharashtra','2025-01-15'),(3,'Rahul','Singh','rahul@gmail.com','9876543212','Bangalore','Karnataka','2025-02-01'),(4,'Sneha','Gupta','sneha@gmail.com','9876543213','Pune','Maharashtra','2025-02-10'),(5,'Rohan','Mehta','rohan@gmail.com','9876543214','Hyderabad','Telangana','2025-03-05'),(6,'Ananya','Das','ananya@gmail.com','9876543215','Delhi','Delhi','2025-03-15'),(7,'Vikram','Patel','vikram@gmail.com','9876543216','Mumbai','Maharashtra','2025-04-01'),(8,'Neha','Kumar','neha@gmail.com','9876543217','Bangalore','Karnataka','2025-04-12'),(9,'Arjun','Reddy','arjun@gmail.com','9876543218','Hyderabad','Telangana','2025-05-01'),(10,'Isha','Malhotra','isha@gmail.com','9876543219','Pune','Maharashtra','2025-05-15'),(11,'Karan','Joshi','karan@gmail.com','9876543220','Delhi','Delhi','2025-06-01'),(12,'Meera','Shah','meera@gmail.com','9876543221','Mumbai','Maharashtra','2025-06-10'),(13,'Aditya','Nair','aditya@gmail.com','9876543222','Bangalore','Karnataka','2025-07-01'),(14,'Pooja','Yadav','pooja@gmail.com','9876543223','Hyderabad','Telangana','2025-07-15'),(15,'Kabir','Khan','kabir@gmail.com','9876543224','Pune','Maharashtra','2025-08-01');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_details` (
  `order_detail_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `discount` decimal(5,2) DEFAULT '0.00',
  PRIMARY KEY (`order_detail_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details`
--

LOCK TABLES `order_details` WRITE;
/*!40000 ALTER TABLE `order_details` DISABLE KEYS */;
INSERT INTO `order_details` VALUES (1,1,1,1,55000.00,0.00),(2,2,2,1,25000.00,0.00),(3,3,3,1,3000.00,0.00),(4,4,7,1,4000.00,0.00),(5,5,5,1,1200.00,0.00),(6,6,4,1,2500.00,0.00),(7,7,9,1,12000.00,0.00),(8,8,10,1,4500.00,0.00),(9,9,12,1,800.00,0.00),(10,10,3,1,3000.00,0.00),(11,11,1,1,55000.00,0.00),(12,12,2,1,25000.00,0.00),(13,13,8,1,3500.00,0.00),(14,14,14,1,1500.00,0.00),(15,15,15,1,900.00,0.00),(16,16,4,1,2500.00,0.00),(17,17,7,1,4000.00,0.00),(18,18,9,1,12000.00,0.00),(19,19,1,1,55000.00,0.00),(20,20,3,1,3000.00,0.00);
/*!40000 ALTER TABLE `order_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `order_date` date NOT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `order_status` varchar(30) DEFAULT 'Pending',
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'2025-01-05',55000.00,'Delivered'),(2,2,'2025-01-10',25000.00,'Delivered'),(3,3,'2025-01-15',3000.00,'Pending'),(4,4,'2025-02-02',4000.00,'Delivered'),(5,5,'2025-02-10',1200.00,'Cancelled'),(6,6,'2025-02-15',2500.00,'Delivered'),(7,7,'2025-03-01',12000.00,'Delivered'),(8,8,'2025-03-05',4500.00,'Pending'),(9,9,'2025-03-12',800.00,'Delivered'),(10,10,'2025-04-01',3000.00,'Delivered'),(11,11,'2025-04-10',55000.00,'Delivered'),(12,12,'2025-04-15',25000.00,'Cancelled'),(13,13,'2025-05-01',3500.00,'Delivered'),(14,14,'2025-05-10',1500.00,'Pending'),(15,15,'2025-05-15',900.00,'Delivered'),(16,1,'2025-06-01',2500.00,'Delivered'),(17,2,'2025-06-10',4000.00,'Delivered'),(18,3,'2025-06-15',12000.00,'Cancelled'),(19,4,'2025-07-01',55000.00,'Delivered'),(20,5,'2025-07-10',3000.00,'Pending');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(30) DEFAULT 'Pending',
  PRIMARY KEY (`payment_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'2025-01-05','UPI',55000.00,'Success'),(2,2,'2025-01-10','Credit Card',25000.00,'Success'),(3,3,'2025-01-15','Debit Card',3000.00,'Pending'),(4,4,'2025-02-02','UPI',4000.00,'Success'),(5,5,'2025-02-10','Net Banking',1200.00,'Refunded'),(6,6,'2025-02-15','Credit Card',2500.00,'Success'),(7,7,'2025-03-01','UPI',12000.00,'Success'),(8,8,'2025-03-05','Cash on Delivery',4500.00,'Pending'),(9,9,'2025-03-12','Debit Card',800.00,'Success'),(10,10,'2025-04-01','UPI',3000.00,'Success'),(11,11,'2025-04-10','Credit Card',55000.00,'Success'),(12,12,'2025-04-15','Net Banking',25000.00,'Refunded'),(13,13,'2025-05-01','UPI',3500.00,'Success'),(14,14,'2025-05-10','Cash on Delivery',1500.00,'Pending'),(15,15,'2025-05-15','Debit Card',900.00,'Success'),(16,16,'2025-06-01','UPI',2500.00,'Success'),(17,17,'2025-06-10','Credit Card',4000.00,'Success'),(18,18,'2025-06-15','Net Banking',12000.00,'Refunded'),(19,19,'2025-07-01','UPI',55000.00,'Success'),(20,20,'2025-07-10','Cash on Delivery',3000.00,'Pending');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `cost_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int DEFAULT '0',
  `product_status` varchar(20) DEFAULT 'Active',
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Laptop','Electronics','HP',55000.00,42000.00,25,'Active'),(2,'Smartphone','Electronics','Samsung',25000.00,19000.00,40,'Active'),(3,'Headphones','Electronics','Sony',3000.00,1800.00,60,'Active'),(4,'Smart Watch','Electronics','Boat',2500.00,1500.00,35,'Active'),(5,'T-Shirt','Fashion','Nike',1200.00,600.00,100,'Active'),(6,'Jeans','Fashion','Levis',2500.00,1400.00,50,'Active'),(7,'Shoes','Fashion','Adidas',4000.00,2500.00,45,'Active'),(8,'Mixer Grinder','Home & Kitchen','Philips',3500.00,2200.00,20,'Active'),(9,'Microwave','Home & Kitchen','LG',12000.00,9000.00,15,'Active'),(10,'Cookware Set','Home & Kitchen','Prestige',4500.00,2800.00,30,'Active'),(11,'Face Wash','Beauty','Nivea',250.00,120.00,100,'Active'),(12,'Perfume','Beauty','Fogg',800.00,400.00,70,'Active'),(13,'Cricket Bat','Sports','MRF',3000.00,1800.00,25,'Active'),(14,'Football','Sports','Nike',1500.00,900.00,40,'Active'),(15,'Yoga Mat','Sports','Boldfit',900.00,450.00,55,'Active');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23 13:24:08
