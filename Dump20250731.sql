-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: test_schema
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
-- Table structure for table `candidats`
--

DROP TABLE IF EXISTS `candidats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mot_de_passe` varchar(100) NOT NULL,
  `numero_telephone` varchar(15) DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `adresse` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidats`
--

LOCK TABLES `candidats` WRITE;
/*!40000 ALTER TABLE `candidats` DISABLE KEYS */;
INSERT INTO `candidats` VALUES (1,'Dupont','Marie','marie.dupont@email.com','','0612345678','1995-04-12','12 rue des Fleurs, Paris'),(2,'saadi','nahla','saadinahla@email.com','','0612344478','1993-04-12','20 rue des Fleurs, Paris'),(3,'saadi','hadia','saadihadia@gmail.com','','0712344478','1992-04-12','75 rue des Fleurs, Paris'),(4,'zahra','derriche','zahraderriche@gmail.com','zahra1900','0551767796','1995-04-12','paris, Paris'),(5,'zohra','derriche','hraderriche@gmail.com','zahra1900','0550767796','1995-04-12','paris, Paris'),(7,'zohra','derriche','aderriche@gmail.com','zahra1900','0550767796','1995-04-12','paris, Paris'),(8,'zohra','derriche','derriche@gmail.com','zahra1900','0550767796','1995-04-12','paris, Paris'),(9,'zora','deiche','rriche@gmail.com','1900','0550367796','1995-04-12','paris, Paris'),(10,'zora','deiche','rrche@gmail.com','1900','0550367796','1995-04-12','paris, Paris'),(12,'zora','deiche','che@gmail.com','1900','0550367796','1995-04-12','paris, Paris'),(13,'zora','iche','ce@gmail.com','$2b$10$IuD8YXeST8tkukQxRZwF5.WzLqFwQ2gJA.abqt9T6ccG5z21io11m','0550367796','1995-04-12','paris, Paris'),(14,'saadi','nahla','saa6@gmail.com','$2b$10$EuHnu4bY0mJEMB0e3mkw6ONI7o/Nj4F6O0KuU.rfgbBBXUr4tXmDW','0561260072','1995-04-12','12 rue des Fleurs, Paris'),(15,'zhor','derriche','zhor@gmail.com','$2b$10$E/PnUizzXE2PxvaGDzKIpuBAJrVlQcndopXJOPCBGjHGIn.UQUnym','0561209938','2004-09-28','tipaza'),(16,'jj','nahla','sahla6@gmail.com','$2b$10$hlzu7Fwb/Wrr8inzve8hVevqwB5g7lOy8fG9ZZeUCdssqDDKuEBqy','0561260072','2025-08-01','algiers\nalgiers'),(17,'dd','dd','nnnnn@gmail','$2b$10$k48b3yVAWvkfxUo4BHp.we/iWmbqpeQgP/ae3irKQSpFBHX5zow7O','0561260072','2025-07-16','algiers\nalgiers'),(18,'ssadi','nahla','nahla@gmail.com','$2b$10$HPo0GLRiQ6Bdv2Ue9nZlwug0ZHm3qkRWdYD/pyzD5hx5P5cszbeiu','0545678932','2000-07-03','algier'),(19,'QQQQQ','SSSSS','elhadi@gmail.com','$2b$10$Sb7Rq2x28qZCOhevpbLaou6QSlA6lRGLckdrKf7VG/XnLTXvVY4i2','0576757665','2000-12-23','QQQQQQQ');
/*!40000 ALTER TABLE `candidats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `domaines`
--

