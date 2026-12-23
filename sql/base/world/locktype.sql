-- mcm-tortoise-vmangos-db: converted world, table `locktype`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `locktype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `locktype` (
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
  `NameFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `ResourceName1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceName16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ResourceNameFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `Verb1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Verb16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `VerbFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `CursorName` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `locktype` WRITE;
/*!40000 ALTER TABLE `locktype` DISABLE KEYS */;
/*!40000 ALTER TABLE `locktype` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

