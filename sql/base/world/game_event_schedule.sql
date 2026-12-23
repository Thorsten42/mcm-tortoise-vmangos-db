-- mcm-tortoise-vmangos-db: converted world, table `game_event_schedule`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `game_event_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `game_event_schedule` (
  `event` mediumint(8) unsigned NOT NULL COMMENT 'game_event.entry',
  `condition_id` int(10) unsigned NOT NULL COMMENT 'conditions.condition_entry: true while the event is on',
  `hold_condition_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry: while true the event is left as it is; 0 = no hold',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`event`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise event schedule rows (Tortoise repo); read by the Tortoise core (GameEventMgr), no vmangos reader';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `game_event_schedule` WRITE;
/*!40000 ALTER TABLE `game_event_schedule` DISABLE KEYS */;
INSERT INTO `game_event_schedule` VALUES
(4,5504061,0,'Darkmoon Faire: the Alliance faire, odd weeks, every day but Wednesday'),
(5,5504063,0,'Darkmoon Faire: the Horde faire, even weeks, every day but Wednesday'),
(6,5502898,0,'Fireworks Show: a parent event, a night hour, minutes 0 to 9'),
(23,5504062,0,'Darkmoon Faire: the Alliance installation, odd weeks, Wednesday'),
(24,5504064,0,'Darkmoon Faire: the Horde installation, even weeks, Wednesday'),
(39,5502899,0,'Toasting Goblets: New Year or Lunar New Year, a night hour, minutes 10 to 20'),
(150,5400053,0,'Leprithus and the Ghouls at night'),
(151,5400050,0,'Moonbrook graveyard vultures by day');
/*!40000 ALTER TABLE `game_event_schedule` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

