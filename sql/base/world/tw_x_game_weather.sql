-- mcm-tortoise-vmangos-db: converted world, table `tw_x_game_weather`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `tw_x_game_weather`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tw_x_game_weather` (
  `zone` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '''NULL''' COMMENT 'Tortoise source column',
  PRIMARY KEY (`zone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tortoise-only columns of `game_weather` (comment), kept out of the core-loaded table; key: zone';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tw_x_game_weather` WRITE;
/*!40000 ALTER TABLE `tw_x_game_weather` DISABLE KEYS */;
INSERT INTO `tw_x_game_weather` VALUES
(1,'Dun Morogh'),
(3,'Badlands'),
(10,'Duskwood'),
(11,'Wetlands'),
(12,'Elwynn Forest'),
(14,'Durotar'),
(15,'Dustwallow Marsh'),
(28,'Western Plaguelands'),
(33,'Stranglethorn Vale'),
(36,'Alterac Mountains'),
(38,'Loch Modan'),
(41,'Deadwind Pass'),
(44,'Redridge Mountains'),
(45,'Arathi Highlands'),
(47,'The Hinterlands'),
(85,'Tirisfal Glades'),
(139,'Eastern Plaguelands'),
(141,'Teldrassil'),
(148,'Darkshore'),
(215,'Mulgore'),
(267,'Hillsbrad Foothills'),
(357,'Feralas'),
(405,'Desolace'),
(408,'Gilijim\'s Isle'),
(409,'Lapidis Isle'),
(440,'Tanaris'),
(490,'Un\'Goro Crater'),
(616,'Hyjal'),
(618,'Winterspring'),
(796,'Scarlet Monastery'),
(876,'GM Island'),
(1377,'Silithus'),
(1519,'Stormwind'),
(1638,'Thunder Bluff'),
(1657,'Darnassus'),
(1977,'Zul\'Gurub'),
(2017,'Stratholme'),
(2040,'Thalassin Highlands'),
(2597,'Alterac Valley'),
(3358,'Arathi Basin'),
(3428,'Ahn\'Qiraj'),
(3429,'Ruins of Ahn\'Qiraj'),
(5024,'Icepoint Rock'),
(5027,'North Sea'),
(5052,'Kaneq\'nuun'),
(5121,'Tel\'Abim'),
(5130,'Winter Veil Vale'),
(5179,'Gilneas'),
(5225,'Thalassin Highlands'),
(5536,'Blackstone Island');
/*!40000 ALTER TABLE `tw_x_game_weather` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

