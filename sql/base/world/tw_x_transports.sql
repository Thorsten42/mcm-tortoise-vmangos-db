-- mcm-tortoise-vmangos-db: converted world, table `tw_x_transports`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `tw_x_transports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tw_x_transports` (
  `entry` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `build` smallint(5) unsigned NOT NULL DEFAULT 0,
  `guid` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'Tortoise source column',
  `period` mediumint(8) unsigned DEFAULT NULL COMMENT 'original Tortoise value; the target column was converted',
  PRIMARY KEY (`entry`,`build`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tortoise-only columns of `transports` (guid), kept out of the core-loaded table; key: entry, build';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tw_x_transports` WRITE;
/*!40000 ALTER TABLE `tw_x_transports` DISABLE KEYS */;
INSERT INTO `tw_x_transports` VALUES
(20808,0,1,350818),
(20809,0,14,355000),
(164871,0,6,356284),
(175080,0,7,303463),
(176231,0,3,329313),
(176244,0,2,316251),
(176250,0,13,199313),
(176495,0,8,333044),
(177233,0,5,317038),
(181646,0,9,350818),
(190549,0,10,350818),
(190550,0,11,150818),
(190552,0,12,150818);
/*!40000 ALTER TABLE `tw_x_transports` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

