-- Jamin Opdracht 4 - importeer in een leeg MySQL-schema.
-- Zeven domeintabellen met testdata, zes foreign keys en twaalf procedures.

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
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Product` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) NOT NULL,
  `Barcode` varchar(13) NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `Product` VALUES
  (1,'Mintnopjes','8719587231278',b'1',NULL,'2026-12-13 14:10:15.708007','2026-12-13 14:10:15.708011'),
  (2,'Schoolkrijt','8719587326713',b'1',NULL,'2026-12-13 14:10:15.708068','2026-12-13 14:10:15.708069'),
  (3,'Honingdrop','8719587327836',b'1',NULL,'2026-12-13 14:10:15.708086','2026-12-13 14:10:15.708086'),
  (4,'Zure Beren','8719587321441',b'1',NULL,'2026-12-13 14:10:15.708091','2026-12-13 14:10:15.708091'),
  (5,'Cola Flesjes','8719587321237',b'1',NULL,'2026-12-13 14:10:15.708095','2026-12-13 14:10:15.708095'),
  (6,'Turtles','8719587322245',b'1',NULL,'2026-12-13 14:10:15.708113','2026-12-13 14:10:15.708113'),
  (7,'Witte Muizen','8719587328256',b'1',NULL,'2026-12-13 14:10:15.708117','2026-12-13 14:10:15.708118'),
  (8,'Reuzen Slangen','8719587325641',b'1',NULL,'2026-12-13 14:10:15.708122','2026-12-13 14:10:15.708122'),
  (9,'Zoute Rijen','8719587322739',b'1',NULL,'2026-12-13 14:10:15.708127','2026-12-13 14:10:15.708127'),
  (10,'Winegums','8719587327527',b'0',NULL,'2026-12-13 14:10:15.708131','2026-12-13 14:10:15.898440'),
  (11,'Drop Munten','8719587322345',b'1',NULL,'2026-12-13 14:10:15.708135','2026-12-13 14:10:15.708135'),
  (12,'Kruis Drop','8719587322265',b'1',NULL,'2026-12-13 14:10:15.708139','2026-12-13 14:10:15.708139'),
  (13,'Zoute Ruitjes','8719587323256',b'1',NULL,'2026-12-13 14:10:15.708143','2026-12-13 14:10:15.708143'),
  (14,'Drop ninja\'s','8719587323277',b'1',NULL,'2026-12-13 14:10:16.076576','2026-12-13 14:10:16.076579');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Contact` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `Straat` varchar(50) NOT NULL,
  `Huisnummer` int unsigned NOT NULL,
  `Postcode` varchar(10) NOT NULL,
  `Stad` varchar(50) NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `Contact` VALUES
  (1,'Van Gilslaan',34,'1045CB','Hilvarenbeek',b'1',NULL,'2026-12-13 14:10:15.967601','2026-12-13 14:10:15.967601'),
  (2,'Den Dolderpad',2,'1067RC','Utrecht',b'1',NULL,'2026-12-13 14:10:15.967601','2026-12-13 14:10:15.967601'),
  (3,'Fredo Raalteweg',257,'1236OP','Nijmegen',b'1',NULL,'2026-12-13 14:10:15.967601','2026-12-13 14:10:15.967601'),
  (4,'Bertrand Russellhof',21,'2034AP','Den Haag',b'1',NULL,'2026-12-13 14:10:15.967601','2026-12-13 14:10:15.967601'),
  (5,'Leon van Bonstraat',213,'145XC','Lunteren',b'1',NULL,'2026-12-13 14:10:15.967601','2026-12-13 14:10:15.967601'),
  (6,'Bea van Lingenlaan',234,'2197FG','Sint Pancras',b'1',NULL,'2026-12-13 14:10:15.967601','2026-12-13 14:10:15.967601');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Leverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) NOT NULL,
  `ContactPersoon` varchar(50) NOT NULL,
  `LeverancierNummer` varchar(15) NOT NULL,
  `Mobiel` varchar(12) NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  `ContactId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `ContactId` (`ContactId`),
  CONSTRAINT `FK_Leverancier_Contact` FOREIGN KEY (`ContactId`) REFERENCES `Contact` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `Leverancier` VALUES
  (1,'Venco','Bert van Linge','L1029384719','06-28493827',b'1',NULL,'2026-12-13 14:10:15.728708','2026-12-13 14:10:15.728711',1),
  (2,'Astra Sweets','Jasper del Monte','L1029284315','06-39398734',b'1',NULL,'2026-12-13 14:10:15.728767','2026-12-13 14:10:15.728768',2),
  (3,'Haribo','Sven Stalman','L1029324748','06-24383291',b'1',NULL,'2026-12-13 14:10:15.728784','2026-12-13 14:10:15.728785',3),
  (4,'Basset','Joyce Stelterberg','L1023845773','06-48293823',b'1',NULL,'2026-12-13 14:10:15.728790','2026-12-13 14:10:15.728790',4),
  (5,'De Bron','Remco Veenstra','L1023857736','06-34291234',b'1',NULL,'2026-12-13 14:10:15.728794','2026-12-13 14:10:15.728795',5),
  (6,'Quality Street','Johan Nooij','L1029234586','06-23458456',b'1',NULL,'2026-12-13 14:10:15.894096','2026-12-13 14:10:15.894099',6),
  (7,'Hom Ken Food','Hom Ken','L1029234599','06-23458477',b'1',NULL,'2026-12-13 14:10:16.079373','2026-12-13 14:10:16.079375',NULL);
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Allergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(30) NOT NULL,
  `Omschrijving` varchar(100) NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `Allergeen` VALUES
  (1,'Gluten','Dit product bevat gluten',b'1',NULL,'2026-12-13 14:10:15.750418','2026-12-13 14:10:15.750421'),
  (2,'Gelatine','Dit product bevat gelatine',b'1',NULL,'2026-12-13 14:10:15.750486','2026-12-13 14:10:15.750486'),
  (3,'AZO-Kleurstof','Dit product bevat AZO-kleurstoffen',b'1',NULL,'2026-12-13 14:10:15.750502','2026-12-13 14:10:15.750503'),
  (4,'Lactose','Dit product bevat lactose',b'1',NULL,'2026-12-13 14:10:15.750508','2026-12-13 14:10:15.750508'),
  (5,'Soja','Dit product bevat soja',b'1',NULL,'2026-12-13 14:10:15.750512','2026-12-13 14:10:15.750512');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Magazijn` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `VerpakkingsEenheidInKg` decimal(4,1) NOT NULL,
  `AantalAanwezig` smallint unsigned DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_Magazijn_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_Magazijn_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `Product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `Magazijn` VALUES
  (1,1,5.0,453,b'1',NULL,'2026-12-13 14:10:15.782634','2026-12-13 14:10:15.782637'),
  (2,2,2.5,400,b'1',NULL,'2026-12-13 14:10:15.782699','2026-12-13 14:10:15.782699'),
  (3,3,5.0,1,b'1',NULL,'2026-12-13 14:10:15.782720','2026-12-13 14:10:15.782721'),
  (4,4,1.0,800,b'1',NULL,'2026-12-13 14:10:15.782729','2026-12-13 14:10:15.782729'),
  (5,5,3.0,234,b'1',NULL,'2026-12-13 14:10:15.782736','2026-12-13 14:10:15.782736'),
  (6,6,2.0,345,b'1',NULL,'2026-12-13 14:10:15.782743','2026-12-13 14:10:15.782743'),
  (7,7,1.0,795,b'1',NULL,'2026-12-13 14:10:15.782750','2026-12-13 14:10:15.782750'),
  (8,8,10.0,233,b'1',NULL,'2026-12-13 14:10:15.782757','2026-12-13 14:10:15.782757'),
  (9,9,2.5,123,b'1',NULL,'2026-12-13 14:10:15.782764','2026-12-13 14:10:15.782764'),
  (10,10,3.0,NULL,b'1',NULL,'2026-12-13 14:10:15.782771','2026-12-13 14:10:15.782771'),
  (11,11,2.0,367,b'1',NULL,'2026-12-13 14:10:15.782779','2026-12-13 14:10:15.782779'),
  (12,12,1.0,467,b'1',NULL,'2026-12-13 14:10:15.782786','2026-12-13 14:10:15.782787'),
  (13,13,5.0,20,b'1',NULL,'2026-12-13 14:10:15.782793','2026-12-13 14:10:15.782793');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProductPerAllergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `AllergeenId` tinyint unsigned NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerAllergeen_ProductId_Product_Id` (`ProductId`),
  KEY `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` (`AllergeenId`),
  CONSTRAINT `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` FOREIGN KEY (`AllergeenId`) REFERENCES `Allergeen` (`Id`),
  CONSTRAINT `FK_ProductPerAllergeen_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `Product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `ProductPerAllergeen` VALUES
  (1,1,2,b'1',NULL,'2026-12-13 14:10:15.828348','2026-12-13 14:10:15.828352'),
  (2,1,1,b'1',NULL,'2026-12-13 14:10:15.828457','2026-12-13 14:10:15.828458'),
  (3,1,3,b'1',NULL,'2026-12-13 14:10:15.828484','2026-12-13 14:10:15.828485'),
  (4,3,4,b'1',NULL,'2026-12-13 14:10:15.828498','2026-12-13 14:10:15.828498'),
  (5,6,5,b'1',NULL,'2026-12-13 14:10:15.828511','2026-12-13 14:10:15.828511'),
  (6,9,2,b'1',NULL,'2026-12-13 14:10:15.828524','2026-12-13 14:10:15.828524'),
  (7,9,5,b'1',NULL,'2026-12-13 14:10:15.828540','2026-12-13 14:10:15.828540'),
  (8,10,2,b'1',NULL,'2026-12-13 14:10:15.828553','2026-12-13 14:10:15.828553'),
  (9,12,4,b'1',NULL,'2026-12-13 14:10:15.828566','2026-12-13 14:10:15.828566'),
  (10,13,1,b'1',NULL,'2026-12-13 14:10:15.828580','2026-12-13 14:10:15.828580'),
  (11,13,4,b'1',NULL,'2026-12-13 14:10:15.828593','2026-12-13 14:10:15.828593'),
  (12,13,5,b'1',NULL,'2026-12-13 14:10:15.828607','2026-12-13 14:10:15.828607'),
  (13,14,5,b'1',NULL,'2026-12-13 14:10:16.082518','2026-12-13 14:10:16.082520');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProductPerLeverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `LeverancierId` tinyint unsigned NOT NULL,
  `ProductId` tinyint unsigned NOT NULL,
  `DatumLevering` date NOT NULL,
  `Aantal` smallint unsigned NOT NULL,
  `DatumEerstVolgendeLevering` date DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL,
  `DatumGewijzigd` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` (`LeverancierId`),
  KEY `FK_ProductPerLeverancier_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` FOREIGN KEY (`LeverancierId`) REFERENCES `Leverancier` (`Id`),
  CONSTRAINT `FK_ProductPerLeverancier_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `Product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT INTO `ProductPerLeverancier` VALUES
  (1,1,1,'2023-04-09',23,'2023-04-16',b'1',NULL,'2026-12-13 14:10:15.884387','2026-12-13 14:10:15.884389'),
  (2,1,1,'2023-04-18',21,'2023-04-25',b'1',NULL,'2026-12-13 14:10:15.884460','2026-12-13 14:10:15.884461'),
  (3,1,2,'2023-04-09',12,'2023-04-16',b'1',NULL,'2026-12-13 14:10:15.884483','2026-12-13 14:10:15.884483'),
  (4,1,3,'2023-04-10',11,'2023-04-17',b'1',NULL,'2026-12-13 14:10:15.884493','2026-12-13 14:10:15.884493'),
  (5,2,4,'2023-04-14',16,'2023-04-21',b'1',NULL,'2026-12-13 14:10:15.884503','2026-12-13 14:10:15.884503'),
  (6,2,4,'2023-04-21',23,'2023-04-28',b'1',NULL,'2026-12-13 14:10:15.884511','2026-12-13 14:10:15.884511'),
  (7,2,5,'2023-04-14',45,'2023-04-21',b'1',NULL,'2026-12-13 14:10:15.884520','2026-12-13 14:10:15.884520'),
  (8,2,6,'2023-04-14',30,'2023-04-21',b'1',NULL,'2026-12-13 14:10:15.884528','2026-12-13 14:10:15.884529'),
  (9,3,7,'2023-04-12',12,'2023-04-19',b'1',NULL,'2026-12-13 14:10:15.884537','2026-12-13 14:10:15.884537'),
  (10,3,7,'2023-04-19',23,'2023-04-26',b'1',NULL,'2026-12-13 14:10:15.884547','2026-12-13 14:10:15.884547'),
  (11,3,8,'2023-04-10',12,'2023-04-17',b'1',NULL,'2026-12-13 14:10:15.884555','2026-12-13 14:10:15.884555'),
  (12,3,9,'2023-04-11',1,'2023-04-18',b'1',NULL,'2026-12-13 14:10:15.884563','2026-12-13 14:10:15.884563'),
  (13,4,10,'2023-04-16',24,'2023-04-30',b'1',NULL,'2026-12-13 14:10:15.884571','2026-12-13 14:10:15.884571'),
  (14,5,11,'2023-04-10',47,'2023-04-17',b'1',NULL,'2026-12-13 14:10:15.884580','2026-12-13 14:10:15.884580'),
  (15,5,11,'2023-04-19',60,'2023-04-26',b'1',NULL,'2026-12-13 14:10:15.884589','2026-12-13 14:10:15.884589'),
  (16,5,12,'2023-04-11',45,NULL,b'1',NULL,'2026-12-13 14:10:15.884597','2026-12-13 14:10:15.884597'),
  (17,5,13,'2023-04-12',23,NULL,b'1',NULL,'2026-12-13 14:10:15.884605','2026-12-13 14:10:15.884605'),
  (18,7,14,'2023-04-14',20,NULL,b'1',NULL,'2026-12-13 14:10:16.086065','2026-12-13 14:10:16.086067');
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetAllergenen`()
BEGIN
    SELECT Id, Naam
    FROM Allergeen
    WHERE IsActief = 1
    ORDER BY Naam;
