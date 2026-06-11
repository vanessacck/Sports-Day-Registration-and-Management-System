-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: sports_day_registration_and_management_system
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
-- Table structure for table `enrollment_list`
--

DROP TABLE IF EXISTS `enrollment_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollment_list` (
  `SID` char(4) NOT NULL,
  `EID` char(3) NOT NULL,
  PRIMARY KEY (`SID`,`EID`),
  KEY `EID` (`EID`),
  CONSTRAINT `enrollment_list_ibfk_1` FOREIGN KEY (`SID`) REFERENCES `student_info` (`SID`),
  CONSTRAINT `enrollment_list_ibfk_2` FOREIGN KEY (`EID`) REFERENCES `event_list` (`EID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment_list`
--

LOCK TABLES `enrollment_list` WRITE;
/*!40000 ALTER TABLE `enrollment_list` DISABLE KEYS */;
INSERT INTO `enrollment_list` VALUES ('1067','E01'),('1120','E01'),('1186','E01'),('1195','E01'),('1002','E02'),('1006','E02'),('1050','E02'),('1065','E02'),('1078','E02'),('1085','E02'),('1120','E02'),('1145','E02'),('1168','E02'),('1186','E02'),('1195','E02'),('1002','E03'),('1004','E03'),('1006','E03'),('1012','E03'),('1020','E03'),('1065','E03'),('1145','E03'),('1149','E03'),('1175','E03'),('1004','E04'),('1050','E04'),('1067','E04'),('1078','E04'),('1085','E04'),('1168','E04'),('1175','E04'),('1004','E05'),('1036','E05'),('1065','E05'),('1067','E05'),('1078','E05'),('1000','E06'),('1004','E06'),('1006','E06'),('1078','E06'),('1120','E06'),('1000','E07'),('1006','E07'),('1010','E07'),('1012','E07'),('1030','E07'),('1065','E07'),('1067','E07'),('1085','E07'),('1120','E07'),('1149','E07'),('1168','E07'),('1195','E07'),('1023','E08'),('1036','E08'),('1050','E08'),('1051','E08'),('1052','E08'),('1053','E08'),('1070','E08'),('1071','E08'),('1072','E08'),('1073','E08'),('1085','E08'),('1087','E08'),('1089','E08'),('1135','E08'),('1147','E08'),('1175','E08'),('1176','E08'),('1178','E08'),('1185','E08'),('1187','E08');
/*!40000 ALTER TABLE `enrollment_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_list`
--

DROP TABLE IF EXISTS `event_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_list` (
  `EID` char(3) NOT NULL,
  `ENAME` char(255) NOT NULL,
  `CAT` char(255) NOT NULL,
  PRIMARY KEY (`EID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_list`
--

LOCK TABLES `event_list` WRITE;
/*!40000 ALTER TABLE `event_list` DISABLE KEYS */;
INSERT INTO `event_list` VALUES ('E01','Long Jump','Field'),('E02','High Jump','Field'),('E03','Shot Put','Field'),('E04','Discus','Field'),('E05','100m Sprint','Track'),('E06','200m Sprint','Track'),('E07','400m Race','Track'),('E08','4x100m Relay','Track');
/*!40000 ALTER TABLE `event_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_results`
--

DROP TABLE IF EXISTS `event_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_results` (
  `RID` int NOT NULL AUTO_INCREMENT,
  `EID` char(3) NOT NULL,
  `SID` char(4) DEFAULT NULL,
  `TCODE` char(3) DEFAULT NULL,
  `RESULT_VALUE` decimal(10,2) NOT NULL,
  PRIMARY KEY (`RID`),
  KEY `EID` (`EID`),
  KEY `SID` (`SID`),
  CONSTRAINT `event_results_ibfk_1` FOREIGN KEY (`EID`) REFERENCES `event_list` (`EID`),
  CONSTRAINT `event_results_ibfk_2` FOREIGN KEY (`SID`) REFERENCES `student_info` (`SID`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_results`
--

LOCK TABLES `event_results` WRITE;
/*!40000 ALTER TABLE `event_results` DISABLE KEYS */;
INSERT INTO `event_results` VALUES (14,'E02','1078',NULL,1.60),(20,'E03','1020',NULL,3.40),(21,'E03','1065',NULL,2.60),(22,'E03','1006',NULL,3.78),(23,'E02','1050',NULL,12.00),(24,'E02','1186',NULL,1123.00),(25,'E04','1078',NULL,6.80),(40,'E03','1002',NULL,4.70),(41,'E03','1004',NULL,6.90),(42,'E03','1145',NULL,4.67),(43,'E03','1149',NULL,5.00),(44,'E03','1175',NULL,4.70),(50,'E08',NULL,'T01',80.00),(51,'E08',NULL,'T02',69.00),(52,'E08',NULL,'T03',69.00),(53,'E08',NULL,'T04',73.00),(54,'E08',NULL,'T05',78.00);
/*!40000 ALTER TABLE `event_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `relay_enrolled_list`
--

DROP TABLE IF EXISTS `relay_enrolled_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `relay_enrolled_list` (
  `TCODE` char(3) NOT NULL,
  `SID` char(4) NOT NULL,
  PRIMARY KEY (`SID`),
  CONSTRAINT `relay_enrolled_list_ibfk_1` FOREIGN KEY (`SID`) REFERENCES `student_info` (`SID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `relay_enrolled_list`
--

LOCK TABLES `relay_enrolled_list` WRITE;
/*!40000 ALTER TABLE `relay_enrolled_list` DISABLE KEYS */;
INSERT INTO `relay_enrolled_list` VALUES ('T03','1023'),('T05','1036'),('T01','1050'),('T01','1051'),('T01','1052'),('T01','1053'),('T02','1070'),('T02','1071'),('T02','1072'),('T02','1073'),('T04','1085'),('T03','1087'),('T05','1089'),('T04','1135'),('T05','1147'),('T03','1175'),('T05','1176'),('T04','1178'),('T04','1185'),('T03','1187');
/*!40000 ALTER TABLE `relay_enrolled_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_info`
--

DROP TABLE IF EXISTS `student_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_info` (
  `SID` char(4) NOT NULL,
  `SEX` char(1) NOT NULL,
  `SNAME` char(255) NOT NULL,
  `CLASS` char(2) NOT NULL,
  `GRADE` char(1) NOT NULL,
  PRIMARY KEY (`SID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_info`
--

LOCK TABLES `student_info` WRITE;
/*!40000 ALTER TABLE `student_info` DISABLE KEYS */;
INSERT INTO `student_info` VALUES ('1000','M','Chan Tai Ming','1A','C'),('1001','M','Au Siu Ming','1B','C'),('1002','F','Leung Tai Mei','1C','C'),('1003','F','Yip Siu Mei','1D','C'),('1004','F','Yip Man Ching','2A','C'),('1005','M','Chan Man Wai','2B','C'),('1006','M','Wong Tai Yi','2C','C'),('1007','M','Wong Siu Ming','2D','C'),('1008','F','Chow Mei Ling','1A','C'),('1009','M','Lau Tai Ming','1B','C'),('1010','F','Lam Mei Mei','1C','C'),('1011','M','Cheung Man Kit','1D','C'),('1012','F','Chan Mei Lin','2A','C'),('1013','M','Au Man Ho','2B','C'),('1014','F','Leung Mei Yee','2C','C'),('1015','M','Yip Tai Wai','2D','C'),('1016','M','Chan Siu Ming','3A','B'),('1017','M','Au Tai Ming','3B','B'),('1018','F','Leung Tai Man','3C','B'),('1019','F','Yip Siu Man','3D','B'),('1020','F','Yip Mei Ching','4A','B'),('1021','M','Chan Tai Wai','4B','B'),('1022','M','Wong Man Kit','4C','B'),('1023','M','Wong Tai Wai','4D','B'),('1024','F','Chow Mei Kit','5A','A'),('1025','F','Lau Man Yee','5B','A'),('1026','M','Lam Tai Wai','5C','A'),('1027','M','Cheung Man Ching','5D','A'),('1028','F','Chan Mei Ling','6A','A'),('1029','M','Au Man Ming','6B','A'),('1030','F','Leung Mei Yee','6C','A'),('1031','M','Yip Siu Ming','6D','A'),('1032','M','Chan Tai Man','1A','C'),('1033','M','Au Siu Ho','1B','C'),('1034','F','Leung Mei Lin','1C','C'),('1035','F','Yip Tai Mei','1D','C'),('1036','F','Chan Mei Ching','2A','C'),('1037','M','Wong Man Wai','2B','C'),('1038','M','Lam Siu Ming','2C','C'),('1039','F','Cheung Mei Ching','2D','C'),('1040','M','Chan Tai Ming','3A','B'),('1041','F','Au Mei Yee','3B','B'),('1042','M','Leung Man Wai','3C','B'),('1043','M','Yip Tai Ho','3D','B'),('1044','F','Chan Mei Ling','4A','B'),('1045','M','Wong Tai Ming','4B','B'),('1046','M','Lam Man Ching','4C','B'),('1047','F','Cheung Mei Yee','4D','B'),('1048','M','Chan Siu Ming','5A','A'),('1049','F','Au Mei Man','5B','A'),('1050','M','Leung Tai Wai','5C','A'),('1051','F','Yip Siu Man','5D','A'),('1052','F','Chan Mei Ching','6A','A'),('1053','M','Wong Man Yee','6B','A'),('1054','F','Lam Mei Ching','6C','A'),('1055','M','Cheung Tai Ho','6D','A'),('1056','M','Chan Tai Ming','1A','C'),('1057','F','Au Mei Kit','1B','C'),('1058','M','Leung Man Ching','1C','C'),('1059','M','Yip Tai Man','1D','C'),('1060','F','Chan Mei Yee','2A','C'),('1061','M','Wong Tai Ming','2B','C'),('1062','M','Lam Man Wai','2C','C'),('1063','F','Cheung Mei Ching','2D','C'),('1064','M','Chan Tai Ming','3A','B'),('1065','F','Au Mei Yee','3B','B'),('1066','M','Leung Man Wai','3C','B'),('1067','M','Yip Tai Ho','3D','B'),('1068','F','Chan Mei Ling','4A','B'),('1069','M','Wong Tai Ming','4B','B'),('1070','M','Lam Man Ching','4C','B'),('1071','F','Cheung Mei Yee','4D','B'),('1072','M','Chan Siu Ming','5A','A'),('1073','F','Au Mei Man','5B','A'),('1074','M','Leung Tai Wai','5C','A'),('1075','F','Yip Siu Man','5D','A'),('1076','F','Chan Mei Ching','6A','A'),('1077','M','Wong Man Yee','6B','A'),('1078','F','Lam Mei Ching','6C','A'),('1079','M','Cheung Tai Ho','6D','A'),('1080','M','Chan Tai Ming','1A','C'),('1081','F','Au Mei Kit','1B','C'),('1082','M','Leung Man Ching','1C','C'),('1083','M','Yip Tai Man','1D','C'),('1084','F','Chan Mei Yee','2A','C'),('1085','M','Wong Tai Ming','2B','C'),('1086','M','Lam Man Wai','2C','C'),('1087','F','Cheung Mei Ching','2D','C'),('1088','M','Chan Tai Ming','3A','B'),('1089','F','Au Mei Yee','3B','B'),('1090','M','Leung Man Wai','3C','B'),('1091','M','Yip Tai Ho','3D','B'),('1092','F','Chan Mei Ling','4A','B'),('1093','M','Wong Tai Ming','4B','B'),('1094','M','Lam Man Ching','4C','B'),('1095','F','Cheung Mei Yee','4D','B'),('1096','M','Chan Kai Ming','1A','C'),('1097','F','Lam Mei Fong','1B','C'),('1098','M','Leung Man Kit','1C','C'),('1099','F','Yip Mei Ling','1D','C'),('1100','M','Wong Tai Wai','2A','C'),('1101','F','Chow Siu Mei','2B','C'),('1102','M','Au Man Ming','2C','C'),('1103','F','Chan Mei Yee','2D','C'),('1104','M','Lau Tai Ming','3A','B'),('1105','F','Lam Siu Fong','3B','B'),('1106','M','Cheung Kai Ming','3C','B'),('1107','F','Yip Mei Yee','3D','B'),('1108','M','Chan Tai Wai','4A','B'),('1109','F','Au Mei Ling','4B','B'),('1110','M','Leung Man Wai','4C','B'),('1111','F','Yip Tai Fong','4D','B'),('1112','M','Wong Kai Ming','5A','A'),('1113','F','Chow Mei Yee','5B','A'),('1114','M','Au Man Ching','5C','A'),('1115','F','Chan Mei Fong','5D','A'),('1116','M','Lau Tai Man','6A','A'),('1117','F','Lam Siu Ling','6B','A'),('1118','M','Cheung Man Kit','6C','A'),('1119','F','Yip Tai Man','6D','A'),('1120','M','Chan Wing Ho','1A','C'),('1121','F','Wong Mei Yan','1B','C'),('1122','M','Leung Chi Wah','1C','C'),('1123','F','Yip Siu Fong','1D','C'),('1124','M','Luk Ho Yin','2A','C'),('1125','F','Cheng Mei Yee','2B','C'),('1126','M','Ng Kai Man','2C','C'),('1127','F','Tsang Mei Ling','2D','C'),('1128','M','Kwok Man Kit','3A','B'),('1129','F','Lee Siu Fong','3B','B'),('1130','M','Tong Chi Ming','3C','B'),('1131','F','Lai Mei Ching','3D','B'),('1132','M','Tam Kai Ling','4A','B'),('1133','F','Chau Mei Yan','4B','B'),('1134','M','Ho Man Ming','4C','B'),('1135','F','Chan Siu Man','4D','B'),('1136','M','Mak Chi Wai','5A','A'),('1137','F','Wong Mei Ching','5B','A'),('1138','M','Cheung Wai Kit','5C','A'),('1139','F','Yim Siu Fong','5D','A'),('1140','M','Ng Chi Ming','6A','A'),('1141','F','Kwok Yan Ling','6B','A'),('1142','M','Lai Wai Man','6C','A'),('1143','F','Ho Mei Yan','6D','A'),('1144','M','Chow Siu Kit','1A','C'),('1145','F','Lo Yan Mei','1B','C'),('1146','M','Lai Chi Ming','1C','C'),('1147','F','Tam Mei Yee','1D','C'),('1148','M','Fung Kai Ming','2A','C'),('1149','F','Cheng Yan Fong','2B','C'),('1150','M','Ho Chi Wai','2C','C'),('1151','F','Tang Mei Yan','2D','C'),('1152','M','To Man Ming','3A','B'),('1153','F','Lai Siu Fong','3B','B'),('1154','M','Yung Chi Ming','3C','B'),('1155','F','Tam Yan Fong','3D','B'),('1156','M','Mak Chi Kit','4A','B'),('1157','F','Cheng Mei Yan','4B','B'),('1158','M','Luk Wai Ming','4C','B'),('1159','F','Chan Fong Yee','4D','B'),('1160','M','Yim Chi Ming','5A','A'),('1161','F','Kwok Yan Fong','5B','A'),('1162','M','Tong Man Ming','5C','A'),('1163','F','Lai Siu Yan','5D','A'),('1164','M','Tam Chi Ming','6A','A'),('1165','F','Chau Mei Fong','6B','A'),('1166','M','Ng Wai Kit','6C','A'),('1167','F','Chan Yan Ling','6D','A'),('1168','M','Lau Wing Ming','1A','C'),('1169','F','Luk Yan Chi','1B','C'),('1170','M','Tam Wai Man','1C','C'),('1171','F','Kwok Mei Yan','1D','C'),('1172','M','Chan Kai Chi','2A','C'),('1173','F','Au Yan Ling','2B','C'),('1174','M','Yung Wai Ming','2C','C'),('1175','F','Fung Siu Yan','2D','C'),('1176','M','Cheung Man Fong','3A','B'),('1177','F','Lai Yan Chi','3B','B'),('1178','M','Ho Wing Ming','3C','B'),('1179','F','Lam Mei Yan','3D','B'),('1180','M','Ng Yan Chi','4A','B'),('1181','F','Tam Yan Ling','4B','B'),('1182','M','Mak Wai Ming','4C','B'),('1183','F','Fung Siu Yan','4D','B'),('1184','M','Chow Wing Yan','5A','A'),('1185','F','Ng Yan Fong','5B','A'),('1186','M','Chan Yan Man','5C','A'),('1187','F','Lai Yan Ling','5D','A'),('1188','M','Kwok Wai Ming','6A','A'),('1189','F','Cheung Yan Fong','6B','A'),('1190','M','Tong Wai Fong','6C','A'),('1191','F','Lam Yan Yee','6D','A'),('1192','M','Chan Wing Ming','1A','C'),('1193','F','Fung Yan Ling','1B','C'),('1194','M','Kwok Wing Chi','1C','C'),('1195','F','Au Yan Yee','1D','C'),('1196','M','Tam Kai Ming','2A','C'),('1197','F','Chan Yan Wai','2B','C'),('1198','M','Cheung Wing Fong','2C','C'),('1199','F','Yung Mei Yan','2D','C'),('1200','M','Lam Yan Ming','3A','B');
/*!40000 ALTER TABLE `student_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_login`
--

DROP TABLE IF EXISTS `student_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_login` (
  `SID` char(4) NOT NULL,
  `SPASSWORD` char(255) NOT NULL,
  PRIMARY KEY (`SID`),
  CONSTRAINT `student_login_ibfk_1` FOREIGN KEY (`SID`) REFERENCES `student_info` (`SID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_login`
--

LOCK TABLES `student_login` WRITE;
/*!40000 ALTER TABLE `student_login` DISABLE KEYS */;
INSERT INTO `student_login` VALUES ('1000','AHCu869'),('1001','uw82ryU'),('1002','bf9657HAUWj'),('1003','QW8rtyPz'),('1004','7uYt4KHA'),('1005','5ZxvB9Lp'),('1006','rPt7w62Y'),('1007','A8hzKJ29'),('1008','Yh4Wz69t'),('1009','LpX9r7HA'),('1010','kM6uY98p'),('1011','zXW7t4Lp'),('1012','82YtZxLp'),('1013','QWp7u9Ht'),('1014','9HTkLp82'),('1015','7LpXt9YH'),('1016','uY9Ht7Lp'),('1017','AHt7Lp9Y'),('1018','YpX9Ht7L'),('1019','ZX9Ht7Lp'),('1020','W7Lp9HtY'),('1021','Lp9Ht7Yp'),('1022','t7LpY9HW'),('1023','Z9Ht7LYp'),('1024','X7Lp9HtY'),('1025','p9Ht7YWL'),('1026','Y9Ht7LpX'),('1027','9Ht7LpYt'),('1028','Ht7Lp9Zy'),('1029','7Lp9HtYK'),('1030','t9Ht7LpW'),('1031','Lp9Ht7YZ'),('1032','9Ht7LpXY'),('1033','7LpY9HZt'),('1034','LpY9Ht7Z'),('1035','Ht7Lp9Yz'),('1036','9Ht7LYpX'),('1037','7Lp9HtYz'),('1038','YHt7Lp9X'),('1039','9HtLp7YZ'),('1040','t7Lp9HYz'),('1041','Y9Ht7LpW'),('1042','LpYHt7Z9'),('1043','7LpY9HtX'),('1044','Ht7Lp9YZ'),('1045','9Ht7LpYZ'),('1046','Lp7HtY9Z'),('1047','7YHt9LpZ'),('1048','t9Ht7LYp'),('1049','Lp9Ht7XYZ'),('1050','9Ht7LpWY'),('1051','7HtLp9YZ'),('1052','YHtLp79X'),('1053','Lp7Ht9YZ'),('1054','9Ht7LpXW'),('1055','7YHt9LpX'),('1056','HtLp7Y9Z'),('1057','9HtLp7XY'),('1058','YHt7Lp9Z'),('1059','Lp9Ht7Yt'),('1060','7HtLp9YX'),('1061','HtLp9Y7Z'),('1062','Lp7Ht9YZ'),('1063','YHtLp79W'),('1064','Ht7Lp9YZ'),('1065','Lp9Ht7YW'),('1066','7HtLpY9Z'),('1067','HtLp9YZ7'),('1068','Lp7Ht9Yt'),('1069','HtLp79YZ'),('1070','7Ht9LpYW'),('1071','9HtLpY7W'),('1072','Lp7HtY9t'),('1073','7HtLp9XY'),('1074','Ht9Lp7YW'),('1075','HtLp7Y9X'),('1076','Lp7Ht9YZ'),('1077','9HtLp7YW'),('1078','7HtLp9Yz'),('1079','Lp7Ht9XZ'),('1080','HtLp7Y9t'),('1081','9HtLp7YZ'),('1082','HtLp9Y7Z'),('1083','Lp9Ht7Yt'),('1084','HtLp7Y9Z'),('1085','HtLp79YZ'),('1086','Lp9Ht7YZ'),('1087','HtLp7Y9X'),('1088','agrubYEF'),('1089','visu787FAui'),('1090','478qriWig'),('1091','asvhkb732'),('1092','afbAWFuh82'),('1093','avkefAIwfh89'),('1094','gkq29rFAjk'),('1095','vabkue829'),('1096','BFKI7392'),('1097','kaf82r7EUFH'),('1098','avjFAg2691'),('1099','NAU728qu'),('1100','ah37qr9Rubi'),('1101','akbq38tTEBQ7i'),('1102','389rncwi'),('1103','aqiwn8qr9'),('1104','qiw892rmc'),('1105','829nRNqacrkh'),('1106','qeh839RIYUn'),('1107','Hf93qrkM2p'),('1108','kY8rPq7LnW'),('1109','Xf97RqLp3t'),('1110','P7X9HqLmWt'),('1111','mRqLp82YtW'),('1112','HtL9Pq7YkW'),('1113','9X7HtqLpYW'),('1114','Yt7Lp9WqkX'),('1115','7Ht9WqLpXY'),('1116','P9Ht7XYqLm'),('1117','7qW9HtLpXY'),('1118','P7Ht9WqLYX'),('1119','Ht7Pq9LYXW'),('1120','Rq7Lp9HtYW'),('1121','Ht9LY7PqXm'),('1122','Wq7HtLp9YX'),('1123','L9Pq7HtYWm'),('1124','Ht9Y7PqLmX'),('1125','Rq7P9HtXYLm'),('1126','7Ht9RqLpYW'),('1127','Wm7Lp9HtYq'),('1128','Ht7Rq9PXYLm'),('1129','XY7RqLp9Hm'),('1130','Ht7Rq9LYPm'),('1131','Lp7HtW9YqX'),('1132','Rq9Ht7PXYWm'),('1133','Ht7Rq9LYPqX'),('1134','W9Rq7HtXYPm'),('1135','XY7Rq9HtYWm'),('1136','9Ht7WqLPYXm'),('1137','Rq7P9HtYXWL'),('1138','Ht7Rq9LYWPXm'),('1139','W9RqHt7LYPXm'),('1140','Rq7XYHt9LYPW'),('1141','Ht7Rq9LYPXWq'),('1142','Rq7LPjfHt9YXWm'),('1143','Ht7Rq9LegrYWPXm'),('1144','Wm9Ht7RqsfLYXP'),('1145','Rq7W9HtYXLwfePm'),('1146','Ht7Rq934LYWmXP'),('1147','Rq7HtLP129YXWm'),('1148','Wm914Ht7RqLYXP'),('1149','Ht7124Rq9LYWPXm'),('1150','Rq7LPHt9Y23XWm'),('1151','Ht7Rq9LYWP23Xm'),('1152','Wq9Ht7LpY23XmP'),('1153','Ht7Rq9LYWPX32m'),('1154','Rq7HtLP9Y32XWm'),('1155','W9RqHt7LY54XPm'),('1156','Ht7Rq9LYWP43Xm'),('1157','Rq7LPHt9YXWm'),('1158','Ht7Rq9LYWP3Xm'),('1159','W9RqHt7LYXPm'),('1160','Ht7Rq9LYWPXm'),('1161','Rq7HtLP9YXWm'),('1162','W9Ht7RqLYXP'),('1163','Rq7LPHt9YXWm'),('1164','Ht7Rq9LYWPXm'),('1165','Rq7LP9HtYXWm'),('1166','W9RqHt7LYXPm'),('1167','Ht7Rq9LYWPXm'),('1168','Rq7LPHt9YXWm'),('1169','Ht7Rq9LaWPXm'),('1170','Rq7LPHawfYXWm'),('1171','Ht7Rq9wfagvWPXm'),('1172','W9RqHt7LYabvdm'),('1173','Ht7Rq9LYWPafm'),('1174','Rq7LPHt9Y25XWm'),('1175','Ht7Rq9LYWPX12m'),('1176','Rq7LPHt9Y124XWm'),('1177','Ht745Rq9LYWPXm'),('1178','W9Rq325Ht7LYXPm'),('1179','Ht7Rq9142LYWPXm'),('1180','Rq7LPHt9124YXWm'),('1181','Ht7Rq1239LYWPXm'),('1182','Rq7LPHt912YXWm'),('1183','Ht7Rq9LYWP13Xm'),('1184','Rq7LPHwect9YXWm'),('1185','Ht7Rq9LcewcYWPXm'),('1186','Rq7LPwrHt9YXWm'),('1187','Ht7Rq9LwrYWPXm'),('1188','Rq7LPHt9weYXWm'),('1189','Ht7Rq923rLYWPXm'),('1190','wugeb372r'),('1191','awinUWARI397'),('1192','aiw398rIRWC'),('1193','828CRBUnuai'),('1194','ibAWRCui289'),('1195','qwun28479'),('1196','fwi9q2r7'),('1197','fuq928CWUI'),('1198','eif298RWCQnui'),('1199','ewbq379cCREU'),('1200','eiwo89127ecn');
/*!40000 ALTER TABLE `student_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students_enrollment_function_state`
--

DROP TABLE IF EXISTS `students_enrollment_function_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students_enrollment_function_state` (
  `STATE` tinyint(1) NOT NULL,
  PRIMARY KEY (`STATE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students_enrollment_function_state`
--

LOCK TABLES `students_enrollment_function_state` WRITE;
/*!40000 ALTER TABLE `students_enrollment_function_state` DISABLE KEYS */;
INSERT INTO `students_enrollment_function_state` VALUES (1);
/*!40000 ALTER TABLE `students_enrollment_function_state` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_info`
--

DROP TABLE IF EXISTS `teacher_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_info` (
  `TID` char(3) NOT NULL,
  `TNAME` char(255) NOT NULL,
  PRIMARY KEY (`TID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_info`
--

LOCK TABLES `teacher_info` WRITE;
/*!40000 ALTER TABLE `teacher_info` DISABLE KEYS */;
INSERT INTO `teacher_info` VALUES ('100','Chan Mei Ci'),('101','Wong Siu Wan'),('102','Lau Hong Kin'),('103','Lee So Kam'),('104','Lee Chi Na');
/*!40000 ALTER TABLE `teacher_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_login`
--

DROP TABLE IF EXISTS `teacher_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_login` (
  `TID` char(3) NOT NULL,
  `TPASSWORD` char(255) NOT NULL,
  PRIMARY KEY (`TID`),
  CONSTRAINT `teacher_login_ibfk_1` FOREIGN KEY (`TID`) REFERENCES `teacher_info` (`TID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_login`
--

LOCK TABLES `teacher_login` WRITE;
/*!40000 ALTER TABLE `teacher_login` DISABLE KEYS */;
INSERT INTO `teacher_login` VALUES ('100','ainWIun78'),('101','awdu289FWu'),('102','wija28WAOJI'),('103','dshkfsu1876'),('104','i2HwuiHaw');
/*!40000 ALTER TABLE `teacher_login` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-11 17:14:27
