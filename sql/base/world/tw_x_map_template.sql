-- mcm-tortoise-vmangos-db: converted world, table `tw_x_map_template`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `tw_x_map_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tw_x_map_template` (
  `entry` smallint(5) unsigned NOT NULL,
  `patch` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'Content patch in which this exact version of the entry was added',
  `time_offset` int(11) NOT NULL DEFAULT 0 COMMENT 'Tortoise source column',
  PRIMARY KEY (`entry`,`patch`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tortoise-only columns of `map_template` (time_offset), kept out of the core-loaded table; key: entry, patch';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tw_x_map_template` WRITE;
/*!40000 ALTER TABLE `tw_x_map_template` DISABLE KEYS */;
INSERT INTO `tw_x_map_template` VALUES
(0,0,0),
(1,0,43200),
(13,0,0),
(25,0,0),
(26,0,0),
(27,0,0),
(29,0,0),
(30,0,0),
(31,0,0),
(33,0,0),
(34,0,0),
(35,0,0),
(36,0,0),
(37,0,0),
(42,0,0),
(43,0,0),
(44,0,0),
(45,0,0),
(47,0,0),
(48,0,0),
(49,0,0),
(50,0,0),
(70,0,0),
(90,0,0),
(109,0,0),
(129,0,0),
(150,0,0),
(169,0,0),
(189,0,0),
(209,0,0),
(229,0,0),
(230,0,0),
(249,0,0),
(269,0,0),
(289,0,0),
(309,0,0),
(329,0,0),
(349,0,0),
(369,0,0),
(389,0,0),
(409,0,0),
(429,0,0),
(449,0,0),
(450,0,0),
(451,0,0),
(469,0,0),
(489,0,0),
(509,0,0),
(529,0,0),
(531,0,0),
(532,0,0),
(533,0,0),
(800,0,0),
(801,0,0),
(802,0,0),
(804,0,0),
(806,0,0),
(807,0,0),
(808,0,0),
(809,0,0),
(813,0,0),
(814,0,0),
(815,0,0),
(816,0,0),
(817,0,0),
(818,0,0),
(819,0,0),
(820,0,0),
(821,0,0),
(822,0,0);
/*!40000 ALTER TABLE `tw_x_map_template` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