END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetGeleverdeProducten`(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
                -- Haal de producten op van één leverancier
                -- Gebruik MAX(DatumLevering) zodat elk product maar één keer verschijnt
                -- Sorteer op AantalAanwezig aflopend
                SELECT
                    p.Id AS ProductId,
                    p.Naam AS ProductNaam,
                    p.Barcode,
                    p.IsActief,
                    m.VerpakkingsEenheidInKg,
                    m.AantalAanwezig,
                    MAX(ppl.DatumLevering) AS LaatsteLeverdatum,
                    MAX(ppl.DatumLevering) AS LaatsteLeverbatum
                FROM ProductPerLeverancier ppl
                INNER JOIN Product p ON p.Id = ppl.ProductId
                INNER JOIN Magazijn m ON m.ProductId = p.Id
                WHERE ppl.LeverancierId = p_LeverancierId
                GROUP BY p.Id, p.Naam, p.Barcode, p.IsActief, m.VerpakkingsEenheidInKg, m.AantalAanwezig
                ORDER BY m.AantalAanwezig DESC;
            END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetGeleverdeProductenPagina`(IN p_LeverancierId TINYINT UNSIGNED, IN p_Offset INT UNSIGNED)
BEGIN
    SELECT p.Id AS ProductId, p.Naam AS ProductNaam, p.Barcode, p.IsActief,
           m.VerpakkingsEenheidInKg, m.AantalAanwezig,
           MAX(ppl.DatumLevering) AS LaatsteLeverdatum
    FROM ProductPerLeverancier ppl
    INNER JOIN Product p ON p.Id = ppl.ProductId
    LEFT JOIN Magazijn m ON m.ProductId = p.Id
    WHERE ppl.LeverancierId = p_LeverancierId
    GROUP BY p.Id, p.Naam, p.Barcode, p.IsActief, m.VerpakkingsEenheidInKg, m.AantalAanwezig
    ORDER BY m.AantalAanwezig DESC, p.Id ASC, m.VerpakkingsEenheidInKg ASC
    LIMIT 4 OFFSET p_Offset;

    SELECT COUNT(*) AS Totaal
    FROM (
        SELECT DISTINCT p.Id, m.VerpakkingsEenheidInKg, m.AantalAanwezig
        FROM ProductPerLeverancier ppl
        INNER JOIN Product p ON p.Id = ppl.ProductId
        LEFT JOIN Magazijn m ON m.ProductId = p.Id
        WHERE ppl.LeverancierId = p_LeverancierId
    ) AS Producten;
