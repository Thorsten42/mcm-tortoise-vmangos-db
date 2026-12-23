-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_game_event_creature_data`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_game_event_creature_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_game_event_creature_data` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `guid` int(10) unsigned NOT NULL DEFAULT 0,
  `patch` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'Content patch in which this exact version of the entry was added',
  `entry_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `equipment_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spell_start` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spell_end` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `event` smallint(5) unsigned NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_game_event_creature_data` WRITE;
/*!40000 ALTER TABLE `mcm_dead_game_event_creature_data` DISABLE KEYS */;
INSERT INTO `mcm_dead_game_event_creature_data` VALUES
('event_creature_data_orphan',79676,0,0,0,50001,0,0,27),
('event_creature_data_orphan',60007,0,15724,0,0,26115,0,34),
('event_creature_data_orphan',4661,0,6929,0,0,27654,0,8),
('event_creature_data_orphan',14139,0,3934,0,0,27654,0,8),
('event_creature_data_orphan',80346,0,295,0,0,27654,0,8),
('event_creature_data_orphan',300377,0,12805,0,0,26870,0,8),
('event_creature_data_orphan',190202,0,5595,0,0,26870,0,8),
('event_creature_data_orphan',190203,0,5595,0,0,26870,0,8),
('event_creature_data_orphan',190204,0,5595,0,0,26870,0,8),
('event_creature_data_orphan',90463,0,5498,0,0,26870,0,8),
('event_creature_data_orphan',79792,0,1976,0,0,26870,0,8),
('event_creature_data_orphan',79776,0,1328,0,0,26870,0,8),
('event_creature_data_orphan',79730,0,68,0,0,26870,0,8),
('event_creature_data_orphan',79732,0,68,0,0,26870,0,8);
/*!40000 ALTER TABLE `mcm_dead_game_event_creature_data` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

