-- mcm-tortoise-vmangos-db: converted world, table `talent`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `talent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `talent` (
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `talentTabId` int(10) unsigned NOT NULL DEFAULT 0,
  `tierId` int(10) unsigned NOT NULL DEFAULT 0,
  `columnIndex` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank1` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank2` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank3` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank4` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank5` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank6` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank7` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank8` int(10) unsigned NOT NULL DEFAULT 0,
  `spellRank9` int(10) unsigned NOT NULL DEFAULT 0,
  `prereqTalent1` int(10) unsigned NOT NULL DEFAULT 0,
  `prereqTalent2` int(10) unsigned NOT NULL DEFAULT 0,
  `prereqTalent3` int(10) unsigned NOT NULL DEFAULT 0,
  `prereqRank1` int(10) unsigned NOT NULL DEFAULT 0,
  `prereqRank2` int(10) unsigned NOT NULL DEFAULT 0,
  `prereqRank3` int(10) unsigned NOT NULL DEFAULT 0,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `requiredSpellId` int(10) unsigned NOT NULL DEFAULT 0,
  `allowForPetFlags1` int(10) unsigned NOT NULL DEFAULT 0,
  `allowForPetFlags2` int(10) unsigned NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `talent` WRITE;
/*!40000 ALTER TABLE `talent` DISABLE KEYS */;
/*!40000 ALTER TABLE `talent` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