END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetLeverancierDetails`(IN p_Id INT UNSIGNED)
BEGIN
    SELECT l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel,
           c.Straat, c.Huisnummer, c.Postcode, c.Stad
    FROM Leverancier l
    LEFT JOIN Contact c ON c.Id = l.ContactId
    WHERE l.Id = p_Id;
END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetLeverancierGegevensVanProduct`(
    IN p_ProductId INT UNSIGNED,
    IN p_Limiet INT UNSIGNED,
    IN p_Offset INT UNSIGNED
)
BEGIN
    SELECT Id, Naam FROM Product WHERE Id = p_ProductId;

    SELECT l.Id, l.Naam, l.ContactPersoon, l.Mobiel,
           c.Stad, c.Straat, c.Huisnummer
    FROM Leverancier l
    LEFT JOIN Contact c ON c.Id = l.ContactId
    WHERE EXISTS (
        SELECT 1 FROM ProductPerLeverancier ppl
        WHERE ppl.LeverancierId = l.Id AND ppl.ProductId = p_ProductId
    )
    ORDER BY l.Naam, l.Id
    LIMIT p_Limiet OFFSET p_Offset;

    SELECT COUNT(DISTINCT LeverancierId) AS Totaal
    FROM ProductPerLeverancier
    WHERE ProductId = p_ProductId;
