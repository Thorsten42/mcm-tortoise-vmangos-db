-- mcm-tortoise-vmangos-db: converted world, table `creature_spells_scripts`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `creature_spells_scripts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `creature_spells_scripts` (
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
  `comments` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `creature_spells_scripts` WRITE;
/*!40000 ALTER TABLE `creature_spells_scripts` DISABLE KEYS */;
INSERT INTO `creature_spells_scripts` VALUES
(3019,0,0,0,0,0,0,0,0,0,0,0,7798,0,0,0,0,0,0,0,0,'Blackrock Scout - Say Text on Enrage'),
(7621,0,0,0,0,0,0,0,0,0,0,0,6535,0,0,0,0,0,0,0,0,'Archmage Arugal - Arugal\'s Curse - Arugal Say Text'),
(7803,1,0,3,2,0,5,0,0,0,0,0,0,0,0,0,10,0,0,0,0,'Archmage Arugal - Thundershock - Move Away from Target'),
(11511,0,0,39,780001,0,0,0,0,0,0,0,17,0,0,0,0,0,0,0,0,'Mekgineer Thermaplugg - Activate Bomb A / B - Start Script Yell Bomb (17 %)'),
(12540,0,0,29,0,0,0,0,0,0,0,0,0,0,0,0,-100,0,0,0,0,'Blackhand Assassin - Reduce Target Threat after Casting Gouge'),
(17473,0,0,0,0,0,0,0,0,0,0,0,6511,0,0,0,0,0,0,0,0,'Baron Rivendare - Say Text'),
(17473,0,0,15,17475,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Baron Rivendare - Cast Raise Dead 1'),
(17473,0,0,15,17476,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Baron Rivendare - Cast Raise Dead 2'),
(17473,0,0,15,17477,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Baron Rivendare - Cast Raise Dead 3'),
(17473,0,0,15,17478,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Baron Rivendare - Cast Raise Dead 4'),
(17473,0,0,15,17479,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Baron Rivendare - Cast Raise Dead 5'),
(17473,0,0,15,17480,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Baron Rivendare - Cast Raise Dead 6'),
(17473,12,0,0,0,0,0,0,0,0,0,0,6512,0,0,0,0,0,0,0,0,'Baron Rivendare - Say Text'),
(19096,0,0,39,19096,0,0,0,0,0,0,0,50,0,0,0,0,0,0,0,0,'Nathanos Blightcaller - 50% Chance to Yell Text'),
(21147,0,0,0,0,0,0,0,0,0,0,0,9071,0,0,0,0,0,0,0,0,'Azuregos - Arcane Vacuum - Say Text'),
(26381,0,0,29,8,0,0,0,0,0,0,0,0,0,0,0,-100,0,0,0,0,'Hive\'Zara Sandstalker - Reset Threat'),
(26381,1,0,26,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Hive\'Zara Sandstalker - Start Attack'),
(45303,1,0,0,0,0,0,0,0,0,0,0,100405,0,0,0,0,0,0,0,0,'Defias Dark Wizard - Say Text'),
(45303,5,0,14,23775,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,'Player - Remove Aura Stun Forever'),
(3057020,0,0,113,3057021,1000,1000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 1 at 1000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,1,113,3057021,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 2 at 2000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,2,113,3057021,3000,3000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 3 at 3000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,3,113,3057021,4000,4000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 4 at 4000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,4,113,3057021,5000,5000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 5 at 5000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,5,113,3057021,6000,6000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 6 at 6000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,6,113,3057021,7000,7000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 7 at 7000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,7,113,3057021,8000,8000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 8 at 8000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,8,113,3057021,9000,9000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 9 at 9000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020,0,9,113,3057021,10000,10000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cairne Bloodhoof - the Charge went off: War Stomp try 10 at 10000 ms (thunder_bluff.cpp:62-66, :108-117)');
/*!40000 ALTER TABLE `creature_spells_scripts` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

