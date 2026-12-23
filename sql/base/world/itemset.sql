-- mcm-tortoise-vmangos-db: converted world, table `itemset`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `itemset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `itemset` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `Name1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Name16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Flags` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId1` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId2` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId3` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId4` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId5` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId6` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId7` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId8` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId9` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId10` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId11` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId12` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId13` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId14` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId15` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId16` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemId17` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus1` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus2` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus3` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus4` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus5` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus6` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus7` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonus8` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold1` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold2` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold3` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold4` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold5` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold6` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold7` int(10) unsigned NOT NULL DEFAULT 0,
  `SetBonusThreshold8` int(10) unsigned NOT NULL DEFAULT 0,
  `RequiredSkill` int(10) unsigned NOT NULL DEFAULT 0,
  `RequiredSkillRank` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `itemset` WRITE;
/*!40000 ALTER TABLE `itemset` DISABLE KEYS */;
/*!40000 ALTER TABLE `itemset` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

