-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: exampizzas
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Current Database: `exampizzas`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `exampizzas` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `exampizzas`;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Juan Pablo','San Miguel','4775896541'),(2,'Juan Luis','Leon 1','4772035265'),(3,'Miguel','Guanajuato','4778745875'),(4,'Hugo','La yesca','4778569636'),(5,'Daniel','Chapalita','4771202030'),(6,'Paco','Manzanares','4778558425'),(7,'Ivanna','La joya','4778582510'),(8,'Juan Pablo','Valle de Pita','4778595247'),(9,'Ernesto','Calle 16','47750790000'),(10,'aaa','aaaaa','weewe'),(11,'Juan PabloOOOOO','aaaaaAAA','4775079847'),(12,'Juan Pablo','josee','4772964789'),(13,'Luna','Valle de Sisal','2345678911'),(14,'AAAAA','AAAAAA','47858585858');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_pizza` int NOT NULL,
  `cantidad` int DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_pedido` (`id_pedido`),
  KEY `id_pizza` (`id_pizza`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_pizza`) REFERENCES `pizzas` (`id_pizza`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,1,1,2,120.00),(2,1,2,4,440.00),(3,2,3,2,200.00),(4,3,4,3,330.00),(5,4,5,2,200.00),(6,5,6,2,200.00),(7,6,7,5,500.00),(8,7,8,1,70.00),(9,7,9,1000,110000.00),(10,7,10,3,450.00),(11,8,11,5,350.00),(12,9,12,5,350.00),(13,9,13,5,500.00),(14,9,14,2,300.00),(15,9,15,1,50.00),(16,10,16,1,50.00),(17,10,17,2,260.00),(18,10,18,2,260.00),(19,11,19,5,500.00),(20,11,20,5,250.00),(21,12,21,6,300.00),(22,12,22,8,1120.00),(23,12,23,6,300.00),(24,13,24,5,350.00),(25,13,25,3,450.00),(26,14,26,4,200.00),(27,14,27,6,780.00),(28,14,28,1,70.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `fecha` date DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,1,'2026-01-28',560.00),(2,2,'2026-01-28',200.00),(3,3,'2026-01-28',330.00),(4,4,'2026-03-12',200.00),(5,5,'2026-02-20',200.00),(6,6,'2026-03-10',500.00),(7,7,'2026-05-12',110520.00),(8,8,'2000-02-12',350.00),(9,9,'2000-03-12',1200.00),(10,10,'2005-04-12',570.00),(11,11,'2000-02-01',750.00),(12,12,'2025-06-12',1720.00),(13,13,'2005-03-12',800.00),(14,14,'2005-04-13',1050.00);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pizzas`
--

DROP TABLE IF EXISTS `pizzas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pizzas` (
  `id_pizza` int NOT NULL AUTO_INCREMENT,
  `tamano` varchar(20) DEFAULT NULL,
  `ingredientes` varchar(200) DEFAULT NULL,
  `precio` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`id_pizza`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pizzas`
--

LOCK TABLES `pizzas` WRITE;
/*!40000 ALTER TABLE `pizzas` DISABLE KEYS */;
INSERT INTO `pizzas` VALUES (1,'Chica','Jamón, Piña',60.00),(2,'Mediana','Jamón, Piña, Champiñones',110.00),(3,'Mediana','Piña, Champiñones',100.00),(4,'Mediana','Jamón, Piña, Champiñones',110.00),(5,'Mediana','Piña, Champiñones',100.00),(6,'Mediana','Jamón, Champiñones',100.00),(7,'Mediana','Jamón, Champiñones',100.00),(8,'Chica','Jamón, Piña, Champiñones',70.00),(9,'Mediana','Jamón, Piña, Champiñones',110.00),(10,'Grande','Jamón, Piña, Champiñones',150.00),(11,'Chica','Jamón, Piña, Champiñones',70.00),(12,'Chica','Jamón, Piña, Champiñones',70.00),(13,'Mediana','Piña, Champiñones',100.00),(14,'Grande','Jamón, Piña, Champiñones',150.00),(15,'Chica','Jamón',50.00),(16,'Chica','Jamón',50.00),(17,'Grande','Piña',130.00),(18,'Grande','Piña',130.00),(19,'Mediana','Jamón, Piña',100.00),(20,'Chica','Jamón',50.00),(21,'Chica','Piña',50.00),(22,'Grande','Jamón, Piña',140.00),(23,'Chica','Champiñones',50.00),(24,'Chica','Jamón, Piña, Champiñones',70.00),(25,'Grande','Jamón, Piña, Champiñones',150.00),(26,'Chica','Jamón',50.00),(27,'Grande','Jamón',130.00),(28,'Chica','Jamón, Piña, Champiñones',70.00);
/*!40000 ALTER TABLE `pizzas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-16 16:13:35
