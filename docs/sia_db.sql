-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: sia_db
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `__efmigrationshistory`
--

DROP TABLE IF EXISTS `__efmigrationshistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) NOT NULL,
  `ProductVersion` varchar(32) NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `__efmigrationshistory`
--

LOCK TABLES `__efmigrationshistory` WRITE;
/*!40000 ALTER TABLE `__efmigrationshistory` DISABLE KEYS */;
INSERT INTO `__efmigrationshistory` VALUES ('20261013074844_InitialCreate','8.0.31');
/*!40000 ALTER TABLE `__efmigrationshistory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `accounts` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Code` varchar(20) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Category` varchar(30) NOT NULL,
  `NormalBalance` varchar(10) NOT NULL,
  `Balance` decimal(18,2) NOT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `ParentAccountId` int(11) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Accounts_Code` (`Code`),
  KEY `IX_Accounts_ParentAccountId` (`ParentAccountId`),
  CONSTRAINT `FK_Accounts_Accounts_ParentAccountId` FOREIGN KEY (`ParentAccountId`) REFERENCES `accounts` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,'1-1001','Kas','AsetLancar','Debit',58756942.00,NULL,1,NULL,'2026-12-10 09:11:08.966325','2026-12-18 23:37:49.346506',0,NULL),(2,'1-1002','Bank','AsetLancar','Debit',192205352.00,NULL,1,NULL,'2026-12-10 09:11:08.966325','2026-12-18 23:37:49.434363',0,NULL),(3,'1-1003','Piutang Usaha','AsetLancar','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(4,'1-1004','Persediaan Barang Dagang (Aki)','AsetLancar','Debit',91310980.00,NULL,1,NULL,'2026-12-10 09:11:08.966325','2026-12-18 23:37:49.481674',0,NULL),(5,'1-1005','Perlengkapan Toko','AsetLancar','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(6,'1-2001','Peralatan Toko','AsetTetap','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(7,'1-2002','Akumulasi Penyusutan Peralatan','AsetTetap','Credit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(8,'2-1001','Utang Usaha','LiabilitasJangkaPendek','Credit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(9,'2-2001','Utang Bank','LiabilitasJangkaPanjang','Credit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(10,'3-1001','Modal Pemilik','Ekuitas','Credit',350000000.00,NULL,1,NULL,'2026-12-10 09:11:08.966325','2026-12-18 23:37:44.424605',0,NULL),(11,'3-1002','Prive Pemilik','Ekuitas','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(12,'4-1001','Penjualan','Pendapatan','Credit',48535970.00,NULL,1,NULL,'2026-12-10 09:11:08.966325','2026-12-18 23:37:49.434363',0,NULL),(13,'4-1002','Retur Penjualan','Pendapatan','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(14,'4-2001','Pendapatan Lain-lain','PendapatanLainLain','Credit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(15,'5-1001','Harga Pokok Penjualan','BebanPokokPenjualan','Debit',56262696.00,NULL,1,NULL,'2026-12-10 09:11:08.966325','2026-12-18 23:37:49.481674',0,NULL),(16,'5-1002','Retur Pembelian','BebanPokokPenjualan','Credit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(17,'6-1001','Beban Gaji','BebanOperasional','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(18,'6-1002','Beban Sewa','BebanOperasional','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(19,'6-1003','Beban Listrik, Air & Telepon','BebanOperasional','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(20,'6-1004','Beban Penyusutan','BebanOperasional','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL),(21,'7-1001','Beban Lain-lain','BebanLainLain','Debit',0.00,NULL,1,NULL,'2026-12-10 09:11:08.966325',NULL,0,NULL);
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetroleclaims`
--

DROP TABLE IF EXISTS `aspnetroleclaims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspnetroleclaims` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `RoleId` varchar(255) NOT NULL,
  `ClaimType` longtext DEFAULT NULL,
  `ClaimValue` longtext DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AspNetRoleClaims_RoleId` (`RoleId`),
  CONSTRAINT `FK_AspNetRoleClaims_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetroleclaims`
--

LOCK TABLES `aspnetroleclaims` WRITE;
/*!40000 ALTER TABLE `aspnetroleclaims` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetroleclaims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetroles`
--

