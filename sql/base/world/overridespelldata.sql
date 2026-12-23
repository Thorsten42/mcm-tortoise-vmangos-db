-- mcm-tortoise-vmangos-db: converted world, table `overridespelldata`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `overridespelldata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `overridespelldata` (
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid1` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid2` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid3` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid4` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid5` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid6` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid7` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid8` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid9` int(10) unsigned NOT NULL DEFAULT 0,
  `spellid10` int(10) unsigned NOT NULL DEFAULT 0,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `overridespelldata` WRITE;
/*!40000 ALTER TABLE `overridespelldata` DISABLE KEYS */;
/*!40000 ALTER TABLE `overridespelldata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

