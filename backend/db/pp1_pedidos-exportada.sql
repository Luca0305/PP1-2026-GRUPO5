/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: pp1_pedidos
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `pp1_pedidos`
--

/*!40000 DROP DATABASE IF EXISTS `pp1_pedidos`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `pp1_pedidos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `pp1_pedidos`;

--
-- Table structure for table `asistencia`
--

DROP TABLE IF EXISTS `asistencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `asistencia` (
  `id_asistencia` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_usuario` bigint(20) NOT NULL,
  `fecha` date NOT NULL,
  `asiste` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_asistencia`),
  UNIQUE KEY `uk_asistencia_usuario_fecha` (`id_usuario`,`fecha`),
  CONSTRAINT `fk_asistencia_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=170 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asistencia`
--

LOCK TABLES `asistencia` WRITE;
/*!40000 ALTER TABLE `asistencia` DISABLE KEYS */;
INSERT INTO `asistencia` VALUES
(1,2,'2026-10-26',1),
(2,2,'2026-10-27',1),
(3,2,'2026-10-28',1),
(4,2,'2026-10-29',1),
(5,3,'2026-10-26',1),
(6,3,'2026-10-27',0),
(7,3,'2026-10-28',1),
(8,3,'2026-10-29',1),
(9,4,'2026-10-26',1),
(10,4,'2026-10-27',1),
(11,4,'2026-10-28',0),
(12,4,'2026-10-29',0),
(13,5,'2026-10-26',0),
(14,5,'2026-10-27',1),
(15,5,'2026-10-28',1),
(16,5,'2026-10-29',1),
(17,3,'2026-11-11',1),
(18,3,'2026-11-12',0),
(19,3,'2026-11-13',1),
(20,4,'2026-11-11',1),
(21,4,'2026-11-12',1),
(22,4,'2026-11-13',1),
(23,5,'2026-11-11',1),
(24,5,'2026-11-12',1),
(25,5,'2026-11-13',1),
(26,6,'2026-11-11',1),
(27,6,'2026-11-12',1),
(28,6,'2026-11-13',0),
(29,7,'2026-11-11',1),
(30,7,'2026-11-12',1),
(31,7,'2026-11-13',1),
(32,8,'2026-11-11',0),
(33,8,'2026-11-12',1),
(34,8,'2026-11-13',1),
(35,9,'2026-11-11',1),
(36,9,'2026-11-12',1),
(37,9,'2026-11-13',1),
(38,10,'2026-11-11',1),
(39,10,'2026-11-12',1),
(40,10,'2026-11-13',1),
(41,11,'2026-11-11',1),
(42,11,'2026-11-12',1),
(43,11,'2026-11-13',1),
(44,3,'2026-11-16',1),
(45,3,'2026-11-17',1),
(46,3,'2026-11-18',1),
(47,3,'2026-11-19',1),
(48,4,'2026-11-16',1),
(49,4,'2026-11-17',0),
(50,4,'2026-11-18',1),
(51,4,'2026-11-19',1),
(52,5,'2026-11-16',0),
(53,5,'2026-11-17',1),
(54,5,'2026-11-18',1),
(55,5,'2026-11-19',1),
(56,6,'2026-11-16',1),
(57,6,'2026-11-17',1),
(58,6,'2026-11-18',1),
(59,6,'2026-11-19',1),
(60,7,'2026-11-16',1),
(61,7,'2026-11-17',1),
(62,7,'2026-11-18',0),
(63,7,'2026-11-19',1),
(64,8,'2026-11-16',1),
(65,8,'2026-11-17',1),
(66,8,'2026-11-18',1),
(67,8,'2026-11-19',0),
(68,9,'2026-11-16',1),
(69,9,'2026-11-17',1),
(70,9,'2026-11-18',1),
(71,9,'2026-11-19',1),
(72,10,'2026-11-16',1),
(73,10,'2026-11-17',1),
(74,10,'2026-11-18',1),
(75,10,'2026-11-19',1),
(76,11,'2026-11-16',1),
(77,11,'2026-11-17',0),
(78,11,'2026-11-18',1),
(79,11,'2026-11-19',1),
(80,3,'2026-11-23',1),
(81,3,'2026-11-24',0),
(82,3,'2026-11-25',1),
(83,3,'2026-11-26',1),
(84,3,'2026-11-27',1),
(85,4,'2026-11-23',1),
(86,4,'2026-11-24',1),
(87,4,'2026-11-25',1),
(88,4,'2026-11-26',1),
(89,4,'2026-11-27',1),
(90,5,'2026-11-23',1),
(91,5,'2026-11-24',1),
(92,5,'2026-11-25',0),
(93,5,'2026-11-26',1),
(94,5,'2026-11-27',1),
(95,6,'2026-11-23',1),
(96,6,'2026-11-24',1),
(97,6,'2026-11-25',1),
(98,6,'2026-11-26',1),
(99,6,'2026-11-27',0),
(100,7,'2026-11-23',1),
(101,7,'2026-11-24',1),
(102,7,'2026-11-25',1),
(103,7,'2026-11-26',1),
(104,7,'2026-11-27',1),
(105,8,'2026-11-23',1),
(106,8,'2026-11-24',1),
(107,8,'2026-11-25',1),
(108,8,'2026-11-26',0),
(109,8,'2026-11-27',1),
(110,9,'2026-11-23',1),
(111,9,'2026-11-24',1),
(112,9,'2026-11-25',1),
(113,9,'2026-11-26',1),
(114,9,'2026-11-27',1),
(115,10,'2026-11-23',0),
(116,10,'2026-11-24',1),
(117,10,'2026-11-25',1),
(118,10,'2026-11-26',1),
(119,10,'2026-11-27',1),
(120,11,'2026-11-23',1),
(121,11,'2026-11-24',1),
(122,11,'2026-11-25',1),
(123,11,'2026-11-26',1),
(124,11,'2026-11-27',1),
(125,3,'2026-11-30',1),
(126,4,'2026-11-30',1),
(127,5,'2026-11-30',1),
(128,6,'2026-11-30',1),
(129,7,'2026-11-30',1),
(130,8,'2026-11-30',1),
(131,9,'2026-11-30',1),
(132,10,'2026-11-30',1),
(133,11,'2026-11-30',0),
(134,3,'2026-12-01',1),
(135,3,'2026-12-02',1),
(136,3,'2026-12-03',0),
(137,3,'2026-12-04',1),
(138,4,'2026-12-01',1),
(139,4,'2026-12-02',1),
(140,4,'2026-12-03',1),
(141,4,'2026-12-04',1),
(142,5,'2026-12-01',1),
(143,5,'2026-12-02',0),
(144,5,'2026-12-03',1),
(145,5,'2026-12-04',1),
(146,6,'2026-12-01',1),
(147,6,'2026-12-02',1),
(148,6,'2026-12-03',1),
(149,6,'2026-12-04',0),
(150,7,'2026-12-01',1),
(151,7,'2026-12-02',1),
(152,7,'2026-12-03',1),
(153,7,'2026-12-04',1),
(154,8,'2026-12-01',0),
(155,8,'2026-12-02',1),
(156,8,'2026-12-03',1),
(157,8,'2026-12-04',1),
(158,9,'2026-12-01',1),
(159,9,'2026-12-02',1),
(160,9,'2026-12-03',1),
(161,9,'2026-12-04',1),
(162,10,'2026-12-01',1),
(163,10,'2026-12-02',1),
(164,10,'2026-12-03',0),
(165,10,'2026-12-04',1),
(166,11,'2026-12-01',1),
(167,11,'2026-12-02',1),
(168,11,'2026-12-03',1),
(169,11,'2026-12-04',1);
/*!40000 ALTER TABLE `asistencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dia_no_laborable`
--

DROP TABLE IF EXISTS `dia_no_laborable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dia_no_laborable` (
  `id_dia_no_laborable` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `motivo` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`id_dia_no_laborable`),
  UNIQUE KEY `uk_dia_no_laborable_fecha` (`fecha`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dia_no_laborable`
--

LOCK TABLES `dia_no_laborable` WRITE;
/*!40000 ALTER TABLE `dia_no_laborable` DISABLE KEYS */;
INSERT INTO `dia_no_laborable` VALUES
(1,'2026-10-30','Cierre por inventario'),
(2,'2026-11-20','Día de la Soberanía Nacional'),
(3,'2026-12-08','Inmaculada Concepción de María');
/*!40000 ALTER TABLE `dia_no_laborable` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_dia`
--

DROP TABLE IF EXISTS `menu_dia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_dia` (
  `id_menu_dia` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `publicado` tinyint(1) NOT NULL,
  `id_usuario_creador` bigint(20) NOT NULL,
  PRIMARY KEY (`id_menu_dia`),
  UNIQUE KEY `uk_menu_dia_fecha` (`fecha`),
  KEY `fk_menu_dia_usuario` (`id_usuario_creador`),
  CONSTRAINT `fk_menu_dia_usuario` FOREIGN KEY (`id_usuario_creador`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_dia`
--

LOCK TABLES `menu_dia` WRITE;
/*!40000 ALTER TABLE `menu_dia` DISABLE KEYS */;
INSERT INTO `menu_dia` VALUES
(1,'2026-10-26','Menú del lunes',1,1),
(2,'2026-10-27','Menú del martes',1,1),
(3,'2026-10-28','Menú del miércoles',1,1),
(4,'2026-10-29','Menú del jueves',1,1),
(5,'2026-11-02','Menú del lunes (borrador)',0,1),
(6,'2026-11-11','Menú del miércoles',1,1),
(7,'2026-11-12','Menú del jueves',1,1),
(8,'2026-11-13','Menú del viernes',1,1),
(9,'2026-11-16','Menú del lunes',1,1),
(10,'2026-11-17','Menú del martes',1,1),
(11,'2026-11-18','Menú del miércoles',1,1),
(12,'2026-11-19','Menú del jueves',1,1),
(13,'2026-11-23','Menú del lunes',1,1),
(14,'2026-11-24','Menú del martes',1,1),
(15,'2026-11-25','Menú del miércoles',1,1),
(16,'2026-11-26','Menú del jueves',1,1),
(17,'2026-11-27','Menú del viernes',1,1),
(18,'2026-11-30','Menú del lunes',1,1),
(19,'2026-12-01','Menú del martes',1,1),
(20,'2026-12-02','Menú del miércoles',1,1),
(21,'2026-12-03','Menú del jueves',1,1),
(22,'2026-12-04','Menú del viernes',1,1);
/*!40000 ALTER TABLE `menu_dia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_plato`
--

DROP TABLE IF EXISTS `menu_plato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_plato` (
  `id_menu_plato` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_menu_dia` bigint(20) NOT NULL,
  `id_plato` bigint(20) NOT NULL,
  `stock_disponible` int(11) NOT NULL,
  PRIMARY KEY (`id_menu_plato`),
  KEY `fk_menu_plato_menu_dia` (`id_menu_dia`),
  KEY `fk_menu_plato_plato` (`id_plato`),
  CONSTRAINT `fk_menu_plato_menu_dia` FOREIGN KEY (`id_menu_dia`) REFERENCES `menu_dia` (`id_menu_dia`),
  CONSTRAINT `fk_menu_plato_plato` FOREIGN KEY (`id_plato`) REFERENCES `plato` (`id_plato`)
) ENGINE=InnoDB AUTO_INCREMENT=338 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_plato`
--

LOCK TABLES `menu_plato` WRITE;
/*!40000 ALTER TABLE `menu_plato` DISABLE KEYS */;
INSERT INTO `menu_plato` VALUES
(1,1,1,20),
(2,1,2,15),
(3,1,3,10),
(4,2,4,20),
(5,2,5,15),
(6,2,6,10),
(7,3,1,20),
(8,3,6,12),
(9,3,3,10),
(10,4,5,20),
(11,4,2,15),
(12,4,4,12),
(13,5,1,20),
(14,5,2,15),
(15,6,1,30),
(16,6,4,25),
(17,6,13,20),
(18,6,5,15),
(19,6,17,30),
(20,6,23,25),
(21,6,24,20),
(22,6,2,15),
(23,6,6,30),
(24,6,34,25),
(25,6,3,20),
(26,6,42,15),
(27,7,7,25),
(28,7,8,20),
(29,7,14,15),
(30,7,18,30),
(31,7,19,25),
(32,7,25,20),
(33,7,26,15),
(34,7,29,30),
(35,7,30,25),
(36,7,35,20),
(37,7,38,15),
(38,7,43,30),
(39,8,9,20),
(40,8,10,15),
(41,8,15,30),
(42,8,20,25),
(43,8,21,20),
(44,8,27,15),
(45,8,28,30),
(46,8,31,25),
(47,8,32,20),
(48,8,36,15),
(49,8,39,30),
(50,8,44,25),
(51,9,11,15),
(52,9,12,30),
(53,9,16,25),
(54,9,22,20),
(55,9,5,15),
(56,9,23,30),
(57,9,24,25),
(58,9,33,20),
(59,9,2,15),
(60,9,37,30),
(61,9,40,25),
(62,9,42,20),
(63,10,1,30),
(64,10,4,25),
(65,10,13,20),
(66,10,17,15),
(67,10,18,30),
(68,10,25,25),
(69,10,26,20),
(70,10,6,15),
(71,10,29,30),
(72,10,34,25),
(73,10,41,20),
(74,10,43,15),
(75,11,7,25),
(76,11,8,20),
(77,11,14,15),
(78,11,19,30),
(79,11,20,25),
(80,11,27,20),
(81,11,28,15),
(82,11,30,30),
(83,11,31,25),
(84,11,35,20),
(85,11,3,15),
(86,11,44,30),
(87,12,9,20),
(88,12,10,15),
(89,12,15,30),
(90,12,21,25),
(91,12,22,20),
(92,12,23,15),
(93,12,24,30),
(94,12,32,25),
(95,12,33,20),
(96,12,36,15),
(97,12,38,30),
(98,12,42,25),
(99,13,11,15),
(100,13,12,30),
(101,13,16,25),
(102,13,5,20),
(103,13,17,15),
(104,13,25,30),
(105,13,26,25),
(106,13,2,20),
(107,13,6,15),
(108,13,37,30),
(109,13,39,25),
(110,13,43,20),
(111,14,1,30),
(112,14,4,25),
(113,14,13,20),
(114,14,18,15),
(115,14,19,30),
(116,14,27,25),
(117,14,28,20),
(118,14,29,15),
(119,14,30,30),
(120,14,34,25),
(121,14,40,20),
(122,14,44,15),
(123,15,7,25),
(124,15,8,20),
(125,15,14,15),
(126,15,20,30),
(127,15,21,25),
(128,15,23,20),
(129,15,24,15),
(130,15,31,30),
(131,15,32,25),
(132,15,35,20),
(133,15,41,15),
(134,15,42,30),
(135,16,9,20),
(136,16,10,15),
(137,16,15,30),
(138,16,22,25),
(139,16,5,20),
(140,16,25,15),
(141,16,26,30),
(142,16,33,25),
(143,16,2,20),
(144,16,36,15),
(145,16,3,30),
(146,16,43,25),
(147,17,11,15),
(148,17,12,30),
(149,17,16,25),
(150,17,17,20),
(151,17,18,15),
(152,17,27,30),
(153,17,28,25),
(154,17,6,20),
(155,17,29,15),
(156,17,37,30),
(157,17,38,25),
(158,17,44,20),
(159,18,1,30),
(160,18,4,25),
(161,18,13,20),
(162,18,19,15),
(163,18,20,30),
(164,18,23,25),
(165,18,24,20),
(166,18,30,15),
(167,18,31,30),
(168,18,34,25),
(169,18,39,20),
(170,18,42,15),
(270,19,1,30),
(271,19,9,25),
(272,19,13,20),
(273,19,18,15),
(274,19,20,30),
(275,19,23,25),
(276,19,25,20),
(277,19,2,15),
(278,19,32,30),
(279,19,34,25),
(280,19,3,20),
(281,19,44,15),
(282,20,7,30),
(283,20,11,25),
(284,20,16,20),
(285,20,17,15),
(286,20,21,30),
(287,20,24,25),
(288,20,27,20),
(289,20,29,15),
(290,20,6,30),
(291,20,36,25),
(292,20,39,20),
(293,20,43,15),
(294,21,4,30),
(295,21,10,25),
(296,21,14,20),
(297,21,5,15),
(298,21,19,30),
(299,21,26,25),
(300,21,28,20),
(301,21,30,15),
(302,21,31,30),
(303,21,35,25),
(304,21,40,20),
(305,21,42,15),
(306,22,1,30),
(307,22,12,25),
(308,22,15,20),
(309,22,22,15),
(310,22,18,30),
(311,22,23,25),
(312,22,25,20),
(313,22,33,15),
(314,22,2,30),
(315,22,37,25),
(316,22,41,20),
(317,22,44,15),
(333,20,45,40),
(334,21,46,20),
(335,22,46,20),
(337,20,47,12);
/*!40000 ALTER TABLE `menu_plato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificacion`
--

DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id_notificacion` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_usuario` bigint(20) NOT NULL,
  `fecha_envio` datetime NOT NULL,
  `asunto` varchar(150) DEFAULT NULL,
  `mensaje` text DEFAULT NULL,
  PRIMARY KEY (`id_notificacion`),
  KEY `fk_notificacion_usuario` (`id_usuario`),
  CONSTRAINT `fk_notificacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacion`
--

LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
INSERT INTO `notificacion` VALUES
(1,2,'2026-10-22 10:15:00','Pedido confirmado','Tu pedido de la semana del 26/10 quedó confirmado.');
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_usuario` bigint(20) NOT NULL,
  `fecha_pedido` date NOT NULL,
  `estado` varchar(20) NOT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `fk_pedido_usuario` (`id_usuario`),
  CONSTRAINT `fk_pedido_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `ck_pedido_estado` CHECK (`estado` in ('BORRADOR','CONFIRMADO','CANCELADO'))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES
(1,2,'2026-10-22','CONFIRMADO'),
(2,3,'2026-10-22','CONFIRMADO'),
(3,4,'2026-10-23','BORRADOR'),
(4,5,'2026-10-23','CONFIRMADO'),
(5,3,'2026-11-10','CONFIRMADO'),
(6,4,'2026-11-10','CONFIRMADO'),
(7,5,'2026-11-10','CONFIRMADO'),
(8,6,'2026-11-10','CONFIRMADO'),
(9,7,'2026-11-10','CONFIRMADO'),
(10,8,'2026-11-10','CONFIRMADO'),
(11,9,'2026-11-10','CONFIRMADO'),
(12,10,'2026-11-10','CONFIRMADO'),
(13,11,'2026-11-10','CONFIRMADO'),
(14,3,'2026-11-13','CONFIRMADO'),
(15,4,'2026-11-13','CONFIRMADO'),
(16,5,'2026-11-13','CONFIRMADO'),
(17,6,'2026-11-13','CONFIRMADO'),
(18,7,'2026-11-13','CONFIRMADO'),
(19,8,'2026-11-13','CONFIRMADO'),
(20,9,'2026-11-13','CONFIRMADO'),
(21,10,'2026-11-13','CONFIRMADO'),
(22,11,'2026-11-13','CONFIRMADO'),
(23,3,'2026-11-19','CONFIRMADO'),
(24,4,'2026-11-19','BORRADOR'),
(25,5,'2026-11-19','CONFIRMADO'),
(26,6,'2026-11-19','CONFIRMADO'),
(27,7,'2026-11-19','CONFIRMADO'),
(28,8,'2026-11-19','CONFIRMADO'),
(29,9,'2026-11-19','CONFIRMADO'),
(30,10,'2026-11-19','CONFIRMADO'),
(31,11,'2026-11-19','BORRADOR'),
(32,3,'2026-11-27','CONFIRMADO'),
(33,4,'2026-11-27','CONFIRMADO'),
(34,5,'2026-11-27','CONFIRMADO'),
(35,6,'2026-11-27','CONFIRMADO'),
(36,7,'2026-11-27','CONFIRMADO'),
(37,8,'2026-11-27','CONFIRMADO'),
(38,9,'2026-11-27','CONFIRMADO'),
(39,10,'2026-11-27','CONFIRMADO'),
(40,11,'2026-11-27','CONFIRMADO');
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido_dia`
--

DROP TABLE IF EXISTS `pedido_dia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_dia` (
  `id_pedido_dia` bigint(20) NOT NULL AUTO_INCREMENT,
  `id_pedido` bigint(20) NOT NULL,
  `id_menu_dia` bigint(20) NOT NULL,
  `id_plato` bigint(20) NOT NULL,
  `fecha_entrega` date NOT NULL,
  `comentario` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_pedido_dia`),
  UNIQUE KEY `uk_pedido_dia_pedido_menu_dia` (`id_pedido`,`id_menu_dia`),
  KEY `fk_pedido_dia_menu_dia` (`id_menu_dia`),
  KEY `fk_pedido_dia_plato` (`id_plato`),
  CONSTRAINT `fk_pedido_dia_menu_dia` FOREIGN KEY (`id_menu_dia`) REFERENCES `menu_dia` (`id_menu_dia`),
  CONSTRAINT `fk_pedido_dia_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `fk_pedido_dia_plato` FOREIGN KEY (`id_plato`) REFERENCES `plato` (`id_plato`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_dia`
--

LOCK TABLES `pedido_dia` WRITE;
/*!40000 ALTER TABLE `pedido_dia` DISABLE KEYS */;
INSERT INTO `pedido_dia` VALUES
(1,1,1,1,'2026-10-26','Sin sal en el puré'),
(2,1,2,4,'2026-10-27',NULL),
(3,1,3,1,'2026-10-28',NULL),
(4,1,4,5,'2026-10-29',NULL),
(5,2,1,2,'2026-10-26',NULL),
(6,2,3,6,'2026-10-28','Sin picante'),
(7,2,4,2,'2026-10-29',NULL),
(8,3,1,1,'2026-10-26',NULL),
(9,3,2,5,'2026-10-27','Queso rallado aparte'),
(10,4,2,4,'2026-10-27',NULL),
(11,4,3,1,'2026-10-28',NULL),
(12,4,4,5,'2026-10-29','Porción chica'),
(13,5,6,1,'2026-11-11',NULL),
(14,5,8,15,'2026-11-13',NULL),
(15,6,6,4,'2026-11-11','Sin cebolla'),
(16,6,7,14,'2026-11-12',NULL),
(17,6,8,21,'2026-11-13',NULL),
(18,7,6,13,'2026-11-11',NULL),
(19,7,7,19,'2026-11-12',NULL),
(20,7,8,32,'2026-11-13',NULL),
(21,8,6,17,'2026-11-11',NULL),
(22,8,7,30,'2026-11-12',NULL),
(23,9,6,6,'2026-11-11',NULL),
(24,9,7,7,'2026-11-12',NULL),
(25,9,8,15,'2026-11-13','Porción chica'),
(26,10,7,14,'2026-11-12','Sin picante'),
(27,10,8,9,'2026-11-13',NULL),
(28,11,6,13,'2026-11-11','Aderezo aparte'),
(29,11,7,7,'2026-11-12',NULL),
(30,11,8,10,'2026-11-13',NULL),
(31,12,6,1,'2026-11-11',NULL),
(32,12,7,8,'2026-11-12',NULL),
(33,12,8,15,'2026-11-13',NULL),
(34,13,6,4,'2026-11-11',NULL),
(35,13,7,14,'2026-11-12',NULL),
(36,13,8,21,'2026-11-13',NULL),
(37,14,9,11,'2026-11-16',NULL),
(38,14,10,13,'2026-11-17','Sin cebolla'),
(39,14,11,7,'2026-11-18',NULL),
(40,14,12,10,'2026-11-19',NULL),
(41,15,9,16,'2026-11-16','Con pan'),
(42,15,11,8,'2026-11-18',NULL),
(43,15,12,15,'2026-11-19',NULL),
(44,16,10,4,'2026-11-17',NULL),
(45,16,11,14,'2026-11-18',NULL),
(46,16,12,22,'2026-11-19',NULL),
(47,17,9,12,'2026-11-16',NULL),
(48,17,10,13,'2026-11-17',NULL),
(49,17,11,20,'2026-11-18',NULL),
(50,17,12,33,'2026-11-19','Porción chica'),
(51,18,9,16,'2026-11-16',NULL),
(52,18,10,18,'2026-11-17',NULL),
(53,18,12,9,'2026-11-19',NULL),
(54,19,9,5,'2026-11-16',NULL),
(55,19,10,29,'2026-11-17','Aderezo aparte'),
(56,19,11,7,'2026-11-18',NULL),
(57,20,9,2,'2026-11-16','Sin cebolla'),
(58,20,10,1,'2026-11-17',NULL),
(59,20,11,14,'2026-11-18',NULL),
(60,20,12,9,'2026-11-19',NULL),
(61,21,9,11,'2026-11-16',NULL),
(62,21,10,13,'2026-11-17',NULL),
(63,21,11,7,'2026-11-18',NULL),
(64,21,12,10,'2026-11-19',NULL),
(65,22,9,16,'2026-11-16',NULL),
(66,22,11,8,'2026-11-18',NULL),
(67,22,12,15,'2026-11-19','Sin sal'),
(68,23,13,11,'2026-11-23',NULL),
(69,23,15,7,'2026-11-25',NULL),
(70,23,16,10,'2026-11-26',NULL),
(71,23,17,16,'2026-11-27','Con pan'),
(72,24,13,16,'2026-11-23',NULL),
(73,24,14,1,'2026-11-24',NULL),
(74,24,15,8,'2026-11-25',NULL),
(75,24,16,15,'2026-11-26','Sin sal'),
(76,24,17,18,'2026-11-27',NULL),
(77,25,13,11,'2026-11-23',NULL),
(78,25,14,4,'2026-11-24',NULL),
(79,25,16,5,'2026-11-26',NULL),
(80,25,17,29,'2026-11-27',NULL),
(81,26,13,12,'2026-11-23',NULL),
(82,26,14,13,'2026-11-24','Sin picante'),
(83,26,15,21,'2026-11-25',NULL),
(84,26,16,2,'2026-11-26',NULL),
(85,27,13,16,'2026-11-23','Aderezo aparte'),
(86,27,14,19,'2026-11-24',NULL),
(87,27,15,32,'2026-11-25',NULL),
(88,27,16,9,'2026-11-26',NULL),
(89,27,17,16,'2026-11-27',NULL),
(90,28,13,17,'2026-11-23',NULL),
(91,28,14,30,'2026-11-24',NULL),
(92,28,15,7,'2026-11-25',NULL),
(93,28,17,11,'2026-11-27','Sin cebolla'),
(94,29,13,6,'2026-11-23',NULL),
(95,29,14,1,'2026-11-24',NULL),
(96,29,15,14,'2026-11-25',NULL),
(97,29,16,9,'2026-11-26','Con pan'),
(98,29,17,12,'2026-11-27',NULL),
(99,30,14,13,'2026-11-24',NULL),
(100,30,15,7,'2026-11-25','Sin sal'),
(101,30,16,10,'2026-11-26',NULL),
(102,30,17,16,'2026-11-27',NULL),
(103,31,13,16,'2026-11-23',NULL),
(104,31,14,1,'2026-11-24','Porción chica'),
(105,31,15,8,'2026-11-25',NULL),
(106,31,16,15,'2026-11-26',NULL),
(107,31,17,18,'2026-11-27',NULL),
(108,32,18,1,'2026-11-30',NULL),
(109,33,18,13,'2026-11-30',NULL),
(110,34,18,1,'2026-11-30','Sin picante'),
(111,35,18,4,'2026-11-30',NULL),
(112,36,18,13,'2026-11-30',NULL),
(113,37,18,20,'2026-11-30',NULL),
(114,38,18,31,'2026-11-30',NULL),
(115,39,18,1,'2026-11-30','Porción chica'),
(116,32,19,1,'2026-12-01',NULL),
(117,32,20,21,'2026-12-02',NULL),
(118,32,22,2,'2026-12-04',NULL),
(119,33,19,13,'2026-12-01','Bien cocido'),
(120,33,20,16,'2026-12-02',NULL),
(121,33,21,14,'2026-12-03',NULL),
(122,33,22,15,'2026-12-04',NULL),
(123,34,19,3,'2026-12-01',NULL),
(124,34,21,40,'2026-12-03',NULL),
(125,34,22,41,'2026-12-04',NULL),
(126,35,19,20,'2026-12-01',NULL),
(127,35,20,7,'2026-12-02',NULL),
(128,35,21,19,'2026-12-03',NULL),
(129,36,19,23,'2026-12-01',NULL),
(130,36,20,24,'2026-12-02','Sin cebolla'),
(131,36,21,26,'2026-12-03',NULL),
(132,36,22,1,'2026-12-04',NULL),
(133,37,20,6,'2026-12-02',NULL),
(134,37,21,30,'2026-12-03',NULL),
(135,37,22,33,'2026-12-04',NULL),
(136,38,19,34,'2026-12-01',NULL),
(137,38,20,36,'2026-12-02',NULL),
(138,38,21,35,'2026-12-03',NULL),
(139,38,22,37,'2026-12-04',NULL),
(140,39,19,44,'2026-12-01',NULL),
(141,39,20,43,'2026-12-02',NULL),
(142,39,22,44,'2026-12-04','Porción chica'),
(143,40,19,18,'2026-12-01',NULL),
(144,40,20,11,'2026-12-02',NULL),
(145,40,21,4,'2026-12-03',NULL),
(146,40,22,12,'2026-12-04',NULL);
/*!40000 ALTER TABLE `pedido_dia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plato`
--

DROP TABLE IF EXISTS `plato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `plato` (
  `id_plato` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(300) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `categoria` varchar(60) NOT NULL,
  PRIMARY KEY (`id_plato`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plato`
--

LOCK TABLES `plato` WRITE;
/*!40000 ALTER TABLE `plato` DISABLE KEYS */;
INSERT INTO `plato` VALUES
(1,'Milanesa con puré','Clásica, con guarnición','assets/img/milanesa.jpg','clásico'),
(2,'Tarta de verdura','Masa casera, acelga y queso','assets/img/tarta.jpg','vegetariano'),
(3,'Ensalada César','Con pollo grillado y croutons','assets/img/ensalada.jpg','liviano'),
(4,'Pollo al horno con papas','Cuarto de pollo con papas doradas','assets/img/pollo.jpg','clásico'),
(5,'Ñoquis con salsa fileto','Ñoquis de papa caseros','assets/img/noquis.jpg','pastas'),
(6,'Wok de vegetales','Vegetales salteados con arroz','assets/img/wok.jpg','vegetariano'),
(7,'Pastel de papa','Carne picada con puré gratinado','assets/img/platos/ilustraciones/pastel-de-papa.svg','clásico'),
(8,'Guiso de lentejas','Lentejas con chorizo colorado y verduras','assets/img/platos/ilustraciones/guiso-de-lentejas.svg','clásico'),
(9,'Pollo al verdeo con puré','Pechuga en salsa de verdeo y crema','assets/img/platos/ilustraciones/pollo-al-verdeo-con-pure.svg','clásico'),
(10,'Albóndigas con arroz','Albóndigas caseras en salsa de tomate','assets/img/platos/ilustraciones/albondigas-con-arroz.svg','clásico'),
(11,'Locro criollo','Maíz, zapallo, porotos y carne','assets/img/platos/ilustraciones/locro-criollo.svg','clásico'),
(12,'Estofado de carne con papas','Carne cocida lento con papas y zanahoria','assets/img/platos/ilustraciones/estofado-de-carne-con-papas.svg','clásico'),
(13,'Bife de chorizo con ensalada','Bife a la plancha con ensalada mixta','assets/img/platos/ilustraciones/bife-de-chorizo-con-ensalada.svg','carnes'),
(14,'Carne al horno con papas','Peceto al horno con papas doradas','assets/img/platos/ilustraciones/carne-al-horno-con-papas.svg','carnes'),
(15,'Bondiola braseada con batatas','Bondiola de cerdo con batatas asadas','assets/img/platos/ilustraciones/bondiola-braseada-con-batatas.svg','carnes'),
(16,'Matambre a la pizza','Matambre tierno con salsa, queso y orégano','assets/img/platos/ilustraciones/matambre-a-la-pizza.svg','carnes'),
(17,'Ravioles de ricota con salsa mixta','Ravioles caseros con salsa rosa','assets/img/platos/ilustraciones/ravioles-de-ricota-con-salsa-mixta.svg','pastas'),
(18,'Tallarines con bolognesa','Tallarines al huevo con salsa de carne','assets/img/platos/ilustraciones/tallarines-con-bolognesa.svg','pastas'),
(19,'Lasaña de carne','Capas de pasta, carne, salsa y bechamel','assets/img/platos/ilustraciones/lasana-de-carne.svg','pastas'),
(20,'Sorrentinos de jamón y queso','Con salsa de tomate o crema','assets/img/platos/ilustraciones/sorrentinos-de-jamon-y-queso.svg','pastas'),
(21,'Fideos al pesto','Fideos con pesto de albahaca y nueces','assets/img/platos/ilustraciones/fideos-al-pesto.svg','pastas'),
(22,'Canelones de verdura','Rellenos de acelga y ricota, con bechamel','assets/img/platos/ilustraciones/canelones-de-verdura.svg','pastas'),
(23,'Milanesa napolitana con papas fritas','Con jamón, queso y salsa','assets/img/platos/ilustraciones/milanesa-napolitana-con-papas-fritas.svg','minutas'),
(24,'Hamburguesa casera con papas','Pan, carne, lechuga, tomate y queso','assets/img/platos/ilustraciones/hamburguesa-casera-con-papas.svg','minutas'),
(25,'Empanadas de carne (3)','Empanadas al horno, carne cortada a cuchillo','assets/img/platos/ilustraciones/empanadas-de-carne-3.svg','minutas'),
(26,'Tarta de jamón y queso','Masa casera, jamón cocido y queso','assets/img/platos/ilustraciones/tarta-de-jamon-y-queso.svg','minutas'),
(27,'Suprema napolitana con puré','Pechuga empanada con jamón y queso','assets/img/platos/ilustraciones/suprema-napolitana-con-pure.svg','minutas'),
(28,'Merluza a la romana con ensalada','Filet rebozado con ensalada de estación','assets/img/platos/ilustraciones/merluza-a-la-romana-con-ensalada.svg','minutas'),
(29,'Tortilla de papas','Clásica, con cebolla','assets/img/platos/ilustraciones/tortilla-de-papas.svg','vegetariano'),
(30,'Berenjenas a la napolitana','Berenjenas con salsa y queso gratinado','assets/img/platos/ilustraciones/berenjenas-a-la-napolitana.svg','vegetariano'),
(31,'Milanesa de soja con ensalada','Milanesa de soja al horno con ensalada','assets/img/platos/ilustraciones/milanesa-de-soja-con-ensalada.svg','vegetariano'),
(32,'Risotto de hongos','Arroz cremoso con champiñones y queso','assets/img/platos/ilustraciones/risotto-de-hongos.svg','vegetariano'),
(33,'Empanadas de humita (3)','Choclo cremoso y queso','assets/img/platos/ilustraciones/empanadas-de-humita-3.svg','vegetariano'),
(34,'Curry de garbanzos con arroz','Garbanzos en salsa de curry y leche de coco','assets/img/platos/ilustraciones/curry-de-garbanzos-con-arroz.svg','vegano'),
(35,'Hamburguesa de lentejas con ensalada','Medallón de lentejas, sin lácteos ni huevo','assets/img/platos/ilustraciones/hamburguesa-de-lentejas-con-ensalada.svg','vegano'),
(36,'Bowl de quinoa y vegetales','Quinoa, palta, zanahoria, tomate y semillas','assets/img/platos/ilustraciones/bowl-de-quinoa-y-vegetales.svg','vegano'),
(37,'Guiso de lentejas vegano','Lentejas con calabaza y verduras','assets/img/platos/ilustraciones/guiso-de-lentejas-vegano.svg','vegano'),
(38,'Ensalada de pollo y palta','Pollo grillado, palta, lechuga y tomate','assets/img/platos/ilustraciones/ensalada-de-pollo-y-palta.svg','liviano'),
(39,'Pescado al horno con verduras','Merluza al horno con vegetales asados','assets/img/platos/ilustraciones/pescado-al-horno-con-verduras.svg','liviano'),
(40,'Wrap de pollo y vegetales','Tortilla de trigo con pollo y vegetales','assets/img/platos/ilustraciones/wrap-de-pollo-y-vegetales.svg','liviano'),
(41,'Ensalada caprese','Tomate, mozzarella, albahaca y oliva','assets/img/platos/ilustraciones/ensalada-caprese.svg','liviano'),
(42,'Pollo grillado con vegetales (sin TACC)','Elaborado sin gluten','assets/img/platos/ilustraciones/pollo-grillado-con-vegetales-sin-tacc.svg','sin TACC'),
(43,'Arroz primavera (sin TACC)','Arroz con verduras salteadas, sin gluten','assets/img/platos/ilustraciones/arroz-primavera-sin-tacc.svg','sin TACC'),
(44,'Bife con puré (sin TACC)','Elaborado sin gluten','assets/img/platos/ilustraciones/bife-con-pure-sin-tacc.svg','sin TACC'),
(45,'Milanesa de surubi','Con limón quemado encima',NULL,'carnes'),
(46,'Burrito primavera','Burrito relleno de arroz, zanahoria y arvejas',NULL,'liviano'),
(47,'Pastel de calabaza con queso','Bien condimentado y con verduras',NULL,'vegetariano');
/*!40000 ALTER TABLE `plato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `apellido` varchar(60) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `rol` varchar(20) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uk_usuario_correo` (`correo`),
  CONSTRAINT `ck_usuario_rol` CHECK (`rol` in ('EMPLEADO','ADMINISTRADOR'))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES
(1,'Laura','Giménez','laura.gimenez@empresa.com.ar','cambiar123','11 4567-8901','ADMINISTRADOR',1),
(2,'Martín','Sosa','martin.sosa@empresa.com.ar','cambiar123','11 5123-4455','EMPLEADO',1),
(3,'Lucía','Fernández','lucia.fernandez@empresa.com.ar','cambiar123',NULL,'EMPLEADO',1),
(4,'Diego','Romero','diego.romero@empresa.com.ar','cambiar123','11 6234-7788','EMPLEADO',1),
(5,'Carolina','Benítez','carolina.benitez@empresa.com.ar','cambiar123','11 3345-9012','EMPLEADO',1),
(6,'Sofía','Medina','sofia.medina@empresa.com.ar','cambiar123','11 4789-1234','EMPLEADO',1),
(7,'Javier','Ruiz','javier.ruiz@empresa.com.ar','cambiar123','11 5890-2345','EMPLEADO',1),
(8,'Valentina','Acosta','valentina.acosta@empresa.com.ar','cambiar123',NULL,'EMPLEADO',1),
(9,'Nicolás','Herrera','nicolas.herrera@empresa.com.ar','cambiar123','11 6901-3456','EMPLEADO',1),
(10,'Florencia','Castro','florencia.castro@empresa.com.ar','cambiar123','11 3012-4567','EMPLEADO',1),
(11,'Tomás','Ríos','tomas.rios@empresa.com.ar','cambiar123',NULL,'EMPLEADO',1);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