DROP TABLE IF EXISTS `domaines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `domaines` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nom` (`nom`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `domaines`
--

LOCK TABLES `domaines` WRITE;
/*!40000 ALTER TABLE `domaines` DISABLE KEYS */;
INSERT INTO `domaines` VALUES (12,'Analyse des Crédits'),(4,'Audit Bancaire'),(5,'Droit Bancaire'),(3,'Finance et Comptabilité'),(10,'Gestion de Projet'),(9,'Gestion des Ressources Humaines'),(7,'Gestion des Risques'),(1,'Informatique Bancaire'),(6,'Marketing et Communication Financière'),(8,'Produits Bancaires'),(11,'Relation Clientèle'),(2,'Sécurité Informatique');
/*!40000 ALTER TABLE `domaines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `formateurs`
--

DROP TABLE IF EXISTS `formateurs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `formateurs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `numero_telephone` varchar(25) DEFAULT NULL,
  `domaine` varchar(100) DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `formateurs`
--

LOCK TABLES `formateurs` WRITE;
/*!40000 ALTER TABLE `formateurs` DISABLE KEYS */;
INSERT INTO `formateurs` VALUES (1,'Smith','John','john.smith@email.com','0611223344','Développement Web','1985-04-12','15 rue de Lyon','zitoun'),(2,'Ali','Mouna','mouna.ali@email.com','0622334455','Marketing','1991-08-19','22 avenue de Paris','zitoun'),(3,'Smith','John','jon.smith@email.com','0611223344','Développement Web','1985-04-12','15 rue de Lyon','$2b$10$uaDmEVqxO8lchWrfm4b2LurnppVSOAcQ9lGYZLq0KN4pUYXKWClx.'),(4,'djemei','hafid','larbihafid@web.de','0550403456','management ','1970-07-24','alger','$2b$10$muoN8.5H8iBwFk.A4Lv2J.U08IAuv8zXEJ6pXHWLcGSHOFpBxRUOu'),(5,'gherbi','mahfoud','gherbi@gmail.com','0550406758','informatique','1960-07-09','tiziouzzou','$2b$10$L2uAh2jEiGn5cG3k4IFMk.ihML14VjB67kop7nrdB0KnewKA59ZRa'),(6,'aaaa','1111111111','amibe.com@gmail.com','sssssssssss','management ','2025-07-19','11111111111','$2b$10$rVl1DqnASaMcQloGPmbkYeNdMq9S1YY7QbYeA75kXLp4cZzRUY7MW'),(9,'saadi','elhadi','elhadi@gmail.com','0550402028','Gestion de Projet','1970-12-09','alger','$2b$10$i7q6ZZ2cG1Ou93uQi/aOB.PnKqwltJi05H481PxKQm8mbBk2FvDGi');
/*!40000 ALTER TABLE `formateurs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `formation`
--

DROP TABLE IF EXISTS `formation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `formation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(500) DEFAULT NULL,
  `description` text,
  `duree_en_jours` int DEFAULT NULL,
  `date_debut` date DEFAULT NULL,
  `date_fin` date DEFAULT NULL,
  `formateur_id` int DEFAULT NULL,
  `domaine_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_formation_formateur` (`formateur_id`),
  KEY `fk_formation_domaine` (`domaine_id`),
  CONSTRAINT `fk_formation_domaine` FOREIGN KEY (`domaine_id`) REFERENCES `domaines` (`id`),
  CONSTRAINT `fk_formation_formateur` FOREIGN KEY (`formateur_id`) REFERENCES `formateurs` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `formation`
--

LOCK TABLES `formation` WRITE;
/*!40000 ALTER TABLE `formation` DISABLE KEYS */;
INSERT INTO `formation` VALUES (1,'Développement Web','Apprendre à créer des sites web',30,'2025-01-01','2025-05-01',1,1),(2,'cyber security','Apprendre à hacker',20,'2025-01-01','2025-05-01',5,12),(3,'Introduction à React','Formation complète sur le framework React pour débutants.',5,'2025-09-01','2025-09-05',1,12),(4,'formation en management','l\'ensemble des techniques et pratiques utilisées pour planifier, organiser, diriger et contrôler les ressources d\'une organisation',18,'2025-01-07','2025-02-20',4,12),(5,'programmation ','apprendre a programmer (c language)',30,'2025-07-20','2025-08-20',5,12),(6,'Sécurité Réseaux','Apprendre à protéger les systèmes et réseaux contre les attaques.',7,'2025-10-01','2025-10-08',2,12),(7,'marketing ','marketing ',40,'2025-07-01','2025-06-05',4,12),(8,'sssssss','qqqqq',3,'2025-07-20','2025-07-21',6,12),(9,'hh','hh',32,'2025-09-09','2025-10-10',9,NULL),(10,'ddddddd','dddd',5,'2025-07-14','2025-07-18',9,NULL);
/*!40000 ALTER TABLE `formation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscriptions`
--

DROP TABLE IF EXISTS `inscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscriptions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `candidat_id` int DEFAULT NULL,
  `formation_id` int DEFAULT NULL,
  `date_inscription` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_candidat_formation` (`candidat_id`,`formation_id`),
  KEY `formation_id` (`formation_id`),
  CONSTRAINT `inscriptions_ibfk_1` FOREIGN KEY (`candidat_id`) REFERENCES `candidats` (`id`),
  CONSTRAINT `inscriptions_ibfk_2` FOREIGN KEY (`formation_id`) REFERENCES `formation` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscriptions`
--

LOCK TABLES `inscriptions` WRITE;
/*!40000 ALTER TABLE `inscriptions` DISABLE KEYS */;
INSERT INTO `inscriptions` VALUES (2,1,1,'2025-07-15'),(9,15,3,NULL),(11,15,1,NULL),(12,15,5,NULL),(15,15,4,NULL),(16,15,8,NULL),(19,18,1,NULL),(24,18,4,NULL),(25,18,5,NULL),(26,18,8,NULL),(27,18,2,NULL),(29,19,2,NULL),(31,18,6,NULL);
/*!40000 ALTER TABLE `inscriptions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-31 22:19:27
