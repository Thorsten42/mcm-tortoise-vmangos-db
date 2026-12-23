-- mcm-tortoise-vmangos-db: converted world, table `itemdisplayinfo`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `itemdisplayinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `itemdisplayinfo` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `LeftModel` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `RightModel` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `LeftModelTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `RightModelTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `InventoryIcon1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `InventoryIcon2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `GeosetGroup1` int(10) unsigned NOT NULL DEFAULT 0,
  `GeosetGroup2` int(10) unsigned NOT NULL DEFAULT 0,
  `GeosetGroup3` int(10) unsigned NOT NULL DEFAULT 0,
  `Flags` int(10) unsigned NOT NULL DEFAULT 0,
  `SpellVisualID` int(10) unsigned NOT NULL DEFAULT 0,
  `GroupSoundIndex` int(10) unsigned NOT NULL DEFAULT 0,
  `HelmetGeosetVisual1` int(10) unsigned NOT NULL DEFAULT 0,
  `HelmetGeosetVisual2` int(10) unsigned NOT NULL DEFAULT 0,
  `UpperArmTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `LowerArmTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `HandsTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `UpperTorsoTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `LowerTorsoTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `UpperLegTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `LowerLegTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `FootTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ItemVisual` int(10) unsigned NOT NULL DEFAULT 0,
  `ParticleColorID` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `itemdisplayinfo` WRITE;
/*!40000 ALTER TABLE `itemdisplayinfo` DISABLE KEYS */;
/*!40000 ALTER TABLE `itemdisplayinfo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

