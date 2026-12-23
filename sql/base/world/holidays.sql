-- mcm-tortoise-vmangos-db: converted world, table `holidays`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `holidays`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `holidays` (
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `duration1` int(11) NOT NULL DEFAULT 0,
  `duration2` int(11) NOT NULL DEFAULT 0,
  `duration3` int(11) NOT NULL DEFAULT 0,
  `duration4` int(11) NOT NULL DEFAULT 0,
  `duration5` int(11) NOT NULL DEFAULT 0,
  `duration6` int(11) NOT NULL DEFAULT 0,
  `duration7` int(11) NOT NULL DEFAULT 0,
  `duration8` int(11) NOT NULL DEFAULT 0,
  `duration9` int(11) NOT NULL DEFAULT 0,
  `duration10` int(11) NOT NULL DEFAULT 0,
  `eventDate1` int(11) NOT NULL DEFAULT 0,
  `eventDate2` int(11) NOT NULL DEFAULT 0,
  `eventDate3` int(11) NOT NULL DEFAULT 0,
  `eventDate4` int(11) NOT NULL DEFAULT 0,
  `eventDate5` int(11) NOT NULL DEFAULT 0,
  `eventDate6` int(11) NOT NULL DEFAULT 0,
  `eventDate7` int(11) NOT NULL DEFAULT 0,
  `eventDate8` int(11) NOT NULL DEFAULT 0,
  `eventDate9` int(11) NOT NULL DEFAULT 0,
  `eventDate10` int(11) NOT NULL DEFAULT 0,
  `eventDate11` int(11) NOT NULL DEFAULT 0,
  `eventDate12` int(11) NOT NULL DEFAULT 0,
  `eventDate13` int(11) NOT NULL DEFAULT 0,
  `eventDate14` int(11) NOT NULL DEFAULT 0,
  `eventDate15` int(11) NOT NULL DEFAULT 0,
  `eventDate16` int(11) NOT NULL DEFAULT 0,
  `eventDate17` int(11) NOT NULL DEFAULT 0,
  `eventDate18` int(11) NOT NULL DEFAULT 0,
  `eventDate19` int(11) NOT NULL DEFAULT 0,
  `eventDate20` int(11) NOT NULL DEFAULT 0,
  `eventDate21` int(11) NOT NULL DEFAULT 0,
  `eventDate22` int(11) NOT NULL DEFAULT 0,
  `eventDate23` int(11) NOT NULL DEFAULT 0,
  `eventDate24` int(11) NOT NULL DEFAULT 0,
  `eventDate25` int(11) NOT NULL DEFAULT 0,
  `eventDate26` int(11) NOT NULL DEFAULT 0,
  `region` int(11) NOT NULL DEFAULT 0,
  `looping` int(11) NOT NULL DEFAULT 0,
  `calendarFlags1` int(11) NOT NULL DEFAULT 0,
  `calendarFlags2` int(11) NOT NULL DEFAULT 0,
  `calendarFlags3` int(11) NOT NULL DEFAULT 0,
  `calendarFlags4` int(11) NOT NULL DEFAULT 0,
  `calendarFlags5` int(11) NOT NULL DEFAULT 0,
  `calendarFlags6` int(11) NOT NULL DEFAULT 0,
  `calendarFlags7` int(11) NOT NULL DEFAULT 0,
  `calendarFlags8` int(11) NOT NULL DEFAULT 0,
  `calendarFlags9` int(11) NOT NULL DEFAULT 0,
  `calendarFlags10` int(11) NOT NULL DEFAULT 0,
  `eventCalendarName` int(10) unsigned NOT NULL DEFAULT 0,
  `eventCalendarDescription` int(10) unsigned NOT NULL DEFAULT 0,
  `eventCalendarOverlay` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `eventSchedulerType` int(11) NOT NULL DEFAULT 0,
  `eventFlags` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `holidays` WRITE;
/*!40000 ALTER TABLE `holidays` DISABLE KEYS */;
/*!40000 ALTER TABLE `holidays` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

