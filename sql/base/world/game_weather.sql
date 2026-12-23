-- mcm-tortoise-vmangos-db: converted world, table `game_weather`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `game_weather`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `game_weather` (
  `zone` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spring_rain_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `spring_snow_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `spring_storm_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `summer_rain_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `summer_snow_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `summer_storm_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `fall_rain_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `fall_snow_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `fall_storm_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `winter_rain_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `winter_snow_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  `winter_storm_chance` tinyint(3) unsigned NOT NULL DEFAULT 25,
  PRIMARY KEY (`zone`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ROW_FORMAT=FIXED COMMENT='Weather System';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `game_weather` WRITE;
/*!40000 ALTER TABLE `game_weather` DISABLE KEYS */;
INSERT INTO `game_weather` VALUES
(1,0,25,0,0,15,0,0,40,0,0,40,0),
(3,0,0,20,0,0,20,0,0,20,0,0,15),
(10,15,0,0,15,0,0,20,0,0,15,0,0),
(11,25,0,0,15,0,0,25,0,0,15,0,0),
(12,5,0,0,5,0,0,5,0,0,5,0,0),
(14,10,0,10,10,0,10,10,0,10,10,0,10),
(15,10,0,0,20,0,0,25,0,0,25,0,0),
(28,10,0,0,15,0,0,15,0,0,10,0,0),
(33,10,0,0,25,0,0,25,0,0,10,0,0),
(36,0,20,0,0,20,0,0,25,0,0,30,0),
(38,15,0,0,15,0,0,15,0,0,15,0,0),
(41,5,0,0,5,0,0,15,0,0,15,0,0),
(44,15,0,0,15,0,0,15,0,0,15,0,0),
(45,10,0,0,15,0,0,23,0,0,23,0,0),
(47,10,0,0,10,0,0,15,0,0,10,0,0),
(85,10,0,0,15,0,0,20,0,0,20,0,0),
(139,10,0,0,15,0,0,15,0,0,10,0,0),
(141,15,0,0,5,0,0,15,0,0,15,0,0),
(148,10,0,0,10,0,0,20,0,0,15,0,0),
(215,15,0,0,10,0,0,20,0,0,15,0,0),
(267,15,0,0,10,0,0,15,0,0,15,0,0),
(357,15,0,0,15,0,0,15,0,0,5,0,0),
(405,10,0,0,5,0,0,5,0,0,5,0,0),
(408,10,0,0,25,0,0,25,0,0,10,0,0),
(409,10,0,0,25,0,0,25,0,0,10,0,0),
(440,0,0,15,0,0,15,0,0,15,0,0,15),
(490,15,0,0,10,0,0,20,0,0,15,0,0),
(616,25,10,0,25,10,0,25,10,0,25,10,0),
(618,0,25,0,0,20,0,0,20,0,0,25,0),
(796,5,0,0,10,0,0,25,0,0,5,0,0),
(876,100,25,25,100,25,25,100,25,25,100,25,25),
(1377,0,0,20,0,0,25,0,0,20,0,0,15),
(1519,5,0,0,5,0,0,5,0,0,5,0,0),
(1638,15,0,0,0,0,0,10,0,5,0,15,15),
(1657,15,0,0,0,0,0,10,0,5,0,15,15),
(1977,15,0,0,5,0,0,15,0,0,15,0,0),
(2017,5,0,0,5,0,0,5,0,0,5,0,0),
(2040,5,0,0,5,0,0,5,0,0,5,0,0),
(2597,0,15,0,0,15,0,0,20,0,0,25,0),
(3358,5,0,0,10,0,0,10,0,0,10,0,0),
(3428,0,0,20,0,0,20,0,0,20,0,0,20),
(3429,0,0,20,0,0,20,0,0,20,0,0,20),
(5024,0,100,0,0,100,0,0,100,0,0,100,0),
(5027,0,90,0,0,90,0,0,0,0,0,98,0),
(5052,0,90,0,0,90,0,0,0,0,0,98,0),
(5121,10,0,0,25,0,0,25,0,0,10,0,0),
(5130,0,100,0,0,100,0,0,100,0,0,100,0),
(5179,60,0,0,60,0,0,60,0,0,60,0,0),
(5225,5,0,0,5,0,0,5,0,0,5,0,0),
(5536,0,0,40,0,0,40,0,0,40,0,0,40);
/*!40000 ALTER TABLE `game_weather` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

