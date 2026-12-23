-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_quest_start_scripts`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_quest_start_scripts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_quest_start_scripts` (
  `mcm_rule` varchar(48) DEFAULT NULL,
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `delay` int(10) unsigned NOT NULL DEFAULT 0,
  `priority` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `command` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `datalong` int(10) unsigned NOT NULL DEFAULT 0,
  `datalong2` int(10) unsigned NOT NULL DEFAULT 0,
  `datalong3` int(10) unsigned NOT NULL DEFAULT 0,
  `datalong4` int(10) unsigned NOT NULL DEFAULT 0,
  `target_param1` int(10) unsigned NOT NULL DEFAULT 0,
  `target_param2` int(10) unsigned NOT NULL DEFAULT 0,
  `target_type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `data_flags` smallint(5) unsigned NOT NULL DEFAULT 0,
  `dataint` int(11) NOT NULL DEFAULT 0,
  `dataint2` int(11) NOT NULL DEFAULT 0,
  `dataint3` int(11) NOT NULL DEFAULT 0,
  `dataint4` int(11) NOT NULL DEFAULT 0,
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `o` float NOT NULL DEFAULT 0,
  `condition_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `comments` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_quest_start_scripts` WRITE;
/*!40000 ALTER TABLE `mcm_dead_quest_start_scripts` DISABLE KEYS */;
INSERT INTO `mcm_dead_quest_start_scripts` VALUES
('gnomeregan_superseded_quest_start_scripts',2904,0,0,32,230121,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'over if his C++ runs'),
('gnomeregan_superseded_quest_start_scripts',2904,0,1,32,901360,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'over if he walks already'),
('gnomeregan_superseded_quest_start_scripts',2904,0,2,0,0,0,0,0,0,0,0,0,799140,0,0,0,0,0,0,0,0,'Kernobee - "Let\'s do it!" to the player'),
('gnomeregan_superseded_quest_start_scripts',2904,0,3,28,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'stands up'),
('gnomeregan_superseded_quest_start_scripts',2904,0,4,4,46,512,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'no longer immune to NPCs'),
('gnomeregan_superseded_quest_start_scripts',2904,0,5,4,147,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'no quest flag while he walks'),
('gnomeregan_superseded_quest_start_scripts',2904,0,6,61,785050,7200,0,0,0,0,0,0,0,0,901365,901341,0,0,0,0,0,'the walk: 2 h, fails with him or his group'),
('gnomeregan_superseded_quest_start_scripts',2904,0,7,90,901340,0,0,0,0,0,0,1,100,0,0,0,0,0,0,0,0,'the starter and the group joined to the walk'),
('gnomeregan_superseded_quest_start_scripts',2904,0,8,25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'runs (SetWalk(false))'),
('gnomeregan_superseded_quest_start_scripts',2904,0,9,20,15,0,0,0,30134,0,11,18,0,0,0,0,2,0,0,1.5707963705062866,0,'the Alarm-a-bomb follows him at 2 yd'),
('gnomeregan_superseded_quest_start_scripts',2904,0,10,0,1,0,0,0,30134,0,11,18,799141,0,0,0,0,0,0,0,0,'Alarm-a-bomb 2600 - "Sorry boss, wait for me!" -- the bomb'),
('gnomeregan_superseded_quest_start_scripts',2904,0,11,44,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'phase 1: he waits for the bomb');
/*!40000 ALTER TABLE `mcm_dead_quest_start_scripts` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

