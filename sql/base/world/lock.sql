-- mcm-tortoise-vmangos-db: converted world, table `lock`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `lock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lock` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `type1` int(10) unsigned NOT NULL DEFAULT 0,
  `type2` int(10) unsigned NOT NULL DEFAULT 0,
  `type3` int(10) unsigned NOT NULL DEFAULT 0,
  `type4` int(10) unsigned NOT NULL DEFAULT 0,
  `type5` int(10) unsigned NOT NULL DEFAULT 0,
  `type6` int(10) unsigned NOT NULL DEFAULT 0,
  `type7` int(10) unsigned NOT NULL DEFAULT 0,
  `type8` int(10) unsigned NOT NULL DEFAULT 0,
  `index1` int(10) unsigned NOT NULL DEFAULT 0,
  `index2` int(10) unsigned NOT NULL DEFAULT 0,
  `index3` int(10) unsigned NOT NULL DEFAULT 0,
  `index4` int(10) unsigned NOT NULL DEFAULT 0,
  `index5` int(10) unsigned NOT NULL DEFAULT 0,
  `index6` int(10) unsigned NOT NULL DEFAULT 0,
  `index7` int(10) unsigned NOT NULL DEFAULT 0,
  `index8` int(10) unsigned NOT NULL DEFAULT 0,
  `skill1` int(10) unsigned NOT NULL DEFAULT 0,
  `skill2` int(10) unsigned NOT NULL DEFAULT 0,
  `skill3` int(10) unsigned NOT NULL DEFAULT 0,
  `skill4` int(10) unsigned NOT NULL DEFAULT 0,
  `skill5` int(10) unsigned NOT NULL DEFAULT 0,
  `skill6` int(10) unsigned NOT NULL DEFAULT 0,
  `skill7` int(10) unsigned NOT NULL DEFAULT 0,
  `skill8` int(10) unsigned NOT NULL DEFAULT 0,
  `action1` int(10) unsigned NOT NULL DEFAULT 0,
  `action2` int(10) unsigned NOT NULL DEFAULT 0,
  `action3` int(10) unsigned NOT NULL DEFAULT 0,
  `action4` int(10) unsigned NOT NULL DEFAULT 0,
  `action5` int(10) unsigned NOT NULL DEFAULT 0,
  `action6` int(10) unsigned NOT NULL DEFAULT 0,
  `action7` int(10) unsigned NOT NULL DEFAULT 0,
  `action8` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `lock` WRITE;
/*!40000 ALTER TABLE `lock` DISABLE KEYS */;
/*!40000 ALTER TABLE `lock` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

