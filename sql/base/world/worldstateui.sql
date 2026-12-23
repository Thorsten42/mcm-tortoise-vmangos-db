-- mcm-tortoise-vmangos-db: converted world, table `worldstateui`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `worldstateui`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `worldstateui` (
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `mapId` int(10) unsigned NOT NULL DEFAULT 0,
  `areaId` int(10) unsigned NOT NULL DEFAULT 0,
  `phaseShift` int(10) unsigned NOT NULL DEFAULT 0,
  `icon` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `text16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `textFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `tooltip1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltip16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `tooltipFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `worldState` int(11) NOT NULL DEFAULT 0,
  `type` int(11) NOT NULL DEFAULT 0,
  `dynamicIcon` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltip16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `dynamicTooltipFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `extendedUIStateVar` int(10) unsigned NOT NULL DEFAULT 0,
  `extendedUIStateVarNeutral` int(10) unsigned NOT NULL DEFAULT 0,
  `extendedUIStateVarUnk1` int(10) unsigned NOT NULL DEFAULT 0,
  `extendedUIStateVarUnk2` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `worldstateui` WRITE;
/*!40000 ALTER TABLE `worldstateui` DISABLE KEYS */;
/*!40000 ALTER TABLE `worldstateui` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

