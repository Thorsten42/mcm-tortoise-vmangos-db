-- mcm-tortoise-vmangos-db: converted world, table `spellitemenchantment`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `spellitemenchantment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spellitemenchantment` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `charges` int(10) unsigned NOT NULL DEFAULT 0,
  `SpellDispelType1` int(10) unsigned NOT NULL DEFAULT 0,
  `SpellDispelType2` int(10) unsigned NOT NULL DEFAULT 0,
  `SpellDispelType3` int(10) unsigned NOT NULL DEFAULT 0,
  `minAmount1` int(10) unsigned NOT NULL DEFAULT 0,
  `minAmount2` int(10) unsigned NOT NULL DEFAULT 0,
  `minAmount3` int(10) unsigned NOT NULL DEFAULT 0,
  `maxAmount1` int(10) unsigned NOT NULL DEFAULT 0,
  `maxAmount2` int(10) unsigned NOT NULL DEFAULT 0,
  `maxAmount3` int(10) unsigned NOT NULL DEFAULT 0,
  `objectId1` int(10) unsigned NOT NULL DEFAULT 0,
  `objectId2` int(10) unsigned NOT NULL DEFAULT 0,
  `objectId3` int(10) unsigned NOT NULL DEFAULT 0,
  `sRefName0` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefName15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sRefNameFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemVisuals` int(10) unsigned NOT NULL DEFAULT 0,
  `Flags` int(10) unsigned NOT NULL DEFAULT 0,
  `ItemCache` int(10) unsigned NOT NULL DEFAULT 0,
  `SpellItemEnchantmentCondition` int(10) unsigned NOT NULL DEFAULT 0,
  `SkillLine` int(10) unsigned NOT NULL DEFAULT 0,
  `SkillLevel` int(10) unsigned NOT NULL DEFAULT 0,
  `requiredLevel` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `spellitemenchantment` WRITE;
/*!40000 ALTER TABLE `spellitemenchantment` DISABLE KEYS */;
/*!40000 ALTER TABLE `spellitemenchantment` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

