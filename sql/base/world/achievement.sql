-- mcm-tortoise-vmangos-db: converted world, table `achievement`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `achievement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `achievement` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `requiredFaction` int(11) NOT NULL DEFAULT 0,
  `mapId` int(11) NOT NULL DEFAULT 0,
  `parentAchievement` int(10) unsigned NOT NULL DEFAULT 0,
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
  `description1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `description16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `descriptionFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `categoryId` int(10) unsigned NOT NULL DEFAULT 0,
  `points` int(10) unsigned NOT NULL DEFAULT 0,
  `orderInCategory` int(10) unsigned NOT NULL DEFAULT 0,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `icon` int(10) unsigned NOT NULL DEFAULT 0,
  `titleReward1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleReward16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `titleRewardFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `count` int(10) unsigned NOT NULL DEFAULT 0,
  `refAchievement` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `achievement` WRITE;
/*!40000 ALTER TABLE `achievement` DISABLE KEYS */;
/*!40000 ALTER TABLE `achievement` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

