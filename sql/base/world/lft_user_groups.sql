-- mcm-tortoise-vmangos-db: converted world, table `lft_user_groups`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `lft_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lft_user_groups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `creatorGuid` int(10) unsigned NOT NULL,
  `creatorName` varchar(12) NOT NULL,
  `creatorClass` varchar(16) NOT NULL,
  `creatorLevel` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `team` smallint(5) unsigned NOT NULL DEFAULT 0,
  `hardcore` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `category` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `title` varchar(128) NOT NULL DEFAULT '',
  `description` text NOT NULL,
  `tankLimit` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `healerLimit` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `damageLimit` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `tankCount` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `healerCount` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `damageCount` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `tankSignups` text NOT NULL,
  `healerSignups` text NOT NULL,
  `damageSignups` text NOT NULL,
  `createdAt` int(10) unsigned NOT NULL DEFAULT 0,
  `updatedAt` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_lft_user_groups_creator` (`creatorGuid`),
  KEY `idx_lft_user_groups_browse` (`category`,`team`,`hardcore`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise LFT groups; no reader found in the vmangos core';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `lft_user_groups` WRITE;
/*!40000 ALTER TABLE `lft_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `lft_user_groups` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