DROP TABLE IF EXISTS `aspnetroles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspnetroles` (
  `Id` varchar(255) NOT NULL,
  `Name` varchar(256) DEFAULT NULL,
  `NormalizedName` varchar(256) DEFAULT NULL,
  `ConcurrencyStamp` longtext DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `RoleNameIndex` (`NormalizedName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetroles`
--

LOCK TABLES `aspnetroles` WRITE;
/*!40000 ALTER TABLE `aspnetroles` DISABLE KEYS */;
INSERT INTO `aspnetroles` VALUES ('3ab6ef42-fa67-41e9-bf39-3c1f8c58a4c2','Viewer','VIEWER',NULL),('747fc569-35bd-45c2-a70a-23feceb62c68','Staff','STAFF',NULL),('8c2771a3-9b13-4f18-915c-2c9a74ab1fb4','Admin','ADMIN',NULL);
/*!40000 ALTER TABLE `aspnetroles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetuserclaims`
--

DROP TABLE IF EXISTS `aspnetuserclaims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspnetuserclaims` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `UserId` varchar(255) NOT NULL,
  `ClaimType` longtext DEFAULT NULL,
  `ClaimValue` longtext DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AspNetUserClaims_UserId` (`UserId`),
  CONSTRAINT `FK_AspNetUserClaims_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetuserclaims`
--

LOCK TABLES `aspnetuserclaims` WRITE;
/*!40000 ALTER TABLE `aspnetuserclaims` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetuserclaims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetuserlogins`
--

DROP TABLE IF EXISTS `aspnetuserlogins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspnetuserlogins` (
  `LoginProvider` varchar(255) NOT NULL,
  `ProviderKey` varchar(255) NOT NULL,
  `ProviderDisplayName` longtext DEFAULT NULL,
  `UserId` varchar(255) NOT NULL,
  PRIMARY KEY (`LoginProvider`,`ProviderKey`),
  KEY `IX_AspNetUserLogins_UserId` (`UserId`),
  CONSTRAINT `FK_AspNetUserLogins_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetuserlogins`
--

LOCK TABLES `aspnetuserlogins` WRITE;
/*!40000 ALTER TABLE `aspnetuserlogins` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetuserlogins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetuserroles`
--

DROP TABLE IF EXISTS `aspnetuserroles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspnetuserroles` (
  `UserId` varchar(255) NOT NULL,
  `RoleId` varchar(255) NOT NULL,
  PRIMARY KEY (`UserId`,`RoleId`),
  KEY `IX_AspNetUserRoles_RoleId` (`RoleId`),
  CONSTRAINT `FK_AspNetUserRoles_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_AspNetUserRoles_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetuserroles`
--

LOCK TABLES `aspnetuserroles` WRITE;
/*!40000 ALTER TABLE `aspnetuserroles` DISABLE KEYS */;
INSERT INTO `aspnetuserroles` VALUES ('21fdb6a2-535e-40d7-a6bd-601a20cd1101','747fc569-35bd-45c2-a70a-23feceb62c68'),('814441d6-d59b-4d8d-aaff-c2e14df3e12c','8c2771a3-9b13-4f18-915c-2c9a74ab1fb4'),('93ed7e9e-0e25-4374-90d2-242aa3c352c2','3ab6ef42-fa67-41e9-bf39-3c1f8c58a4c2');
/*!40000 ALTER TABLE `aspnetuserroles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetusers`
--

DROP TABLE IF EXISTS `aspnetusers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspnetusers` (
  `Id` varchar(255) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `IsActive` tinyint(1) NOT NULL DEFAULT 1,
  `CreatedAt` datetime(6) NOT NULL,
  `UserName` varchar(256) DEFAULT NULL,
  `NormalizedUserName` varchar(256) DEFAULT NULL,
  `Email` varchar(256) DEFAULT NULL,
  `NormalizedEmail` varchar(256) DEFAULT NULL,
  `EmailConfirmed` tinyint(1) NOT NULL,
  `PasswordHash` longtext DEFAULT NULL,
  `SecurityStamp` longtext DEFAULT NULL,
  `ConcurrencyStamp` longtext DEFAULT NULL,
  `PhoneNumber` longtext DEFAULT NULL,
  `PhoneNumberConfirmed` tinyint(1) NOT NULL,
  `TwoFactorEnabled` tinyint(1) NOT NULL,
  `LockoutEnd` datetime(6) DEFAULT NULL,
  `LockoutEnabled` tinyint(1) NOT NULL,
  `AccessFailedCount` int(11) NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UserNameIndex` (`NormalizedUserName`),
  KEY `EmailIndex` (`NormalizedEmail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetusers`
--

LOCK TABLES `aspnetusers` WRITE;
/*!40000 ALTER TABLE `aspnetusers` DISABLE KEYS */;
INSERT INTO `aspnetusers` VALUES ('21fdb6a2-535e-40d7-a6bd-601a20cd1101','Staf Toko',1,'2026-12-10 09:11:08.642447','staff@sia.local','STAFF@SIA.LOCAL','staff@sia.local','STAFF@SIA.LOCAL',1,'AQAAAAIAAYagAAAAEGYlWxAbEtOy/4Gey+gu2YT33XXghWLMJ4/BuHflMH1OsI4c6vmASrCJZ8KJ9cxUlA==','BN4CRKTPXVNOI572AICFFKJVMI4ERVPA','960ad56d-0f54-41dc-b8d7-df25bbe5d2d1',NULL,0,0,NULL,1,0),('814441d6-d59b-4d8d-aaff-c2e14df3e12c','Administrator',1,'2026-12-10 09:11:08.393088','admin@sia.local','ADMIN@SIA.LOCAL','admin@sia.local','ADMIN@SIA.LOCAL',1,'AQAAAAIAAYagAAAAEKy9ICANy3R1sL28AsXK8j9X1nY9EgrAegaE/uOz9CxOuNxVxwFYSzOOpc55jy70zA==','PNBH7DZTE26S3X66PVCRWGQB5NVSHLS4','85133b03-3688-4973-b6a6-d1b2d025bea3',NULL,0,0,NULL,1,0),('93ed7e9e-0e25-4374-90d2-242aa3c352c2','Akuntan',1,'2026-12-10 09:11:08.746816','viewer@sia.local','VIEWER@SIA.LOCAL','viewer@sia.local','VIEWER@SIA.LOCAL',1,'AQAAAAIAAYagAAAAEM8mAWvn7GgcwHlo+ywUQEK+AWv53XyOVo6f5TgZkYthpKfKnId7Z2LhY8ZQ8wrwhA==','IHNW5JJVLSFPRVPG7NPZNHVKJR4CMNKL','71fcb992-f072-4ef3-987e-00a9eefac8b6',NULL,0,0,NULL,1,0);
/*!40000 ALTER TABLE `aspnetusers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetusertokens`
--

DROP TABLE IF EXISTS `aspnetusertokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aspnetusertokens` (
  `UserId` varchar(255) NOT NULL,
  `LoginProvider` varchar(255) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Value` longtext DEFAULT NULL,
  PRIMARY KEY (`UserId`,`LoginProvider`,`Name`),
  CONSTRAINT `FK_AspNetUserTokens_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetusertokens`
--

LOCK TABLES `aspnetusertokens` WRITE;
/*!40000 ALTER TABLE `aspnetusertokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetusertokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditlogs`
--

DROP TABLE IF EXISTS `auditlogs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auditlogs` (
  `Id` bigint(20) NOT NULL AUTO_INCREMENT,
  `UserId` varchar(255) DEFAULT NULL,
  `Action` varchar(20) NOT NULL,
  `EntityName` varchar(100) NOT NULL,
  `EntityId` varchar(100) NOT NULL,
  `OldValues` longtext DEFAULT NULL,
  `NewValues` longtext DEFAULT NULL,
  `Timestamp` datetime(6) NOT NULL,
  `IpAddress` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AuditLogs_EntityName_EntityId` (`EntityName`,`EntityId`),
  KEY `IX_AuditLogs_Timestamp` (`Timestamp`),
  KEY `IX_AuditLogs_UserId` (`UserId`)
) ENGINE=InnoDB AUTO_INCREMENT=323 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditlogs`
--

LOCK TABLES `auditlogs` WRITE;
/*!40000 ALTER TABLE `auditlogs` DISABLE KEYS */;
INSERT INTO `auditlogs` VALUES (1,NULL,'Create','Account','6',NULL,'{\"Id\":6,\"Balance\":0,\"Category\":\"AsetTetap\",\"Code\":\"1-2001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Peralatan Toko\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(2,NULL,'Create','Account','5',NULL,'{\"Id\":5,\"Balance\":0,\"Category\":\"AsetLancar\",\"Code\":\"1-1005\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Perlengkapan Toko\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(3,NULL,'Create','Account','4',NULL,'{\"Id\":4,\"Balance\":0,\"Category\":\"AsetLancar\",\"Code\":\"1-1004\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Persediaan Barang Dagang (Aki)\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(4,NULL,'Create','Account','3',NULL,'{\"Id\":3,\"Balance\":0,\"Category\":\"AsetLancar\",\"Code\":\"1-1003\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Piutang Usaha\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(5,NULL,'Create','Account','2',NULL,'{\"Id\":2,\"Balance\":0,\"Category\":\"AsetLancar\",\"Code\":\"1-1002\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Bank\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(6,NULL,'Create','Account','1',NULL,'{\"Id\":1,\"Balance\":0,\"Category\":\"AsetLancar\",\"Code\":\"1-1001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Kas\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(7,NULL,'Create','Account','7',NULL,'{\"Id\":7,\"Balance\":0,\"Category\":\"AsetTetap\",\"Code\":\"1-2002\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Akumulasi Penyusutan Peralatan\",\"NormalBalance\":\"Credit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(8,NULL,'Create','Account','8',NULL,'{\"Id\":8,\"Balance\":0,\"Category\":\"LiabilitasJangkaPendek\",\"Code\":\"2-1001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Utang Usaha\",\"NormalBalance\":\"Credit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(9,NULL,'Create','Account','9',NULL,'{\"Id\":9,\"Balance\":0,\"Category\":\"LiabilitasJangkaPanjang\",\"Code\":\"2-2001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Utang Bank\",\"NormalBalance\":\"Credit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(10,NULL,'Create','Account','10',NULL,'{\"Id\":10,\"Balance\":0,\"Category\":\"Ekuitas\",\"Code\":\"3-1001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Modal Pemilik\",\"NormalBalance\":\"Credit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(11,NULL,'Create','Account','11',NULL,'{\"Id\":11,\"Balance\":0,\"Category\":\"Ekuitas\",\"Code\":\"3-1002\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Prive Pemilik\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(12,NULL,'Create','Account','12',NULL,'{\"Id\":12,\"Balance\":0,\"Category\":\"Pendapatan\",\"Code\":\"4-1001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Penjualan\",\"NormalBalance\":\"Credit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(13,NULL,'Create','Account','13',NULL,'{\"Id\":13,\"Balance\":0,\"Category\":\"Pendapatan\",\"Code\":\"4-1002\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Retur Penjualan\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(14,NULL,'Create','Account','14',NULL,'{\"Id\":14,\"Balance\":0,\"Category\":\"PendapatanLainLain\",\"Code\":\"4-2001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Pendapatan Lain-lain\",\"NormalBalance\":\"Credit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(15,NULL,'Create','Account','15',NULL,'{\"Id\":15,\"Balance\":0,\"Category\":\"BebanPokokPenjualan\",\"Code\":\"5-1001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Harga Pokok Penjualan\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(16,NULL,'Create','Account','16',NULL,'{\"Id\":16,\"Balance\":0,\"Category\":\"BebanPokokPenjualan\",\"Code\":\"5-1002\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Retur Pembelian\",\"NormalBalance\":\"Credit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(17,NULL,'Create','Account','17',NULL,'{\"Id\":17,\"Balance\":0,\"Category\":\"BebanOperasional\",\"Code\":\"6-1001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Beban Gaji\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(18,NULL,'Create','Account','18',NULL,'{\"Id\":18,\"Balance\":0,\"Category\":\"BebanOperasional\",\"Code\":\"6-1002\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Beban Sewa\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(19,NULL,'Create','Account','19',NULL,'{\"Id\":19,\"Balance\":0,\"Category\":\"BebanOperasional\",\"Code\":\"6-1003\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Beban Listrik, Air \\u0026 Telepon\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(20,NULL,'Create','Account','20',NULL,'{\"Id\":20,\"Balance\":0,\"Category\":\"BebanOperasional\",\"Code\":\"6-1004\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Beban Penyusutan\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(21,NULL,'Create','Account','21',NULL,'{\"Id\":21,\"Balance\":0,\"Category\":\"BebanLainLain\",\"Code\":\"7-1001\",\"CreatedAt\":\"2026-12-10T09:11:08.966325Z\",\"DeletedAt\":null,\"Description\":null,\"IsActive\":true,\"IsDeleted\":false,\"Name\":\"Beban Lain-lain\",\"NormalBalance\":\"Debit\",\"ParentAccountId\":null,\"UpdatedAt\":null}','2026-12-10 09:11:09.006454',NULL),(22,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','JournalEntry','1',NULL,'{\"Id\":1,\"CreatedAt\":\"2026-12-18T23:37:44.4246057Z\",\"DeletedAt\":null,\"Description\":\"Setoran modal awal pemilik usaha (Kas \\u0026 Bank)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0001\",\"TransactionDate\":\"2026-12-05T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"814441d6-d59b-4d8d-aaff-c2e14df3e12c\"}','2026-12-18 23:37:44.689751','127.0.0.1'),(23,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','JournalEntryLine','1',NULL,'{\"Id\":1,\"AccountId\":1,\"CreatedAt\":\"2026-12-18T23:37:44.4246057Z\",\"Credit\":0,\"Debit\":100000000,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":1,\"UpdatedAt\":null}','2026-12-18 23:37:44.689751','127.0.0.1'),(24,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','JournalEntryLine','2',NULL,'{\"Id\":2,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:44.4246057Z\",\"Credit\":0,\"Debit\":250000000,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":1,\"UpdatedAt\":null}','2026-12-18 23:37:44.689751','127.0.0.1'),(25,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','JournalEntryLine','3',NULL,'{\"Id\":3,\"AccountId\":10,\"CreatedAt\":\"2026-12-18T23:37:44.4246057Z\",\"Credit\":350000000,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":1,\"UpdatedAt\":null}','2026-12-18 23:37:44.689751','127.0.0.1'),(26,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','Account','1','{\"Balance\":0.00,\"UpdatedAt\":null}','{\"Balance\":100000000.00,\"UpdatedAt\":\"2026-12-18T23:37:44.4246057Z\"}','2026-12-18 23:37:44.689751','127.0.0.1'),(27,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','Account','2','{\"Balance\":0.00,\"UpdatedAt\":null}','{\"Balance\":250000000.00,\"UpdatedAt\":\"2026-12-18T23:37:44.4246057Z\"}','2026-12-18 23:37:44.689751','127.0.0.1'),(28,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','Account','10','{\"Balance\":0.00,\"UpdatedAt\":null}','{\"Balance\":350000000.00,\"UpdatedAt\":\"2026-12-18T23:37:44.4246057Z\"}','2026-12-18 23:37:44.689751','127.0.0.1'),(29,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Supplier','1',NULL,'{\"Id\":1,\"Address\":\"Jl. Raya Industri Pusat Blok A1 No. 10, Jakarta Utara (Toko Utama / Pusat)\",\"CreatedAt\":\"2026-12-18T23:37:45.1560303Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Name\":\"SAMOTO\",\"Phone\":\"021-5550101\",\"UpdatedAt\":null}','2026-12-18 23:37:45.183230','127.0.0.1'),(30,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','1',NULL,'{\"Id\":1,\"BatteryType\":\"Kering\",\"Brand\":\"SMT-Power\",\"Capacity\":\"7.5Ah\",\"Category\":\"Aki/Baterai\",\"CreatedAt\":\"2026-12-18T23:37:45.2890804Z\",\"DeletedAt\":null,\"Description\":\"Aki/Baterai SMT-Power 12V 7.5Ah (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SMT-Power SMT127 12V 7.5Ah\",\"PurchasePrice\":113600,\"ReorderPoint\":10,\"SKU\":\"AKI-SMT-127\",\"SellingPrice\":142000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V\"}','2026-12-18 23:37:45.335559','127.0.0.1'),(31,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','2',NULL,'{\"Id\":2,\"BatteryType\":\"Kering\",\"Brand\":\"YUASA\",\"Capacity\":\"7.0Ah\",\"Category\":\"Aki/Baterai\",\"CreatedAt\":\"2026-12-18T23:37:45.3655536Z\",\"DeletedAt\":null,\"Description\":\"Aki/Baterai YUASA 12V 7.0Ah (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"YUASA NP7-12 12V 7.0Ah\",\"PurchasePrice\":211680,\"ReorderPoint\":10,\"SKU\":\"AKI-YUA-NP712\",\"SellingPrice\":264600,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V\"}','2026-12-18 23:37:45.373195','127.0.0.1'),(32,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','3',NULL,'{\"Id\":3,\"BatteryType\":null,\"Brand\":\"Suoer\",\"Capacity\":\"20A\",\"Category\":\"Solar Charge Controller\",\"CreatedAt\":\"2026-12-18T23:37:45.4191487Z\",\"DeletedAt\":null,\"Description\":\"Solar Charge Controller Suoer 12V/24V 20A (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"Suoer PWM 12V/24V 20A\",\"PurchasePrice\":52800,\"ReorderPoint\":5,\"SKU\":\"SCC-SUO-PWM20\",\"SellingPrice\":66000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V/24V\"}','2026-12-18 23:37:45.426657','127.0.0.1'),(33,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','4',NULL,'{\"Id\":4,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"30A\",\"Category\":\"Solar Charge Controller\",\"CreatedAt\":\"2026-12-18T23:37:45.4360498Z\",\"DeletedAt\":null,\"Description\":\"Solar Charge Controller SAMOTO 12V/24V 30A (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO MPPT30\",\"PurchasePrice\":681200,\"ReorderPoint\":3,\"SKU\":\"SCC-SMT-MPPT30\",\"SellingPrice\":851500,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V/24V\"}','2026-12-18 23:37:45.445001','127.0.0.1'),(34,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','5',NULL,'{\"Id\":5,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"60A\",\"Category\":\"Solar Charge Controller\",\"CreatedAt\":\"2026-12-18T23:37:45.4547949Z\",\"DeletedAt\":null,\"Description\":\"Solar Charge Controller SAMOTO 12V-48V 60A (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO MPPT60\",\"PurchasePrice\":1733200,\"ReorderPoint\":2,\"SKU\":\"SCC-SMT-MPPT60\",\"SellingPrice\":2166500,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V-48V\"}','2026-12-18 23:37:45.462071','127.0.0.1'),(35,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','6',NULL,'{\"Id\":6,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"100A\",\"Category\":\"Solar Charge Controller\",\"CreatedAt\":\"2026-12-18T23:37:45.4717832Z\",\"DeletedAt\":null,\"Description\":\"Solar Charge Controller SAMOTO 12V-48V 100A (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO MPPT100\",\"PurchasePrice\":3334720,\"ReorderPoint\":2,\"SKU\":\"SCC-SMT-MPPT100\",\"SellingPrice\":4168400,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V-48V\"}','2026-12-18 23:37:45.480986','127.0.0.1'),(36,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','7',NULL,'{\"Id\":7,\"BatteryType\":null,\"Brand\":\"Suoer\",\"Capacity\":\"300VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.4901939Z\",\"DeletedAt\":null,\"Description\":\"Inverter Suoer 12V 300VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"Suoer Modified Sine Wave 12V 300VA\",\"PurchasePrice\":195200,\"ReorderPoint\":5,\"SKU\":\"INV-SUO-300VA\",\"SellingPrice\":244000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V\"}','2026-12-18 23:37:45.500889','127.0.0.1'),(37,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','8',NULL,'{\"Id\":8,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"1000VA/800W\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.5110668Z\",\"DeletedAt\":null,\"Description\":\"Inverter SAMOTO 12V 1000VA/800W (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO Inverter Low Frequency ILS1000 1000VA/800W\",\"PurchasePrice\":1746160,\"ReorderPoint\":2,\"SKU\":\"INV-SMT-ILS1000\",\"SellingPrice\":2182700,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V\"}','2026-12-18 23:37:45.520438','127.0.0.1'),(38,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','9',NULL,'{\"Id\":9,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"2000VA/1600W\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.5320738Z\",\"DeletedAt\":null,\"Description\":\"Inverter SAMOTO 24V 2000VA/1600W (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO Inverter Low Frequency ILS2000 2000VA/1600W\",\"PurchasePrice\":3036032,\"ReorderPoint\":2,\"SKU\":\"INV-SMT-ILS2000\",\"SellingPrice\":3795040,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"24V\"}','2026-12-18 23:37:45.539819','127.0.0.1'),(39,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','10',NULL,'{\"Id\":10,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"2500VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.5509917Z\",\"DeletedAt\":null,\"Description\":\"Inverter SAMOTO 12V 2500VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO Inverter Low Frequency ILF2500 12V\",\"PurchasePrice\":3680480,\"ReorderPoint\":2,\"SKU\":\"INV-SMT-ILF2500\",\"SellingPrice\":4600600,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V\"}','2026-12-18 23:37:45.558215','127.0.0.1'),(40,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','11',NULL,'{\"Id\":11,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"3800VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.5678199Z\",\"DeletedAt\":null,\"Description\":\"Inverter SAMOTO 12V 3800VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO Inverter Low Frequency ILF3800 12V\",\"PurchasePrice\":5505120,\"ReorderPoint\":1,\"SKU\":\"INV-SMT-ILF3800\",\"SellingPrice\":6881400,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"12V\"}','2026-12-18 23:37:45.577197','127.0.0.1'),(41,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','12',NULL,'{\"Id\":12,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"3000VA/3000W\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.5870157Z\",\"DeletedAt\":null,\"Description\":\"Inverter SAMOTO 24V 3000VA/3000W (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO Inverter Solar IHS3000 3000VA/3000W\",\"PurchasePrice\":4211840,\"ReorderPoint\":2,\"SKU\":\"INV-SMT-IHS3000\",\"SellingPrice\":5264800,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"24V\"}','2026-12-18 23:37:45.595895','127.0.0.1'),(42,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','13',NULL,'{\"Id\":13,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"6200VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.6067727Z\",\"DeletedAt\":null,\"Description\":\"Inverter SAMOTO 48V 6200VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO Hybrid Inverter HG6200 6200VA\",\"PurchasePrice\":2332000,\"ReorderPoint\":2,\"SKU\":\"INV-SMT-HG6200\",\"SellingPrice\":2915000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"48V\"}','2026-12-18 23:37:45.615381','127.0.0.1'),(43,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','14',NULL,'{\"Id\":14,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"11000VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.6617775Z\",\"DeletedAt\":null,\"Description\":\"Inverter SAMOTO 48V 11000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO Inverter High Frequency IHB11000\",\"PurchasePrice\":13016800,\"ReorderPoint\":1,\"SKU\":\"INV-SMT-IHB11000\",\"SellingPrice\":16271000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"48V\"}','2026-12-18 23:37:45.677400','127.0.0.1'),(44,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','15',NULL,'{\"Id\":15,\"BatteryType\":null,\"Brand\":\"VMP\",\"Capacity\":\"3300VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.6916753Z\",\"DeletedAt\":null,\"Description\":\"Inverter VMP 24V 3300VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"VMP Hybrid Inverter VHS3300 24V\",\"PurchasePrice\":3963760,\"ReorderPoint\":2,\"SKU\":\"INV-VMP-VHS3300\",\"SellingPrice\":4954700,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"24V\"}','2026-12-18 23:37:45.704168','127.0.0.1'),(45,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','16',NULL,'{\"Id\":16,\"BatteryType\":null,\"Brand\":\"VMP\",\"Capacity\":\"6000VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.7204539Z\",\"DeletedAt\":null,\"Description\":\"Inverter VMP 48V 6000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"VMP Hybrid Inverter VHS6000 48V\",\"PurchasePrice\":6316000,\"ReorderPoint\":1,\"SKU\":\"INV-VMP-VHS6000\",\"SellingPrice\":7895000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"48V\"}','2026-12-18 23:37:45.731320','127.0.0.1'),(46,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','17',NULL,'{\"Id\":17,\"BatteryType\":null,\"Brand\":\"VMP\",\"Capacity\":\"8500VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.7463853Z\",\"DeletedAt\":null,\"Description\":\"Inverter VMP 48V 8500VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"VMP Solar Hybrid Inverter VHS8500\",\"PurchasePrice\":8620720,\"ReorderPoint\":1,\"SKU\":\"INV-VMP-VHS8500\",\"SellingPrice\":10775900,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"48V\"}','2026-12-18 23:37:45.758141','127.0.0.1'),(47,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','18',NULL,'{\"Id\":18,\"BatteryType\":null,\"Brand\":\"VMP\",\"Capacity\":\"12000VA\",\"Category\":\"Inverter\",\"CreatedAt\":\"2026-12-18T23:37:45.773693Z\",\"DeletedAt\":null,\"Description\":\"Inverter VMP 48V 12000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"VMP Solar Hybrid Inverter VHS12000\",\"PurchasePrice\":12568840,\"ReorderPoint\":1,\"SKU\":\"INV-VMP-VHS12000\",\"SellingPrice\":15711050,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"48V\"}','2026-12-18 23:37:45.786256','127.0.0.1'),(48,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','19',NULL,'{\"Id\":19,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"500VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:45.7995783Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 500VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SMT-500VA\",\"PurchasePrice\":416120,\"ReorderPoint\":5,\"SKU\":\"STB-SMT-500VA\",\"SellingPrice\":520150,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:45.812340','127.0.0.1'),(49,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','20',NULL,'{\"Id\":20,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"1000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:45.8288853Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 1000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SMT-1000VA\",\"PurchasePrice\":475624,\"ReorderPoint\":5,\"SKU\":\"STB-SMT-1000VA\",\"SellingPrice\":594530,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:45.840370','127.0.0.1'),(50,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','21',NULL,'{\"Id\":21,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"1000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:45.8568057Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 1000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO AVR1000 German Socket Putih\",\"PurchasePrice\":537600,\"ReorderPoint\":3,\"SKU\":\"STB-SMT-AVR1000G\",\"SellingPrice\":672000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:45.870371','127.0.0.1'),(51,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','22',NULL,'{\"Id\":22,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"1000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:45.8862471Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 1000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO AVR1000 Europe Socket\",\"PurchasePrice\":546400,\"ReorderPoint\":3,\"SKU\":\"STB-SMT-AVR1000E\",\"SellingPrice\":683000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:45.901104','127.0.0.1'),(52,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','23',NULL,'{\"Id\":23,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"1500VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:45.9179254Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 1500VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SMT1500VA\",\"PurchasePrice\":572800,\"ReorderPoint\":3,\"SKU\":\"STB-SMT-1500VA\",\"SellingPrice\":716000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:45.930385','127.0.0.1'),(53,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','24',NULL,'{\"Id\":24,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"2000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:45.9507012Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 2000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SMT-2000VA\",\"PurchasePrice\":1205560,\"ReorderPoint\":3,\"SKU\":\"STB-SMT-2000VA\",\"SellingPrice\":1506950,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:45.966589','127.0.0.1'),(54,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','25',NULL,'{\"Id\":25,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"3000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:45.9836809Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 3000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SR3000P 3000VA 2700W\",\"PurchasePrice\":1327200,\"ReorderPoint\":2,\"SKU\":\"STB-SMT-SR3000P\",\"SellingPrice\":1659000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:46.001649','127.0.0.1'),(55,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','26',NULL,'{\"Id\":26,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"5000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:46.027713Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 5000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SMT5000VA 5000VA\",\"PurchasePrice\":2426080,\"ReorderPoint\":2,\"SKU\":\"STB-SMT-5000VA\",\"SellingPrice\":3032600,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:46.043398','127.0.0.1'),(56,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','27',NULL,'{\"Id\":27,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"10000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:46.0650313Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 10000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SR10KVA 10000VA\",\"PurchasePrice\":2771040,\"ReorderPoint\":1,\"SKU\":\"STB-SMT-SR10KVA\",\"SellingPrice\":3463800,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:46.081841','127.0.0.1'),(57,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','28',NULL,'{\"Id\":28,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"12000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:46.1024528Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 12000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SR12KVA 12000VA 10800W\",\"PurchasePrice\":2927840,\"ReorderPoint\":1,\"SKU\":\"STB-SMT-SR12KVA\",\"SellingPrice\":3659800,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:46.120834','127.0.0.1'),(58,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','29',NULL,'{\"Id\":29,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"8000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:46.1411082Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 8000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SMT8000VA 8000VA\",\"PurchasePrice\":3555040,\"ReorderPoint\":1,\"SKU\":\"STB-SMT-8000VA\",\"SellingPrice\":4443800,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:46.158833','127.0.0.1'),(59,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','Product','30',NULL,'{\"Id\":30,\"BatteryType\":null,\"Brand\":\"SAMOTO\",\"Capacity\":\"20000VA\",\"Category\":\"Stabilizer\",\"CreatedAt\":\"2026-12-18T23:37:46.1778582Z\",\"DeletedAt\":null,\"Description\":\"Stabilizer SAMOTO 220V 20000VA (suplai dari toko utama SAMOTO)\",\"IsDeleted\":false,\"Name\":\"SAMOTO SMT20KVA 20000VA\",\"PurchasePrice\":8050400,\"ReorderPoint\":1,\"SKU\":\"STB-SMT-20KVA\",\"SellingPrice\":10063000,\"Stock\":0,\"UpdatedAt\":null,\"Voltage\":\"220V\"}','2026-12-18 23:37:46.196120','127.0.0.1'),(60,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrder','1',NULL,'{\"Id\":1,\"ApprovedByUserId\":null,\"CreatedAt\":\"2026-12-18T23:37:46.4711989Z\",\"DeletedAt\":null,\"DueDate\":null,\"IsDeleted\":false,\"Notes\":\"Stok awal Aki/Baterai dan Solar Charge Controller dari SAMOTO Pusat\",\"OrderDate\":\"2026-12-07T00:00:00+07:00\",\"PONumber\":\"PO-2026-0001\",\"PaidAmount\":0,\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":35011760,\"Status\":\"Draft\",\"SupplierId\":1,\"TotalAmount\":35011760,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:46.577630','127.0.0.1'),(61,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','1',NULL,'{\"Id\":1,\"CreatedAt\":\"2026-12-18T23:37:46.4711989Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":1,\"PurchaseOrderId\":1,\"Quantity\":40,\"Subtotal\":4544000,\"UnitPrice\":113600,\"UpdatedAt\":null}','2026-12-18 23:37:46.577630','127.0.0.1'),(62,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','2',NULL,'{\"Id\":2,\"CreatedAt\":\"2026-12-18T23:37:46.4711989Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":2,\"PurchaseOrderId\":1,\"Quantity\":25,\"Subtotal\":5292000,\"UnitPrice\":211680,\"UpdatedAt\":null}','2026-12-18 23:37:46.577630','127.0.0.1'),(63,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','3',NULL,'{\"Id\":3,\"CreatedAt\":\"2026-12-18T23:37:46.4711989Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":3,\"PurchaseOrderId\":1,\"Quantity\":20,\"Subtotal\":1056000,\"UnitPrice\":52800,\"UpdatedAt\":null}','2026-12-18 23:37:46.577630','127.0.0.1'),(64,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','4',NULL,'{\"Id\":4,\"CreatedAt\":\"2026-12-18T23:37:46.4711989Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":4,\"PurchaseOrderId\":1,\"Quantity\":8,\"Subtotal\":5449600,\"UnitPrice\":681200,\"UpdatedAt\":null}','2026-12-18 23:37:46.577630','127.0.0.1'),(65,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','5',NULL,'{\"Id\":5,\"CreatedAt\":\"2026-12-18T23:37:46.4711989Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":5,\"PurchaseOrderId\":1,\"Quantity\":5,\"Subtotal\":8666000,\"UnitPrice\":1733200,\"UpdatedAt\":null}','2026-12-18 23:37:46.577630','127.0.0.1'),(66,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','6',NULL,'{\"Id\":6,\"CreatedAt\":\"2026-12-18T23:37:46.4711989Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":6,\"PurchaseOrderId\":1,\"Quantity\":3,\"Subtotal\":10004160,\"UnitPrice\":3334720,\"UpdatedAt\":null}','2026-12-18 23:37:46.577630','127.0.0.1'),(67,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','PurchaseOrder','1','{\"ApprovedByUserId\":null,\"Status\":\"Draft\",\"UpdatedAt\":null}','{\"ApprovedByUserId\":\"814441d6-d59b-4d8d-aaff-c2e14df3e12c\",\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:46.7588144Z\"}','2026-12-18 23:37:46.786367','127.0.0.1'),(68,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','6',NULL,'{\"Id\":6,\"CreatedAt\":\"2026-12-18T23:37:47.0133894Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":6,\"Quantity\":3,\"Reference\":\"PO-2026-0001\",\"StockAfter\":3,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.101899','127.0.0.1'),(69,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','5',NULL,'{\"Id\":5,\"CreatedAt\":\"2026-12-18T23:37:47.0133894Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":5,\"Quantity\":5,\"Reference\":\"PO-2026-0001\",\"StockAfter\":5,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.101899','127.0.0.1'),(70,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','4',NULL,'{\"Id\":4,\"CreatedAt\":\"2026-12-18T23:37:47.0133894Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":4,\"Quantity\":8,\"Reference\":\"PO-2026-0001\",\"StockAfter\":8,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.101899','127.0.0.1'),(71,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','3',NULL,'{\"Id\":3,\"CreatedAt\":\"2026-12-18T23:37:47.0133894Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":3,\"Quantity\":20,\"Reference\":\"PO-2026-0001\",\"StockAfter\":20,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.101899','127.0.0.1'),(72,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','2',NULL,'{\"Id\":2,\"CreatedAt\":\"2026-12-18T23:37:47.0133894Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":2,\"Quantity\":25,\"Reference\":\"PO-2026-0001\",\"StockAfter\":25,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.101899','127.0.0.1'),(73,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','1',NULL,'{\"Id\":1,\"CreatedAt\":\"2026-12-18T23:37:47.0133894Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":1,\"Quantity\":40,\"Reference\":\"PO-2026-0001\",\"StockAfter\":40,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.101899','127.0.0.1'),(74,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','1','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":40,\"UpdatedAt\":\"2026-12-18T23:37:47.0133894Z\"}','2026-12-18 23:37:47.101899','127.0.0.1'),(75,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','2','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":25,\"UpdatedAt\":\"2026-12-18T23:37:47.0133894Z\"}','2026-12-18 23:37:47.101899','127.0.0.1'),(76,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','3','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":20,\"UpdatedAt\":\"2026-12-18T23:37:47.0133894Z\"}','2026-12-18 23:37:47.101899','127.0.0.1'),(77,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','4','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:47.0133894Z\"}','2026-12-18 23:37:47.101899','127.0.0.1'),(78,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','5','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":5,\"UpdatedAt\":\"2026-12-18T23:37:47.0133894Z\"}','2026-12-18 23:37:47.101899','127.0.0.1'),(79,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','6','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:47.0133894Z\"}','2026-12-18 23:37:47.101899','127.0.0.1'),(80,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','PurchaseOrder','1','{\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:46.758814\"}','{\"Status\":\"Received\",\"UpdatedAt\":\"2026-12-18T23:37:47.0133894Z\"}','2026-12-18 23:37:47.101899','127.0.0.1'),(81,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','1',NULL,'{\"Id\":1,\"Amount\":35011760.00,\"CreatedAt\":\"2026-12-18T23:37:47.2913113Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pelunasan PO-2026-0001 via Transfer Bank\",\"PaymentDate\":\"2026-12-07T00:00:00+07:00\",\"PaymentMethod\":\"Transfer\",\"PaymentNumber\":\"PAY-2026-0001\",\"ReferenceId\":1,\"ReferenceType\":\"PurchaseOrder\",\"UpdatedAt\":null}','2026-12-18 23:37:47.336185','127.0.0.1'),(82,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','PurchaseOrder','1','{\"PaidAmount\":0.00,\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":35011760.00,\"UpdatedAt\":\"2026-12-18T23:37:47.013389\"}','{\"PaidAmount\":35011760.00,\"PaymentStatus\":\"Paid\",\"RemainingAmount\":0.00,\"UpdatedAt\":\"2026-12-18T23:37:47.2913113Z\"}','2026-12-18 23:37:47.336185','127.0.0.1'),(83,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','4',NULL,'{\"Id\":4,\"AccountId\":4,\"CreatedAt\":\"2026-12-18T23:37:47.3572413Z\",\"Credit\":0,\"Debit\":35011760.00,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":2,\"UpdatedAt\":null}','2026-12-18 23:37:47.373382','127.0.0.1'),(84,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','2',NULL,'{\"Id\":2,\"CreatedAt\":\"2026-12-18T23:37:47.3572413Z\",\"DeletedAt\":null,\"Description\":\"Pembayaran PO PO-2026-0001 (PAY-2026-0001)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0002\",\"TransactionDate\":\"2026-12-07T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:47.373382','127.0.0.1'),(85,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','5',NULL,'{\"Id\":5,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:47.3572413Z\",\"Credit\":35011760.00,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":2,\"UpdatedAt\":null}','2026-12-18 23:37:47.373382','127.0.0.1'),(86,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','4','{\"Balance\":0.00,\"UpdatedAt\":null}','{\"Balance\":35011760.00,\"UpdatedAt\":\"2026-12-18T23:37:47.3572413Z\"}','2026-12-18 23:37:47.373382','127.0.0.1'),(87,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','2','{\"Balance\":250000000.00,\"UpdatedAt\":\"2026-12-18T23:37:44.424605\"}','{\"Balance\":214988240.00,\"UpdatedAt\":\"2026-12-18T23:37:47.3572413Z\"}','2026-12-18 23:37:47.373382','127.0.0.1'),(88,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrder','2',NULL,'{\"Id\":2,\"ApprovedByUserId\":null,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"DueDate\":null,\"IsDeleted\":false,\"Notes\":\"Stok Stabilizer SAMOTO 500VA - 5000VA dari SAMOTO Pusat\",\"OrderDate\":\"2026-12-09T00:00:00+07:00\",\"PONumber\":\"PO-2026-0002\",\"PaidAmount\":0,\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":49697008,\"Status\":\"Draft\",\"SupplierId\":1,\"TotalAmount\":49697008,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:47.445922','127.0.0.1'),(89,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','7',NULL,'{\"Id\":7,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":19,\"PurchaseOrderId\":2,\"Quantity\":12,\"Subtotal\":4993440,\"UnitPrice\":416120,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(90,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','8',NULL,'{\"Id\":8,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":20,\"PurchaseOrderId\":2,\"Quantity\":12,\"Subtotal\":5707488,\"UnitPrice\":475624,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(91,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','9',NULL,'{\"Id\":9,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":21,\"PurchaseOrderId\":2,\"Quantity\":10,\"Subtotal\":5376000,\"UnitPrice\":537600,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(92,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','10',NULL,'{\"Id\":10,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":22,\"PurchaseOrderId\":2,\"Quantity\":10,\"Subtotal\":5464000,\"UnitPrice\":546400,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(93,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','11',NULL,'{\"Id\":11,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":23,\"PurchaseOrderId\":2,\"Quantity\":8,\"Subtotal\":4582400,\"UnitPrice\":572800,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(94,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','12',NULL,'{\"Id\":12,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":24,\"PurchaseOrderId\":2,\"Quantity\":6,\"Subtotal\":7233360,\"UnitPrice\":1205560,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(95,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','13',NULL,'{\"Id\":13,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":25,\"PurchaseOrderId\":2,\"Quantity\":5,\"Subtotal\":6636000,\"UnitPrice\":1327200,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(96,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','14',NULL,'{\"Id\":14,\"CreatedAt\":\"2026-12-18T23:37:47.4117667Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":26,\"PurchaseOrderId\":2,\"Quantity\":4,\"Subtotal\":9704320,\"UnitPrice\":2426080,\"UpdatedAt\":null}','2026-12-18 23:37:47.445922','127.0.0.1'),(97,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','PurchaseOrder','2','{\"ApprovedByUserId\":null,\"Status\":\"Draft\",\"UpdatedAt\":null}','{\"ApprovedByUserId\":\"814441d6-d59b-4d8d-aaff-c2e14df3e12c\",\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:47.4756571Z\"}','2026-12-18 23:37:47.483550','127.0.0.1'),(98,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','14',NULL,'{\"Id\":14,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":26,\"Quantity\":4,\"Reference\":\"PO-2026-0002\",\"StockAfter\":4,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(99,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','13',NULL,'{\"Id\":13,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":25,\"Quantity\":5,\"Reference\":\"PO-2026-0002\",\"StockAfter\":5,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(100,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','12',NULL,'{\"Id\":12,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":24,\"Quantity\":6,\"Reference\":\"PO-2026-0002\",\"StockAfter\":6,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(101,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','11',NULL,'{\"Id\":11,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":23,\"Quantity\":8,\"Reference\":\"PO-2026-0002\",\"StockAfter\":8,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(102,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','10',NULL,'{\"Id\":10,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":22,\"Quantity\":10,\"Reference\":\"PO-2026-0002\",\"StockAfter\":10,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(103,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','9',NULL,'{\"Id\":9,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":21,\"Quantity\":10,\"Reference\":\"PO-2026-0002\",\"StockAfter\":10,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(104,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','8',NULL,'{\"Id\":8,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":20,\"Quantity\":12,\"Reference\":\"PO-2026-0002\",\"StockAfter\":12,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(105,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','7',NULL,'{\"Id\":7,\"CreatedAt\":\"2026-12-18T23:37:47.5443694Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":19,\"Quantity\":12,\"Reference\":\"PO-2026-0002\",\"StockAfter\":12,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.574518','127.0.0.1'),(106,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','PurchaseOrder','2','{\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:47.475657\"}','{\"Status\":\"Received\",\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(107,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','19','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":12,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(108,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','20','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":12,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(109,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','21','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":10,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(110,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','22','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":10,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(111,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','23','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(112,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','24','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":6,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(113,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','25','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":5,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(114,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','26','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:47.5443694Z\"}','2026-12-18 23:37:47.574518','127.0.0.1'),(115,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','2',NULL,'{\"Id\":2,\"Amount\":49697008.00,\"CreatedAt\":\"2026-12-18T23:37:47.6415088Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pelunasan tunai PO-2026-0002\",\"PaymentDate\":\"2026-12-09T00:00:00+07:00\",\"PaymentMethod\":\"Cash\",\"PaymentNumber\":\"PAY-2026-0002\",\"ReferenceId\":2,\"ReferenceType\":\"PurchaseOrder\",\"UpdatedAt\":null}','2026-12-18 23:37:47.646017','127.0.0.1'),(116,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','PurchaseOrder','2','{\"PaidAmount\":0.00,\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":49697008.00,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"PaidAmount\":49697008.00,\"PaymentStatus\":\"Paid\",\"RemainingAmount\":0.00,\"UpdatedAt\":\"2026-12-18T23:37:47.6415088Z\"}','2026-12-18 23:37:47.646017','127.0.0.1'),(117,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','6',NULL,'{\"Id\":6,\"AccountId\":4,\"CreatedAt\":\"2026-12-18T23:37:47.651226Z\",\"Credit\":0,\"Debit\":49697008.00,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":3,\"UpdatedAt\":null}','2026-12-18 23:37:47.658882','127.0.0.1'),(118,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','3',NULL,'{\"Id\":3,\"CreatedAt\":\"2026-12-18T23:37:47.651226Z\",\"DeletedAt\":null,\"Description\":\"Pembayaran PO PO-2026-0002 (PAY-2026-0002)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0003\",\"TransactionDate\":\"2026-12-09T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:47.658882','127.0.0.1'),(119,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','7',NULL,'{\"Id\":7,\"AccountId\":1,\"CreatedAt\":\"2026-12-18T23:37:47.651226Z\",\"Credit\":49697008.00,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":3,\"UpdatedAt\":null}','2026-12-18 23:37:47.658882','127.0.0.1'),(120,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','4','{\"Balance\":35011760.00,\"UpdatedAt\":\"2026-12-18T23:37:47.357241\"}','{\"Balance\":84708768.00,\"UpdatedAt\":\"2026-12-18T23:37:47.651226Z\"}','2026-12-18 23:37:47.658882','127.0.0.1'),(121,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','1','{\"Balance\":100000000.00,\"UpdatedAt\":\"2026-12-18T23:37:44.424605\"}','{\"Balance\":50302992.00,\"UpdatedAt\":\"2026-12-18T23:37:47.651226Z\"}','2026-12-18 23:37:47.658882','127.0.0.1'),(122,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrder','3',NULL,'{\"Id\":3,\"ApprovedByUserId\":null,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"DueDate\":\"2027-01-10T00:00:00+07:00\",\"IsDeleted\":false,\"Notes\":\"Stok Inverter SAMOTO, Suoer, dan VMP (DP 50%, tempo 30 hari)\",\"OrderDate\":\"2026-12-11T00:00:00+07:00\",\"PONumber\":\"PO-2026-0003\",\"PaidAmount\":0,\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":125729816,\"Status\":\"Draft\",\"SupplierId\":1,\"TotalAmount\":125729816,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:47.708893','127.0.0.1'),(123,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','15',NULL,'{\"Id\":15,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":7,\"PurchaseOrderId\":3,\"Quantity\":10,\"Subtotal\":1952000,\"UnitPrice\":195200,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(124,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','16',NULL,'{\"Id\":16,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":8,\"PurchaseOrderId\":3,\"Quantity\":4,\"Subtotal\":6984640,\"UnitPrice\":1746160,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(125,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','17',NULL,'{\"Id\":17,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":9,\"PurchaseOrderId\":3,\"Quantity\":3,\"Subtotal\":9108096,\"UnitPrice\":3036032,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(126,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','18',NULL,'{\"Id\":18,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":10,\"PurchaseOrderId\":3,\"Quantity\":2,\"Subtotal\":7360960,\"UnitPrice\":3680480,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(127,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','19',NULL,'{\"Id\":19,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":11,\"PurchaseOrderId\":3,\"Quantity\":2,\"Subtotal\":11010240,\"UnitPrice\":5505120,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(128,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','20',NULL,'{\"Id\":20,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":12,\"PurchaseOrderId\":3,\"Quantity\":3,\"Subtotal\":12635520,\"UnitPrice\":4211840,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(129,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','21',NULL,'{\"Id\":21,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":13,\"PurchaseOrderId\":3,\"Quantity\":4,\"Subtotal\":9328000,\"UnitPrice\":2332000,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(130,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','22',NULL,'{\"Id\":22,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":14,\"PurchaseOrderId\":3,\"Quantity\":1,\"Subtotal\":13016800,\"UnitPrice\":13016800,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(131,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','23',NULL,'{\"Id\":23,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":15,\"PurchaseOrderId\":3,\"Quantity\":3,\"Subtotal\":11891280,\"UnitPrice\":3963760,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(132,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','24',NULL,'{\"Id\":24,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":16,\"PurchaseOrderId\":3,\"Quantity\":2,\"Subtotal\":12632000,\"UnitPrice\":6316000,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(133,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','25',NULL,'{\"Id\":25,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":17,\"PurchaseOrderId\":3,\"Quantity\":2,\"Subtotal\":17241440,\"UnitPrice\":8620720,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(134,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','26',NULL,'{\"Id\":26,\"CreatedAt\":\"2026-12-18T23:37:47.6890993Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":18,\"PurchaseOrderId\":3,\"Quantity\":1,\"Subtotal\":12568840,\"UnitPrice\":12568840,\"UpdatedAt\":null}','2026-12-18 23:37:47.708893','127.0.0.1'),(135,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','PurchaseOrder','3','{\"ApprovedByUserId\":null,\"Status\":\"Draft\",\"UpdatedAt\":null}','{\"ApprovedByUserId\":\"814441d6-d59b-4d8d-aaff-c2e14df3e12c\",\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:47.7452158Z\"}','2026-12-18 23:37:47.754601','127.0.0.1'),(136,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','26',NULL,'{\"Id\":26,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":18,\"Quantity\":1,\"Reference\":\"PO-2026-0003\",\"StockAfter\":1,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(137,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','25',NULL,'{\"Id\":25,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":17,\"Quantity\":2,\"Reference\":\"PO-2026-0003\",\"StockAfter\":2,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(138,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','24',NULL,'{\"Id\":24,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":16,\"Quantity\":2,\"Reference\":\"PO-2026-0003\",\"StockAfter\":2,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(139,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','23',NULL,'{\"Id\":23,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":15,\"Quantity\":3,\"Reference\":\"PO-2026-0003\",\"StockAfter\":3,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(140,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','22',NULL,'{\"Id\":22,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":14,\"Quantity\":1,\"Reference\":\"PO-2026-0003\",\"StockAfter\":1,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(141,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','21',NULL,'{\"Id\":21,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":13,\"Quantity\":4,\"Reference\":\"PO-2026-0003\",\"StockAfter\":4,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(142,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','20',NULL,'{\"Id\":20,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":12,\"Quantity\":3,\"Reference\":\"PO-2026-0003\",\"StockAfter\":3,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(143,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','19',NULL,'{\"Id\":19,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":11,\"Quantity\":2,\"Reference\":\"PO-2026-0003\",\"StockAfter\":2,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(144,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','18',NULL,'{\"Id\":18,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":10,\"Quantity\":2,\"Reference\":\"PO-2026-0003\",\"StockAfter\":2,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(145,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','17',NULL,'{\"Id\":17,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":9,\"Quantity\":3,\"Reference\":\"PO-2026-0003\",\"StockAfter\":3,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(146,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','16',NULL,'{\"Id\":16,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":8,\"Quantity\":4,\"Reference\":\"PO-2026-0003\",\"StockAfter\":4,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(147,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','15',NULL,'{\"Id\":15,\"CreatedAt\":\"2026-12-18T23:37:47.8249925Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":7,\"Quantity\":10,\"Reference\":\"PO-2026-0003\",\"StockAfter\":10,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:47.857024','127.0.0.1'),(148,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','PurchaseOrder','3','{\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:47.745215\"}','{\"Status\":\"Received\",\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(149,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','7','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":10,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(150,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','8','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(151,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','9','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(152,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','10','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(153,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','11','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(154,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','12','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(155,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','13','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(156,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','14','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":1,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(157,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','15','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(158,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','16','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(159,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','17','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(160,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','18','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":1,\"UpdatedAt\":\"2026-12-18T23:37:47.8249925Z\"}','2026-12-18 23:37:47.857024','127.0.0.1'),(161,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','3',NULL,'{\"Id\":3,\"Amount\":62864908,\"CreatedAt\":\"2026-12-18T23:37:47.9334521Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran DP 50% PO-2026-0003\",\"PaymentDate\":\"2026-12-11T00:00:00+07:00\",\"PaymentMethod\":\"Transfer\",\"PaymentNumber\":\"PAY-2026-0003\",\"ReferenceId\":3,\"ReferenceType\":\"PurchaseOrder\",\"UpdatedAt\":null}','2026-12-18 23:37:47.939052','127.0.0.1'),(162,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','PurchaseOrder','3','{\"PaidAmount\":0.00,\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":125729816.00,\"UpdatedAt\":\"2026-12-18T23:37:47.824992\"}','{\"PaidAmount\":62864908.00,\"PaymentStatus\":\"PartiallyPaid\",\"RemainingAmount\":62864908.00,\"UpdatedAt\":\"2026-12-18T23:37:47.9334521Z\"}','2026-12-18 23:37:47.939052','127.0.0.1'),(163,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','8',NULL,'{\"Id\":8,\"AccountId\":4,\"CreatedAt\":\"2026-12-18T23:37:47.9433839Z\",\"Credit\":0,\"Debit\":62864908,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":4,\"UpdatedAt\":null}','2026-12-18 23:37:47.950493','127.0.0.1'),(164,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','4',NULL,'{\"Id\":4,\"CreatedAt\":\"2026-12-18T23:37:47.9433839Z\",\"DeletedAt\":null,\"Description\":\"Pembayaran PO PO-2026-0003 (PAY-2026-0003)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0004\",\"TransactionDate\":\"2026-12-11T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:47.950493','127.0.0.1'),(165,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','9',NULL,'{\"Id\":9,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:47.9433839Z\",\"Credit\":62864908,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":4,\"UpdatedAt\":null}','2026-12-18 23:37:47.950493','127.0.0.1'),(166,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','4','{\"Balance\":84708768.00,\"UpdatedAt\":\"2026-12-18T23:37:47.651226\"}','{\"Balance\":147573676.00,\"UpdatedAt\":\"2026-12-18T23:37:47.9433839Z\"}','2026-12-18 23:37:47.950493','127.0.0.1'),(167,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','2','{\"Balance\":214988240.00,\"UpdatedAt\":\"2026-12-18T23:37:47.357241\"}','{\"Balance\":152123332.00,\"UpdatedAt\":\"2026-12-18T23:37:47.9433839Z\"}','2026-12-18 23:37:47.950493','127.0.0.1'),(168,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrder','4',NULL,'{\"Id\":4,\"ApprovedByUserId\":null,\"CreatedAt\":\"2026-12-18T23:37:47.9780675Z\",\"DeletedAt\":null,\"DueDate\":\"2027-01-13T00:00:00+07:00\",\"IsDeleted\":false,\"Notes\":\"Stok Stabilizer kapasitas besar 8KVA - 20KVA (tempo 30 hari)\",\"OrderDate\":\"2026-12-14T00:00:00+07:00\",\"PONumber\":\"PO-2026-0004\",\"PaidAmount\":0,\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":40934720,\"Status\":\"Draft\",\"SupplierId\":1,\"TotalAmount\":40934720,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:47.989916','127.0.0.1'),(169,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','27',NULL,'{\"Id\":27,\"CreatedAt\":\"2026-12-18T23:37:47.9780675Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":27,\"PurchaseOrderId\":4,\"Quantity\":3,\"Subtotal\":8313120,\"UnitPrice\":2771040,\"UpdatedAt\":null}','2026-12-18 23:37:47.989916','127.0.0.1'),(170,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','28',NULL,'{\"Id\":28,\"CreatedAt\":\"2026-12-18T23:37:47.9780675Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":28,\"PurchaseOrderId\":4,\"Quantity\":2,\"Subtotal\":5855680,\"UnitPrice\":2927840,\"UpdatedAt\":null}','2026-12-18 23:37:47.989916','127.0.0.1'),(171,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','29',NULL,'{\"Id\":29,\"CreatedAt\":\"2026-12-18T23:37:47.9780675Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":29,\"PurchaseOrderId\":4,\"Quantity\":3,\"Subtotal\":10665120,\"UnitPrice\":3555040,\"UpdatedAt\":null}','2026-12-18 23:37:47.989916','127.0.0.1'),(172,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','PurchaseOrderDetail','30',NULL,'{\"Id\":30,\"CreatedAt\":\"2026-12-18T23:37:47.9780675Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":30,\"PurchaseOrderId\":4,\"Quantity\":2,\"Subtotal\":16100800,\"UnitPrice\":8050400,\"UpdatedAt\":null}','2026-12-18 23:37:47.989916','127.0.0.1'),(173,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','PurchaseOrder','4','{\"ApprovedByUserId\":null,\"Status\":\"Draft\",\"UpdatedAt\":null}','{\"ApprovedByUserId\":\"814441d6-d59b-4d8d-aaff-c2e14df3e12c\",\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:48.0117781Z\"}','2026-12-18 23:37:48.019048','127.0.0.1'),(174,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','30',NULL,'{\"Id\":30,\"CreatedAt\":\"2026-12-18T23:37:48.05804Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":30,\"Quantity\":2,\"Reference\":\"PO-2026-0004\",\"StockAfter\":2,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:48.068764','127.0.0.1'),(175,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','29',NULL,'{\"Id\":29,\"CreatedAt\":\"2026-12-18T23:37:48.05804Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":29,\"Quantity\":3,\"Reference\":\"PO-2026-0004\",\"StockAfter\":3,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:48.068764','127.0.0.1'),(176,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','28',NULL,'{\"Id\":28,\"CreatedAt\":\"2026-12-18T23:37:48.05804Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":28,\"Quantity\":2,\"Reference\":\"PO-2026-0004\",\"StockAfter\":2,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:48.068764','127.0.0.1'),(177,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','27',NULL,'{\"Id\":27,\"CreatedAt\":\"2026-12-18T23:37:48.05804Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"In\",\"ProductId\":27,\"Quantity\":3,\"Reference\":\"PO-2026-0004\",\"StockAfter\":3,\"StockBefore\":0,\"UpdatedAt\":null}','2026-12-18 23:37:48.068764','127.0.0.1'),(178,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','PurchaseOrder','4','{\"Status\":\"Approved\",\"UpdatedAt\":\"2026-12-18T23:37:48.011778\"}','{\"Status\":\"Received\",\"UpdatedAt\":\"2026-12-18T23:37:48.05804Z\"}','2026-12-18 23:37:48.068764','127.0.0.1'),(179,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','27','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:48.05804Z\"}','2026-12-18 23:37:48.068764','127.0.0.1'),(180,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','28','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:48.05804Z\"}','2026-12-18 23:37:48.068764','127.0.0.1'),(181,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','29','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:48.05804Z\"}','2026-12-18 23:37:48.068764','127.0.0.1'),(182,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','30','{\"Stock\":0,\"UpdatedAt\":null}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:48.05804Z\"}','2026-12-18 23:37:48.068764','127.0.0.1'),(183,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Customer','1',NULL,'{\"Id\":1,\"Address\":\"Jl. Ahmad Yani No. 45, Bekasi\",\"CreatedAt\":\"2026-12-18T23:37:48.1700932Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Name\":\"CV Cahaya Surya Mandiri\",\"Phone\":\"0812-8801-1101\",\"UpdatedAt\":null}','2026-12-18 23:37:48.199032','127.0.0.1'),(184,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Customer','2',NULL,'{\"Id\":2,\"Address\":\"Jl. Raya Bogor Km 28, Jakarta Timur\",\"CreatedAt\":\"2026-12-18T23:37:48.2120743Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Name\":\"Toko Listrik Berkah Jaya\",\"Phone\":\"0813-9902-2202\",\"UpdatedAt\":null}','2026-12-18 23:37:48.220603','127.0.0.1'),(185,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Customer','3',NULL,'{\"Id\":3,\"Address\":\"Kawasan Industri Jababeka Blok C-12, Cikarang\",\"CreatedAt\":\"2026-12-18T23:37:48.2314547Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Name\":\"PT Energi Nusantara Solusi\",\"Phone\":\"021-8890-3303\",\"UpdatedAt\":null}','2026-12-18 23:37:48.238131','127.0.0.1'),(186,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Customer','4',NULL,'{\"Id\":4,\"Address\":\"Jl. Margonda Raya No. 112, Depok\",\"CreatedAt\":\"2026-12-18T23:37:48.2453767Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Name\":\"Bengkel Aki \\u0026 Dinamo Maju\",\"Phone\":\"0856-7704-4404\",\"UpdatedAt\":null}','2026-12-18 23:37:48.251994','127.0.0.1'),(187,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Customer','5',NULL,'{\"Id\":5,\"Address\":\"Perumahan Harapan Indah Blok E3/18, Bekasi\",\"CreatedAt\":\"2026-12-18T23:37:48.2594214Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Name\":\"Bpk. Hendra Wijaya\",\"Phone\":\"0817-6605-5505\",\"UpdatedAt\":null}','2026-12-18 23:37:48.266328','127.0.0.1'),(188,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Customer','6',NULL,'{\"Id\":6,\"Address\":\"Jl. Fatmawati No. 88, Jakarta Selatan\",\"CreatedAt\":\"2026-12-18T23:37:48.2757466Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Name\":\"Klinik Medika Utama\",\"Phone\":\"021-7780-6606\",\"UpdatedAt\":null}','2026-12-18 23:37:48.285178','127.0.0.1'),(189,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','31',NULL,'{\"Id\":31,\"CreatedAt\":\"2026-12-18T23:37:48.4568841Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-12T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":1,\"Quantity\":10,\"Reference\":\"INV-2026-0001\",\"StockAfter\":30,\"StockBefore\":40,\"UpdatedAt\":null}','2026-12-18 23:37:48.525158','127.0.0.1'),(190,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','32',NULL,'{\"Id\":32,\"CreatedAt\":\"2026-12-18T23:37:48.4568841Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-12T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":2,\"Quantity\":5,\"Reference\":\"INV-2026-0001\",\"StockAfter\":20,\"StockBefore\":25,\"UpdatedAt\":null}','2026-12-18 23:37:48.525158','127.0.0.1'),(191,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','1',NULL,'{\"Id\":1,\"CreatedAt\":\"2026-12-18T23:37:48.4568841Z\",\"CustomerId\":4,\"DeletedAt\":null,\"DueDate\":null,\"InvoiceNumber\":\"INV-2026-0001\",\"IsDeleted\":false,\"Notes\":\"Pembelian tunai aki VRLA untuk bengkel\",\"PaidAmount\":2743000,\"PaymentMethod\":\"Cash\",\"PaymentStatus\":\"Paid\",\"RemainingAmount\":0,\"SaleDate\":\"2026-12-12T00:00:00+07:00\",\"TotalAmount\":2743000,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:48.525158','127.0.0.1'),(192,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','1',NULL,'{\"Id\":1,\"CreatedAt\":\"2026-12-18T23:37:48.4568841Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":1,\"Quantity\":10,\"SaleId\":1,\"Subtotal\":1420000,\"UnitPrice\":142000,\"UpdatedAt\":null}','2026-12-18 23:37:48.525158','127.0.0.1'),(193,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','2',NULL,'{\"Id\":2,\"CreatedAt\":\"2026-12-18T23:37:48.4568841Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":2,\"Quantity\":5,\"SaleId\":1,\"Subtotal\":1323000,\"UnitPrice\":264600,\"UpdatedAt\":null}','2026-12-18 23:37:48.525158','127.0.0.1'),(194,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','1','{\"Stock\":40,\"UpdatedAt\":\"2026-12-18T23:37:47.013389\"}','{\"Stock\":30,\"UpdatedAt\":\"2026-12-18T23:37:48.4568841Z\"}','2026-12-18 23:37:48.525158','127.0.0.1'),(195,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','2','{\"Stock\":25,\"UpdatedAt\":\"2026-12-18T23:37:47.013389\"}','{\"Stock\":20,\"UpdatedAt\":\"2026-12-18T23:37:48.4568841Z\"}','2026-12-18 23:37:48.525158','127.0.0.1'),(196,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','4',NULL,'{\"Id\":4,\"Amount\":2743000,\"CreatedAt\":\"2026-12-18T23:37:48.5443927Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran saat transaksi INV-2026-0001\",\"PaymentDate\":\"2026-12-12T00:00:00+07:00\",\"PaymentMethod\":\"Cash\",\"PaymentNumber\":\"PAY-2026-0004\",\"ReferenceId\":1,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:48.553873','127.0.0.1'),(197,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','11',NULL,'{\"Id\":11,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:48.5615782Z\",\"Credit\":2743000,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":5,\"UpdatedAt\":null}','2026-12-18 23:37:48.579085','127.0.0.1'),(198,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','10',NULL,'{\"Id\":10,\"AccountId\":1,\"CreatedAt\":\"2026-12-18T23:37:48.5615782Z\",\"Credit\":0,\"Debit\":2743000,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":5,\"UpdatedAt\":null}','2026-12-18 23:37:48.579085','127.0.0.1'),(199,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','5',NULL,'{\"Id\":5,\"CreatedAt\":\"2026-12-18T23:37:48.5615782Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0001 (PAY-2026-0004)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0005\",\"TransactionDate\":\"2026-12-12T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:48.579085','127.0.0.1'),(200,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":0.00,\"UpdatedAt\":null}','{\"Balance\":2743000.00,\"UpdatedAt\":\"2026-12-18T23:37:48.5615782Z\"}','2026-12-18 23:37:48.579085','127.0.0.1'),(201,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','1','{\"Balance\":50302992.00,\"UpdatedAt\":\"2026-12-18T23:37:47.651226\"}','{\"Balance\":53045992.00,\"UpdatedAt\":\"2026-12-18T23:37:48.5615782Z\"}','2026-12-18 23:37:48.579085','127.0.0.1'),(202,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','33',NULL,'{\"Id\":33,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-13T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":3,\"Quantity\":5,\"Reference\":\"INV-2026-0002\",\"StockAfter\":15,\"StockBefore\":20,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(203,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','34',NULL,'{\"Id\":34,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-13T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":19,\"Quantity\":4,\"Reference\":\"INV-2026-0002\",\"StockAfter\":8,\"StockBefore\":12,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(204,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','35',NULL,'{\"Id\":35,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-13T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":20,\"Quantity\":4,\"Reference\":\"INV-2026-0002\",\"StockAfter\":8,\"StockBefore\":12,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(205,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','36',NULL,'{\"Id\":36,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-13T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":21,\"Quantity\":3,\"Reference\":\"INV-2026-0002\",\"StockAfter\":7,\"StockBefore\":10,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(206,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','2',NULL,'{\"Id\":2,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"CustomerId\":2,\"DeletedAt\":null,\"DueDate\":null,\"InvoiceNumber\":\"INV-2026-0002\",\"IsDeleted\":false,\"Notes\":\"Restock stabilizer \\u0026 PWM untuk toko cabang\",\"PaidAmount\":6804720,\"PaymentMethod\":\"Transfer\",\"PaymentStatus\":\"Paid\",\"RemainingAmount\":0,\"SaleDate\":\"2026-12-13T00:00:00+07:00\",\"TotalAmount\":6804720,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:48.725300','127.0.0.1'),(207,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','3',NULL,'{\"Id\":3,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":3,\"Quantity\":5,\"SaleId\":2,\"Subtotal\":330000,\"UnitPrice\":66000,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(208,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','4',NULL,'{\"Id\":4,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":19,\"Quantity\":4,\"SaleId\":2,\"Subtotal\":2080600,\"UnitPrice\":520150,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(209,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','5',NULL,'{\"Id\":5,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":20,\"Quantity\":4,\"SaleId\":2,\"Subtotal\":2378120,\"UnitPrice\":594530,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(210,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','6',NULL,'{\"Id\":6,\"CreatedAt\":\"2026-12-18T23:37:48.7114247Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":21,\"Quantity\":3,\"SaleId\":2,\"Subtotal\":2016000,\"UnitPrice\":672000,\"UpdatedAt\":null}','2026-12-18 23:37:48.725300','127.0.0.1'),(211,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','3','{\"Stock\":20,\"UpdatedAt\":\"2026-12-18T23:37:47.013389\"}','{\"Stock\":15,\"UpdatedAt\":\"2026-12-18T23:37:48.7114247Z\"}','2026-12-18 23:37:48.725300','127.0.0.1'),(212,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','19','{\"Stock\":12,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:48.7114247Z\"}','2026-12-18 23:37:48.725300','127.0.0.1'),(213,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','20','{\"Stock\":12,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:48.7114247Z\"}','2026-12-18 23:37:48.725300','127.0.0.1'),(214,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','21','{\"Stock\":10,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":7,\"UpdatedAt\":\"2026-12-18T23:37:48.7114247Z\"}','2026-12-18 23:37:48.725300','127.0.0.1'),(215,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','5',NULL,'{\"Id\":5,\"Amount\":6804720,\"CreatedAt\":\"2026-12-18T23:37:48.7532142Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran saat transaksi INV-2026-0002\",\"PaymentDate\":\"2026-12-13T00:00:00+07:00\",\"PaymentMethod\":\"Transfer\",\"PaymentNumber\":\"PAY-2026-0005\",\"ReferenceId\":2,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:48.759073','127.0.0.1'),(216,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','13',NULL,'{\"Id\":13,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:48.7647078Z\",\"Credit\":6804720,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":6,\"UpdatedAt\":null}','2026-12-18 23:37:48.774969','127.0.0.1'),(217,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','12',NULL,'{\"Id\":12,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:48.7647078Z\",\"Credit\":0,\"Debit\":6804720,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":6,\"UpdatedAt\":null}','2026-12-18 23:37:48.774969','127.0.0.1'),(218,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','6',NULL,'{\"Id\":6,\"CreatedAt\":\"2026-12-18T23:37:48.7647078Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0002 (PAY-2026-0005)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0006\",\"TransactionDate\":\"2026-12-13T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:48.774969','127.0.0.1'),(219,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":2743000.00,\"UpdatedAt\":\"2026-12-18T23:37:48.561578\"}','{\"Balance\":9547720.00,\"UpdatedAt\":\"2026-12-18T23:37:48.7647078Z\"}','2026-12-18 23:37:48.774969','127.0.0.1'),(220,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','2','{\"Balance\":152123332.00,\"UpdatedAt\":\"2026-12-18T23:37:47.943383\"}','{\"Balance\":158928052.00,\"UpdatedAt\":\"2026-12-18T23:37:48.7647078Z\"}','2026-12-18 23:37:48.774969','127.0.0.1'),(221,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','37',NULL,'{\"Id\":37,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-14T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":4,\"Quantity\":2,\"Reference\":\"INV-2026-0003\",\"StockAfter\":6,\"StockBefore\":8,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(222,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','38',NULL,'{\"Id\":38,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-14T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":5,\"Quantity\":1,\"Reference\":\"INV-2026-0003\",\"StockAfter\":4,\"StockBefore\":5,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(223,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','39',NULL,'{\"Id\":39,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-14T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":12,\"Quantity\":2,\"Reference\":\"INV-2026-0003\",\"StockAfter\":1,\"StockBefore\":3,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(224,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','40',NULL,'{\"Id\":40,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-14T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":1,\"Quantity\":5,\"Reference\":\"INV-2026-0003\",\"StockAfter\":25,\"StockBefore\":30,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(225,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','3',NULL,'{\"Id\":3,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"CustomerId\":1,\"DeletedAt\":null,\"DueDate\":\"2027-01-03T00:00:00+07:00\",\"InvoiceNumber\":\"INV-2026-0003\",\"IsDeleted\":false,\"Notes\":\"Proyek PLTS mini (DP via transfer, sisa tempo 20 hari)\",\"PaidAmount\":10000000,\"PaymentMethod\":\"Transfer\",\"PaymentStatus\":\"PartiallyPaid\",\"RemainingAmount\":5109100,\"SaleDate\":\"2026-12-14T00:00:00+07:00\",\"TotalAmount\":15109100,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:48.847145','127.0.0.1'),(226,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','7',NULL,'{\"Id\":7,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":4,\"Quantity\":2,\"SaleId\":3,\"Subtotal\":1703000,\"UnitPrice\":851500,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(227,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','8',NULL,'{\"Id\":8,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":5,\"Quantity\":1,\"SaleId\":3,\"Subtotal\":2166500,\"UnitPrice\":2166500,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(228,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','9',NULL,'{\"Id\":9,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":12,\"Quantity\":2,\"SaleId\":3,\"Subtotal\":10529600,\"UnitPrice\":5264800,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(229,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','10',NULL,'{\"Id\":10,\"CreatedAt\":\"2026-12-18T23:37:48.8312727Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":1,\"Quantity\":5,\"SaleId\":3,\"Subtotal\":710000,\"UnitPrice\":142000,\"UpdatedAt\":null}','2026-12-18 23:37:48.847145','127.0.0.1'),(230,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','1','{\"Stock\":30,\"UpdatedAt\":\"2026-12-18T23:37:48.456884\"}','{\"Stock\":25,\"UpdatedAt\":\"2026-12-18T23:37:48.8312727Z\"}','2026-12-18 23:37:48.847145','127.0.0.1'),(231,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','4','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:47.013389\"}','{\"Stock\":6,\"UpdatedAt\":\"2026-12-18T23:37:48.8312727Z\"}','2026-12-18 23:37:48.847145','127.0.0.1'),(232,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','5','{\"Stock\":5,\"UpdatedAt\":\"2026-12-18T23:37:47.013389\"}','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:48.8312727Z\"}','2026-12-18 23:37:48.847145','127.0.0.1'),(233,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','12','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:47.824992\"}','{\"Stock\":1,\"UpdatedAt\":\"2026-12-18T23:37:48.8312727Z\"}','2026-12-18 23:37:48.847145','127.0.0.1'),(234,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','6',NULL,'{\"Id\":6,\"Amount\":10000000,\"CreatedAt\":\"2026-12-18T23:37:48.8708881Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran saat transaksi INV-2026-0003\",\"PaymentDate\":\"2026-12-14T00:00:00+07:00\",\"PaymentMethod\":\"Transfer\",\"PaymentNumber\":\"PAY-2026-0006\",\"ReferenceId\":3,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:48.877148','127.0.0.1'),(235,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','15',NULL,'{\"Id\":15,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:48.8832153Z\",\"Credit\":10000000,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":7,\"UpdatedAt\":null}','2026-12-18 23:37:48.892242','127.0.0.1'),(236,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','14',NULL,'{\"Id\":14,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:48.8832153Z\",\"Credit\":0,\"Debit\":10000000,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":7,\"UpdatedAt\":null}','2026-12-18 23:37:48.892242','127.0.0.1'),(237,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','7',NULL,'{\"Id\":7,\"CreatedAt\":\"2026-12-18T23:37:48.8832153Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0003 (PAY-2026-0006)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0007\",\"TransactionDate\":\"2026-12-14T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:48.892242','127.0.0.1'),(238,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":9547720.00,\"UpdatedAt\":\"2026-12-18T23:37:48.764707\"}','{\"Balance\":19547720.00,\"UpdatedAt\":\"2026-12-18T23:37:48.8832153Z\"}','2026-12-18 23:37:48.892242','127.0.0.1'),(239,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','2','{\"Balance\":158928052.00,\"UpdatedAt\":\"2026-12-18T23:37:48.764707\"}','{\"Balance\":168928052.00,\"UpdatedAt\":\"2026-12-18T23:37:48.8832153Z\"}','2026-12-18 23:37:48.892242','127.0.0.1'),(240,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','7',NULL,'{\"Id\":7,\"Amount\":2000000,\"CreatedAt\":\"2026-12-18T23:37:48.9666734Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Cicilan ke-1 piutang INV-2026-0003\",\"PaymentDate\":\"2026-12-17T00:00:00+07:00\",\"PaymentMethod\":\"Transfer\",\"PaymentNumber\":\"PAY-2026-0007\",\"ReferenceId\":3,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:48.970943','127.0.0.1'),(241,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Sale','3','{\"PaidAmount\":10000000.00,\"RemainingAmount\":5109100.00,\"UpdatedAt\":null}','{\"PaidAmount\":12000000.00,\"RemainingAmount\":3109100.00,\"UpdatedAt\":\"2026-12-18T23:37:48.9666734Z\"}','2026-12-18 23:37:48.970943','127.0.0.1'),(242,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','16',NULL,'{\"Id\":16,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:48.9766724Z\",\"Credit\":0,\"Debit\":2000000,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":8,\"UpdatedAt\":null}','2026-12-18 23:37:48.983863','127.0.0.1'),(243,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','8',NULL,'{\"Id\":8,\"CreatedAt\":\"2026-12-18T23:37:48.9766724Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0003 (PAY-2026-0007)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0008\",\"TransactionDate\":\"2026-12-17T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:48.983863','127.0.0.1'),(244,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','17',NULL,'{\"Id\":17,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:48.9766724Z\",\"Credit\":2000000,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":8,\"UpdatedAt\":null}','2026-12-18 23:37:48.983863','127.0.0.1'),(245,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":19547720.00,\"UpdatedAt\":\"2026-12-18T23:37:48.883215\"}','{\"Balance\":21547720.00,\"UpdatedAt\":\"2026-12-18T23:37:48.9766724Z\"}','2026-12-18 23:37:48.983863','127.0.0.1'),(246,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','2','{\"Balance\":168928052.00,\"UpdatedAt\":\"2026-12-18T23:37:48.883215\"}','{\"Balance\":170928052.00,\"UpdatedAt\":\"2026-12-18T23:37:48.9766724Z\"}','2026-12-18 23:37:48.983863','127.0.0.1'),(247,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','41',NULL,'{\"Id\":41,\"CreatedAt\":\"2026-12-18T23:37:49.0257868Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-15T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":7,\"Quantity\":2,\"Reference\":\"INV-2026-0004\",\"StockAfter\":8,\"StockBefore\":10,\"UpdatedAt\":null}','2026-12-18 23:37:49.045556','127.0.0.1'),(248,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','42',NULL,'{\"Id\":42,\"CreatedAt\":\"2026-12-18T23:37:49.0257868Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-15T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":23,\"Quantity\":1,\"Reference\":\"INV-2026-0004\",\"StockAfter\":7,\"StockBefore\":8,\"UpdatedAt\":null}','2026-12-18 23:37:49.045556','127.0.0.1'),(249,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','43',NULL,'{\"Id\":43,\"CreatedAt\":\"2026-12-18T23:37:49.0257868Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-15T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":24,\"Quantity\":1,\"Reference\":\"INV-2026-0004\",\"StockAfter\":5,\"StockBefore\":6,\"UpdatedAt\":null}','2026-12-18 23:37:49.045556','127.0.0.1'),(250,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','4',NULL,'{\"Id\":4,\"CreatedAt\":\"2026-12-18T23:37:49.0257868Z\",\"CustomerId\":5,\"DeletedAt\":null,\"DueDate\":null,\"InvoiceNumber\":\"INV-2026-0004\",\"IsDeleted\":false,\"Notes\":\"Pembelian inverter portable dan stabilizer rumah\",\"PaidAmount\":2710950,\"PaymentMethod\":\"Cash\",\"PaymentStatus\":\"Paid\",\"RemainingAmount\":0,\"SaleDate\":\"2026-12-15T00:00:00+07:00\",\"TotalAmount\":2710950,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.045556','127.0.0.1'),(251,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','11',NULL,'{\"Id\":11,\"CreatedAt\":\"2026-12-18T23:37:49.0257868Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":7,\"Quantity\":2,\"SaleId\":4,\"Subtotal\":488000,\"UnitPrice\":244000,\"UpdatedAt\":null}','2026-12-18 23:37:49.045556','127.0.0.1'),(252,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','12',NULL,'{\"Id\":12,\"CreatedAt\":\"2026-12-18T23:37:49.0257868Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":23,\"Quantity\":1,\"SaleId\":4,\"Subtotal\":716000,\"UnitPrice\":716000,\"UpdatedAt\":null}','2026-12-18 23:37:49.045556','127.0.0.1'),(253,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','13',NULL,'{\"Id\":13,\"CreatedAt\":\"2026-12-18T23:37:49.0257868Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":24,\"Quantity\":1,\"SaleId\":4,\"Subtotal\":1506950,\"UnitPrice\":1506950,\"UpdatedAt\":null}','2026-12-18 23:37:49.045556','127.0.0.1'),(254,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','7','{\"Stock\":10,\"UpdatedAt\":\"2026-12-18T23:37:47.824992\"}','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:49.0257868Z\"}','2026-12-18 23:37:49.045556','127.0.0.1'),(255,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','23','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":7,\"UpdatedAt\":\"2026-12-18T23:37:49.0257868Z\"}','2026-12-18 23:37:49.045556','127.0.0.1'),(256,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','24','{\"Stock\":6,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":5,\"UpdatedAt\":\"2026-12-18T23:37:49.0257868Z\"}','2026-12-18 23:37:49.045556','127.0.0.1'),(257,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','8',NULL,'{\"Id\":8,\"Amount\":2710950,\"CreatedAt\":\"2026-12-18T23:37:49.0711209Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran saat transaksi INV-2026-0004\",\"PaymentDate\":\"2026-12-15T00:00:00+07:00\",\"PaymentMethod\":\"Cash\",\"PaymentNumber\":\"PAY-2026-0008\",\"ReferenceId\":4,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:49.075531','127.0.0.1'),(258,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','19',NULL,'{\"Id\":19,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:49.0811052Z\",\"Credit\":2710950,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":9,\"UpdatedAt\":null}','2026-12-18 23:37:49.089205','127.0.0.1'),(259,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','18',NULL,'{\"Id\":18,\"AccountId\":1,\"CreatedAt\":\"2026-12-18T23:37:49.0811052Z\",\"Credit\":0,\"Debit\":2710950,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":9,\"UpdatedAt\":null}','2026-12-18 23:37:49.089205','127.0.0.1'),(260,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','9',NULL,'{\"Id\":9,\"CreatedAt\":\"2026-12-18T23:37:49.0811052Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0004 (PAY-2026-0008)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0009\",\"TransactionDate\":\"2026-12-15T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.089205','127.0.0.1'),(261,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":21547720.00,\"UpdatedAt\":\"2026-12-18T23:37:48.976672\"}','{\"Balance\":24258670.00,\"UpdatedAt\":\"2026-12-18T23:37:49.0811052Z\"}','2026-12-18 23:37:49.089205','127.0.0.1'),(262,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','1','{\"Balance\":53045992.00,\"UpdatedAt\":\"2026-12-18T23:37:48.561578\"}','{\"Balance\":55756942.00,\"UpdatedAt\":\"2026-12-18T23:37:49.0811052Z\"}','2026-12-18 23:37:49.089205','127.0.0.1'),(263,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','44',NULL,'{\"Id\":44,\"CreatedAt\":\"2026-12-18T23:37:49.1327152Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-16T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":25,\"Quantity\":1,\"Reference\":\"INV-2026-0005\",\"StockAfter\":4,\"StockBefore\":5,\"UpdatedAt\":null}','2026-12-18 23:37:49.143667','127.0.0.1'),(264,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','45',NULL,'{\"Id\":45,\"CreatedAt\":\"2026-12-18T23:37:49.1327152Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-16T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":26,\"Quantity\":1,\"Reference\":\"INV-2026-0005\",\"StockAfter\":3,\"StockBefore\":4,\"UpdatedAt\":null}','2026-12-18 23:37:49.143667','127.0.0.1'),(265,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','46',NULL,'{\"Id\":46,\"CreatedAt\":\"2026-12-18T23:37:49.1327152Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-16T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":22,\"Quantity\":2,\"Reference\":\"INV-2026-0005\",\"StockAfter\":8,\"StockBefore\":10,\"UpdatedAt\":null}','2026-12-18 23:37:49.143667','127.0.0.1'),(266,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','5',NULL,'{\"Id\":5,\"CreatedAt\":\"2026-12-18T23:37:49.1327152Z\",\"CustomerId\":6,\"DeletedAt\":null,\"DueDate\":null,\"InvoiceNumber\":\"INV-2026-0005\",\"IsDeleted\":false,\"Notes\":\"Stabilizer untuk peralatan medis klinik\",\"PaidAmount\":6057600,\"PaymentMethod\":\"Transfer\",\"PaymentStatus\":\"Paid\",\"RemainingAmount\":0,\"SaleDate\":\"2026-12-16T00:00:00+07:00\",\"TotalAmount\":6057600,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.143667','127.0.0.1'),(267,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','14',NULL,'{\"Id\":14,\"CreatedAt\":\"2026-12-18T23:37:49.1327152Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":25,\"Quantity\":1,\"SaleId\":5,\"Subtotal\":1659000,\"UnitPrice\":1659000,\"UpdatedAt\":null}','2026-12-18 23:37:49.143667','127.0.0.1'),(268,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','15',NULL,'{\"Id\":15,\"CreatedAt\":\"2026-12-18T23:37:49.1327152Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":26,\"Quantity\":1,\"SaleId\":5,\"Subtotal\":3032600,\"UnitPrice\":3032600,\"UpdatedAt\":null}','2026-12-18 23:37:49.143667','127.0.0.1'),(269,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','16',NULL,'{\"Id\":16,\"CreatedAt\":\"2026-12-18T23:37:49.1327152Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":22,\"Quantity\":2,\"SaleId\":5,\"Subtotal\":1366000,\"UnitPrice\":683000,\"UpdatedAt\":null}','2026-12-18 23:37:49.143667','127.0.0.1'),(270,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','22','{\"Stock\":10,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":8,\"UpdatedAt\":\"2026-12-18T23:37:49.1327152Z\"}','2026-12-18 23:37:49.143667','127.0.0.1'),(271,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','25','{\"Stock\":5,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:49.1327152Z\"}','2026-12-18 23:37:49.143667','127.0.0.1'),(272,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','26','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:47.544369\"}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:49.1327152Z\"}','2026-12-18 23:37:49.143667','127.0.0.1'),(273,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','9',NULL,'{\"Id\":9,\"Amount\":6057600,\"CreatedAt\":\"2026-12-18T23:37:49.163553Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran saat transaksi INV-2026-0005\",\"PaymentDate\":\"2026-12-16T00:00:00+07:00\",\"PaymentMethod\":\"Transfer\",\"PaymentNumber\":\"PAY-2026-0009\",\"ReferenceId\":5,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:49.168431','127.0.0.1'),(274,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','21',NULL,'{\"Id\":21,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:49.1725709Z\",\"Credit\":6057600,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":10,\"UpdatedAt\":null}','2026-12-18 23:37:49.180120','127.0.0.1'),(275,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','20',NULL,'{\"Id\":20,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:49.1725709Z\",\"Credit\":0,\"Debit\":6057600,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":10,\"UpdatedAt\":null}','2026-12-18 23:37:49.180120','127.0.0.1'),(276,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','10',NULL,'{\"Id\":10,\"CreatedAt\":\"2026-12-18T23:37:49.1725709Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0005 (PAY-2026-0009)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0010\",\"TransactionDate\":\"2026-12-16T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.180120','127.0.0.1'),(277,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":24258670.00,\"UpdatedAt\":\"2026-12-18T23:37:49.081105\"}','{\"Balance\":30316270.00,\"UpdatedAt\":\"2026-12-18T23:37:49.1725709Z\"}','2026-12-18 23:37:49.180120','127.0.0.1'),(278,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','2','{\"Balance\":170928052.00,\"UpdatedAt\":\"2026-12-18T23:37:48.976672\"}','{\"Balance\":176985652.00,\"UpdatedAt\":\"2026-12-18T23:37:49.1725709Z\"}','2026-12-18 23:37:49.180120','127.0.0.1'),(279,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','47',NULL,'{\"Id\":47,\"CreatedAt\":\"2026-12-18T23:37:49.2307653Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-17T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":6,\"Quantity\":1,\"Reference\":\"INV-2026-0006\",\"StockAfter\":2,\"StockBefore\":3,\"UpdatedAt\":null}','2026-12-18 23:37:49.242366','127.0.0.1'),(280,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','48',NULL,'{\"Id\":48,\"CreatedAt\":\"2026-12-18T23:37:49.2307653Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-17T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":16,\"Quantity\":1,\"Reference\":\"INV-2026-0006\",\"StockAfter\":1,\"StockBefore\":2,\"UpdatedAt\":null}','2026-12-18 23:37:49.242366','127.0.0.1'),(281,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','49',NULL,'{\"Id\":49,\"CreatedAt\":\"2026-12-18T23:37:49.2307653Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-17T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":13,\"Quantity\":1,\"Reference\":\"INV-2026-0006\",\"StockAfter\":3,\"StockBefore\":4,\"UpdatedAt\":null}','2026-12-18 23:37:49.242366','127.0.0.1'),(282,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','6',NULL,'{\"Id\":6,\"CreatedAt\":\"2026-12-18T23:37:49.2307653Z\",\"CustomerId\":3,\"DeletedAt\":null,\"DueDate\":\"2027-01-16T00:00:00+07:00\",\"InvoiceNumber\":\"INV-2026-0006\",\"IsDeleted\":false,\"Notes\":\"Pengadaan inverter \\u0026 MPPT proyek industri (kredit 30 hari)\",\"PaidAmount\":0,\"PaymentMethod\":\"Transfer\",\"PaymentStatus\":\"Unpaid\",\"RemainingAmount\":14978400,\"SaleDate\":\"2026-12-17T00:00:00+07:00\",\"TotalAmount\":14978400,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.242366','127.0.0.1'),(283,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','17',NULL,'{\"Id\":17,\"CreatedAt\":\"2026-12-18T23:37:49.2307653Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":6,\"Quantity\":1,\"SaleId\":6,\"Subtotal\":4168400,\"UnitPrice\":4168400,\"UpdatedAt\":null}','2026-12-18 23:37:49.242366','127.0.0.1'),(284,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','18',NULL,'{\"Id\":18,\"CreatedAt\":\"2026-12-18T23:37:49.2307653Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":16,\"Quantity\":1,\"SaleId\":6,\"Subtotal\":7895000,\"UnitPrice\":7895000,\"UpdatedAt\":null}','2026-12-18 23:37:49.242366','127.0.0.1'),(285,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','19',NULL,'{\"Id\":19,\"CreatedAt\":\"2026-12-18T23:37:49.2307653Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":13,\"Quantity\":1,\"SaleId\":6,\"Subtotal\":2915000,\"UnitPrice\":2915000,\"UpdatedAt\":null}','2026-12-18 23:37:49.242366','127.0.0.1'),(286,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','6','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:47.013389\"}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:49.2307653Z\"}','2026-12-18 23:37:49.242366','127.0.0.1'),(287,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','13','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:47.824992\"}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:49.2307653Z\"}','2026-12-18 23:37:49.242366','127.0.0.1'),(288,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','16','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:47.824992\"}','{\"Stock\":1,\"UpdatedAt\":\"2026-12-18T23:37:49.2307653Z\"}','2026-12-18 23:37:49.242366','127.0.0.1'),(289,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','50',NULL,'{\"Id\":50,\"CreatedAt\":\"2026-12-18T23:37:49.2899115Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-18T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":8,\"Quantity\":1,\"Reference\":\"INV-2026-0007\",\"StockAfter\":3,\"StockBefore\":4,\"UpdatedAt\":null}','2026-12-18 23:37:49.301294','127.0.0.1'),(290,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','51',NULL,'{\"Id\":51,\"CreatedAt\":\"2026-12-18T23:37:49.2899115Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-18T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":27,\"Quantity\":1,\"Reference\":\"INV-2026-0007\",\"StockAfter\":2,\"StockBefore\":3,\"UpdatedAt\":null}','2026-12-18 23:37:49.301294','127.0.0.1'),(291,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','52',NULL,'{\"Id\":52,\"CreatedAt\":\"2026-12-18T23:37:49.2899115Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-18T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":2,\"Quantity\":4,\"Reference\":\"INV-2026-0007\",\"StockAfter\":16,\"StockBefore\":20,\"UpdatedAt\":null}','2026-12-18 23:37:49.301294','127.0.0.1'),(292,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','7',NULL,'{\"Id\":7,\"CreatedAt\":\"2026-12-18T23:37:49.2899115Z\",\"CustomerId\":2,\"DeletedAt\":null,\"DueDate\":\"2027-01-02T00:00:00+07:00\",\"InvoiceNumber\":\"INV-2026-0007\",\"IsDeleted\":false,\"Notes\":\"Order inverter \\u0026 stabilizer 10KVA (DP tunai)\",\"PaidAmount\":3000000,\"PaymentMethod\":\"Cash\",\"PaymentStatus\":\"PartiallyPaid\",\"RemainingAmount\":3704900,\"SaleDate\":\"2026-12-18T00:00:00+07:00\",\"TotalAmount\":6704900,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.301294','127.0.0.1'),(293,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','20',NULL,'{\"Id\":20,\"CreatedAt\":\"2026-12-18T23:37:49.2899115Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":8,\"Quantity\":1,\"SaleId\":7,\"Subtotal\":2182700,\"UnitPrice\":2182700,\"UpdatedAt\":null}','2026-12-18 23:37:49.301294','127.0.0.1'),(294,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','21',NULL,'{\"Id\":21,\"CreatedAt\":\"2026-12-18T23:37:49.2899115Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":27,\"Quantity\":1,\"SaleId\":7,\"Subtotal\":3463800,\"UnitPrice\":3463800,\"UpdatedAt\":null}','2026-12-18 23:37:49.301294','127.0.0.1'),(295,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','22',NULL,'{\"Id\":22,\"CreatedAt\":\"2026-12-18T23:37:49.2899115Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":2,\"Quantity\":4,\"SaleId\":7,\"Subtotal\":1058400,\"UnitPrice\":264600,\"UpdatedAt\":null}','2026-12-18 23:37:49.301294','127.0.0.1'),(296,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','2','{\"Stock\":20,\"UpdatedAt\":\"2026-12-18T23:37:48.456884\"}','{\"Stock\":16,\"UpdatedAt\":\"2026-12-18T23:37:49.2899115Z\"}','2026-12-18 23:37:49.301294','127.0.0.1'),(297,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','8','{\"Stock\":4,\"UpdatedAt\":\"2026-12-18T23:37:47.824992\"}','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:49.2899115Z\"}','2026-12-18 23:37:49.301294','127.0.0.1'),(298,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','27','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:48.05804\"}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:49.2899115Z\"}','2026-12-18 23:37:49.301294','127.0.0.1'),(299,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','10',NULL,'{\"Id\":10,\"Amount\":3000000,\"CreatedAt\":\"2026-12-18T23:37:49.325521Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran saat transaksi INV-2026-0007\",\"PaymentDate\":\"2026-12-18T00:00:00+07:00\",\"PaymentMethod\":\"Cash\",\"PaymentNumber\":\"PAY-2026-0010\",\"ReferenceId\":7,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:49.334839','127.0.0.1'),(300,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','23',NULL,'{\"Id\":23,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:49.3465064Z\",\"Credit\":3000000,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":11,\"UpdatedAt\":null}','2026-12-18 23:37:49.357769','127.0.0.1'),(301,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','22',NULL,'{\"Id\":22,\"AccountId\":1,\"CreatedAt\":\"2026-12-18T23:37:49.3465064Z\",\"Credit\":0,\"Debit\":3000000,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":11,\"UpdatedAt\":null}','2026-12-18 23:37:49.357769','127.0.0.1'),(302,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','11',NULL,'{\"Id\":11,\"CreatedAt\":\"2026-12-18T23:37:49.3465064Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0007 (PAY-2026-0010)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0011\",\"TransactionDate\":\"2026-12-18T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.357769','127.0.0.1'),(303,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":30316270.00,\"UpdatedAt\":\"2026-12-18T23:37:49.17257\"}','{\"Balance\":33316270.00,\"UpdatedAt\":\"2026-12-18T23:37:49.3465064Z\"}','2026-12-18 23:37:49.357769','127.0.0.1'),(304,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','1','{\"Balance\":55756942.00,\"UpdatedAt\":\"2026-12-18T23:37:49.081105\"}','{\"Balance\":58756942.00,\"UpdatedAt\":\"2026-12-18T23:37:49.3465064Z\"}','2026-12-18 23:37:49.357769','127.0.0.1'),(305,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','53',NULL,'{\"Id\":53,\"CreatedAt\":\"2026-12-18T23:37:49.3978697Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":17,\"Quantity\":1,\"Reference\":\"INV-2026-0008\",\"StockAfter\":1,\"StockBefore\":2,\"UpdatedAt\":null}','2026-12-18 23:37:49.405288','127.0.0.1'),(306,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','StockCard','54',NULL,'{\"Id\":54,\"CreatedAt\":\"2026-12-18T23:37:49.3978697Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"MovementDate\":\"2026-12-19T00:00:00+07:00\",\"MovementType\":\"Out\",\"ProductId\":29,\"Quantity\":1,\"Reference\":\"INV-2026-0008\",\"StockAfter\":2,\"StockBefore\":3,\"UpdatedAt\":null}','2026-12-18 23:37:49.405288','127.0.0.1'),(307,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Sale','8',NULL,'{\"Id\":8,\"CreatedAt\":\"2026-12-18T23:37:49.3978697Z\",\"CustomerId\":3,\"DeletedAt\":null,\"DueDate\":null,\"InvoiceNumber\":\"INV-2026-0008\",\"IsDeleted\":false,\"Notes\":\"Pembelian unit kapasitas besar lunas transfer\",\"PaidAmount\":15219700,\"PaymentMethod\":\"Transfer\",\"PaymentStatus\":\"Paid\",\"RemainingAmount\":0,\"SaleDate\":\"2026-12-19T00:00:00+07:00\",\"TotalAmount\":15219700,\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.405288','127.0.0.1'),(308,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','23',NULL,'{\"Id\":23,\"CreatedAt\":\"2026-12-18T23:37:49.3978697Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":17,\"Quantity\":1,\"SaleId\":8,\"Subtotal\":10775900,\"UnitPrice\":10775900,\"UpdatedAt\":null}','2026-12-18 23:37:49.405288','127.0.0.1'),(309,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','SaleDetail','24',NULL,'{\"Id\":24,\"CreatedAt\":\"2026-12-18T23:37:49.3978697Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"ProductId\":29,\"Quantity\":1,\"SaleId\":8,\"Subtotal\":4443800,\"UnitPrice\":4443800,\"UpdatedAt\":null}','2026-12-18 23:37:49.405288','127.0.0.1'),(310,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','17','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:47.824992\"}','{\"Stock\":1,\"UpdatedAt\":\"2026-12-18T23:37:49.3978697Z\"}','2026-12-18 23:37:49.405288','127.0.0.1'),(311,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Product','29','{\"Stock\":3,\"UpdatedAt\":\"2026-12-18T23:37:48.05804\"}','{\"Stock\":2,\"UpdatedAt\":\"2026-12-18T23:37:49.3978697Z\"}','2026-12-18 23:37:49.405288','127.0.0.1'),(312,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','Payment','11',NULL,'{\"Id\":11,\"Amount\":15219700,\"CreatedAt\":\"2026-12-18T23:37:49.4234985Z\",\"DeletedAt\":null,\"IsDeleted\":false,\"Notes\":\"Pembayaran saat transaksi INV-2026-0008\",\"PaymentDate\":\"2026-12-19T00:00:00+07:00\",\"PaymentMethod\":\"Transfer\",\"PaymentNumber\":\"PAY-2026-0011\",\"ReferenceId\":8,\"ReferenceType\":\"Sale\",\"UpdatedAt\":null}','2026-12-18 23:37:49.428162','127.0.0.1'),(313,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','25',NULL,'{\"Id\":25,\"AccountId\":12,\"CreatedAt\":\"2026-12-18T23:37:49.4343637Z\",\"Credit\":15219700,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":12,\"UpdatedAt\":null}','2026-12-18 23:37:49.442476','127.0.0.1'),(314,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntryLine','24',NULL,'{\"Id\":24,\"AccountId\":2,\"CreatedAt\":\"2026-12-18T23:37:49.4343637Z\",\"Credit\":0,\"Debit\":15219700,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":12,\"UpdatedAt\":null}','2026-12-18 23:37:49.442476','127.0.0.1'),(315,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Create','JournalEntry','12',NULL,'{\"Id\":12,\"CreatedAt\":\"2026-12-18T23:37:49.4343637Z\",\"DeletedAt\":null,\"Description\":\"Penerimaan pembayaran penjualan INV-2026-0008 (PAY-2026-0011)\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0012\",\"TransactionDate\":\"2026-12-19T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"21fdb6a2-535e-40d7-a6bd-601a20cd1101\"}','2026-12-18 23:37:49.442476','127.0.0.1'),(316,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','12','{\"Balance\":33316270.00,\"UpdatedAt\":\"2026-12-18T23:37:49.346506\"}','{\"Balance\":48535970.00,\"UpdatedAt\":\"2026-12-18T23:37:49.4343637Z\"}','2026-12-18 23:37:49.442476','127.0.0.1'),(317,'21fdb6a2-535e-40d7-a6bd-601a20cd1101','Update','Account','2','{\"Balance\":176985652.00,\"UpdatedAt\":\"2026-12-18T23:37:49.17257\"}','{\"Balance\":192205352.00,\"UpdatedAt\":\"2026-12-18T23:37:49.4343637Z\"}','2026-12-18 23:37:49.442476','127.0.0.1'),(318,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','JournalEntry','13',NULL,'{\"Id\":13,\"CreatedAt\":\"2026-12-18T23:37:49.4816746Z\",\"DeletedAt\":null,\"Description\":\"Penyesuaian HPP atas penjualan barang dagang\",\"IsDeleted\":false,\"JournalNumber\":\"JRN-2026-0013\",\"TransactionDate\":\"2026-12-19T00:00:00+07:00\",\"UpdatedAt\":null,\"UserId\":\"814441d6-d59b-4d8d-aaff-c2e14df3e12c\"}','2026-12-18 23:37:49.489116','127.0.0.1'),(319,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','JournalEntryLine','26',NULL,'{\"Id\":26,\"AccountId\":15,\"CreatedAt\":\"2026-12-18T23:37:49.4816746Z\",\"Credit\":0,\"Debit\":56262696,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":13,\"UpdatedAt\":null}','2026-12-18 23:37:49.489116','127.0.0.1'),(320,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Create','JournalEntryLine','27',NULL,'{\"Id\":27,\"AccountId\":4,\"CreatedAt\":\"2026-12-18T23:37:49.4816746Z\",\"Credit\":56262696,\"Debit\":0,\"DeletedAt\":null,\"IsDeleted\":false,\"JournalEntryId\":13,\"UpdatedAt\":null}','2026-12-18 23:37:49.489116','127.0.0.1'),(321,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','Account','4','{\"Balance\":147573676.00,\"UpdatedAt\":\"2026-12-18T23:37:47.943383\"}','{\"Balance\":91310980.00,\"UpdatedAt\":\"2026-12-18T23:37:49.4816746Z\"}','2026-12-18 23:37:49.489116','127.0.0.1'),(322,'814441d6-d59b-4d8d-aaff-c2e14df3e12c','Update','Account','15','{\"Balance\":0.00,\"UpdatedAt\":null}','{\"Balance\":56262696.00,\"UpdatedAt\":\"2026-12-18T23:37:49.4816746Z\"}','2026-12-18 23:37:49.489116','127.0.0.1');
/*!40000 ALTER TABLE `auditlogs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customers` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Customers_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'CV Cahaya Surya Mandiri','0812-8801-1101','Jl. Ahmad Yani No. 45, Bekasi','2026-12-18 23:37:48.170093',NULL,0,NULL),(2,'Toko Listrik Berkah Jaya','0813-9902-2202','Jl. Raya Bogor Km 28, Jakarta Timur','2026-12-18 23:37:48.212074',NULL,0,NULL),(3,'PT Energi Nusantara Solusi','021-8890-3303','Kawasan Industri Jababeka Blok C-12, Cikarang','2026-12-18 23:37:48.231454',NULL,0,NULL),(4,'Bengkel Aki & Dinamo Maju','0856-7704-4404','Jl. Margonda Raya No. 112, Depok','2026-12-18 23:37:48.245376',NULL,0,NULL),(5,'Bpk. Hendra Wijaya','0817-6605-5505','Perumahan Harapan Indah Blok E3/18, Bekasi','2026-12-18 23:37:48.259421',NULL,0,NULL),(6,'Klinik Medika Utama','021-7780-6606','Jl. Fatmawati No. 88, Jakarta Selatan','2026-12-18 23:37:48.275746',NULL,0,NULL);
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `journalentries`
--

DROP TABLE IF EXISTS `journalentries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `journalentries` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `JournalNumber` varchar(30) NOT NULL,
  `TransactionDate` datetime(6) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `UserId` varchar(255) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_JournalEntries_JournalNumber` (`JournalNumber`),
  KEY `IX_JournalEntries_TransactionDate` (`TransactionDate`),
  KEY `IX_JournalEntries_UserId` (`UserId`),
  CONSTRAINT `FK_JournalEntries_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `journalentries`
--

LOCK TABLES `journalentries` WRITE;
/*!40000 ALTER TABLE `journalentries` DISABLE KEYS */;
INSERT INTO `journalentries` VALUES (1,'JRN-2026-0001','2026-12-05 00:00:00.000000','Setoran modal awal pemilik usaha (Kas & Bank)','814441d6-d59b-4d8d-aaff-c2e14df3e12c','2026-12-18 23:37:44.424605',NULL,0,NULL),(2,'JRN-2026-0002','2026-12-07 00:00:00.000000','Pembayaran PO PO-2026-0001 (PAY-2026-0001)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:47.357241',NULL,0,NULL),(3,'JRN-2026-0003','2026-12-09 00:00:00.000000','Pembayaran PO PO-2026-0002 (PAY-2026-0002)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:47.651226',NULL,0,NULL),(4,'JRN-2026-0004','2026-12-11 00:00:00.000000','Pembayaran PO PO-2026-0003 (PAY-2026-0003)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:47.943383',NULL,0,NULL),(5,'JRN-2026-0005','2026-12-12 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0001 (PAY-2026-0004)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:48.561578',NULL,0,NULL),(6,'JRN-2026-0006','2026-12-13 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0002 (PAY-2026-0005)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:48.764707',NULL,0,NULL),(7,'JRN-2026-0007','2026-12-14 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0003 (PAY-2026-0006)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:48.883215',NULL,0,NULL),(8,'JRN-2026-0008','2026-12-17 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0003 (PAY-2026-0007)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:48.976672',NULL,0,NULL),(9,'JRN-2026-0009','2026-12-15 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0004 (PAY-2026-0008)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:49.081105',NULL,0,NULL),(10,'JRN-2026-0010','2026-12-16 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0005 (PAY-2026-0009)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:49.172570',NULL,0,NULL),(11,'JRN-2026-0011','2026-12-18 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0007 (PAY-2026-0010)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:49.346506',NULL,0,NULL),(12,'JRN-2026-0012','2026-12-19 00:00:00.000000','Penerimaan pembayaran penjualan INV-2026-0008 (PAY-2026-0011)','21fdb6a2-535e-40d7-a6bd-601a20cd1101','2026-12-18 23:37:49.434363',NULL,0,NULL),(13,'JRN-2026-0013','2026-12-19 00:00:00.000000','Penyesuaian HPP atas penjualan barang dagang','814441d6-d59b-4d8d-aaff-c2e14df3e12c','2026-12-18 23:37:49.481674',NULL,0,NULL);
/*!40000 ALTER TABLE `journalentries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `journalentrylines`
--

DROP TABLE IF EXISTS `journalentrylines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `journalentrylines` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `JournalEntryId` int(11) NOT NULL,
  `AccountId` int(11) NOT NULL,
  `Debit` decimal(18,2) NOT NULL,
  `Credit` decimal(18,2) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_JournalEntryLines_AccountId` (`AccountId`),
  KEY `IX_JournalEntryLines_JournalEntryId` (`JournalEntryId`),
  CONSTRAINT `FK_JournalEntryLines_Accounts_AccountId` FOREIGN KEY (`AccountId`) REFERENCES `accounts` (`Id`),
  CONSTRAINT `FK_JournalEntryLines_JournalEntries_JournalEntryId` FOREIGN KEY (`JournalEntryId`) REFERENCES `journalentries` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `journalentrylines`
--

LOCK TABLES `journalentrylines` WRITE;
/*!40000 ALTER TABLE `journalentrylines` DISABLE KEYS */;
INSERT INTO `journalentrylines` VALUES (1,1,1,100000000.00,0.00,'2026-12-18 23:37:44.424605',NULL,0,NULL),(2,1,2,250000000.00,0.00,'2026-12-18 23:37:44.424605',NULL,0,NULL),(3,1,10,0.00,350000000.00,'2026-12-18 23:37:44.424605',NULL,0,NULL),(4,2,4,35011760.00,0.00,'2026-12-18 23:37:47.357241',NULL,0,NULL),(5,2,2,0.00,35011760.00,'2026-12-18 23:37:47.357241',NULL,0,NULL),(6,3,4,49697008.00,0.00,'2026-12-18 23:37:47.651226',NULL,0,NULL),(7,3,1,0.00,49697008.00,'2026-12-18 23:37:47.651226',NULL,0,NULL),(8,4,4,62864908.00,0.00,'2026-12-18 23:37:47.943383',NULL,0,NULL),(9,4,2,0.00,62864908.00,'2026-12-18 23:37:47.943383',NULL,0,NULL),(10,5,1,2743000.00,0.00,'2026-12-18 23:37:48.561578',NULL,0,NULL),(11,5,12,0.00,2743000.00,'2026-12-18 23:37:48.561578',NULL,0,NULL),(12,6,2,6804720.00,0.00,'2026-12-18 23:37:48.764707',NULL,0,NULL),(13,6,12,0.00,6804720.00,'2026-12-18 23:37:48.764707',NULL,0,NULL),(14,7,2,10000000.00,0.00,'2026-12-18 23:37:48.883215',NULL,0,NULL),(15,7,12,0.00,10000000.00,'2026-12-18 23:37:48.883215',NULL,0,NULL),(16,8,2,2000000.00,0.00,'2026-12-18 23:37:48.976672',NULL,0,NULL),(17,8,12,0.00,2000000.00,'2026-12-18 23:37:48.976672',NULL,0,NULL),(18,9,1,2710950.00,0.00,'2026-12-18 23:37:49.081105',NULL,0,NULL),(19,9,12,0.00,2710950.00,'2026-12-18 23:37:49.081105',NULL,0,NULL),(20,10,2,6057600.00,0.00,'2026-12-18 23:37:49.172570',NULL,0,NULL),(21,10,12,0.00,6057600.00,'2026-12-18 23:37:49.172570',NULL,0,NULL),(22,11,1,3000000.00,0.00,'2026-12-18 23:37:49.346506',NULL,0,NULL),(23,11,12,0.00,3000000.00,'2026-12-18 23:37:49.346506',NULL,0,NULL),(24,12,2,15219700.00,0.00,'2026-12-18 23:37:49.434363',NULL,0,NULL),(25,12,12,0.00,15219700.00,'2026-12-18 23:37:49.434363',NULL,0,NULL),(26,13,15,56262696.00,0.00,'2026-12-18 23:37:49.481674',NULL,0,NULL),(27,13,4,0.00,56262696.00,'2026-12-18 23:37:49.481674',NULL,0,NULL);
/*!40000 ALTER TABLE `journalentrylines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payments` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `PaymentNumber` varchar(30) NOT NULL,
  `PaymentDate` datetime(6) NOT NULL,
  `PaymentMethod` varchar(20) NOT NULL,
  `ReferenceId` int(11) NOT NULL,
  `ReferenceType` varchar(20) NOT NULL,
  `Amount` decimal(18,2) NOT NULL,
  `Notes` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Payments_PaymentNumber` (`PaymentNumber`),
  KEY `IX_Payments_PaymentDate` (`PaymentDate`),
  KEY `IX_Payments_ReferenceType_ReferenceId` (`ReferenceType`,`ReferenceId`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'PAY-2026-0001','2026-12-07 00:00:00.000000','Transfer',1,'PurchaseOrder',35011760.00,'Pelunasan PO-2026-0001 via Transfer Bank','2026-12-18 23:37:47.291311',NULL,0,NULL),(2,'PAY-2026-0002','2026-12-09 00:00:00.000000','Cash',2,'PurchaseOrder',49697008.00,'Pelunasan tunai PO-2026-0002','2026-12-18 23:37:47.641508',NULL,0,NULL),(3,'PAY-2026-0003','2026-12-11 00:00:00.000000','Transfer',3,'PurchaseOrder',62864908.00,'Pembayaran DP 50% PO-2026-0003','2026-12-18 23:37:47.933452',NULL,0,NULL),(4,'PAY-2026-0004','2026-12-12 00:00:00.000000','Cash',1,'Sale',2743000.00,'Pembayaran saat transaksi INV-2026-0001','2026-12-18 23:37:48.544392',NULL,0,NULL),(5,'PAY-2026-0005','2026-12-13 00:00:00.000000','Transfer',2,'Sale',6804720.00,'Pembayaran saat transaksi INV-2026-0002','2026-12-18 23:37:48.753214',NULL,0,NULL),(6,'PAY-2026-0006','2026-12-14 00:00:00.000000','Transfer',3,'Sale',10000000.00,'Pembayaran saat transaksi INV-2026-0003','2026-12-18 23:37:48.870888',NULL,0,NULL),(7,'PAY-2026-0007','2026-12-17 00:00:00.000000','Transfer',3,'Sale',2000000.00,'Cicilan ke-1 piutang INV-2026-0003','2026-12-18 23:37:48.966673',NULL,0,NULL),(8,'PAY-2026-0008','2026-12-15 00:00:00.000000','Cash',4,'Sale',2710950.00,'Pembayaran saat transaksi INV-2026-0004','2026-12-18 23:37:49.071120',NULL,0,NULL),(9,'PAY-2026-0009','2026-12-16 00:00:00.000000','Transfer',5,'Sale',6057600.00,'Pembayaran saat transaksi INV-2026-0005','2026-12-18 23:37:49.163553',NULL,0,NULL),(10,'PAY-2026-0010','2026-12-18 00:00:00.000000','Cash',7,'Sale',3000000.00,'Pembayaran saat transaksi INV-2026-0007','2026-12-18 23:37:49.325521',NULL,0,NULL),(11,'PAY-2026-0011','2026-12-19 00:00:00.000000','Transfer',8,'Sale',15219700.00,'Pembayaran saat transaksi INV-2026-0008','2026-12-18 23:37:49.423498',NULL,0,NULL);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(150) NOT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `Category` varchar(50) DEFAULT NULL,
  `Brand` varchar(50) DEFAULT NULL,
  `BatteryType` varchar(20) DEFAULT NULL,
  `Voltage` varchar(20) DEFAULT NULL,
  `Capacity` varchar(20) DEFAULT NULL,
  `SellingPrice` decimal(18,2) NOT NULL,
  `PurchasePrice` decimal(18,2) NOT NULL,
  `Stock` int(11) NOT NULL,
  `ReorderPoint` int(11) NOT NULL,
  `SKU` varchar(50) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Products_SKU` (`SKU`),
  KEY `IX_Products_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'SMT-Power SMT127 12V 7.5Ah','Aki/Baterai SMT-Power 12V 7.5Ah (suplai dari toko utama SAMOTO)','Aki/Baterai','SMT-Power','Kering','12V','7.5Ah',142000.00,113600.00,25,10,'AKI-SMT-127','2026-12-18 23:37:45.289080','2026-12-18 23:37:48.831272',0,NULL),(2,'YUASA NP7-12 12V 7.0Ah','Aki/Baterai YUASA 12V 7.0Ah (suplai dari toko utama SAMOTO)','Aki/Baterai','YUASA','Kering','12V','7.0Ah',264600.00,211680.00,16,10,'AKI-YUA-NP712','2026-12-18 23:37:45.365553','2026-12-18 23:37:49.289911',0,NULL),(3,'Suoer PWM 12V/24V 20A','Solar Charge Controller Suoer 12V/24V 20A (suplai dari toko utama SAMOTO)','Solar Charge Controller','Suoer',NULL,'12V/24V','20A',66000.00,52800.00,15,5,'SCC-SUO-PWM20','2026-12-18 23:37:45.419148','2026-12-18 23:37:48.711424',0,NULL),(4,'SAMOTO MPPT30','Solar Charge Controller SAMOTO 12V/24V 30A (suplai dari toko utama SAMOTO)','Solar Charge Controller','SAMOTO',NULL,'12V/24V','30A',851500.00,681200.00,6,3,'SCC-SMT-MPPT30','2026-12-18 23:37:45.436049','2026-12-18 23:37:48.831272',0,NULL),(5,'SAMOTO MPPT60','Solar Charge Controller SAMOTO 12V-48V 60A (suplai dari toko utama SAMOTO)','Solar Charge Controller','SAMOTO',NULL,'12V-48V','60A',2166500.00,1733200.00,4,2,'SCC-SMT-MPPT60','2026-12-18 23:37:45.454794','2026-12-18 23:37:48.831272',0,NULL),(6,'SAMOTO MPPT100','Solar Charge Controller SAMOTO 12V-48V 100A (suplai dari toko utama SAMOTO)','Solar Charge Controller','SAMOTO',NULL,'12V-48V','100A',4168400.00,3334720.00,2,2,'SCC-SMT-MPPT100','2026-12-18 23:37:45.471783','2026-12-18 23:37:49.230765',0,NULL),(7,'Suoer Modified Sine Wave 12V 300VA','Inverter Suoer 12V 300VA (suplai dari toko utama SAMOTO)','Inverter','Suoer',NULL,'12V','300VA',244000.00,195200.00,8,5,'INV-SUO-300VA','2026-12-18 23:37:45.490193','2026-12-18 23:37:49.025786',0,NULL),(8,'SAMOTO Inverter Low Frequency ILS1000 1000VA/800W','Inverter SAMOTO 12V 1000VA/800W (suplai dari toko utama SAMOTO)','Inverter','SAMOTO',NULL,'12V','1000VA/800W',2182700.00,1746160.00,3,2,'INV-SMT-ILS1000','2026-12-18 23:37:45.511066','2026-12-18 23:37:49.289911',0,NULL),(9,'SAMOTO Inverter Low Frequency ILS2000 2000VA/1600W','Inverter SAMOTO 24V 2000VA/1600W (suplai dari toko utama SAMOTO)','Inverter','SAMOTO',NULL,'24V','2000VA/1600W',3795040.00,3036032.00,3,2,'INV-SMT-ILS2000','2026-12-18 23:37:45.532073','2026-12-18 23:37:47.824992',0,NULL),(10,'SAMOTO Inverter Low Frequency ILF2500 12V','Inverter SAMOTO 12V 2500VA (suplai dari toko utama SAMOTO)','Inverter','SAMOTO',NULL,'12V','2500VA',4600600.00,3680480.00,2,2,'INV-SMT-ILF2500','2026-12-18 23:37:45.550991','2026-12-18 23:37:47.824992',0,NULL),(11,'SAMOTO Inverter Low Frequency ILF3800 12V','Inverter SAMOTO 12V 3800VA (suplai dari toko utama SAMOTO)','Inverter','SAMOTO',NULL,'12V','3800VA',6881400.00,5505120.00,2,1,'INV-SMT-ILF3800','2026-12-18 23:37:45.567819','2026-12-18 23:37:47.824992',0,NULL),(12,'SAMOTO Inverter Solar IHS3000 3000VA/3000W','Inverter SAMOTO 24V 3000VA/3000W (suplai dari toko utama SAMOTO)','Inverter','SAMOTO',NULL,'24V','3000VA/3000W',5264800.00,4211840.00,1,2,'INV-SMT-IHS3000','2026-12-18 23:37:45.587015','2026-12-18 23:37:48.831272',0,NULL),(13,'SAMOTO Hybrid Inverter HG6200 6200VA','Inverter SAMOTO 48V 6200VA (suplai dari toko utama SAMOTO)','Inverter','SAMOTO',NULL,'48V','6200VA',2915000.00,2332000.00,3,2,'INV-SMT-HG6200','2026-12-18 23:37:45.606772','2026-12-18 23:37:49.230765',0,NULL),(14,'SAMOTO Inverter High Frequency IHB11000','Inverter SAMOTO 48V 11000VA (suplai dari toko utama SAMOTO)','Inverter','SAMOTO',NULL,'48V','11000VA',16271000.00,13016800.00,1,1,'INV-SMT-IHB11000','2026-12-18 23:37:45.661777','2026-12-18 23:37:47.824992',0,NULL),(15,'VMP Hybrid Inverter VHS3300 24V','Inverter VMP 24V 3300VA (suplai dari toko utama SAMOTO)','Inverter','VMP',NULL,'24V','3300VA',4954700.00,3963760.00,3,2,'INV-VMP-VHS3300','2026-12-18 23:37:45.691675','2026-12-18 23:37:47.824992',0,NULL),(16,'VMP Hybrid Inverter VHS6000 48V','Inverter VMP 48V 6000VA (suplai dari toko utama SAMOTO)','Inverter','VMP',NULL,'48V','6000VA',7895000.00,6316000.00,1,1,'INV-VMP-VHS6000','2026-12-18 23:37:45.720453','2026-12-18 23:37:49.230765',0,NULL),(17,'VMP Solar Hybrid Inverter VHS8500','Inverter VMP 48V 8500VA (suplai dari toko utama SAMOTO)','Inverter','VMP',NULL,'48V','8500VA',10775900.00,8620720.00,1,1,'INV-VMP-VHS8500','2026-12-18 23:37:45.746385','2026-12-18 23:37:49.397869',0,NULL),(18,'VMP Solar Hybrid Inverter VHS12000','Inverter VMP 48V 12000VA (suplai dari toko utama SAMOTO)','Inverter','VMP',NULL,'48V','12000VA',15711050.00,12568840.00,1,1,'INV-VMP-VHS12000','2026-12-18 23:37:45.773693','2026-12-18 23:37:47.824992',0,NULL),(19,'SAMOTO SMT-500VA','Stabilizer SAMOTO 220V 500VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','500VA',520150.00,416120.00,8,5,'STB-SMT-500VA','2026-12-18 23:37:45.799578','2026-12-18 23:37:48.711424',0,NULL),(20,'SAMOTO SMT-1000VA','Stabilizer SAMOTO 220V 1000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','1000VA',594530.00,475624.00,8,5,'STB-SMT-1000VA','2026-12-18 23:37:45.828885','2026-12-18 23:37:48.711424',0,NULL),(21,'SAMOTO AVR1000 German Socket Putih','Stabilizer SAMOTO 220V 1000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','1000VA',672000.00,537600.00,7,3,'STB-SMT-AVR1000G','2026-12-18 23:37:45.856805','2026-12-18 23:37:48.711424',0,NULL),(22,'SAMOTO AVR1000 Europe Socket','Stabilizer SAMOTO 220V 1000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','1000VA',683000.00,546400.00,8,3,'STB-SMT-AVR1000E','2026-12-18 23:37:45.886247','2026-12-18 23:37:49.132715',0,NULL),(23,'SAMOTO SMT1500VA','Stabilizer SAMOTO 220V 1500VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','1500VA',716000.00,572800.00,7,3,'STB-SMT-1500VA','2026-12-18 23:37:45.917925','2026-12-18 23:37:49.025786',0,NULL),(24,'SAMOTO SMT-2000VA','Stabilizer SAMOTO 220V 2000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','2000VA',1506950.00,1205560.00,5,3,'STB-SMT-2000VA','2026-12-18 23:37:45.950701','2026-12-18 23:37:49.025786',0,NULL),(25,'SAMOTO SR3000P 3000VA 2700W','Stabilizer SAMOTO 220V 3000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','3000VA',1659000.00,1327200.00,4,2,'STB-SMT-SR3000P','2026-12-18 23:37:45.983680','2026-12-18 23:37:49.132715',0,NULL),(26,'SAMOTO SMT5000VA 5000VA','Stabilizer SAMOTO 220V 5000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','5000VA',3032600.00,2426080.00,3,2,'STB-SMT-5000VA','2026-12-18 23:37:46.027713','2026-12-18 23:37:49.132715',0,NULL),(27,'SAMOTO SR10KVA 10000VA','Stabilizer SAMOTO 220V 10000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','10000VA',3463800.00,2771040.00,2,1,'STB-SMT-SR10KVA','2026-12-18 23:37:46.065031','2026-12-18 23:37:49.289911',0,NULL),(28,'SAMOTO SR12KVA 12000VA 10800W','Stabilizer SAMOTO 220V 12000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','12000VA',3659800.00,2927840.00,2,1,'STB-SMT-SR12KVA','2026-12-18 23:37:46.102452','2026-12-18 23:37:48.058040',0,NULL),(29,'SAMOTO SMT8000VA 8000VA','Stabilizer SAMOTO 220V 8000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','8000VA',4443800.00,3555040.00,2,1,'STB-SMT-8000VA','2026-12-18 23:37:46.141108','2026-12-18 23:37:49.397869',0,NULL),(30,'SAMOTO SMT20KVA 20000VA','Stabilizer SAMOTO 220V 20000VA (suplai dari toko utama SAMOTO)','Stabilizer','SAMOTO',NULL,'220V','20000VA',10063000.00,8050400.00,2,1,'STB-SMT-20KVA','2026-12-18 23:37:46.177858','2026-12-18 23:37:48.058040',0,NULL);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchaseorderdetails`
--

DROP TABLE IF EXISTS `purchaseorderdetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `purchaseorderdetails` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `PurchaseOrderId` int(11) NOT NULL,
  `ProductId` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `UnitPrice` decimal(18,2) NOT NULL,
  `Subtotal` decimal(18,2) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_PurchaseOrderDetails_ProductId` (`ProductId`),
  KEY `IX_PurchaseOrderDetails_PurchaseOrderId` (`PurchaseOrderId`),
  CONSTRAINT `FK_PurchaseOrderDetails_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`),
  CONSTRAINT `FK_PurchaseOrderDetails_PurchaseOrders_PurchaseOrderId` FOREIGN KEY (`PurchaseOrderId`) REFERENCES `purchaseorders` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchaseorderdetails`
--

LOCK TABLES `purchaseorderdetails` WRITE;
/*!40000 ALTER TABLE `purchaseorderdetails` DISABLE KEYS */;
INSERT INTO `purchaseorderdetails` VALUES (1,1,1,40,113600.00,4544000.00,'2026-12-18 23:37:46.471198',NULL,0,NULL),(2,1,2,25,211680.00,5292000.00,'2026-12-18 23:37:46.471198',NULL,0,NULL),(3,1,3,20,52800.00,1056000.00,'2026-12-18 23:37:46.471198',NULL,0,NULL),(4,1,4,8,681200.00,5449600.00,'2026-12-18 23:37:46.471198',NULL,0,NULL),(5,1,5,5,1733200.00,8666000.00,'2026-12-18 23:37:46.471198',NULL,0,NULL),(6,1,6,3,3334720.00,10004160.00,'2026-12-18 23:37:46.471198',NULL,0,NULL),(7,2,19,12,416120.00,4993440.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(8,2,20,12,475624.00,5707488.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(9,2,21,10,537600.00,5376000.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(10,2,22,10,546400.00,5464000.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(11,2,23,8,572800.00,4582400.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(12,2,24,6,1205560.00,7233360.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(13,2,25,5,1327200.00,6636000.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(14,2,26,4,2426080.00,9704320.00,'2026-12-18 23:37:47.411766',NULL,0,NULL),(15,3,7,10,195200.00,1952000.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(16,3,8,4,1746160.00,6984640.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(17,3,9,3,3036032.00,9108096.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(18,3,10,2,3680480.00,7360960.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(19,3,11,2,5505120.00,11010240.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(20,3,12,3,4211840.00,12635520.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(21,3,13,4,2332000.00,9328000.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(22,3,14,1,13016800.00,13016800.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(23,3,15,3,3963760.00,11891280.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(24,3,16,2,6316000.00,12632000.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(25,3,17,2,8620720.00,17241440.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(26,3,18,1,12568840.00,12568840.00,'2026-12-18 23:37:47.689099',NULL,0,NULL),(27,4,27,3,2771040.00,8313120.00,'2026-12-18 23:37:47.978067',NULL,0,NULL),(28,4,28,2,2927840.00,5855680.00,'2026-12-18 23:37:47.978067',NULL,0,NULL),(29,4,29,3,3555040.00,10665120.00,'2026-12-18 23:37:47.978067',NULL,0,NULL),(30,4,30,2,8050400.00,16100800.00,'2026-12-18 23:37:47.978067',NULL,0,NULL);
/*!40000 ALTER TABLE `purchaseorderdetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchaseorders`
--

DROP TABLE IF EXISTS `purchaseorders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `purchaseorders` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `PONumber` varchar(30) NOT NULL,
  `OrderDate` datetime(6) NOT NULL,
  `DueDate` datetime(6) DEFAULT NULL,
  `SupplierId` int(11) NOT NULL,
  `UserId` varchar(255) NOT NULL,
  `TotalAmount` decimal(18,2) NOT NULL,
  `PaidAmount` decimal(18,2) NOT NULL,
  `RemainingAmount` decimal(18,2) NOT NULL,
  `Status` varchar(20) NOT NULL,
  `ApprovedByUserId` varchar(255) DEFAULT NULL,
  `PaymentStatus` varchar(20) NOT NULL,
  `Notes` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_PurchaseOrders_PONumber` (`PONumber`),
  KEY `IX_PurchaseOrders_ApprovedByUserId` (`ApprovedByUserId`),
  KEY `IX_PurchaseOrders_OrderDate` (`OrderDate`),
  KEY `IX_PurchaseOrders_Status` (`Status`),
  KEY `IX_PurchaseOrders_SupplierId` (`SupplierId`),
  KEY `IX_PurchaseOrders_UserId` (`UserId`),
  CONSTRAINT `FK_PurchaseOrders_AspNetUsers_ApprovedByUserId` FOREIGN KEY (`ApprovedByUserId`) REFERENCES `aspnetusers` (`Id`),
  CONSTRAINT `FK_PurchaseOrders_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`),
  CONSTRAINT `FK_PurchaseOrders_Suppliers_SupplierId` FOREIGN KEY (`SupplierId`) REFERENCES `suppliers` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchaseorders`
--

LOCK TABLES `purchaseorders` WRITE;
/*!40000 ALTER TABLE `purchaseorders` DISABLE KEYS */;
INSERT INTO `purchaseorders` VALUES (1,'PO-2026-0001','2026-12-07 00:00:00.000000',NULL,1,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',35011760.00,35011760.00,0.00,'Received','814441d6-d59b-4d8d-aaff-c2e14df3e12c','Paid','Stok awal Aki/Baterai dan Solar Charge Controller dari SAMOTO Pusat','2026-12-18 23:37:46.471198','2026-12-18 23:37:47.291311',0,NULL),(2,'PO-2026-0002','2026-12-09 00:00:00.000000',NULL,1,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',49697008.00,49697008.00,0.00,'Received','814441d6-d59b-4d8d-aaff-c2e14df3e12c','Paid','Stok Stabilizer SAMOTO 500VA - 5000VA dari SAMOTO Pusat','2026-12-18 23:37:47.411766','2026-12-18 23:37:47.641508',0,NULL),(3,'PO-2026-0003','2026-12-11 00:00:00.000000','2027-01-10 00:00:00.000000',1,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',125729816.00,62864908.00,62864908.00,'Received','814441d6-d59b-4d8d-aaff-c2e14df3e12c','PartiallyPaid','Stok Inverter SAMOTO, Suoer, dan VMP (DP 50%, tempo 30 hari)','2026-12-18 23:37:47.689099','2026-12-18 23:37:47.933452',0,NULL),(4,'PO-2026-0004','2026-12-14 00:00:00.000000','2027-01-13 00:00:00.000000',1,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',40934720.00,0.00,40934720.00,'Received','814441d6-d59b-4d8d-aaff-c2e14df3e12c','Unpaid','Stok Stabilizer kapasitas besar 8KVA - 20KVA (tempo 30 hari)','2026-12-18 23:37:47.978067','2026-12-18 23:37:48.058040',0,NULL);
/*!40000 ALTER TABLE `purchaseorders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchasereturndetails`
--

DROP TABLE IF EXISTS `purchasereturndetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `purchasereturndetails` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `PurchaseReturnId` int(11) NOT NULL,
  `ProductId` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `UnitPrice` decimal(18,2) NOT NULL,
  `Subtotal` decimal(18,2) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_PurchaseReturnDetails_ProductId` (`ProductId`),
  KEY `IX_PurchaseReturnDetails_PurchaseReturnId` (`PurchaseReturnId`),
  CONSTRAINT `FK_PurchaseReturnDetails_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`),
  CONSTRAINT `FK_PurchaseReturnDetails_PurchaseReturns_PurchaseReturnId` FOREIGN KEY (`PurchaseReturnId`) REFERENCES `purchasereturns` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchasereturndetails`
--

LOCK TABLES `purchasereturndetails` WRITE;
/*!40000 ALTER TABLE `purchasereturndetails` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchasereturndetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchasereturns`
--

DROP TABLE IF EXISTS `purchasereturns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `purchasereturns` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `ReturnNumber` varchar(30) NOT NULL,
  `ReturnDate` datetime(6) NOT NULL,
  `PurchaseOrderId` int(11) NOT NULL,
  `UserId` varchar(255) NOT NULL,
  `TotalAmount` decimal(18,2) NOT NULL,
  `Reason` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_PurchaseReturns_ReturnNumber` (`ReturnNumber`),
  KEY `IX_PurchaseReturns_PurchaseOrderId` (`PurchaseOrderId`),
  KEY `IX_PurchaseReturns_ReturnDate` (`ReturnDate`),
  KEY `IX_PurchaseReturns_UserId` (`UserId`),
  CONSTRAINT `FK_PurchaseReturns_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`),
  CONSTRAINT `FK_PurchaseReturns_PurchaseOrders_PurchaseOrderId` FOREIGN KEY (`PurchaseOrderId`) REFERENCES `purchaseorders` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchasereturns`
--

LOCK TABLES `purchasereturns` WRITE;
/*!40000 ALTER TABLE `purchasereturns` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchasereturns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saledetails`
--

DROP TABLE IF EXISTS `saledetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `saledetails` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `SaleId` int(11) NOT NULL,
  `ProductId` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `UnitPrice` decimal(18,2) NOT NULL,
  `Subtotal` decimal(18,2) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_SaleDetails_ProductId` (`ProductId`),
  KEY `IX_SaleDetails_SaleId` (`SaleId`),
  CONSTRAINT `FK_SaleDetails_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`),
  CONSTRAINT `FK_SaleDetails_Sales_SaleId` FOREIGN KEY (`SaleId`) REFERENCES `sales` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saledetails`
--

LOCK TABLES `saledetails` WRITE;
/*!40000 ALTER TABLE `saledetails` DISABLE KEYS */;
INSERT INTO `saledetails` VALUES (1,1,1,10,142000.00,1420000.00,'2026-12-18 23:37:48.456884',NULL,0,NULL),(2,1,2,5,264600.00,1323000.00,'2026-12-18 23:37:48.456884',NULL,0,NULL),(3,2,3,5,66000.00,330000.00,'2026-12-18 23:37:48.711424',NULL,0,NULL),(4,2,19,4,520150.00,2080600.00,'2026-12-18 23:37:48.711424',NULL,0,NULL),(5,2,20,4,594530.00,2378120.00,'2026-12-18 23:37:48.711424',NULL,0,NULL),(6,2,21,3,672000.00,2016000.00,'2026-12-18 23:37:48.711424',NULL,0,NULL),(7,3,4,2,851500.00,1703000.00,'2026-12-18 23:37:48.831272',NULL,0,NULL),(8,3,5,1,2166500.00,2166500.00,'2026-12-18 23:37:48.831272',NULL,0,NULL),(9,3,12,2,5264800.00,10529600.00,'2026-12-18 23:37:48.831272',NULL,0,NULL),(10,3,1,5,142000.00,710000.00,'2026-12-18 23:37:48.831272',NULL,0,NULL),(11,4,7,2,244000.00,488000.00,'2026-12-18 23:37:49.025786',NULL,0,NULL),(12,4,23,1,716000.00,716000.00,'2026-12-18 23:37:49.025786',NULL,0,NULL),(13,4,24,1,1506950.00,1506950.00,'2026-12-18 23:37:49.025786',NULL,0,NULL),(14,5,25,1,1659000.00,1659000.00,'2026-12-18 23:37:49.132715',NULL,0,NULL),(15,5,26,1,3032600.00,3032600.00,'2026-12-18 23:37:49.132715',NULL,0,NULL),(16,5,22,2,683000.00,1366000.00,'2026-12-18 23:37:49.132715',NULL,0,NULL),(17,6,6,1,4168400.00,4168400.00,'2026-12-18 23:37:49.230765',NULL,0,NULL),(18,6,16,1,7895000.00,7895000.00,'2026-12-18 23:37:49.230765',NULL,0,NULL),(19,6,13,1,2915000.00,2915000.00,'2026-12-18 23:37:49.230765',NULL,0,NULL),(20,7,8,1,2182700.00,2182700.00,'2026-12-18 23:37:49.289911',NULL,0,NULL),(21,7,27,1,3463800.00,3463800.00,'2026-12-18 23:37:49.289911',NULL,0,NULL),(22,7,2,4,264600.00,1058400.00,'2026-12-18 23:37:49.289911',NULL,0,NULL),(23,8,17,1,10775900.00,10775900.00,'2026-12-18 23:37:49.397869',NULL,0,NULL),(24,8,29,1,4443800.00,4443800.00,'2026-12-18 23:37:49.397869',NULL,0,NULL);
/*!40000 ALTER TABLE `saledetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salereturndetails`
--

DROP TABLE IF EXISTS `salereturndetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salereturndetails` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `SaleReturnId` int(11) NOT NULL,
  `ProductId` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `UnitPrice` decimal(18,2) NOT NULL,
  `Subtotal` decimal(18,2) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_SaleReturnDetails_ProductId` (`ProductId`),
  KEY `IX_SaleReturnDetails_SaleReturnId` (`SaleReturnId`),
  CONSTRAINT `FK_SaleReturnDetails_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`),
  CONSTRAINT `FK_SaleReturnDetails_SaleReturns_SaleReturnId` FOREIGN KEY (`SaleReturnId`) REFERENCES `salereturns` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salereturndetails`
--

LOCK TABLES `salereturndetails` WRITE;
/*!40000 ALTER TABLE `salereturndetails` DISABLE KEYS */;
/*!40000 ALTER TABLE `salereturndetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salereturns`
--

DROP TABLE IF EXISTS `salereturns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salereturns` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `ReturnNumber` varchar(30) NOT NULL,
  `ReturnDate` datetime(6) NOT NULL,
  `SaleId` int(11) NOT NULL,
  `UserId` varchar(255) NOT NULL,
  `TotalAmount` decimal(18,2) NOT NULL,
  `Reason` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_SaleReturns_ReturnNumber` (`ReturnNumber`),
  KEY `IX_SaleReturns_ReturnDate` (`ReturnDate`),
  KEY `IX_SaleReturns_SaleId` (`SaleId`),
  KEY `IX_SaleReturns_UserId` (`UserId`),
  CONSTRAINT `FK_SaleReturns_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`),
  CONSTRAINT `FK_SaleReturns_Sales_SaleId` FOREIGN KEY (`SaleId`) REFERENCES `sales` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salereturns`
--

LOCK TABLES `salereturns` WRITE;
/*!40000 ALTER TABLE `salereturns` DISABLE KEYS */;
/*!40000 ALTER TABLE `salereturns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sales` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `InvoiceNumber` varchar(30) NOT NULL,
  `SaleDate` datetime(6) NOT NULL,
  `DueDate` datetime(6) DEFAULT NULL,
  `CustomerId` int(11) NOT NULL,
  `UserId` varchar(255) NOT NULL,
  `TotalAmount` decimal(18,2) NOT NULL,
  `PaidAmount` decimal(18,2) NOT NULL,
  `RemainingAmount` decimal(18,2) NOT NULL,
  `PaymentMethod` varchar(20) NOT NULL,
  `PaymentStatus` varchar(20) NOT NULL,
  `Notes` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Sales_InvoiceNumber` (`InvoiceNumber`),
  KEY `IX_Sales_CustomerId` (`CustomerId`),
  KEY `IX_Sales_PaymentStatus` (`PaymentStatus`),
  KEY `IX_Sales_SaleDate` (`SaleDate`),
  KEY `IX_Sales_UserId` (`UserId`),
  CONSTRAINT `FK_Sales_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`),
  CONSTRAINT `FK_Sales_Customers_CustomerId` FOREIGN KEY (`CustomerId`) REFERENCES `customers` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,'INV-2026-0001','2026-12-12 00:00:00.000000',NULL,4,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',2743000.00,2743000.00,0.00,'Cash','Paid','Pembelian tunai aki VRLA untuk bengkel','2026-12-18 23:37:48.456884',NULL,0,NULL),(2,'INV-2026-0002','2026-12-13 00:00:00.000000',NULL,2,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',6804720.00,6804720.00,0.00,'Transfer','Paid','Restock stabilizer & PWM untuk toko cabang','2026-12-18 23:37:48.711424',NULL,0,NULL),(3,'INV-2026-0003','2026-12-14 00:00:00.000000','2027-01-03 00:00:00.000000',1,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',15109100.00,12000000.00,3109100.00,'Transfer','PartiallyPaid','Proyek PLTS mini (DP via transfer, sisa tempo 20 hari)','2026-12-18 23:37:48.831272','2026-12-18 23:37:48.966673',0,NULL),(4,'INV-2026-0004','2026-12-15 00:00:00.000000',NULL,5,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',2710950.00,2710950.00,0.00,'Cash','Paid','Pembelian inverter portable dan stabilizer rumah','2026-12-18 23:37:49.025786',NULL,0,NULL),(5,'INV-2026-0005','2026-12-16 00:00:00.000000',NULL,6,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',6057600.00,6057600.00,0.00,'Transfer','Paid','Stabilizer untuk peralatan medis klinik','2026-12-18 23:37:49.132715',NULL,0,NULL),(6,'INV-2026-0006','2026-12-17 00:00:00.000000','2027-01-16 00:00:00.000000',3,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',14978400.00,0.00,14978400.00,'Transfer','Unpaid','Pengadaan inverter & MPPT proyek industri (kredit 30 hari)','2026-12-18 23:37:49.230765',NULL,0,NULL),(7,'INV-2026-0007','2026-12-18 00:00:00.000000','2027-01-02 00:00:00.000000',2,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',6704900.00,3000000.00,3704900.00,'Cash','PartiallyPaid','Order inverter & stabilizer 10KVA (DP tunai)','2026-12-18 23:37:49.289911',NULL,0,NULL),(8,'INV-2026-0008','2026-12-19 00:00:00.000000',NULL,3,'21fdb6a2-535e-40d7-a6bd-601a20cd1101',15219700.00,15219700.00,0.00,'Transfer','Paid','Pembelian unit kapasitas besar lunas transfer','2026-12-18 23:37:49.397869',NULL,0,NULL);
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stockcards`
--

DROP TABLE IF EXISTS `stockcards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stockcards` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `ProductId` int(11) NOT NULL,
  `MovementDate` datetime(6) NOT NULL,
  `MovementType` varchar(20) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `StockBefore` int(11) NOT NULL,
  `StockAfter` int(11) NOT NULL,
  `Reference` varchar(30) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_StockCards_ProductId_MovementDate` (`ProductId`,`MovementDate`),
  CONSTRAINT `FK_StockCards_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stockcards`
--

LOCK TABLES `stockcards` WRITE;
/*!40000 ALTER TABLE `stockcards` DISABLE KEYS */;
INSERT INTO `stockcards` VALUES (1,1,'2026-12-19 00:00:00.000000','In',40,0,40,'PO-2026-0001','2026-12-18 23:37:47.013389',NULL,0,NULL),(2,2,'2026-12-19 00:00:00.000000','In',25,0,25,'PO-2026-0001','2026-12-18 23:37:47.013389',NULL,0,NULL),(3,3,'2026-12-19 00:00:00.000000','In',20,0,20,'PO-2026-0001','2026-12-18 23:37:47.013389',NULL,0,NULL),(4,4,'2026-12-19 00:00:00.000000','In',8,0,8,'PO-2026-0001','2026-12-18 23:37:47.013389',NULL,0,NULL),(5,5,'2026-12-19 00:00:00.000000','In',5,0,5,'PO-2026-0001','2026-12-18 23:37:47.013389',NULL,0,NULL),(6,6,'2026-12-19 00:00:00.000000','In',3,0,3,'PO-2026-0001','2026-12-18 23:37:47.013389',NULL,0,NULL),(7,19,'2026-12-19 00:00:00.000000','In',12,0,12,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(8,20,'2026-12-19 00:00:00.000000','In',12,0,12,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(9,21,'2026-12-19 00:00:00.000000','In',10,0,10,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(10,22,'2026-12-19 00:00:00.000000','In',10,0,10,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(11,23,'2026-12-19 00:00:00.000000','In',8,0,8,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(12,24,'2026-12-19 00:00:00.000000','In',6,0,6,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(13,25,'2026-12-19 00:00:00.000000','In',5,0,5,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(14,26,'2026-12-19 00:00:00.000000','In',4,0,4,'PO-2026-0002','2026-12-18 23:37:47.544369',NULL,0,NULL),(15,7,'2026-12-19 00:00:00.000000','In',10,0,10,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(16,8,'2026-12-19 00:00:00.000000','In',4,0,4,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(17,9,'2026-12-19 00:00:00.000000','In',3,0,3,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(18,10,'2026-12-19 00:00:00.000000','In',2,0,2,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(19,11,'2026-12-19 00:00:00.000000','In',2,0,2,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(20,12,'2026-12-19 00:00:00.000000','In',3,0,3,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(21,13,'2026-12-19 00:00:00.000000','In',4,0,4,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(22,14,'2026-12-19 00:00:00.000000','In',1,0,1,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(23,15,'2026-12-19 00:00:00.000000','In',3,0,3,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(24,16,'2026-12-19 00:00:00.000000','In',2,0,2,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(25,17,'2026-12-19 00:00:00.000000','In',2,0,2,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(26,18,'2026-12-19 00:00:00.000000','In',1,0,1,'PO-2026-0003','2026-12-18 23:37:47.824992',NULL,0,NULL),(27,27,'2026-12-19 00:00:00.000000','In',3,0,3,'PO-2026-0004','2026-12-18 23:37:48.058040',NULL,0,NULL),(28,28,'2026-12-19 00:00:00.000000','In',2,0,2,'PO-2026-0004','2026-12-18 23:37:48.058040',NULL,0,NULL),(29,29,'2026-12-19 00:00:00.000000','In',3,0,3,'PO-2026-0004','2026-12-18 23:37:48.058040',NULL,0,NULL),(30,30,'2026-12-19 00:00:00.000000','In',2,0,2,'PO-2026-0004','2026-12-18 23:37:48.058040',NULL,0,NULL),(31,1,'2026-12-12 00:00:00.000000','Out',10,40,30,'INV-2026-0001','2026-12-18 23:37:48.456884',NULL,0,NULL),(32,2,'2026-12-12 00:00:00.000000','Out',5,25,20,'INV-2026-0001','2026-12-18 23:37:48.456884',NULL,0,NULL),(33,3,'2026-12-13 00:00:00.000000','Out',5,20,15,'INV-2026-0002','2026-12-18 23:37:48.711424',NULL,0,NULL),(34,19,'2026-12-13 00:00:00.000000','Out',4,12,8,'INV-2026-0002','2026-12-18 23:37:48.711424',NULL,0,NULL),(35,20,'2026-12-13 00:00:00.000000','Out',4,12,8,'INV-2026-0002','2026-12-18 23:37:48.711424',NULL,0,NULL),(36,21,'2026-12-13 00:00:00.000000','Out',3,10,7,'INV-2026-0002','2026-12-18 23:37:48.711424',NULL,0,NULL),(37,4,'2026-12-14 00:00:00.000000','Out',2,8,6,'INV-2026-0003','2026-12-18 23:37:48.831272',NULL,0,NULL),(38,5,'2026-12-14 00:00:00.000000','Out',1,5,4,'INV-2026-0003','2026-12-18 23:37:48.831272',NULL,0,NULL),(39,12,'2026-12-14 00:00:00.000000','Out',2,3,1,'INV-2026-0003','2026-12-18 23:37:48.831272',NULL,0,NULL),(40,1,'2026-12-14 00:00:00.000000','Out',5,30,25,'INV-2026-0003','2026-12-18 23:37:48.831272',NULL,0,NULL),(41,7,'2026-12-15 00:00:00.000000','Out',2,10,8,'INV-2026-0004','2026-12-18 23:37:49.025786',NULL,0,NULL),(42,23,'2026-12-15 00:00:00.000000','Out',1,8,7,'INV-2026-0004','2026-12-18 23:37:49.025786',NULL,0,NULL),(43,24,'2026-12-15 00:00:00.000000','Out',1,6,5,'INV-2026-0004','2026-12-18 23:37:49.025786',NULL,0,NULL),(44,25,'2026-12-16 00:00:00.000000','Out',1,5,4,'INV-2026-0005','2026-12-18 23:37:49.132715',NULL,0,NULL),(45,26,'2026-12-16 00:00:00.000000','Out',1,4,3,'INV-2026-0005','2026-12-18 23:37:49.132715',NULL,0,NULL),(46,22,'2026-12-16 00:00:00.000000','Out',2,10,8,'INV-2026-0005','2026-12-18 23:37:49.132715',NULL,0,NULL),(47,6,'2026-12-17 00:00:00.000000','Out',1,3,2,'INV-2026-0006','2026-12-18 23:37:49.230765',NULL,0,NULL),(48,16,'2026-12-17 00:00:00.000000','Out',1,2,1,'INV-2026-0006','2026-12-18 23:37:49.230765',NULL,0,NULL),(49,13,'2026-12-17 00:00:00.000000','Out',1,4,3,'INV-2026-0006','2026-12-18 23:37:49.230765',NULL,0,NULL),(50,8,'2026-12-18 00:00:00.000000','Out',1,4,3,'INV-2026-0007','2026-12-18 23:37:49.289911',NULL,0,NULL),(51,27,'2026-12-18 00:00:00.000000','Out',1,3,2,'INV-2026-0007','2026-12-18 23:37:49.289911',NULL,0,NULL),(52,2,'2026-12-18 00:00:00.000000','Out',4,20,16,'INV-2026-0007','2026-12-18 23:37:49.289911',NULL,0,NULL),(53,17,'2026-12-19 00:00:00.000000','Out',1,2,1,'INV-2026-0008','2026-12-18 23:37:49.397869',NULL,0,NULL),(54,29,'2026-12-19 00:00:00.000000','Out',1,3,2,'INV-2026-0008','2026-12-18 23:37:49.397869',NULL,0,NULL);
/*!40000 ALTER TABLE `stockcards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `suppliers` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `DeletedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Suppliers_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'SAMOTO','021-3876-4723','Jl. Kapuk Kencana No. 35A, RT.2/RW.3, Kapuk Muara, Kec. Penjaringan, Jakarta Utara, DKI Jakarta 14460','2026-12-18 23:37:45.156030','2026-12-19 09:44:24.958303',0,NULL);
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactionnumberconfigs`
--

DROP TABLE IF EXISTS `transactionnumberconfigs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `transactionnumberconfigs` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `TransactionType` varchar(30) NOT NULL,
  `Prefix` varchar(10) NOT NULL,
  `Format` varchar(50) NOT NULL,
  `CurrentSequence` int(11) NOT NULL,
  `Year` int(11) NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_TransactionNumberConfigs_TransactionType` (`TransactionType`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactionnumberconfigs`
--

LOCK TABLES `transactionnumberconfigs` WRITE;
/*!40000 ALTER TABLE `transactionnumberconfigs` DISABLE KEYS */;
INSERT INTO `transactionnumberconfigs` VALUES (1,'Sale','INV','{Prefix}-{Year}-{Seq:0000}',8,2026),(2,'PurchaseOrder','PO','{Prefix}-{Year}-{Seq:0000}',4,2026),(3,'JournalEntry','JRN','{Prefix}-{Year}-{Seq:0000}',13,2026),(4,'Payment','PAY','{Prefix}-{Year}-{Seq:0000}',11,2026),(5,'SaleReturn','SRT','{Prefix}-{Year}-{Seq:0000}',0,2026),(6,'PurchaseReturn','PRT','{Prefix}-{Year}-{Seq:0000}',0,2026);
/*!40000 ALTER TABLE `transactionnumberconfigs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'sia_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-19 11:18:55