END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetLeveranciersOverzicht`()
BEGIN
                -- Haal alle leveranciers op met het aantal VERSCHILLENDE producten
                -- Leveranciers worden gesorteerd op aantal producten (aflopend), daarna alfabetisch
                SELECT
                    l.Id,
                    l.Naam,
                    l.ContactPersoon,
                    l.LeverancierNummer,
                    l.Mobiel,
                    COUNT(DISTINCT ppl.ProductId) AS AantalProducten
                FROM Leverancier l
                LEFT JOIN ProductPerLeverancier ppl ON ppl.LeverancierId = l.Id
                GROUP BY l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel
                ORDER BY AantalProducten DESC, l.Naam ASC;
            END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetLeveranciersOverzichtPagina`(IN p_Offset INT UNSIGNED)
BEGIN
    SELECT l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel,
           COUNT(DISTINCT ppl.ProductId) AS AantalProducten
    FROM Leverancier l
    LEFT JOIN ProductPerLeverancier ppl ON ppl.LeverancierId = l.Id
    GROUP BY l.Id, l.Naam, l.ContactPersoon, l.LeverancierNummer, l.Mobiel
    ORDER BY AantalProducten DESC, l.Naam ASC, l.Id ASC
    LIMIT 4 OFFSET p_Offset;

    SELECT COUNT(*) AS Totaal FROM Leverancier;
