-- mcm-tortoise-vmangos-db: converted world, table `achievement_criteria`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `achievement_criteria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `achievement_criteria` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `referredAchievement` int(10) unsigned NOT NULL DEFAULT 0,
  `requiredType` int(10) unsigned NOT NULL DEFAULT 0,
  `assetType` int(10) unsigned NOT NULL DEFAULT 0,
  `assetCount` int(10) unsigned NOT NULL DEFAULT 0,
  `startEvent` int(10) unsigned NOT NULL DEFAULT 0,
  `startAsset` int(10) unsigned NOT NULL DEFAULT 0,
  `failEvent` int(10) unsigned NOT NULL DEFAULT 0,
  `failAsset` int(10) unsigned NOT NULL DEFAULT 0,
  `name1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `name16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `nameFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `timedType` int(10) unsigned NOT NULL DEFAULT 0,
  `timerStartEvent` int(10) unsigned NOT NULL DEFAULT 0,
  `timeLimit` int(10) unsigned NOT NULL DEFAULT 0,
  `showOrder` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `achievement_criteria` WRITE;
/*!40000 ALTER TABLE `achievement_criteria` DISABLE KEYS */;
/*!40000 ALTER TABLE `achievement_criteria` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

