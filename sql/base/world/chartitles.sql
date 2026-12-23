-- mcm-tortoise-vmangos-db: converted world, table `chartitles`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `chartitles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chartitles` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `unk1` int(11) NOT NULL DEFAULT 0,
  `maleTitle1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitle16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `maleTitleFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `femaleTitle1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle9` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle10` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle11` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle12` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle13` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle14` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle15` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitle16` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `femaleTitleFlags` int(10) unsigned NOT NULL DEFAULT 0,
  `titleMaskId` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `chartitles` WRITE;
/*!40000 ALTER TABLE `chartitles` DISABLE KEYS */;
/*!40000 ALTER TABLE `chartitles` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