END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetLeveranciersPagina`(IN p_Offset INT UNSIGNED)
BEGIN
    SELECT Id, Naam, ContactPersoon, LeverancierNummer, Mobiel
    FROM Leverancier ORDER BY Id LIMIT 4 OFFSET p_Offset;
    SELECT COUNT(*) AS Totaal FROM Leverancier;
END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetLeveringProduct`(
                IN p_ProductId TINYINT UNSIGNED,
                IN p_LeverancierId TINYINT UNSIGNED
            )
BEGIN
                -- Haal productgegevens op voor het leveringsformulier
                -- Controleer expliciet via ProductPerLeverancier of de leverancier dit product levert
                SELECT
                    p.Id AS ProductId,
                    p.Naam AS ProductNaam,
                    p.Barcode,
                    p.IsActief,
                    l.Id AS LeverancierId,
                    l.Naam AS LeverancierNaam,
                    l.ContactPersoon,
                    l.LeverancierNummer,
                    l.Mobiel,
                    m.VerpakkingsEenheidInKg,
                    m.AantalAanwezig
                FROM Product p
                INNER JOIN ProductPerLeverancier ppl ON ppl.ProductId = p.Id AND ppl.LeverancierId = p_LeverancierId
                INNER JOIN Leverancier l ON l.Id = ppl.LeverancierId
                INNER JOIN Magazijn m ON m.ProductId = p.Id
                WHERE p.Id = p_ProductId
                LIMIT 1;
            END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_GetProductenMetAllergenenPagina`(
    IN p_AllergeenId TINYINT UNSIGNED,
    IN p_Limiet INT UNSIGNED,
    IN p_Offset INT UNSIGNED
)
BEGIN
    SELECT p.Id AS ProductId, p.Naam AS ProductNaam,
           a.Naam AS AllergeenNaam, a.Omschrijving, m.AantalAanwezig
    FROM ProductPerAllergeen ppa
    INNER JOIN Product p ON p.Id = ppa.ProductId
    INNER JOIN Allergeen a ON a.Id = ppa.AllergeenId
    LEFT JOIN Magazijn m ON m.ProductId = p.Id
    WHERE ppa.IsActief = 1 AND a.IsActief = 1
      AND (p_AllergeenId IS NULL OR a.Id = p_AllergeenId)
    ORDER BY p.Naam, a.Naam, ppa.Id, m.Id
    LIMIT p_Limiet OFFSET p_Offset;

    SELECT COUNT(*) AS Totaal
    FROM ProductPerAllergeen ppa
    INNER JOIN Allergeen a ON a.Id = ppa.AllergeenId
    LEFT JOIN Magazijn m ON m.ProductId = ppa.ProductId
    WHERE ppa.IsActief = 1 AND a.IsActief = 1
      AND (p_AllergeenId IS NULL OR a.Id = p_AllergeenId);
END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_VoegProductLeveringToe`(
                IN p_LeverancierId TINYINT UNSIGNED,
                IN p_ProductId TINYINT UNSIGNED,
                IN p_Aantal SMALLINT UNSIGNED,
                IN p_DatumEerstVolgendeLevering DATE,
                OUT p_ResultCode TINYINT,
                OUT p_ResultMessage VARCHAR(255)
            )
