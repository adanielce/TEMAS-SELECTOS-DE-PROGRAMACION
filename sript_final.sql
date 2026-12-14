CREATE DATABASE  IF NOT EXISTS `tspproyecto` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `tspproyecto`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: tspproyecto
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `agenda`
--

DROP TABLE IF EXISTS `agenda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agenda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estado_disponibilidad` enum('DISPONIBLE','RESERVADO') DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `hora_inicio` time DEFAULT NULL,
  `id_espacio` int DEFAULT NULL,
  `id_evento` int DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK8oi6kon0bcu0ehoooxs3the0h` (`id_espacio`),
  KEY `FKkmibjgo1ctrbwrlovgsmrtmi0` (`id_evento`),
  CONSTRAINT `FK8oi6kon0bcu0ehoooxs3the0h` FOREIGN KEY (`id_espacio`) REFERENCES `espacio` (`id`),
  CONSTRAINT `FKkmibjgo1ctrbwrlovgsmrtmi0` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agenda`
--

LOCK TABLES `agenda` WRITE;
/*!40000 ALTER TABLE `agenda` DISABLE KEYS */;
INSERT INTO `agenda` VALUES (1,'DISPONIBLE',0,'2026-11-05','12:10:00','11:00:00',3,3,NULL,NULL),(2,'DISPONIBLE',0,'2026-11-03','14:30:00','13:00:00',3,3,NULL,NULL),(3,'DISPONIBLE',0,'2026-11-04','00:25:00','00:00:00',2,2,NULL,NULL),(4,'DISPONIBLE',0,'2026-11-05','01:25:00','00:45:00',1,1,NULL,NULL),(5,'DISPONIBLE',0,'2026-11-05','01:25:00','00:45:00',2,1,NULL,NULL),(6,'RESERVADO',1,NULL,'07:20:00','07:15:00',2,5,'2026-11-19','2026-11-16'),(7,'DISPONIBLE',0,NULL,'07:50:00','07:48:00',2,5,'2026-11-19','2026-11-16'),(8,'RESERVADO',1,NULL,'07:45:00','07:40:00',2,5,'2026-11-23','2026-11-20'),(9,'RESERVADO',1,NULL,'12:00:00','10:00:00',7,6,'2026-11-30','2026-11-26'),(10,'RESERVADO',1,NULL,'22:00:00','07:00:00',4,7,'2026-12-01','2026-12-01'),(11,'RESERVADO',1,NULL,'18:00:00','16:00:00',5,8,'2026-12-10','2026-12-07'),(12,'RESERVADO',1,NULL,'13:00:00','09:00:00',6,9,'2026-12-12','2026-12-12'),(13,'RESERVADO',1,NULL,'14:00:00','12:00:00',4,10,'2026-12-14','2026-12-14');
/*!40000 ALTER TABLE `agenda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asistencia`
--

DROP TABLE IF EXISTS `asistencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asistencia` (
  `id` int NOT NULL AUTO_INCREMENT,
  `asistio` bit(1) DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `fecha_hora_entrada` datetime(6) DEFAULT NULL,
  `metodo_validacion` enum('MANUAL','QR') DEFAULT NULL,
  `id_estudiante` int DEFAULT NULL,
  `id_evento` int DEFAULT NULL,
  `id_inscripcion` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKhsp4q4jgvaq7wi5rh5itn5ppb` (`id_estudiante`),
  KEY `FKsej8ta9h3naaes8elhscwm06j` (`id_evento`),
  KEY `FKp27knv2vibtam8sjxh7gfqugp` (`id_inscripcion`),
  CONSTRAINT `FKhsp4q4jgvaq7wi5rh5itn5ppb` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id`),
  CONSTRAINT `FKp27knv2vibtam8sjxh7gfqugp` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripcion` (`id`),
  CONSTRAINT `FKsej8ta9h3naaes8elhscwm06j` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asistencia`
--

LOCK TABLES `asistencia` WRITE;
/*!40000 ALTER TABLE `asistencia` DISABLE KEYS */;
INSERT INTO `asistencia` VALUES (1,_binary '',1,'2026-11-17','2026-11-17 13:19:37.196475','QR',1,5,1),(2,_binary '',1,'2026-11-17','2026-11-17 14:59:01.417035','QR',5,5,5),(3,_binary '',1,'2026-11-18','2026-11-19 04:50:48.831648','QR',2,5,2),(4,_binary '',1,'2026-11-16','2026-11-19 04:56:17.436510','MANUAL',5,5,5),(5,_binary '\0',1,'2026-11-16',NULL,'MANUAL',1,5,1),(6,_binary '',1,'2026-11-16','2026-11-20 13:46:27.963740','MANUAL',4,5,4),(7,_binary '\0',1,'2026-11-16',NULL,'MANUAL',3,5,3),(8,_binary '',1,'2026-11-20','2026-11-20 13:47:42.772308','QR',3,5,3),(9,_binary '',1,'2026-11-20','2026-11-20 13:48:24.077276','QR',4,5,4),(10,_binary '',1,'2026-11-26','2026-11-26 15:45:00.000000','QR',6,6,6),(11,_binary '',1,'2026-11-27','2026-11-27 15:45:00.000000','MANUAL',6,6,6),(12,_binary '',1,'2026-11-30','2026-11-30 15:45:00.000000','MANUAL',6,6,6),(13,_binary '',1,'2026-11-26','2026-11-26 15:45:00.000000','QR',7,6,7),(14,_binary '',1,'2026-11-27','2026-11-27 15:45:00.000000','MANUAL',7,6,7),(15,_binary '\0',1,'2026-11-30',NULL,'MANUAL',7,6,7),(16,_binary '',1,'2026-11-26','2026-11-26 15:45:00.000000','QR',8,6,8),(17,_binary '',1,'2026-11-27','2026-11-27 15:45:00.000000','MANUAL',8,6,8),(18,_binary '',1,'2026-11-30','2026-11-30 15:45:00.000000','MANUAL',8,6,8),(19,_binary '',1,'2026-11-26','2026-11-26 15:45:00.000000','QR',11,6,9),(20,_binary '',1,'2026-11-27','2026-11-27 15:45:00.000000','MANUAL',11,6,9),(21,_binary '',1,'2026-11-30','2026-11-30 15:45:00.000000','MANUAL',11,6,9),(22,_binary '',1,'2026-11-26','2026-11-26 15:45:00.000000','QR',12,6,10),(23,_binary '',1,'2026-11-27','2026-11-27 15:45:00.000000','MANUAL',12,6,10),(24,_binary '',1,'2026-11-30','2026-11-30 15:45:00.000000','MANUAL',12,6,10);
/*!40000 ALTER TABLE `asistencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autenticacion`
--

DROP TABLE IF EXISTS `autenticacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autenticacion` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estatus` int DEFAULT NULL,
  `password_hash` varchar(100) NOT NULL,
  `ultimo_acceso` datetime(6) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `id_tipo_usuario` int DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK84n6rgwrm0iog1d8scdkgxtiw` (`username`),
  UNIQUE KEY `UKkvj0k31911r7uybq6mfu7111p` (`id_usuario`),
  KEY `FKsbulnbcye9tmih8ob23me04kr` (`id_tipo_usuario`),
  CONSTRAINT `FKn2vjh977t4pu5b3xurrxsl59j` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id`),
  CONSTRAINT `FKsbulnbcye9tmih8ob23me04kr` FOREIGN KEY (`id_tipo_usuario`) REFERENCES `tipo_usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autenticacion`
--

LOCK TABLES `autenticacion` WRITE;
/*!40000 ALTER TABLE `autenticacion` DISABLE KEYS */;
INSERT INTO `autenticacion` VALUES (1,1,'$2a$10$GVVN8P9dkUyC4ImBw8ku5u6Il/xGtqXrQ44WDjpewiu4kqil8osTu','2026-11-25 13:36:12.696979','admin',1,1),(2,1,'$2a$10$R.E6sSLAZ7gKU36F4B0axeL.sG9rkd7o1JcVBRLBviyXOdGeQ91ra',NULL,'organizador',2,2),(3,1,'$2a$10$v83OpLOCtH3PgAh9VCIaye//FzgCo8gZqmollgxT8UgLWRGvtULLK',NULL,'luis.garcia',4,3),(4,1,'$2a$10$T9XfEa2YsoFHi/BZhSe8b.UFcjfohszKOop0/YKM7eKqjdQcvCl3a',NULL,'ana.lopez',4,4),(5,1,'$2a$10$TwyXQBYgDhsyVgHA6cpYDeH98rLOYS.VqLHkWTQonc.o.SFQ6CjNe',NULL,'carlos.mendoza',4,5),(6,1,'$2a$10$IesEfsBKe5/.WqyZyL19ie60k9VpGpN30S1LX3ggZNFbFSH1IeYoK',NULL,'maria.hernandez',4,6),(7,1,'$2a$10$t8usZkbjpYn3aMlMgnJUE.LhalKOsjWwoiheRjtUAfkNZtTcxfuPq',NULL,'jorge.ruiz',4,7),(8,1,'$2a$10$xeN9pRFuzIRibpkpiCy3/OWXk8d9iY0dNe2PMiYVQq40yKdztTEO6',NULL,'docente.martinez',3,8),(9,1,'$2a$10$pdFWQjCkjs3Sy/4goLsUfO72c9//TZmz72D/BYPEUG.9MO6uwtGOy','2026-12-01 14:12:25.219810','invitado.perez',5,9),(10,1,'$2a$10$kJRJD7W/5y.hzwPtoYVhfugqsFeqQ/EuSGZmwSM.DNX0oALImk..O',NULL,'sofia.organizadora',2,10);
/*!40000 ALTER TABLE `autenticacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id` int NOT NULL AUTO_INCREMENT,
  `color_identificador` varchar(7) DEFAULT NULL,
  `descripcion` text,
  `estatus` int DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'#0d6efd','prueba',1,'Deportivo'),(2,'#0d6efd','prueba',1,'Academico'),(3,'#35fd0d','prueba video',0,'Social'),(4,'#0d6efd','Conferencias, congresos y cursos',1,'Académica'),(5,'#6f42c1','Música, danza, teatro y arte',1,'Cultural'),(6,'#198754','Torneos y actividades deportivas',1,'Deportiva'),(7,'#fd7e14','Talleres, hackatones y concursos de tecnología',1,'Tecnológica');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clima`
--

DROP TABLE IF EXISTS `clima`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clima` (
  `id` int NOT NULL AUTO_INCREMENT,
  `alerta_riesgo` bit(1) DEFAULT NULL,
  `ciudad` varchar(80) DEFAULT NULL,
  `condicion_climatica` varchar(60) DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `fecha_consulta` datetime(6) DEFAULT NULL,
  `fecha_pronostico` date DEFAULT NULL,
  `latitud` double DEFAULT NULL,
  `longitud` double DEFAULT NULL,
  `probabilidad_lluvia` int DEFAULT NULL,
  `temperatura` double DEFAULT NULL,
  `velocidad_viento` double DEFAULT NULL,
  `id_evento` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK6iia42adily3a7vaevmxaosd5` (`id_evento`),
  CONSTRAINT `FK6iia42adily3a7vaevmxaosd5` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clima`
--

LOCK TABLES `clima` WRITE;
/*!40000 ALTER TABLE `clima` DISABLE KEYS */;
/*!40000 ALTER TABLE `clima` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `codigo_qr`
--

DROP TABLE IF EXISTS `codigo_qr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `codigo_qr` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo_hash` varchar(64) DEFAULT NULL,
  `fecha_expiracion` datetime(6) DEFAULT NULL,
  `fecha_generacion` datetime(6) DEFAULT NULL,
  `fue_usado` bit(1) DEFAULT NULL,
  `qr_imagen_base64` longtext,
  `id_inscripcion` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKnxdxkobfq0qj03hwixr4ia0n9` (`codigo_hash`),
  UNIQUE KEY `UK450kljkxnhky8ximtqq4utsa1` (`id_inscripcion`),
  CONSTRAINT `FK8ijey0ig01sw0d9i88ujshv49` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripcion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `codigo_qr`
--

LOCK TABLES `codigo_qr` WRITE;
/*!40000 ALTER TABLE `codigo_qr` DISABLE KEYS */;
INSERT INTO `codigo_qr` VALUES (1,'241492b86ee48fde7750c5d69761da3dd47244a9c57c7128f5936e5c092d3900','2026-11-24 05:59:59.000000','2026-11-17 13:16:44.102541',_binary '','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACBklEQVR4Xu2ZO27EMAxEuXCRco+go/ho1tF0FB9hyy0Wq3CGshULCZIywIiNbPG5GfAn2epf7GHjzrc2scEmNtjEBpvYYP8fKwZLNXOvbHy1Y1HE+JiKve3jYWu+vezum7fuk8PM/a6bLXitb+i1VqctKWOu2/K872a3Fz6aGBxcgt6UMTwm5BJ1q/D7R92nhhkMGHQ7F+6aItbthdrri9339cu2Ggbd3I8agy7USk1mgpHWw7wt191Tqj6RUkepcdd+iTcZbOOcYkGvlfJRN3ykiKHaouj6uILMor/AhdakiKEL+cQWueQJ5nsun49x18zSwuhnjYmBlvTj0rOEsPdyxAwqjtOILuRZmB5mEUEVfgxuDKtYFDFeD7huOeaU3Ob9UTcdrJgb2g9pj6Cz4lwzSwbj9QBmenZnn1N4+HOaTkWsMrNWXpsA80qMbyOeFLFWVRqGPajYTz5qWOs7Mcb5O/Ksq6iIQSJLeHT5oBtG+9xbth6GAQUxg9BhqemVeJPEQqIc1ya5zW/GDgVTw5oV9OP4CPHE6MKihxW84qaR3XmtkWCMrjA5bMPjUVwKBMP/rLP+CGKcTGJi288zoG8S0sVQdI3yPXn4+0E3Hcw4xnlKIaxct0YrYnhMLaX8NLy0O9fh6lUHM1jCQNt+WvAoCBcrsRz2q01ssIkNNrHBJjaYEPYJqABvcc/m7vYAAAAASUVORK5CYII=',1),(2,'2208b51ac46c6e8f8a55b7122614789dca4607384f066251fe742a477611cf79','2026-11-24 05:59:59.000000','2026-11-17 13:16:50.823029',_binary '','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACEElEQVR4Xu2YO3LDMAxE4XGR0kfQUXg06mg6io7g0oVHyO6C8ofKJCkzAdFQJp9c7Cw+ovlv4mr9zpcxsC4G1sXAuhhYF38fW4wxYTnfLvjld8NStWs1I6bHyX0LerMP/jo9z9JhpoN5O9+oFOQDXU93vpQZcxnJ55MDg24D2+WTn77R7f9jfAwjsca43y6r1WNmpcGMMVEp6PZYtGsZsRbRhUKwq5WXk2zY3n5mh2BWZjurNR2NlAV77Egwq0wwyNeadEZsjiR6GEmLprn1NbPSYDALD4peWcu8V5xo0imxmNhMRirOzEKC0V3xbjoMnsGOmRyEgztdVb3XLQ3GSVbVVjvFOehTRdIlI7ag2opBSsk6XCymXGRdPsx5QN042sNBLbOA8S9SYk0wOgix0VbLFwNtGiwmtoVtWcG2HGNcVgyNmDdqPKd17nIQO9RrqcmDLbKOyUgUbGNKYd73vjunwTDM87I12o+p6BrHW34A5cTiWydSSrkEweY216bEQHBwa/KpC8UnclLM9HUTfoJuHF5WY7x/A6bBWlAidueqXm0swd1lQhZskUYTmvSuW6PlroxY5SMxOWjvzofMSoSx/UxMMOfEpusBShl0XowlmKFSU3jynlnZMF0W0EitBPP2ZDrqlgLjI3aeAwqDv2CrjJjsIwwrPv4szlF744Vs2I8xsC4G1sXAuhhYF4mwT0uTui06AlOFAAAAAElFTkSuQmCC',2),(3,'ed7fdebeed15753d6653be81ab53ec13079144e10f4bf7eafd3a0f461565656c','2026-11-24 05:59:59.000000','2026-11-17 13:16:56.962850',_binary '','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACAklEQVR4Xu2YPZLCMAyFlaGg5Ag5io+WHM1H4QiUFEy0ek8mZA07u+XOPKvARvrcvNEfmP/FbtZ7PtrAOhtYZwPrbGCd/X+sGmz2FZ7ZnV9taYcixutcbbPzzco6wenOI2NymEU8dLMT6GV6QEXnoYyFbqf75WrmDzwaGAI8jHTKJ4rhGp7J7+guHge/7TE1DDEGoNt+0GuK2MseZ48MesWbqWHVUFnxEbWEVjMxrbLxFEls2U7u17LCM7tvZoijzuZjZelgkChky3UFrQa2YiZZwVUN89zYqmFdYYCC4e1RNx2soqQsNlnWEtcVZBcbDx5pYhc/rit4hONNNwkMP/5YWVxXSswkPEpnQVwPo27cU5hBTsFym1sEsZYsJbot1MvK8lxeCi5qGGrJPRY3tuBWWZad+CivDrY2z3NPYT7t8ili2N+c8lGp/DXM/U0U44aP8YN8og8l1VeWDFYxhTB+2pBGVcHeh7gKhh4D3Th+ogXno346i2GRMxhGOaQ/ritKWI6f6DEsMDbdGo5+iKtgzVBg+6O5PluwIAaJ4MG/BLtShnz6nkg62ILr7L5hOmNdwbPUDXFBDNMZuuV0bvsbKitNFmtKQb44ftRNB+N0hm6YScb1tmhiuKZu+Xf8vtq3Qw2DWJg702s6Xw0LbT6Sw361gXU2sM4G1tnAOhPCvgClSkWUOatARQAAAABJRU5ErkJggg==',3),(4,'e189660bb2e8e447332509683627499e7e2ad28e7af79cd119d26d27e78e1a28','2026-11-24 05:59:59.000000','2026-11-17 14:45:27.058119',_binary '','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACB0lEQVR4Xu2ZMXLDMAwEoXGRUk/gU/g06ml6ip7gUoVHDO7AyDaVSVJm5ohGFLFsbggcLFv9S9yt3/k2BtbFwLoYWBcD6+L/Y6shUl24t5bjtvt74a4VRYzLtNphH3fLoP2tTM+cHGaed93s5ju5HiHY9HAxlTHX7bbPfq0oWK3yGBKU72fdJDAsU9TSduavlSWDUSckoNv54K4pYs+IfK37vOWXbTUMurkLmeEGeURuQeMJWg2r9biRjpfaDllMLYIY5hTD/ObjircayDdTt3ZMDyteUnXLMa5YCTOCSWN4UcSipHKrpQWHEJAPjUcO45wSdLgQ5btUlg7GSdbd2ehCngjBLpUlg0VX2Qy6+aGCa+WHUFlJEnOJTneeQSORL5UlhMGMYD9+kSxV/CgG3TqxJMYBJYc75zqBDsES8nJYXVrvta/mssOaQL+6sxIWvmOt47iK2IWKEWoYzWjGCs0F8z4PseO8F6AKBj+2FK3GUFksqd6dlbDQbYFuPq7E8BKfTbImBt2w82ALxlxLhp1YEGuxtm+LrDOXD4dcPkFspUgJj9OdvcfAod7k1cEKlomDPpXihB+6IS+IuWCet+bOTFFMOpQuFj/+8KXxR910MGvuXJ/j7Xtl6WBYhm64OhP/rVhwKCGvh+HmoPfi6lhMslSx000G+zUG1sXAuhhYFwPrQgj7BDr5X7iHYvtXAAAAAElFTkSuQmCC',4),(5,'aa4d868223a5cab939bccb84989c5628b6512660c4935c280cefccd1244c5971','2026-11-24 05:59:59.000000','2026-11-17 14:45:29.559355',_binary '','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACEklEQVR4Xu2YPZKDMAyFxaSgzBE4CkczR+MoHCFlCgat3pMJiTeZ3XJnHypisD5SvNGfbf4bu1m789ZOrLETa+zEGjuxxv4+Nhts8Il7c9ku9+syOnetKGJ8HGbbzMI/dWuP7e7wyWFm/S10s0vsQKm7DXPpVsOii4VuiCBET+8RSPJYhM7KJehAP+kmgeExdjrsjL4H0uFTwxA7dEC3x8JdU8QOCz8cjwiqpoZBN/gtcgmlJugoNVNt0opYiVy6OsaVSCl3Y6mxaE2+PAWSEGZwRHfejILVElwLsiKGZhQrx5WBzejq6NV8E8QgkVG3HFfQhSKlcryVxMIPxx5BG74CzSYtiXE7MGeNOeYUyCeI7aM95xSL0T4rcc0zSQzDPHTL7tzlobjNLB3MWW0XCAalkGccXsLx3J11sNkYMxFP7M4ZSHXQ57+oYWxGyKwUrODNszvbqIiFRFl0t6MnRZ4hs/JfBLGVSuVS9krsiK6iiUG3ccKRx+jHJn4jzyQxzy6ExR95Bt1eM0sHs7SaUrglQEH+llkqWLU5X+IjHJEhZv+SWToYJYIDZ+OFcwp6UsfrJAByWMHjECmFqaVOc5a6wS+I8cqIAwq684fMEsRw8kE84aaR9HvdZLDC7jx6vZy3PAdJYngM3didkx7gqIsehiSCUgid2p0Xw8HwfYn+99iPdmKNnVhjJ9bYiTUmhH0BUIopvguZCj0AAAAASUVORK5CYII=',5),(6,'d130b00285b94a9e495b321c6995378bc17a89e31ab1545337e2934f6dc04e43','2026-12-01 05:59:59.000000','2026-12-01 14:12:06.529334',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACEUlEQVR4Xu2ZPW6EMBCFB21ByRF8FI5mjsZROMKWFIjJvGfvEryRkjLS8xRrGH+keJo/O+Z/sae1nh+tY411rLGONdaxxv4/thos+QJPcj8fe7xnei0rYnxMq502+mZ58D0+8uHak8PMxhBssQdeqVta83AYFl0sdHvs0zYvEGybXR6L0DlA57OklDKGx/AM8Mzuxwj3Z2bJYNQJWNGtLvSaInbZwdrrqL0UrJoaBt3GZ/wgl+xVapZSeCSxbOEJGi9+lRpnugliYSyzGFdqqYl9bn3XTQdDW+YS4wpLTWRWxBM+SvwjaphHEjnmN+YSEozNKMScuApi+Cn7UAofRWpBxVszEsJOnvrsPa5AMHz7EUga2MrQifbDwS1qL+MpF/myIpZfNSYEC5rxxJ50yywlDEo5ii5p6sappdFNBXNHWoVBqaIbnRCT23LYYti3d7VFqeG4wsKjhyGl2IUCY0/yIhhLsCQWiiF0lrrBeLpUFMQQOrwlwCRrbE0lkKrpYTgDbtivoUO6nfCVMFwPJAQSLwsYVivW6XYGlMGqRTwVO8u/b+o053oYJUJmQbDNwseBFgX51ox0sIzHVA9/2Cg3jaVDSWKGqvK+PTmvzCKli5WKE1PLjnskdihxDF1odkbQig7FN0UMj4HV+Y3decYY1+gmgyGJjBi7cz0bc96fFbFfrWONdayxjjXWscaEsC/wA32wIIwZnQAAAABJRU5ErkJggg==',6),(7,'03450bd30985dba02de8b13e4276ff821154a6e70e3712948135dfadaaa1db85','2026-12-01 05:59:59.000000','2026-12-01 14:12:06.653878',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACFUlEQVR4Xu2ZMY7DMAwEaaRweU/QU/w062l+Sp5wZQojPO5STmIlwF15wIqNbXGcYkEtKcf8L/Ft/crHGFgXA+tiYF0MrIv/j22GKF6xUtzvl1s8r1y1VRHjbdnsbrNfzXyfQU/PnBxmhkS1S6ws0O3ruvi0h5jKWOiGClrq1HRTx5CY8UTdbFXGcBsrE1aQh4p4OnJqWHrv9sjn5c17ZbBnRCGFx/huKKTnshoG3eaoIMNegtU4mnRtFiyJuWOl4sHDagy6GVvTqd5UMMdkEm25tjx125gvTMth6Mesp4tjZ02hore5dlHEOMlSN+6lfCkwS+NRxGC6cckBJcY4p/Egf96AKljcsmYiwUKKZuSpW4Ya5m45wrI7G703F63IYnRbCHbsLG63085Swu5pulgpPPJkWcXlZWcJYfXwGI5xrCfH/PbenTUwmi7mFJpuWg32GfIvuulgoRtrBphjZ+VicxxBbFvzKbsQ6gmxfurOKliebozy0WNCsIpzUL4uiSFSN34vKTgYdlYjhKVgNUwXg/5xAHrbWSpYi7DgfInd2dCTzt4rg1GiKB18ksbU0prRhA+O/AE5bMVtaX/fQKkbXoJuqhj/rUAF+aM7U8zee8UwjHEQDN25xDrnWmVs5ceCbNLxEg7F0aslMdwG1jzGIV87KSOvh0Gsw1yg2/74ehJOLIj9GgPrYmBdDKyLgXUhhP0AnHN7LOOLqpgAAAAASUVORK5CYII=',7),(8,'e698d6a7ba3085a463046bafb89583b09c0643f61c2177f019edc10a00bf7601','2026-12-01 05:59:59.000000','2026-12-01 14:12:06.790439',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACHUlEQVR4Xu2YPW6EMBCFB1FsyRF8FI4GR+MoHGFLCsRk3huH7FqJkjLS82uMxx/NaP5s87/oaa3lW3WsUccadaxRxxr9f2wzqPhK27Zc4xH7hVZbFDF+ls0u2Gcf/IifYrnP5DCzxzP8ZiO2Dr+VbRlOw6KLhd/GY9rndTgfvof71LEInRN0ZFYc2E9+k8DwGRaklM2rnzY5dveZGoYKk7lEv9WFVlPEvhTnUXuRYE6HValh8Fucm0UuTXssYYuKk4VHEkPMTM5xBRWHTTqUPUkSi+KCGpPjSpSaB5zJ8xmAHhaBhNDBuMLQ4UCLnlRwLodlBMUJc8kMFSci6EJ0vQSSEMZhfrfsQu7GGrOyV5sihontYEqRzl+ZWVV62IDi4ujOyKzwFrpQTnOKGEMHFnbnvPIgpeqih20xoKDG0FLusLK8+Qhi8BvO7WJPQgTF8OKgC4/1sIvvJempzKxwJm/KL4Gkg9Vbn6+g95zwkVLMM3wLYlyMzwOY8HEVXFl/XjJLCasjLNtPLKBZcfCTJpYOq6HD2mvAmiaugyF0ysYEMzwWYGd5D1LEqtCkIb6X0Jn8VxCDi8xK7c5IMJRgePHdvTrYgs9SpxZHgoWQbm/jihJWJxN25/sdCZmVksXoqdiNOckis8QxdOc5LHxOqhdDSQyfUWrycZ4vahlPjd9kMINK7c6fmYVx5X3Cl8F+VccadaxRxxp1rJEQ9gF925NtF3WXEQAAAABJRU5ErkJggg==',8),(9,'3e8d6d8d425613aecb38964511daabed58507e8ca3b4f5ef6ac30af9f6e49733','2026-12-01 05:59:59.000000','2026-12-01 14:12:06.874935',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACF0lEQVR4Xu2YO3LDMAxE4XHh0kfgUXw0+Wg6io/gUoXHCB5Af0Qnk5SZWaEhRSybHewCovlf4mrjybexwYbYYENssCE22BD/HzYb0fzMSXO/75fj5eR5apMiLLdttrsdrplYjnG4e+XkYBb54M327hebbL8Ei767BZnKsOAtK6jqKXhThz2ZCj2hLGUY21ZagrebHWP3qSwZWHkvpUM9PZYP75WBvaLnsZokrIcaDN7oQhZaOl5YDjhxb9KCsOpCvh5XLHS22KqQZGBdRKfzPRfqqV/qoQZzrznFYkFZNb/Rq5laBGF1Am9v40ooyw6+FqAKzM/pMafzqws9lFUWrAabJ/512mxUUOSdwc2zNaEzPVjVTNQTvEWiJIUh48SCsLkzVZMs9KWy6mtShIXVsBIw1ZVVhqwII5HKyjze+/SYVnflYLt6OerdOb9o2XQoSVh2oejOWTqxYDyO9350Zw1YKCsT2aSDvhxeIrDgtdWowDIRbsuAEpFOXC37vZCkYFZd6IbV5ItalNWO/LtFC8HSbenHKTDO4pJxN0MN1iPnFC7VI0rOMO+86cBmPtESpluFlL88wWLLm3KwiW3jAckxl9LZRFmpwigdeMsR1mjL3yhLEIbptj64oawfeJOBWe/OLC1/itfzmxCMbfFWpbMw2tOdW37KwSAL781B33g9qbu8OyrCfo0NNsQGG2KDDbHBhhCCfQET3mlYfVbyTgAAAABJRU5ErkJggg==',9),(10,'6936e75abf02b39ec0ad8cd159937abb21a8fd8af6e81154b9a6bd615d642cd8','2026-12-01 05:59:59.000000','2026-12-01 14:12:06.942225',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACE0lEQVR4Xu2ZMY7DMAwEaaRwmSfoKXqa/DQ9xU9ImcKwjrtUEkS5w115wIqNZGncLLgk41j7S9xsPPk2JjbExIaY2BATG+L/Y9UQqW048eW83P258NSKIsZtqnbaerPclmPF8fK6k8PM710wu/BpOVzF56KLuW6X+3U3g2A75BPHPHUOLmdYShnD1k+W5rplWIovve7UMOoEDLo9F56aIvYKL7q7FSRSomA91DDo5l3Ia4x7yfIG3Xxh4cmKGOYUFl0+1BIlGD57KzVimCvm44r1++vjMONeDWNxcUuZjyueT+Esn2vZsosihjkFluLCccWb0dYOGwyog3mpacigGO17Pln88lHEevvBAxIJPQnhunEVxKCbL+zOuaESQ8zwmSDWGrpzAoYM6s760E0I2+il3NB+0sNZNjpLB2MiQakTFQc0D2k37tUwTibdS7iPcaVFh5LE3FmM07EdYxwKT1+KIOY5g3v81mFxoaXiY8G7s3SwkK2g1OA3IA5ZcT4MqIOt2EC3HWMcay+cld4SSQdr8V2gfx6gbtXwblRiNaxHxZyChRnU30V2yWGQiBe9O6MZMZ+YXYpYwTbx75uYWhAYb4dSo4NxfqvRnfPGl6r1+qOMUSm2JkxzP+qmgy3sznRWw9QCFTUxbF0wzm944tRyhs8UMUM4Fu0nLIUp9/7xpVED+zUmNsTEhpjYEBMbQgj7AkA9Ha/sDGcDAAAAAElFTkSuQmCC',10),(11,'090e173a43a912e64d44b813b1e0746743e17e72ca1e092b6f2dbd8d5293fce3','2026-12-02 05:59:59.000000','2026-12-01 14:12:07.106977',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAAB/klEQVR4Xu2ZPW7DMAxGaWTwmCPoKD6adTQfxUfImCGoykcqP1BStGOBzxwim3xaPpAU5Vj7i11s9Hy0AxvswAY7sMEObLD/j22GlVbxlNbi1da+KGLxWDb7MjvvHrjZ2T3TMyaHmc0uWLWTexb3XAO7uZjKmOt2unrAptuMUx5DqZl3aJdPGePRPVPr8dz0jKlh2XtJHfLpvrz1XhnsaZlIyFdCsG5qGLrNF/+hllgiVr3AzvuiiLnH6LZdRH9L42h6TSQZbFuz2xJnXMmm6yHPp9ioiLHmuGJsCpr4oojFuXNBN+TrleV7UVETq1Of6fu4ArvUZwtWwzaUit6b8rGU6DhDi5bBVjtxyanMKV5ZvO0UGLQm9pUTPrfhfak5tdR+NxbEiM/QeEqoaCFfQ0VBbIucIRC1FPlU+KoUHwsksSne7p9NnKbp5gwji0WcqcU7cZ5JL9mlhhnnDp5sLn1qeassHezeVfKzCU3384Svg0VleYDDyLjyoOL9hFLEUIqcYVxx3dz2SKWh96pg3WKuZVMQbMpFD9vCXSJ12k5l+UI+DYmkg608+oDSZ/q+ibRSxR5/3zR0C8E24KEA5bD8osbgFvGfdNPBOI8N3aAt7saLJsZjoZbydG7MKfV9XJHBKCIyiJKyR+/NOlPEfrUDG+zABjuwwQ5sMCHsGziiUIQMr8tkAAAAAElFTkSuQmCC',11),(12,'78ad52521b9884c66965eed2df922455c0c65649cb20fd1e3bc5787c1c058bf4','2026-12-02 05:59:59.000000','2026-12-01 14:12:07.207793',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACDUlEQVR4Xu2YO27DQAxEabhQ6SPoKHs06Wg+io7g0oUghjNcxQ4TICkDzLLZNfncDPhbmf/FHlY9P9rAig2s2MCKDazY/8fuBpt9hWd2P67P+L3Qa4sixut8t8OmhzW/wOl5ZEwOs4iHbnZ1YHZ93sJ52UNMZSx0i/hm5vvkW8injnkGHLqhpJQxXMODWoJu6fxeWTKYwYDtyKfzoNcUsZdFSTkT6RaV9TI1DLrFFDJDLVlbGeqNh7QaFrZbjJ/80TOorb3jKGIraikCh1kMo8XZdI0H43pY7CnnsfV1BQXG9VYQYwahsnK1tz6FqGKTxLCZIIMu2XsPsG0NGjNJEIucYSAeOWwuubiFikwrRYw9JjtO/i1pxCUxVNYpWNRS/ClpTCiaGoZEQuCspRzLhqNWlgaGBaXv9FjjFqh40g2AHAaRkEEc0vdcV1BuU5nOOliOHywovmHRp4qsrPdEEsJiCmEzQatxfnrtKmZa6WF5xYKCWkLHcUwopBVNDzPs9Jk6IR/SamZDLrrpYFztmztLip9eP/sPADWsG18+sHMs46X8ppsORokQwOK2ofdaPoCYT4rYguvMrwSYQh3LIa2J9f2Nrz5DZaHAwklIGOupg05M3aav+5scZvkUNEznkI/bXNPEcA2sl1RO55VOxPUwiGXEMH5wQLejDnEZ7FcbWLGBFRtYsYEVE8I+ANTZ4l+4rE3mAAAAAElFTkSuQmCC',12),(13,'e2b2f6f9bbffecdb675bfd0637417b37156d052fde38d578d70a9ba2b4141ff6','2026-12-02 05:59:59.000000','2026-12-01 14:12:07.304429',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACAElEQVR4Xu2YO47DMAxEGaRwmSPoKD6afDQfJUdImcIwlzOU81EC7JYLjKawZPG5GYgiLfO/6Gb9ylcNrNPAOg2s08A6/X9sNaj4gpUY9vM93itXrSpinJbVdptuEThtdonF0zMmh1nEwzA7u19nt/CtuAdtRRkL3873y9XMtwnL8hgCHOBb7idZDNOSuRQbyZP+zCwZzCBgiD8Grpoi9tR2nL1m88uyGgbfEDfGY8C2YpG+YFvpYe67Waws+ZJvYZ/f344aJQwroR2PucG+Z60WxFaL8nPhkMDWfOOBrIml2NrPC6tQ7qecyWE1Wnu/4qiZ8o3K3VUFsWjtDdU5A+3EWY++VhBbkUQQfeMOwonDP5/XzBLCnn0KfnkemdX7poJlM5/VmX0KfMvMevVNB8uUKm0HHVWIoffqrIOhd3W0sAxkSmE/ddVZBqu8UZvbPdLSDt39W3UWwdzZv+GoiTf4Zsis+MiqKoYAh5kNLXZXrBTEBTHL/1/6hiKN+HJ8pIi16swhOnxk1hquTe9nrwzWlOUnPsKfT8lvMehhsMgQoFMtwdDNdfbqYBXT4rgouTGXiDkTTBPDTSN8w7UJatIjs1KqGKoznGJmodGfYKYwVnlLkB1+Dl1m6WCYAttwJX0U6c92RQYziBirMwNffJPBftXAOg2s08A6DayTEPYDYQtoJK/HpF8AAAAASUVORK5CYII=',13),(14,'305aa5c2480a01da1d3c728847008b3e99c1d42f66d1367cdde0661b4b96c63c','2026-12-02 05:59:59.000000','2026-12-01 14:12:07.397803',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACB0lEQVR4Xu2ZPW4CQQxGjSgoOcIeZY/GHo2j7BEoKRCO3zezEA2RkjLSt252xn6ksPw7ifyL3GLU/Cg7NsiODbJjg+zYIP8fuwYy5YJmynwe73W/SBsXR0zH6RrPZjjk/VzKw9tmh0WcymFLHDPXOfMRwh7lTGes/FYRVB85LNMew3Di/qwb8WSMcZzIpft5nRdlVv3obXPDVGHAHsTT9pE2HLG3YCeQ4kzFeYkbht/IpahcUiCJXqrwdNoNowsppdBUBMkedGduhhjHmtjmReOKaJS0ppg5u2GZmlMK0YcaU7VXXvTEWrBsuUSC9SYN7Yk9j7q2GtNXnhrjmOb0J8ywihns121ckW5LN852WAYxU4but2B40bzviclhaJjpW+298akEWy2xXNrWh50f4UVK8DHZfAyx8hvrXoundasxBNJQe40w3aoZJf2YlJpUkMkzRyxa7Q16UvltSymekzwxkgialSc1zbEAfWaWD6bthlLT24+eXjE1McTaNvztzfVnv/lgHGc9m0TLrAqrYIaRuGFdXqGzOUzuQ+mGXbnSjyP6xNaeTdp464hdOE769402H4aXUhpj+m9F243XQEevjo8EdMOCXJr6XMszm15PnLG+ClJ7ySzssyfGcVJKnVupgf6Y8H0wkojaS7Wtk14aS6kXe0fsV9mxQXZskB0bZMcGMcK+AL16xT+g1f4eAAAAAElFTkSuQmCC',14),(15,'5035bce46aa650081819a90a09cba3f2fb4c2b8f462c95223c4cc122ab67da53','2026-12-02 05:59:59.000000','2026-12-01 14:12:07.507930',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACC0lEQVR4Xu2YPW7DMAxGaWTImCPoKD6afTQfxUfomCEwy/dJThMhQDsWoLjIol4yfOCfZP4X+7Le89EG1tnAOhtYZwPr7P9jm2HFVzzFPTa3fWYJWzJi+iybHfjndcLprqWepcPMriHYahfo5bjcb7st0yPEzIyFbpc7yk0PdgOL0HlcY7tKt9kzY3yGZ8IT536/+afMSoMRPUj0jCAt8lpG7McUSE4JLhKsWTYM3a5fRo0xNaOg9/lMsJTYYaoxbFzNyLDamhJiKrroBr0rl6AD81fdEmEr1TZCB6Wi9nrtQpIvKXaQWWcukVn0agrPu25pMD8uonV+DrTKrPdmlAZbwxehwwb5mFoKv9XUkhCjvoZnsxZB8Rt2h0rwkhB7Xv6iOxNB5yRbh5eMGBObdGsRFHIZlbjTLQ3WhvlZNLW3OqNDWdG/5MPIrB2lpJvugDi1y4i1qmL0pJ2P1p3tvfYmwiYmk6gx9YAuBN1nVh5swVMUQXHwU3GqfBmxphuhEyMsuvk5vOTE6oTPTM9VUAcyfpQQa0b7kek8UopHlJfMyoNtbLkGm14JyKxYFF3V0mELn4Wi25banXksSIqpH3Mbdp4YJRhi9rplw+jOzwckMqtvRtmwpXbnGkFbHVfmnBifceB1fjMyqw4vhfN8mGGhm7rzvOqgzftzRuxXG1hnA+tsYJ0NrLNE2DdGpGB10KfVbQAAAABJRU5ErkJggg==',15),(16,'1e58b0349039eda439531473f20f66a25ba3774163236a34aed664426df61e06','2026-12-02 05:59:59.000000','2026-12-01 14:12:07.592815',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACBUlEQVR4Xu2ZMXKDMBBFl3HhMkfgKBwNjsZRfISULjwo+75EPMjOJGVmPtsgtI/mz/7VAlH+Ep/R77yNE+vixLo4sS5OrIv/j61BjGVhZyxlu9w/blPRbsyOmJbjGhv70zLobh6eOTss4pqCLXHRHbrlZXikmM5Y6qYKWobHlW17jAQ0umEpZ4zlWL2UupVKvzrLBqPDIFHTrV20G47YMzKficBgyrdww9CNfOClUCHl7lIbjyNWEIyEliu6BXGR3Qyx6qUUbEO+qdRxRamDvD5YoFs23aZUjnFU0MYdeTssA0tFHVcwmHovdOnqzQOrg1tp48r+yqNB/3hmuWAa7VvNUE/ZgnnopZBsMHTjQseprHqvdJscsaIRNmsGwaqz2G0dxxKL2lV0CslZ37odnWWDyURr+2yirYyhqP84YrXbxozBbq2ecq4lr4fssLoTjLCJaXjh2RdnuWCy1C5YrtqEn4XUfTbxwepov5DI0hn0AYnU8cyywjiF5qLDiLsYy/4CZIlRN6kUA23IWXTi4IRSuGEtVDrE/h0pOw4XP0wS0VUieDcuLS+D6Tk7bGY5tjef6jM2qSdTTH8r1jau/OQsPyxa6Tyd9VY3I0xvw1PhTMJuWVb9YeSCsRzxkiyl+Q26180Gw0T0XhK50lcCdLsfJ3wb7Nc4sS5OrIsT6+LEujDCvgC/BH7WNcjujQAAAABJRU5ErkJggg==',16),(17,'44447b873ec7fbcbb682861500fcc8789fe4c765f7f7ee044e3d51860a058698','2026-12-11 05:59:59.000000','2026-12-01 14:12:07.729836',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACB0lEQVR4Xu2Zu3HDQAxEoVHAUCVcKSyNLE2lsASFDDiC8XAnyTz5F3pmiYRn3GOygwUg2vwvcbM+82UcWBcH1sWBdXFgXfx/7GpE8ZlMcb+f18syemZtUsTyWK52t+FmIzTJ0+tODrO4D93sHJnR7+g1+mkLMZWx0I0KMnLx1ySPeVXKsRTOUsY4luqlxSbfBpLvzpLBjADbqKfHI7OmiL0iBFtqqykpWAs1DN1iCpmFl8JScxaSz21IS2IxlrkgQwUxkyyctdq+3pQwSicfNkZmvXgUUqjItR4WU8ipGdaV5iwwO69WNLGZbhuStXUlp1A4y7LxCGLX6DFDfRhKZT3hLMdgitinDErldIYeSChihrOqfHVdSflowUUSw0QRjGVLZ+V0zo6zN6AKds0eU+VDsHtO5+w4y86AMlgcV1bYZ7eNl7L37utNB7PaVWKFdTCr05n+I4o9fu6xrlBP3zhLB2u9l6bLCvt0Vr/hy2BTXkTvbRfQz5ckMWu9d8vSMWLM+yKKnepHRdaVIDy3FtjOgCpYCwyWgYoL9cRLkyCWEqGbMZ2f92/O0sEmjgXBnPu6zdFx2OYksfxvRcjHusIU8uqsHNLKWFOKPeUn3YQwpvM4118+Mx/W2kySwziWVKo2Xcv7N91kMCOykIZc4/Iz25Q+GxWxX+PAujiwLg6siwPrQgj7AFf3QWWtpAmoAAAAAElFTkSuQmCC',17),(18,'420902f2fcd63a5878068860de072e7f96294ff5a7d37744067a2619cfc01a94','2026-12-11 05:59:59.000000','2026-12-01 14:12:07.884501',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACEElEQVR4Xu2YO47DMAxEaaRwmSPoKDmafDQfJUdI6SIwlzOU81EC7JYLjFjYsvjcDEQObfO/xM36na8xsC4G1sXAuhhYF/8fWw1RfMFOcd9PWzxX7lpVxLgsq+02+9Vs4lOdnjk5zGwOwRY74dH9HioGljddLHQ7befrZaFg7vIYEqDrniWljGFZspZCN7/P2P6sLBmMOgFL3dqNu6aIPeNxkM5v22oYdJtvcUEtWbQa0q3xKGJwoS2UWvgQumULDmu6vR0kIQx+HIK1ceVw58gX5uUwRlOKic2O/CVvB6SBtTYbuuUJOlzoHh3n1YxkMGc+Ok4bUDiufKssHQwuFDscVyKRvZcphhoWB4m9l+4ctZTyWWw+CkwMM/qxhy2jltqToxNn6GHoKm0yQR4dx2yKFvxaWUoYlELv5RjHROGgj6wkxpkegxtM2kMtqLjDq1e+JIdhWXCC0HuN7hyBOmPoYe3MsNU4ekycJ+vdWQiDGcV2ZXMJM3IML/Wj9wphYcuY8NOMON4WlFRv4joY/xJcclzJyrqCxbuKWIuVA62jshAhZt70sJXbhfLhPDFhX9xZBqtYFnwK0pNagUG3IoqhskobVyytCWL2uqlh+UcNU8vG3ptfPtKYw6QN1uT5P/azRWtgWBaMce1TkP/XKB/yehjEwtGZHp+CeJcmjZfksF9jYF0MrIuBdTGwLoSwH4Hyvj+UMzLDAAAAAElFTkSuQmCC',18),(19,'8f67418180c3bec4406dd9474c23a24bf164c1e5631d7349b14fbf331dab3eb9','2026-12-11 05:59:59.000000','2026-12-01 14:12:07.983368',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACDklEQVR4Xu2ZMZLCMAxFlaFIyRF8lBzNOVqOkiNQUmTQ6n+ZBQw7u+XOfKtxbD2aP/6SEsz/EhfrTz7GwLoYWBcD62JgXfx/bDNE8ZVnW+XW7osixsey2c3svEfimHE4PXJymNl8Cd3s5L4vPvkVgk1HiKmMhW6n63lf1unAj1weQwJ0Jf2jbhIYHgu8RN38sHOcvDtLBmORBZa6teWt9spgj4h8JOIitXwLNQy6IW/wkrHU4DALjyYWeVqKu9RtidZ0l08Pc/TjZb01+dohDMZf6mHQLZYYVy62OMa4OL5h9yavBBZdKJqRr1ljjM5y0i/O0sF4dXZDF2K+0ci/yquC1bwzseHg5hjc8EZ4jQUhh2VxiUTqlpWY+bJVQSwlihqDSXY3OAtFt3eWDoa+g9pb8+qg4pB22k0Sw2RS8Nlk/q44Ybd8MVTE6lM/RgIqtt2zAWUwX+Els5jpcXVw9slZOlhok0W3CWbI01mdvDpYOqtmCaaKBa3JWJAVsfyAxLbcdvxt+kwRw+ueAcMC3WAw3Cfk9LAWEIxLTvi023N31sE2alTwbXHmvxUHSg2a9OtF0sEqHjm4ZRdqhUcY478V+LYY3TmcxUNoidYkjMXV4X2KOSUW+0k3Iez+KoiEsRndd2oYHgt1Y3fmGMdxpSCvh8FEuDqtO7culD5TxH6NgXUxsC4G1sXAuhDCvgAWJXaizEdt5gAAAABJRU5ErkJggg==',19),(20,'5e6992e03ddce870b5ab23bb6a32e974b72e84950cb0710375e45e597487023b','2026-12-13 05:59:59.000000','2026-12-01 14:12:08.266905',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACCUlEQVR4Xu2ZPW6EQAyFvaKg3CPMUTgaHI2jcARKCrSO3/NAsqMoSRnpjYsMa3/TPPkPYv4X2631fGsda6xjjXWssY419v+x1WDFF3iK+2s44vdMr82KGB/Lai/4J3/A6XlkTA4zG0OwxYbwTG7D8dxsfpwhpjIWukU80uoBFUM3dQwBHpFPP+gmgeExPKilbVoc8e8qSwZDh4FE1O0+6DVF7NPO0SODMIwKBaumhkG3cY8/UUtRUmg1cKLxbJMi5nX84Ee2mrg0YTRBRUEscuZk4Gq6jpk0144jiFEp5tOQl/zAGsd4PcSwJZtL1hIKbIQzdKN8ehgfMZY5hfx+5cF6a4oYEsnyXQe6XdP5hbSiyWELPDUO+sQtriulyTcRzGvO5E6flbWiIUd2ISyHLfDgSGNlYTqzwAQxFtGO3svpbFU+zKTCe2qYL7HQBm21wJwdB6FmOstgfulGzPjNoKooiWVz2ZhBT146EI83n/1r7xXCuOEXtJoDqsEHy9GkieWeghX2PpBWyhgFo1JLTmc43itLBqu25g+MJlxiduHQwygRdlfMJCQSAtzm0HgUMQbKvdcireKSY2sRxeo8tpzO10cUHNpYVQqrfYwmvCkXcQwteHJn752xrrwPIx0Mj4W1dE/nCWtco5sMZjBiGD/5L2Dq9vaVQAf71TrWWMca61hjHWtMCPsAjrWTErh6aMcAAAAASUVORK5CYII=',22),(21,'c5eb15b9c64ca9c4bc576b28a9df6161a037cdfe2d14fa367b9c4f88b0a7e34d','2026-12-13 05:59:59.000000','2026-12-01 14:12:08.372406',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACC0lEQVR4Xu2YMXKDQAxFxbhI6SPsUTgaezQfxUdwSeFB0f9a7LBxxikz+asGkB7NH630wfw3cbM+8zIG1sXAuhhYFwPr4u9jF0MUr8gU9+20nq+zM2uLIsbbcrGtFe4f8bRMz5ocZhYFr3aKzOyTr+dIT/cQUxkL3U6r2VxDNyTlMSjFupH+STcJDLeFZ+kG3fAULz1rahgnDLA2Y/LCrCliz4h6dtDZKVgLNQy6Rd0M9asxd51rW9KSGJV62BVrgdV06DcdbEvdwq5AqdzOsZPiuKGuhy2tg6BUoaHF4NnwxAOmhu3GrZ2lmkuaKrIsh7GRHB2UWwi6YQQ75VPE2DNRYIa6ZQeRFsQ89zGGC+VzPDW7Iok9Zu9ET29wsnHA9pf0METOmLxvPws4ib/OXhksdMvZSxsXgmE7s97LK4OxZwzbGQXKxqfH/NHCYFCYiQtewrdxYT/BzQli/AzOCw0K65YTxxZJjLcoYB/XPFn23eHrYDFjHB2Uaxn1CNq4g246GM8S+ylnL5LGdxlqWIsLzxJVNFr73dfKYZAIhfblU9FPMWN4mQHIYQtuS/s2hnFbgVE31AUxGDfoBruCEYwktDz+JZDDOHRDPjj8wiWNizSG7YwjRXsL+Y4nSwfDbTQSt3MKZvjNRl+riCGN9bNvZ9pbwy/pVyP6/2NvY2BdDKyLgXUxsC6EsE9KVjT02yeCFQAAAABJRU5ErkJggg==',23),(22,'57c64c0829c6cd4457db2777abf3353348b6cb73448b39a85e35842c6bb0e2bb','2026-12-13 05:59:59.000000','2026-12-01 14:12:08.465227',_binary '\0','iVBORw0KGgoAAAANSUhEUgAAASwAAAEsAQAAAABRBrPYAAACDUlEQVR4Xu2ZO3LDMAxE4XHh0kfQUXw08mg6io/gMoXGCHYBJTadX5mZJQpDJJ+aHfwom//FbjbufGkTG2xig01ssIkN9v+x1WCLd+ws7lxaK6eI8XFZ7W4nv176ITfLSWJmpxCs2xFLP/ib2cUPW4ipjIVuR5z3WFE3dSwE23ie9He6SWB4XJhLN/shs2QwFllgG+Jpdy+1Vwb7NJzD7edlathqyKz4iVw6oxkxwVB4YqWIYUCJtmxYRAR9lGC4p0BSwbLG4NygG7tz9Or70RlWelh1oRpX1obMilLjoOH0MLSfG5VC6Jhnk4Z7yiwZbLUsLuhCWDOlkFlxbk0Ra7UTKXW+WtFQ8YxjPQyZZbHTGUHuVXt5/qCbDhYzPSf8zjmlunPQhndheljpljO9VcXJDtUkMfQdu8TUkt05MyvCKi5AAPQwtmWkFB1E+672amBGiYz0FYM+datpThFrhqqCJs3ikpmFKTdeapJYflvslWCcZKFbXpEVsTjYdQul7g+34XJqWCRRKIWiGwnGvXgJ0bXTWlgZ4omWH1Fw5XmqvToYJcL9N/++cc94yhIMk8MaHhd2Z+QSMgub22upUcEQOtAN48pakyy0HCZ8OYwfkLzuOhhok5LFjE3aoBs3eTfWxPAYuu3dubpQqqiIQayovTXo54QP3Xz40qiC/WoTG2xig01ssIkNJoS9A0m8linQAbUcAAAAAElFTkSuQmCC',24);
/*!40000 ALTER TABLE `codigo_qr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `constancia`
--

DROP TABLE IF EXISTS `constancia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `constancia` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estatus` int DEFAULT NULL,
  `fecha_emision` datetime(6) DEFAULT NULL,
  `folio_unico` varchar(30) DEFAULT NULL,
  `plantilla_usada` varchar(50) DEFAULT NULL,
  `porcentaje_obtenido` int DEFAULT NULL,
  `url_documentopdf` varchar(200) DEFAULT NULL,
  `id_estudiante` int DEFAULT NULL,
  `id_evento` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKtqqki5c27djmlfcais1417tfm` (`folio_unico`),
  KEY `FK4gqpb9sbgenvxbwf5q7vrgs3h` (`id_estudiante`),
  KEY `FK72xbyjh3dhp7h03e88o0sey78` (`id_evento`),
  CONSTRAINT `FK4gqpb9sbgenvxbwf5q7vrgs3h` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id`),
  CONSTRAINT `FK72xbyjh3dhp7h03e88o0sey78` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `constancia`
--

LOCK TABLES `constancia` WRITE;
/*!40000 ALTER TABLE `constancia` DISABLE KEYS */;
/*!40000 ALTER TABLE `constancia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dia_habilitado`
--

DROP TABLE IF EXISTS `dia_habilitado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dia_habilitado` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estatus` int DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `motivo` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dia_habilitado`
--

LOCK TABLES `dia_habilitado` WRITE;
/*!40000 ALTER TABLE `dia_habilitado` DISABLE KEYS */;
INSERT INTO `dia_habilitado` VALUES (1,1,'2026-12-12','Torneo interescolar de fútbol (demostración)');
/*!40000 ALTER TABLE `dia_habilitado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `espacio`
--

DROP TABLE IF EXISTS `espacio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `espacio` (
  `id` int NOT NULL AUTO_INCREMENT,
  `capacidad` int DEFAULT NULL,
  `es_al_aire_libre` bit(1) DEFAULT NULL,
  `estado_espacio` enum('DISPONIBLE','MANTENIMIENTO') DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `foto_lugar` varchar(255) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo` enum('AUDITORIO','AULA','CANCHA','LABORATORIO') DEFAULT NULL,
  `ubicacion_fisica` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `espacio`
--

LOCK TABLES `espacio` WRITE;
/*!40000 ALTER TABLE `espacio` DISABLE KEYS */;
INSERT INTO `espacio` VALUES (1,40,_binary '\0','DISPONIBLE',0,'1a6dc7d2-r1-1.jpg','R1-1','LABORATORIO','R'),(2,40,_binary '\0','DISPONIBLE',1,'247c26ad-r1-2.jpg','R1-2','AULA','R1'),(3,40,_binary '\0','DISPONIBLE',1,'5c7a685f-images-(5).jpg','AudioVisual','AUDITORIO','B'),(4,200,_binary '\0','DISPONIBLE',1,'noimagen.jpg','Auditorio Principal','AUDITORIO','Edificio A, planta baja'),(5,30,_binary '\0','DISPONIBLE',1,'noimagen.jpg','Laboratorio de Cómputo LC1','LABORATORIO','Edificio K, primer piso'),(6,300,_binary '','DISPONIBLE',1,'noimagen.jpg','Cancha de Usos Múltiples','CANCHA','Área deportiva'),(7,60,_binary '\0','DISPONIBLE',1,'noimagen.jpg','Sala Audiovisual','AULA','Edificio B, segundo piso');
/*!40000 ALTER TABLE `espacio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estudiante`
--

DROP TABLE IF EXISTS `estudiante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estudiante` (
  `id` int NOT NULL AUTO_INCREMENT,
  `apellidos` varchar(100) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `numero_control` varchar(20) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKr3enlfo0jgcja2ctu1pgnjtgg` (`id_usuario`),
  CONSTRAINT `FK5a2y49gqj50k58rcckgh5cdue` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiante`
--

LOCK TABLES `estudiante` WRITE;
/*!40000 ALTER TABLE `estudiante` DISABLE KEYS */;
INSERT INTO `estudiante` VALUES (1,'1','adanielce456@gmail.com',1,'ALUMNO1','1','7472530917',NULL),(2,'2','sjdc@gamil.com',1,'ALUMNO2','2','715468415',NULL),(3,'3','hhvax@dghd.com',1,'ALUMNO3','3','4884184',NULL),(4,'4','4@gmail.com',1,'ALUMNO4','4','444444444',NULL),(5,'5','5@gmail.com',1,'ALUMNO5','5','5555555555',NULL),(6,'García Ramírez','luis.garcia@chilpancingo.tecnm.mx',1,'Luis','23520001','7471234567',3),(7,'López Torres','ana.lopez@chilpancingo.tecnm.mx',1,'Ana','23520002','7471234567',4),(8,'Mendoza Flores','carlos.mendoza@chilpancingo.tecnm.mx',1,'Carlos','23520003','7471234567',5),(9,'Hernández Cruz','maria.hernandez@chilpancingo.tecnm.mx',1,'María','23520004','7471234567',6),(10,'Ruiz Salgado','jorge.ruiz@chilpancingo.tecnm.mx',1,'Jorge','23520005','7471234567',7),(11,'Martínez Ríos','docente.martinez@chilpancingo.tecnm.mx',1,'Laura','MARL800101AB1','7471234567',8),(12,'Pérez Gómez','invitado.perez@chilpancingo.tecnm.mx',1,'Javier','PEGJ900215XY2','7471234567',9);
/*!40000 ALTER TABLE `estudiante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cupo_maximo` int DEFAULT NULL,
  `descripcion` text,
  `es_al_aire_libre` bit(1) DEFAULT NULL,
  `estado` enum('CAMBIO_UBICACION','CANCELADO','EN_RIESGO','FINALIZADO','MANTENIDO','PROGRAMADO','REPROGRAMADO') DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `organizador` varchar(150) DEFAULT NULL,
  `titulo` varchar(150) NOT NULL,
  `id_categoria` int DEFAULT NULL,
  `id_espacio` int DEFAULT NULL,
  `porcentaje_asistencia` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK4rhgne35xsodol2ujkgtf2c1t` (`id_categoria`),
  KEY `FK5ayd2shxswewfw8cuedjfd27p` (`id_espacio`),
  CONSTRAINT `FK4rhgne35xsodol2ujkgtf2c1t` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id`),
  CONSTRAINT `FK5ayd2shxswewfw8cuedjfd27p` FOREIGN KEY (`id_espacio`) REFERENCES `espacio` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
INSERT INTO `evento` VALUES (1,20,'prueba',_binary '\0','PROGRAMADO',0,'admin','Semana del programador',2,1,NULL),(2,40,'kkd',_binary '\0','EN_RIESGO',1,'admin','Semana del contador',2,3,NULL),(3,20,'prueba',_binary '\0','PROGRAMADO',0,'','Semana Civil',2,3,NULL),(4,40,'los',_binary '\0','PROGRAMADO',1,'admin','Semana de la ciencia',2,2,NULL),(5,3,'',_binary '\0','REPROGRAMADO',1,'angel','taller progra',2,2,NULL),(6,40,'Exposición de proyectos y conferencias de investigación.',_binary '\0','FINALIZADO',1,'Sofía Organizadora Demo','Semana de la Ciencia y la Tecnología',4,7,80),(7,100,'Conferencia magistral sobre el uso de la IA en el aula.',_binary '\0','PROGRAMADO',1,'Sofía Organizadora Demo','Conferencia: Inteligencia Artificial en la Educación',4,4,80),(8,3,'Taller práctico de Spring Boot. Cupo limitado a 3 lugares.',_binary '\0','PROGRAMADO',1,'Sofía Organizadora Demo','Taller de Programación Java',7,5,80),(9,40,'Torneo entre carreras del instituto. Evento al aire libre.',_binary '','PROGRAMADO',1,'Sofía Organizadora Demo','Torneo Interescolar de Fútbol',6,6,80),(10,150,'Concierto de fin de semestre.',_binary '\0','PROGRAMADO',1,'Sofía Organizadora Demo','Concierto de la Orquesta del ITCH',5,4,80);
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscripcion`
--

DROP TABLE IF EXISTS `inscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripcion` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estado` enum('CANCELADO','EN_LISTA_ESPERA','INSCRITO') DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `fecha_inscripcion` datetime(6) DEFAULT NULL,
  `id_estudiante` int DEFAULT NULL,
  `id_evento` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK8hgaf3r1wwea199gneh6m8035` (`id_estudiante`),
  KEY `FKbf7v1j0isjqprksmhkh7g06v6` (`id_evento`),
  CONSTRAINT `FK8hgaf3r1wwea199gneh6m8035` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id`),
  CONSTRAINT `FKbf7v1j0isjqprksmhkh7g06v6` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripcion`
--

LOCK TABLES `inscripcion` WRITE;
/*!40000 ALTER TABLE `inscripcion` DISABLE KEYS */;
INSERT INTO `inscripcion` VALUES (1,'EN_LISTA_ESPERA',1,'2026-11-20 13:45:54.151302',1,5),(2,'EN_LISTA_ESPERA',1,'2026-11-20 13:45:15.161493',2,5),(3,'INSCRITO',1,'2026-11-17 14:51:40.491438',3,5),(4,'INSCRITO',1,'2026-11-17 14:51:31.101078',4,5),(5,'INSCRITO',1,'2026-11-17 14:44:54.341310',5,5),(6,'INSCRITO',1,'2026-11-23 16:00:00.000000',6,6),(7,'INSCRITO',1,'2026-11-23 16:00:00.000000',7,6),(8,'INSCRITO',1,'2026-11-23 16:00:00.000000',8,6),(9,'INSCRITO',1,'2026-11-23 16:00:00.000000',11,6),(10,'INSCRITO',1,'2026-11-23 16:00:00.000000',12,6),(11,'INSCRITO',1,'2026-12-01 14:12:07.061414',6,7),(12,'INSCRITO',1,'2026-12-01 14:12:07.180096',7,7),(13,'INSCRITO',1,'2026-12-01 14:12:07.278843',8,7),(14,'INSCRITO',1,'2026-12-01 14:12:07.372848',9,7),(15,'INSCRITO',1,'2026-12-01 14:12:07.486139',11,7),(16,'INSCRITO',1,'2026-12-01 14:12:07.568214',12,7),(17,'INSCRITO',1,'2026-12-01 14:12:07.686631',6,8),(18,'INSCRITO',1,'2026-12-01 14:12:07.840753',7,8),(19,'INSCRITO',1,'2026-12-01 14:12:07.961195',8,8),(20,'EN_LISTA_ESPERA',1,'2026-12-01 14:12:08.052526',9,8),(21,'EN_LISTA_ESPERA',1,'2026-12-01 14:12:08.134089',10,8),(22,'INSCRITO',1,'2026-12-01 14:12:08.242925',10,9),(23,'INSCRITO',1,'2026-12-01 14:12:08.348868',8,9),(24,'INSCRITO',1,'2026-12-01 14:12:08.442212',12,9);
/*!40000 ALTER TABLE `inscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificacion`
--

DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estatus` int DEFAULT NULL,
  `fecha_envio` datetime(6) DEFAULT NULL,
  `leido` bit(1) DEFAULT NULL,
  `mensaje` text,
  `tipo` enum('EMAIL','SISTEMA') DEFAULT NULL,
  `titulo` varchar(150) DEFAULT NULL,
  `id_estudiante` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKjjmys1xcu8fttkc1tmn48te3o` (`id_estudiante`),
  CONSTRAINT `FKjjmys1xcu8fttkc1tmn48te3o` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacion`
--

LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
INSERT INTO `notificacion` VALUES (1,1,'2026-11-17 13:16:44.115727',_binary '\0','Quedaste inscrito al evento \"taller progra\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',1),(2,1,'2026-11-17 13:16:50.834062',_binary '\0','Quedaste inscrito al evento \"taller progra\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',2),(3,1,'2026-11-17 13:16:56.973122',_binary '\0','Quedaste inscrito al evento \"taller progra\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',3),(4,1,'2026-11-17 13:17:12.868735',_binary '\0','El evento \"taller progra\" no tiene lugares. Quedaste en el lugar 1 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',4),(5,1,'2026-11-17 14:44:54.522396',_binary '\0','El evento \"taller progra\" no tiene lugares. Quedaste en el lugar 2 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',5),(6,1,'2026-11-17 14:45:26.789998',_binary '\0','Tu inscripción al evento \"taller progra\" fue cancelada.','SISTEMA','Inscripción cancelada',1),(7,1,'2026-11-17 14:45:27.077490',_binary '\0','Se liberó un lugar en el evento \"taller progra\" y pasaste de la lista de espera a INSCRITO. Ya puedes ver tu código QR.','SISTEMA','¡Ya tienes lugar!',4),(8,1,'2026-11-17 14:45:29.511614',_binary '\0','Tu inscripción al evento \"taller progra\" fue cancelada.','SISTEMA','Inscripción cancelada',2),(9,1,'2026-11-17 14:45:29.594756',_binary '\0','Se liberó un lugar en el evento \"taller progra\" y pasaste de la lista de espera a INSCRITO. Ya puedes ver tu código QR.','SISTEMA','¡Ya tienes lugar!',5),(10,1,'2026-11-17 14:45:32.616940',_binary '\0','Tu inscripción al evento \"taller progra\" fue cancelada.','SISTEMA','Inscripción cancelada',3),(11,1,'2026-11-17 14:45:39.546312',_binary '\0','Quedaste inscrito al evento \"taller progra\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',1),(12,1,'2026-11-17 14:49:54.494355',_binary '\0','Tu inscripción al evento \"taller progra\" fue cancelada.','SISTEMA','Inscripción cancelada',4),(13,1,'2026-11-17 14:51:23.359195',_binary '\0','Quedaste inscrito al evento \"taller progra\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',2),(14,1,'2026-11-17 14:51:31.130262',_binary '\0','El evento \"taller progra\" no tiene lugares. Quedaste en el lugar 1 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',4),(15,1,'2026-11-17 14:51:40.511137',_binary '\0','El evento \"taller progra\" no tiene lugares. Quedaste en el lugar 2 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',3),(16,1,'2026-11-19 04:52:02.890056',_binary '\0','Tu inscripción al evento \"taller progra\" fue cancelada.','SISTEMA','Inscripción cancelada',2),(17,1,'2026-11-19 04:52:02.955219',_binary '\0','Se liberó un lugar en el evento \"taller progra\" y pasaste de la lista de espera a INSCRITO. Ya puedes ver tu código QR.','SISTEMA','¡Ya tienes lugar!',4),(18,1,'2026-11-19 04:59:37.628021',_binary '\0','El evento \"taller progra\" fue reprogramado. Revisa la agenda para ver las nuevas fechas.','SISTEMA','Evento reprogramado',5),(19,1,'2026-11-19 04:59:37.638554',_binary '\0','El evento \"taller progra\" fue reprogramado. Revisa la agenda para ver las nuevas fechas.','SISTEMA','Evento reprogramado',1),(20,1,'2026-11-19 04:59:37.648542',_binary '\0','El evento \"taller progra\" fue reprogramado. Revisa la agenda para ver las nuevas fechas.','SISTEMA','Evento reprogramado',4),(21,1,'2026-11-19 04:59:37.660103',_binary '\0','El evento \"taller progra\" fue reprogramado. Revisa la agenda para ver las nuevas fechas.','SISTEMA','Evento reprogramado',3),(22,1,'2026-11-20 13:45:15.198169',_binary '\0','El evento \"taller progra\" no tiene lugares. Quedaste en el lugar 2 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',2),(23,1,'2026-11-20 13:45:31.977413',_binary '\0','Tu inscripción al evento \"taller progra\" fue cancelada.','SISTEMA','Inscripción cancelada',1),(24,1,'2026-11-20 13:45:32.033877',_binary '\0','Se liberó un lugar en el evento \"taller progra\" y pasaste de la lista de espera a INSCRITO. Ya puedes ver tu código QR.','SISTEMA','¡Ya tienes lugar!',3),(25,1,'2026-11-20 13:45:54.177391',_binary '\0','El evento \"taller progra\" no tiene lugares. Quedaste en el lugar 2 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',1),(26,1,'2026-12-01 14:12:07.122396',_binary '\0','Quedaste inscrito al evento \"Conferencia: Inteligencia Artificial en la Educación\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',6),(27,1,'2026-12-01 14:12:07.226013',_binary '\0','Quedaste inscrito al evento \"Conferencia: Inteligencia Artificial en la Educación\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',7),(28,1,'2026-12-01 14:12:07.324984',_binary '\0','Quedaste inscrito al evento \"Conferencia: Inteligencia Artificial en la Educación\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',8),(29,1,'2026-12-01 14:12:07.417084',_binary '\0','Quedaste inscrito al evento \"Conferencia: Inteligencia Artificial en la Educación\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',9),(30,1,'2026-12-01 14:12:07.522136',_binary '\0','Quedaste inscrito al evento \"Conferencia: Inteligencia Artificial en la Educación\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',11),(31,1,'2026-12-01 14:12:07.606341',_binary '\0','Quedaste inscrito al evento \"Conferencia: Inteligencia Artificial en la Educación\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',12),(32,1,'2026-12-01 14:12:07.746568',_binary '\0','Quedaste inscrito al evento \"Taller de Programación Java\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',6),(33,1,'2026-12-01 14:12:07.903297',_binary '\0','Quedaste inscrito al evento \"Taller de Programación Java\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',7),(34,1,'2026-12-01 14:12:07.999322',_binary '\0','Quedaste inscrito al evento \"Taller de Programación Java\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',8),(35,1,'2026-12-01 14:12:08.075954',_binary '\0','El evento \"Taller de Programación Java\" no tiene lugares. Quedaste en el lugar 1 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',9),(36,1,'2026-12-01 14:12:08.153389',_binary '\0','El evento \"Taller de Programación Java\" no tiene lugares. Quedaste en el lugar 2 de la lista de espera; si alguien cancela te avisaremos.','SISTEMA','Estás en lista de espera',10),(37,1,'2026-12-01 14:12:08.281099',_binary '\0','Quedaste inscrito al evento \"Torneo Interescolar de Fútbol\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',10),(38,1,'2026-12-01 14:12:08.384106',_binary '\0','Quedaste inscrito al evento \"Torneo Interescolar de Fútbol\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',8),(39,1,'2026-12-01 14:12:08.477758',_binary '\0','Quedaste inscrito al evento \"Torneo Interescolar de Fútbol\". Presenta tu código QR al entrar.','SISTEMA','Inscripción confirmada',12);
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reporte`
--

DROP TABLE IF EXISTS `reporte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reporte` (
  `id` int NOT NULL AUTO_INCREMENT,
  `datos_resumen` text,
  `estatus` int DEFAULT NULL,
  `fecha_generacion` datetime(6) DEFAULT NULL,
  `parametros_filtro` varchar(200) DEFAULT NULL,
  `tipo_reporte` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reporte`
--

LOCK TABLES `reporte` WRITE;
/*!40000 ALTER TABLE `reporte` DISABLE KEYS */;
/*!40000 ALTER TABLE `reporte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_usuario`
--

DROP TABLE IF EXISTS `tipo_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(200) DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `nombre` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6l2he8oq68541b8nx64khjbjv` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_usuario`
--

LOCK TABLES `tipo_usuario` WRITE;
/*!40000 ALTER TABLE `tipo_usuario` DISABLE KEYS */;
INSERT INTO `tipo_usuario` VALUES (1,'Puede hacer todo y cambia los roles',1,'ADMINISTRADOR'),(2,'Administra eventos, agenda, inscripciones, asistencia, clima, constancias y reportes',1,'ORGANIZADOR'),(3,'Consulta la asistencia de los alumnos y participa en eventos',1,'DOCENTE'),(4,'Se registra con su número de control y se inscribe a eventos',1,'ESTUDIANTE'),(5,'Se registra con su RFC; el organizador lo inscribe a eventos',1,'INVITADO');
/*!40000 ALTER TABLE `tipo_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `apellidos` varchar(100) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `estatus` int DEFAULT NULL,
  `fotografia` varchar(200) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `numero_control` varchar(20) DEFAULT NULL,
  `rfc` varchar(13) DEFAULT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `id_tipo_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKr9xk0brid147iaydo8j47o9p2` (`id_tipo_usuario`),
  CONSTRAINT `FKr9xk0brid147iaydo8j47o9p2` FOREIGN KEY (`id_tipo_usuario`) REFERENCES `tipo_usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'del Sistema',NULL,1,'noimagen.jpg','Administrador',NULL,NULL,NULL,1),(2,'de Eventos',NULL,1,'noimagen.jpg','Organizador',NULL,NULL,NULL,2),(3,'García Ramírez','luis.garcia@chilpancingo.tecnm.mx',1,'noimagen.jpg','Luis','23520001',NULL,'7471234567',4),(4,'López Torres','ana.lopez@chilpancingo.tecnm.mx',1,'noimagen.jpg','Ana','23520002',NULL,'7471234567',4),(5,'Mendoza Flores','carlos.mendoza@chilpancingo.tecnm.mx',1,'noimagen.jpg','Carlos','23520003',NULL,'7471234567',4),(6,'Hernández Cruz','maria.hernandez@chilpancingo.tecnm.mx',1,'noimagen.jpg','María','23520004',NULL,'7471234567',4),(7,'Ruiz Salgado','jorge.ruiz@chilpancingo.tecnm.mx',1,'noimagen.jpg','Jorge','23520005',NULL,'7471234567',4),(8,'Martínez Ríos','docente.martinez@chilpancingo.tecnm.mx',1,'noimagen.jpg','Laura',NULL,'MARL800101AB1','7471234567',3),(9,'Pérez Gómez','invitado.perez@chilpancingo.tecnm.mx',1,'noimagen.jpg','Javier',NULL,'PEGJ900215XY2','7471234567',5),(10,'Organizadora Demo','sofia.organizadora@chilpancingo.tecnm.mx',1,'noimagen.jpg','Sofía',NULL,NULL,'7471234567',2);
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

-- Dump completed on 2026-12-10  8:15:38
