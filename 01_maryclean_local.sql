-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: (omitido)    Database: maryclean
-- ------------------------------------------------------
-- Server version	8.4.11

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
-- GTID state at the beginning of the backup 
--


--
-- Table structure for table `AuditoriaEstado`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AuditoriaEstado` (
  `idAuditoria` int NOT NULL AUTO_INCREMENT,
  `idPedido` int NOT NULL,
  `estadoAnterior` varchar(30) DEFAULT NULL,
  `estadoNuevo` varchar(30) DEFAULT NULL,
  `fechaCambio` datetime DEFAULT CURRENT_TIMESTAMP,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idAuditoria`),
  KEY `fk_aud_ped` (`idPedido`),
  CONSTRAINT `fk_aud_ped` FOREIGN KEY (`idPedido`) REFERENCES `Pedido` (`idPedido`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AuditoriaEstado`
--

LOCK TABLES `AuditoriaEstado` WRITE;
/*!40000 ALTER TABLE `AuditoriaEstado` DISABLE KEYS */;
INSERT INTO `AuditoriaEstado` VALUES (1,4,'Recibido','Pagado','2026-10-16 19:51:16',NULL,NULL),(2,7,'Recibido','En Proceso','2026-10-28 01:19:51',NULL,NULL),(3,19,'Recibido','Pagado','2026-11-01 06:35:54',NULL,NULL),(4,17,'Recibido','Pagado','2026-11-01 09:18:18',NULL,NULL);
/*!40000 ALTER TABLE `AuditoriaEstado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cliente`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cliente` (
  `idCliente` int NOT NULL AUTO_INCREMENT,
  `documento` varchar(20) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idCliente`),
  UNIQUE KEY `documento` (`documento`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cliente`
--

LOCK TABLES `Cliente` WRITE;
/*!40000 ALTER TABLE `Cliente` DISABLE KEYS */;
INSERT INTO `Cliente` VALUES (1,'12345678','Juan Pablo Mendoza García','987654321','Jr. Los Pinos 234, Miraflores',NULL,NULL),(2,'87654321','Rosa Elena Paredes Vidal','956123456','Av. El Sol 567, San Isidro',NULL,NULL),(3,'45678901','Pedro Antonio Rojas Huanca','941789012',NULL,NULL,NULL),(4,'23456789','Carmen Rosa Llanos Tapia',NULL,'Calle Las Dalias 890, Surco',NULL,NULL),(5,'34567890','Luis Alberto Quispe Mamani','912345678','Av. Universitaria 123, San Miguel',NULL,NULL),(6,'77275915','ALEX JEANPIER QUISPE SIERRA','901435954','cusco','2026-10-16 19:51:14','2026-10-16 19:51:14'),(7,'23954257','abel alejandro','988669466','','2026-10-28 01:18:57','2026-10-28 01:18:57'),(8,'71624866','David Cruz','932350584','','2026-10-30 19:26:59','2026-10-30 19:26:59'),(9,'32132132','Carlos','321321321','c','2026-10-30 21:22:26','2026-10-30 21:22:26'),(10,'77275917','andre cardenas ','999999999','ucchullo alto ','2026-11-06 19:45:55','2026-11-06 19:45:55');
/*!40000 ALTER TABLE `Cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DetallePedido`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DetallePedido` (
  `idDetalle` int NOT NULL AUTO_INCREMENT,
  `cantidad` decimal(8,2) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `importe` decimal(10,2) NOT NULL,
  `idPedido` int NOT NULL,
  `idPrenda` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idDetalle`),
  KEY `fk_det_ped` (`idPedido`),
  KEY `fk_det_pre` (`idPrenda`),
  CONSTRAINT `fk_det_ped` FOREIGN KEY (`idPedido`) REFERENCES `Pedido` (`idPedido`) ON DELETE CASCADE,
  CONSTRAINT `fk_det_pre` FOREIGN KEY (`idPrenda`) REFERENCES `ServicioPrenda` (`idPrenda`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DetallePedido`
--

LOCK TABLES `DetallePedido` WRITE;
/*!40000 ALTER TABLE `DetallePedido` DISABLE KEYS */;
INSERT INTO `DetallePedido` VALUES (1,3.00,'Camisas blancas',15.00,1,1,NULL,NULL),(2,2.00,'Pantalón oscuro',12.00,1,2,NULL,NULL),(3,1.00,'Terno azul marino',35.00,2,8,NULL,NULL),(4,2.00,'Camisas formales',18.00,2,6,NULL,NULL),(5,1.00,'Abrigo beige',25.00,3,10,NULL,NULL),(6,3.00,'Calcetines (par)',4.50,4,5,'2026-10-16 19:51:15','2026-10-16 19:51:15'),(7,1.00,'Abrigo',25.00,5,10,'2026-10-16 19:58:10','2026-10-16 19:58:10'),(8,1.00,'Ropa Interior',2.00,6,4,'2026-10-18 23:13:11','2026-10-18 23:13:11'),(9,2.00,'Saco',40.00,7,13,'2026-10-28 01:18:59','2026-10-28 01:18:59'),(10,1.00,'Camisa formal',9.00,8,6,'2026-10-30 00:58:26','2026-10-30 00:58:26'),(11,1.00,'Pantalón formal',10.00,9,7,'2026-10-30 12:43:32','2026-10-30 12:43:32'),(12,3.00,'Polo',10.50,10,3,'2026-10-30 12:45:44','2026-10-30 12:45:44'),(13,1.00,'Camisa formal',9.00,11,6,'2026-10-30 12:50:06','2026-10-30 12:50:06'),(14,14.00,'Calcetines (par)',21.00,12,5,'2026-10-30 12:50:55','2026-10-30 12:50:55'),(15,1.00,'Pantalón formal',10.00,13,7,'2026-10-30 12:53:36','2026-10-30 12:53:36'),(16,1.00,'Pantalón formal',10.00,14,7,'2026-10-30 12:55:45','2026-10-30 12:55:45'),(17,3.00,'Casaca cuero',90.00,15,11,'2026-10-30 19:27:00','2026-10-30 19:27:00'),(18,4.00,'Pantalón formal',40.00,16,7,'2026-10-30 20:54:05','2026-10-30 20:54:05'),(19,1.00,'Pantalón',6.00,17,2,'2026-10-30 20:58:52','2026-10-30 20:58:52'),(20,5.00,'Camisa (solo plancha)',20.00,18,14,'2026-10-30 21:22:27','2026-10-30 21:22:27'),(21,1.00,'Vestido',18.00,18,9,'2026-10-30 21:22:27','2026-10-30 21:22:27'),(22,8.00,'Camisa (solo plancha)',32.00,19,14,'2026-11-01 06:35:54','2026-11-01 06:35:54'),(23,4.00,'Camisa',20.00,20,1,'2026-11-06 19:45:57','2026-11-06 19:45:57');
/*!40000 ALTER TABLE `DetallePedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER `trg_detalle_insertar_total` AFTER INSERT ON `DetallePedido` FOR EACH ROW BEGIN UPDATE Pedido SET total = (SELECT COALESCE(SUM(importe), 0) FROM DetallePedido WHERE idPedido = NEW.idPedido) WHERE idPedido = NEW.idPedido; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER `trg_detalle_actualizar_total` AFTER UPDATE ON `DetallePedido` FOR EACH ROW BEGIN UPDATE Pedido SET total = (SELECT COALESCE(SUM(importe), 0) FROM DetallePedido WHERE idPedido = NEW.idPedido) WHERE idPedido = NEW.idPedido; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER `trg_detalle_eliminar_total` AFTER DELETE ON `DetallePedido` FOR EACH ROW BEGIN UPDATE Pedido SET total = (SELECT COALESCE(SUM(importe), 0) FROM DetallePedido WHERE idPedido = OLD.idPedido) WHERE idPedido = OLD.idPedido; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Empleado`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Empleado` (
  `idEmpleado` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `rol` varchar(50) NOT NULL,
  `idSucursal` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idEmpleado`),
  UNIQUE KEY `username` (`username`),
  KEY `fk_emp_suc` (`idSucursal`),
  CONSTRAINT `fk_emp_suc` FOREIGN KEY (`idSucursal`) REFERENCES `Sucursal` (`idSucursal`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Empleado`
--

LOCK TABLES `Empleado` WRITE;
/*!40000 ALTER TABLE `Empleado` DISABLE KEYS */;
INSERT INTO `Empleado` VALUES (1,'María Torres Quispe','admin001','$2y$12$ApWCIRzRXNsTIpfDsgb2tuGRxkqbvoW0/s7lkSKOC7/Kt3Nd1Uoaq',1,'admin',1,NULL,NULL),(2,'Carlos Mamani López','cajero001','$2y$12$K1mB1V3xuW7zmww9m8szJuC.9DhmrO9O6XiZ3KvM2vr.XLTm97Tmm',1,'cajero',1,NULL,NULL),(3,'Ana Flores Ramos','recep001','$2y$12$R5N1OxQ.3LPu5Sr4Ur6ktejSl3Zv9DQnr9LuulOgTCasz0gTdPW..',1,'recepcionista',1,NULL,NULL),(4,'Roberto Silva Chávez','recep002','$2y$12$xyafM68CEnPHYid00/EkKeYSsqhkMB9ijcyj976IeYrBsyJ6MGnhi',1,'recepcionista',2,NULL,NULL),(5,'Lucía Castro Vargas','cajero002','$2y$12$Tkl269.MxRo2dhVMyIXr3.iadq3cgWOY/t4q1jaTgLYtpexw7aFpe',1,'cajero',2,NULL,NULL);
/*!40000 ALTER TABLE `Empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Pago`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Pago` (
  `idPago` int NOT NULL AUTO_INCREMENT,
  `monto` decimal(10,2) NOT NULL,
  `metodo` varchar(50) NOT NULL,
  `fechaPago` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `idPedido` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idPago`),
  KEY `fk_pag_ped` (`idPedido`),
  CONSTRAINT `fk_pag_ped` FOREIGN KEY (`idPedido`) REFERENCES `Pedido` (`idPedido`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Pago`
--

LOCK TABLES `Pago` WRITE;
/*!40000 ALTER TABLE `Pago` DISABLE KEYS */;
INSERT INTO `Pago` VALUES (1,20.00,'Efectivo','2026-09-01 14:00:00',2,NULL,NULL),(2,4.50,'Efectivo','2026-10-16 19:51:16',4,'2026-10-16 19:51:16','2026-10-16 19:51:16'),(3,1.00,'Efectivo','2026-10-19 00:09:14',6,'2026-10-19 00:09:14','2026-10-19 00:09:14'),(4,6.00,'Efectivo','2026-10-30 01:02:03',8,'2026-10-30 01:02:03','2026-10-30 01:02:03'),(5,9.00,'Efectivo','2026-10-30 12:53:36',13,'2026-10-30 12:53:37','2026-10-30 12:53:37'),(6,9.00,'Efectivo','2026-10-30 12:55:45',14,'2026-10-30 12:55:45','2026-10-30 12:55:45'),(7,60.00,'Efectivo','2026-10-30 19:27:00',15,'2026-10-30 19:27:00','2026-10-30 19:27:00'),(8,30.00,'Efectivo','2026-10-30 20:54:05',16,'2026-10-30 20:54:06','2026-10-30 20:54:06'),(9,4.00,'Efectivo','2026-10-30 20:58:52',17,'2026-10-30 20:58:52','2026-10-30 20:58:52'),(10,37.99,'Efectivo','2026-10-30 21:22:28',18,'2026-10-30 21:22:28','2026-10-30 21:22:28'),(11,32.00,'Efectivo','2026-11-01 06:35:54',19,'2026-11-01 06:35:54','2026-11-01 06:35:54'),(12,2.00,'Efectivo','2026-11-01 09:18:18',17,'2026-11-01 09:18:18','2026-11-01 09:18:18'),(13,10.00,'Efectivo','2026-11-06 19:51:43',20,'2026-11-06 19:51:43','2026-11-06 19:51:43');
/*!40000 ALTER TABLE `Pago` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER `trg_pago_antes_insertar_validar` BEFORE INSERT ON `Pago` FOR EACH ROW BEGIN DECLARE v_total DECIMAL(10,2) DEFAULT 0; DECLARE v_totalPagado DECIMAL(10,2) DEFAULT 0; DECLARE v_saldo DECIMAL(10,2) DEFAULT 0; SELECT total INTO v_total FROM Pedido WHERE idPedido = NEW.idPedido; SELECT COALESCE(SUM(monto), 0) INTO v_totalPagado FROM Pago WHERE idPedido = NEW.idPedido; SET v_saldo = v_total - v_totalPagado; IF NEW.monto > v_saldo THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ERROR: Sobrepago rechazado.'; END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER `trg_pago_despues_insertar_estado` AFTER INSERT ON `Pago` FOR EACH ROW BEGIN DECLARE v_total DECIMAL(10,2) DEFAULT 0; DECLARE v_totalPagado DECIMAL(10,2) DEFAULT 0; SELECT total INTO v_total FROM Pedido WHERE idPedido = NEW.idPedido; SELECT COALESCE(SUM(monto), 0) INTO v_totalPagado FROM Pago WHERE idPedido = NEW.idPedido; IF v_totalPagado >= v_total AND v_total > 0 THEN UPDATE Pedido SET estado = 'Pagado' WHERE idPedido = NEW.idPedido; END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Pedido`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Pedido` (
  `idPedido` int NOT NULL AUTO_INCREMENT,
  `codigoTicket` varchar(20) NOT NULL,
  `fechaRecepcion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fechaEntrega` datetime DEFAULT NULL,
  `estado` varchar(30) NOT NULL DEFAULT 'Recibido',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `idCliente` int NOT NULL,
  `idEmpleado` int NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idPedido`),
  UNIQUE KEY `codigoTicket` (`codigoTicket`),
  KEY `fk_ped_cli` (`idCliente`),
  KEY `fk_ped_emp` (`idEmpleado`),
  CONSTRAINT `fk_ped_cli` FOREIGN KEY (`idCliente`) REFERENCES `Cliente` (`idCliente`) ON DELETE CASCADE,
  CONSTRAINT `fk_ped_emp` FOREIGN KEY (`idEmpleado`) REFERENCES `Empleado` (`idEmpleado`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Pedido`
--

LOCK TABLES `Pedido` WRITE;
/*!40000 ALTER TABLE `Pedido` DISABLE KEYS */;
INSERT INTO `Pedido` VALUES (1,'MC-20260901-TEST1','2026-09-01 08:00:00',NULL,'Recibido',27.00,1,3,NULL,NULL),(2,'MC-20260901-TEST2','2026-09-01 09:30:00',NULL,'En Proceso',53.00,2,3,NULL,NULL),(3,'MC-20260901-TEST3','2026-09-01 10:00:00',NULL,'Listo',25.00,3,4,NULL,NULL),(4,'MC-20261016-6FD58','2026-10-16 19:51:15',NULL,'Pagado',4.50,6,1,NULL,NULL),(5,'MC-20261016-4B722','2026-10-16 19:58:10',NULL,'Recibido',25.00,6,1,NULL,NULL),(6,'MC-20261018-C4191','2026-10-18 23:13:10',NULL,'Recibido',2.00,6,1,NULL,NULL),(7,'MC-20261028-D8653','2026-10-28 01:18:58',NULL,'En Proceso',40.00,7,1,NULL,NULL),(8,'MC-20261030-BEC3B','2026-10-30 00:58:25',NULL,'Recibido',9.00,6,1,NULL,NULL),(9,'MC-20261030-D54B1','2026-10-30 12:43:31',NULL,'Recibido',10.00,6,1,NULL,NULL),(10,'MC-20261030-7CDD8','2026-10-30 12:45:44',NULL,'Recibido',10.50,6,1,NULL,NULL),(11,'MC-20261030-92AFC','2026-10-30 12:50:05',NULL,'Recibido',9.00,6,1,NULL,NULL),(12,'MC-20261030-8A72A','2026-10-30 12:50:55',NULL,'Recibido',21.00,6,1,NULL,NULL),(13,'MC-20261030-79D58','2026-10-30 12:53:36',NULL,'Recibido',10.00,6,1,NULL,NULL),(14,'MC-20261030-3ADD2','2026-10-30 12:55:45',NULL,'Recibido',10.00,6,1,NULL,NULL),(15,'MC-20261030-F1516','2026-10-30 19:27:00',NULL,'Recibido',90.00,8,1,NULL,NULL),(16,'MC-20261030-526C6','2026-10-30 20:54:05',NULL,'Recibido',40.00,6,1,NULL,NULL),(17,'MC-20261030-911D3','2026-10-30 20:58:51',NULL,'Pagado',6.00,6,1,NULL,NULL),(18,'MC-20261030-40EDB','2026-10-30 21:22:27',NULL,'Recibido',38.00,9,1,NULL,NULL),(19,'MC-20261101-30816','2026-11-01 06:35:54',NULL,'Pagado',32.00,6,1,NULL,NULL),(20,'MC-20261106-BFB85','2026-11-06 19:45:56',NULL,'Recibido',20.00,10,1,NULL,NULL);
/*!40000 ALTER TABLE `Pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER `trg_pedido_antes_actualizar` BEFORE UPDATE ON `Pedido` FOR EACH ROW BEGIN IF NEW.estado = 'Entregado' AND OLD.estado != 'Entregado' THEN SET NEW.fechaEntrega = NOW(); END IF; END */;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER `trg_pedido_despues_actualizar_auditoria` AFTER UPDATE ON `Pedido` FOR EACH ROW BEGIN IF NEW.estado != OLD.estado THEN INSERT INTO AuditoriaEstado (idPedido, estadoAnterior, estadoNuevo, fechaCambio) VALUES (NEW.idPedido, OLD.estado, NEW.estado, NOW()); END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Servicio`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Servicio` (
  `idServicio` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `tiempoEstimado` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idServicio`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Servicio`
--

LOCK TABLES `Servicio` WRITE;
/*!40000 ALTER TABLE `Servicio` DISABLE KEYS */;
INSERT INTO `Servicio` VALUES (1,'Lavado Simple','2',NULL,NULL),(2,'Lavado y Planchado','4',NULL,NULL),(3,'Lavado en Seco','6',NULL,NULL),(4,'Planchado Especial','3',NULL,NULL);
/*!40000 ALTER TABLE `Servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ServicioPrenda`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServicioPrenda` (
  `idPrenda` int NOT NULL AUTO_INCREMENT,
  `nombrePrenda` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `idServicio` int NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idPrenda`),
  KEY `fk_pre_ser` (`idServicio`),
  CONSTRAINT `fk_pre_ser` FOREIGN KEY (`idServicio`) REFERENCES `Servicio` (`idServicio`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ServicioPrenda`
--

LOCK TABLES `ServicioPrenda` WRITE;
/*!40000 ALTER TABLE `ServicioPrenda` DISABLE KEYS */;
INSERT INTO `ServicioPrenda` VALUES (1,'Camisa',5.00,1,1,NULL,NULL),(2,'Pantalón',6.00,1,1,NULL,NULL),(3,'Polo',3.50,1,1,NULL,NULL),(4,'Ropa Interior',2.00,1,1,NULL,NULL),(5,'Calcetines (par)',1.50,1,1,NULL,NULL),(6,'Camisa formal',9.00,2,1,NULL,NULL),(7,'Pantalón formal',10.00,2,1,NULL,NULL),(8,'Terno (completo)',35.00,2,1,NULL,NULL),(9,'Vestido',18.00,2,1,NULL,NULL),(10,'Abrigo',25.00,3,1,NULL,NULL),(11,'Casaca cuero',30.00,3,1,NULL,NULL),(12,'Corbata',8.00,3,1,NULL,NULL),(13,'Saco',20.00,3,1,NULL,NULL),(14,'Camisa (solo plancha)',4.00,4,1,NULL,NULL),(15,'Pantalón (solo plancha)',5.00,4,1,NULL,NULL),(16,'Vestido formal (plancha)',12.00,4,1,NULL,NULL);
/*!40000 ALTER TABLE `ServicioPrenda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Sucursal`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Sucursal` (
  `idSucursal` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`idSucursal`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Sucursal`
--

LOCK TABLES `Sucursal` WRITE;
/*!40000 ALTER TABLE `Sucursal` DISABLE KEYS */;
INSERT INTO `Sucursal` VALUES (1,'MaryClean Centro','Av. Principal 123, Centro Histórico','01-4501234',NULL,NULL),(2,'MaryClean San Borja','Calle Las Flores 456, San Borja','01-4765432',NULL,NULL);
/*!40000 ALTER TABLE `Sucursal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int NOT NULL,
  `batch` int unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_pedidos_activos`
--

SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_pedidos_activos` AS SELECT 
 1 AS `idPedido`,
 1 AS `codigoTicket`,
 1 AS `fechaRecepcion`,
 1 AS `fechaEntrega`,
 1 AS `estado`,
 1 AS `total`,
 1 AS `idCliente`,
 1 AS `documentoCliente`,
 1 AS `cliente`,
 1 AS `telefonoCliente`,
 1 AS `idEmpleado`,
 1 AS `empleado`,
 1 AS `rolEmpleado`,
 1 AS `idSucursal`,
 1 AS `sucursal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_reporte_diario`
--

SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_reporte_diario` AS SELECT 
 1 AS `fechaPago`,
 1 AS `metodo`,
 1 AS `totalIngresos`,
 1 AS `cantidadTransacciones`,
 1 AS `montoMinimo`,
 1 AS `montoMaximo`,
 1 AS `montoPromedio`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'defaultdb'
--

--
-- Dumping routines for database 'defaultdb'
--
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE "sp_cierre_caja"(IN p_fecha DATE)
BEGIN SELECT metodo, COUNT(idPago) AS cantidadTransacciones, SUM(monto) AS total_ingresos, MIN(monto) AS montoMinimo, MAX(monto) AS montoMaximo FROM Pago WHERE DATE(fechaPago) = p_fecha GROUP BY metodo WITH ROLLUP; END ;;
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
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE "sp_registrar_recepcion"(IN p_codigoTicket VARCHAR(20), IN p_fechaRecepcion DATETIME, IN p_idCliente INT UNSIGNED, IN p_idEmpleado INT UNSIGNED, OUT p_idPedidoGenerado INT UNSIGNED)
BEGIN DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END; START TRANSACTION; INSERT INTO Pedido (codigoTicket, fechaRecepcion, estado, total, idCliente, idEmpleado) VALUES (p_codigoTicket, p_fechaRecepcion, 'Recibido', 0.00, p_idCliente, p_idEmpleado); SET p_idPedidoGenerado = LAST_INSERT_ID(); COMMIT; END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_pedidos_activos`
--

/*!50001 DROP VIEW IF EXISTS `v_pedidos_activos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_pedidos_activos` AS select `p`.`idPedido` AS `idPedido`,`p`.`codigoTicket` AS `codigoTicket`,`p`.`fechaRecepcion` AS `fechaRecepcion`,`p`.`fechaEntrega` AS `fechaEntrega`,`p`.`estado` AS `estado`,`p`.`total` AS `total`,`c`.`idCliente` AS `idCliente`,`c`.`documento` AS `documentoCliente`,`c`.`nombres` AS `cliente`,`c`.`telefono` AS `telefonoCliente`,`e`.`idEmpleado` AS `idEmpleado`,`e`.`nombres` AS `empleado`,`e`.`rol` AS `rolEmpleado`,`s`.`idSucursal` AS `idSucursal`,`s`.`nombre` AS `sucursal` from (((`Pedido` `p` join `Cliente` `c` on((`c`.`idCliente` = `p`.`idCliente`))) join `Empleado` `e` on((`e`.`idEmpleado` = `p`.`idEmpleado`))) join `Sucursal` `s` on((`s`.`idSucursal` = `e`.`idSucursal`))) where (`p`.`estado` not in ('Entregado','Cancelado')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_reporte_diario`
--

/*!50001 DROP VIEW IF EXISTS `v_reporte_diario`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_reporte_diario` AS select cast(`pago`.`fechaPago` as date) AS `fechaPago`,`pago`.`metodo` AS `metodo`,sum(`pago`.`monto`) AS `totalIngresos`,count(`pago`.`idPago`) AS `cantidadTransacciones`,min(`pago`.`monto`) AS `montoMinimo`,max(`pago`.`monto`) AS `montoMaximo`,avg(`pago`.`monto`) AS `montoPromedio` from `Pago` `pago` group by cast(`pago`.`fechaPago` as date),`pago`.`metodo` order by cast(`pago`.`fechaPago` as date) desc,`pago`.`metodo` */;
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

-- Dump completed on 2026-12-01 17:53:47