BEGIN
                DECLARE v_IsActief BIT;
                DECLARE v_HeeftLeverancier INT;

                -- Foutafhandeling: rollback bij een fout
                DECLARE EXIT HANDLER FOR SQLEXCEPTION
                BEGIN
                    ROLLBACK;
                    SET p_ResultCode = -1;
                    SET p_ResultMessage = 'Er is een databasefout opgetreden';
                END;

                -- Stap 1: Valideer aantal
                IF p_Aantal IS NULL OR p_Aantal <= 0 THEN
                    SET p_ResultCode = 4;
                    SET p_ResultMessage = 'Aantal moet groter zijn dan 0';
                ELSE
                    -- Stap 2: Controleer of het product bestaat en actief is
                    SELECT IsActief INTO v_IsActief
                    FROM Product
                    WHERE Id = p_ProductId
                    LIMIT 1;

                    IF v_IsActief IS NULL THEN
                        SET p_ResultCode = 2;
                        SET p_ResultMessage = 'Product niet gevonden';
                    ELSEIF v_IsActief = 0 THEN
                        -- Product is inactief: levering mag NIET worden opgeslagen
                        SET p_ResultCode = 1;
                        SET p_ResultMessage = 'Product is inactief';
                    ELSE
                        -- Stap 3: Controleer of de leverancier dit product levert
                        SELECT COUNT(*) INTO v_HeeftLeverancier
                        FROM ProductPerLeverancier
                        WHERE LeverancierId = p_LeverancierId AND ProductId = p_ProductId;

                        IF v_HeeftLeverancier = 0 THEN
                            SET p_ResultCode = 3;
                            SET p_ResultMessage = 'Leverancier levert dit product niet';
                        ELSE
                            -- Stap 4: Alles klopt, voer de transactie uit
                            START TRANSACTION;

                            -- Voeg de nieuwe levering toe aan ProductPerLeverancier
                            INSERT INTO ProductPerLeverancier
                                (LeverancierId, ProductId, DatumLevering, Aantal, DatumEerstVolgendeLevering, IsActief, Opmerking, DatumAangemaakt, DatumGewijzigd)
                            VALUES
                                (p_LeverancierId, p_ProductId, CURDATE(), p_Aantal, p_DatumEerstVolgendeLevering, 1, NULL, SYSDATE(6), SYSDATE(6));

                            -- Verhoog de voorraad in het Magazijn
                            UPDATE Magazijn
                            SET AantalAanwezig = COALESCE(AantalAanwezig, 0) + p_Aantal,
                                DatumGewijzigd = SYSDATE(6)
                            WHERE ProductId = p_ProductId;

                            COMMIT;

                            SET p_ResultCode = 0;
                            SET p_ResultMessage = 'Levering succesvol toegevoegd';
                        END IF;
                    END IF;
                END IF;
            END ;;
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
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `sp_WijzigLeverancier`(
    IN p_Id INT UNSIGNED, IN p_Naam VARCHAR(50), IN p_ContactPersoon VARCHAR(50),
    IN p_LeverancierNummer VARCHAR(15), IN p_Mobiel VARCHAR(12),
    IN p_Straat VARCHAR(50), IN p_Huisnummer INT UNSIGNED,
    IN p_Postcode VARCHAR(10), IN p_Stad VARCHAR(50), IN p_SimuleerStoring BOOLEAN
)
BEGIN
    DECLARE v_ContactId INT UNSIGNED;
    DECLARE v_Gevonden BOOLEAN DEFAULT TRUE;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_Gevonden = FALSE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT ContactId INTO v_ContactId FROM Leverancier WHERE Id = p_Id FOR UPDATE;
    IF NOT v_Gevonden THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Leverancier bestaat niet';
    END IF;

    IF v_ContactId IS NULL THEN
        INSERT INTO Contact (Straat, Huisnummer, Postcode, Stad)
        VALUES
  (p_Straat, p_Huisnummer, p_Postcode, p_Stad);
        SET v_ContactId = LAST_INSERT_ID();
    ELSE
        UPDATE Contact SET Straat = p_Straat, Huisnummer = p_Huisnummer,
            Postcode = p_Postcode, Stad = p_Stad, DatumGewijzigd = CURRENT_TIMESTAMP(6)
        WHERE Id = v_ContactId;
    END IF;

    UPDATE Leverancier SET Naam = p_Naam, ContactPersoon = p_ContactPersoon,
        LeverancierNummer = p_LeverancierNummer, Mobiel = p_Mobiel,
        ContactId = v_ContactId, DatumGewijzigd = CURRENT_TIMESTAMP(6)
    WHERE Id = p_Id;

    IF p_SimuleerStoring THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gesimuleerde opslagstoring';
    END IF;

    COMMIT;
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

