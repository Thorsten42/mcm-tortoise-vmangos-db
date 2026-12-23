-- mcm-tortoise-vmangos-db: converted world, table `chrraces`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `chrraces`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chrraces` (
  `Id` int(10) unsigned NOT NULL DEFAULT 0,
  `Flags` int(10) unsigned NOT NULL DEFAULT 0,
  `FactionId` int(10) unsigned NOT NULL DEFAULT 0,
  `ExploreationSoundId` int(10) unsigned NOT NULL DEFAULT 0,
  `MaleDisplayId` int(10) unsigned NOT NULL DEFAULT 0,
  `FemaleDisplayId` int(10) unsigned NOT NULL DEFAULT 0,
  `ClientPrefix` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `BaseLanguage` int(10) unsigned NOT NULL DEFAULT 0,
  `CreatureType` int(10) unsigned NOT NULL DEFAULT 0,
  `ResSicknessSpellId` int(10) unsigned NOT NULL DEFAULT 0,
  `SpalshSoundId` int(10) unsigned NOT NULL DEFAULT 0,
  `ClientFileString` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `CinematicSequenceId` int(10) unsigned NOT NULL DEFAULT 0,
  `Alliance` int(10) unsigned NOT NULL DEFAULT 0,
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
  `NameFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `NameFemale1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemale16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameFemaleFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `NameMale1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMale16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NameMaleFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `FacialHairCustom1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `FacialHairCustom2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `HairCustomisation` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `RequiredExpansion` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `chrraces` WRITE;
/*!40000 ALTER TABLE `chrraces` DISABLE KEYS */;
/*!40000 ALTER TABLE `chrraces` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

