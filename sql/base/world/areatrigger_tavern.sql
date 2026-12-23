-- mcm-tortoise-vmangos-db: converted world, table `areatrigger_tavern`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `areatrigger_tavern`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `areatrigger_tavern` (
  `id` mediumint(8) unsigned NOT NULL DEFAULT 0 COMMENT 'Identifier',
  `name` text DEFAULT NULL,
  `patch_min` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'Minimum content patch to load this entry',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ROW_FORMAT=FIXED COMMENT='Trigger System';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `areatrigger_tavern` WRITE;
/*!40000 ALTER TABLE `areatrigger_tavern` DISABLE KEYS */;
INSERT INTO `areatrigger_tavern` VALUES
(1,'Wetlands - Hawk\'s Vigil',0),
(2,'Tirisfal Uplands - Glenshire',0),
(3,'Quel\'Thalas - Alah\'Thalas',0),
(4,'Lapidis Isle - Caelan\'s Rest',0),
(5,'Gillijim\'s Isle - Maul\'ogg Refuge',0),
(6,'Burning Steppes - Karfang Hold',0),
(7,'Stonetalon Mountains - Earthen Ring Inn',0),
(8,'Moonwhisper Coast - Moonhoof Village Inn',0),
(71,'Westfall - Sentinel Hill Inn',0),
(178,'Strahnbrad',0),
(204,'Stonetalon Mountains - Bael Hardul Inn',0),
(206,'Dustwallow Marsh - Mudsprocket',0),
(210,'Durotar - Sparkwater Port',0),
(562,'Elwynn Forest - Goldshire - Lion\'s Pride Inn',0),
(682,'Redridge Mountains - Lakeshire Inn',0),
(707,'Duskwood - Darkshire - Scarlet Raven Inn',0),
(708,'Hillsbrad Foothills - Southshore Inn',0),
(709,'Dustwallow Marsh - Theramore Isle',0),
(710,'Dun Morogh - Kharanos - Thunderbrew Distillery',0),
(712,'Loch Modan - Thelsamar - Stoutlager Inn',0),
(713,'Wetlands - Menethil Harbor - Deepwater Tavern',0),
(715,'Teldrassil - Dolanaar',0),
(716,'Darkshore - Auberdine',0),
(717,'Ashenvale - Astranaar',0),
(719,'Tirisfal Glades - Brill - Gallows\' End Tavern',0),
(720,'Silverpine Forest ',0),
(721,'Hillsbrad Foothills ',0),
(722,'Mulgore ',0),
(742,'The Barrens ',0),
(743,'The Barrens ',0),
(843,'Durotar ',0),
(844,'Swamp of Sorrows ',0),
(862,'Stranglethorn Vale ',0),
(982,'The Barrens ',0),
(1022,'Stonetalon Mountains ',0),
(1023,'Tanaris ',0),
(1024,'Feralas ',0),
(1025,'Feralas ',0),
(1042,'Wildhammer Keep',0),
(1606,'Badlands ',0),
(1646,'Arathi Highlands ',0),
(1700,'Northwind - Ambershire Inn',0),
(1702,'Grim Reaches - Shatterblade Point Inn',0),
(1703,'Grim Reaches - Dun Kithas Inn',0),
(1704,'Tirisfal Glades - Steepcliff Port Inn',0),
(1705,'Hyjal - Nordanaar Inn',0),
(2266,'Desolace ',0),
(2267,'Desolace ',0),
(2286,'Thousand Needles ',0),
(2287,'Winterspring ',0),
(2610,'Ashenvale ',0),
(2708,'Thalassian Highlands - Brinthilien Inn',0),
(2786,'Stormwind backup rest',0),
(3547,'The Undercity',0),
(3690,'Revantusk Village',0),
(3886,'Grom\'gol Base Camp',0),
(3985,'Cenarion Hold',0),
(4058,'Light\'s Hope Chapel',0),
(4090,'Stonetalon Peak',0),
(4306,'Stonetalon Mountains - Powder Town Inn',0),
(4310,'Tel\'Abim - Tel Co. Basecamp',0),
(5020,'Blackstone Island - Rustgate Inn',0),
(5336,'Tirisfal Glades - Steepcliff Port',0),
(5338,'Gilneas - Shademore Tavern',0),
(5400,'Moonwhisper Coast - Narvalis Point Inn',0);
/*!40000 ALTER TABLE `areatrigger_tavern` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

