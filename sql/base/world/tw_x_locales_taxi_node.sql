-- mcm-tortoise-vmangos-db: converted world, table `tw_x_locales_taxi_node`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `tw_x_locales_taxi_node`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tw_x_locales_taxi_node` (
  `entry` int(10) unsigned NOT NULL,
  `name_loc0` varchar(256) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT '''''''''''''' COMMENT 'Tortoise source column',
  PRIMARY KEY (`entry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Tortoise-only columns of `locales_taxi_node` (name_loc0), kept out of the core-loaded table; key: entry';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `tw_x_locales_taxi_node` WRITE;
/*!40000 ALTER TABLE `tw_x_locales_taxi_node` DISABLE KEYS */;
INSERT INTO `tw_x_locales_taxi_node` VALUES
(1,'Northshire Abbey'),
(2,'Stormwind, Elwynn'),
(3,'Programmer Isle'),
(4,'Sentinel Hill, Westfall'),
(5,'Lakeshire, Redridge'),
(6,'Ironforge, Dun Morogh'),
(7,'Menethil Harbor, Wetlands'),
(8,'Thelsamar, Loch Modan'),
(9,'Booty Bay, Stranglethorn'),
(10,'The Sepulcher, Silverpine Forest'),
(11,'Undercity, Tirisfal'),
(12,'Darkshire, Duskwood'),
(13,'Tarren Mill, Hillsbrad'),
(14,'Southshore, Hillsbrad'),
(15,'Eastern Plaguelands'),
(16,'Refuge Pointe, Arathi'),
(17,'Hammerfall, Arathi'),
(18,'Booty Bay, Stranglethorn'),
(19,'Booty Bay, Stranglethorn'),
(20,'Grom\'gol, Stranglethorn'),
(21,'Kargath, Badlands'),
(22,'Thunder Bluff, Mulgore'),
(23,'Orgrimmar, Durotar'),
(24,'Generic, World target for Zeppelin Paths'),
(25,'Crossroads, The Barrens'),
(26,'Auberdine, Darkshore'),
(27,'Rut\'theran Village, Teldrassil'),
(28,'Astranaar, Ashenvale'),
(29,'Sun Rock Retreat, Stonetalon Mountains'),
(30,'Freewind Post, Thousand Needles'),
(31,'Thalanaar, Feralas'),
(32,'Theramore, Dustwallow Marsh'),
(33,'Stonetalon Peak, Stonetalon Mountains'),
(34,'Transport, Booty Bay - Ratchet'),
(35,'Transport, Orgrimmar Zepplins'),
(36,'Generic, World target'),
(37,'Nijel\'s Point, Desolace'),
(38,'Shadowprey Village, Desolace'),
(39,'Gadgetzan, Tanaris'),
(40,'Gadgetzan, Tanaris'),
(41,'Feathermoon, Feralas'),
(42,'Camp Mojache, Feralas'),
(43,'Aerie Peak, The Hinterlands'),
(44,'Valormok, Azshara'),
(45,'Nethergarde Keep, Blasted Lands'),
(46,'Southshore Ferry, Hillsbrad'),
(47,'Transport, Grom\'gol - Orgrimmar'),
(48,'Bloodvenom Post, Felwood'),
(49,'Moonglade'),
(50,'Transport, Menethil Ships'),
(51,'Transport, Rut\'theran - Auberdine'),
(52,'Everlook, Winterspring'),
(53,'Everlook, Winterspring'),
(54,'Transport, Feathermoon - Feralas'),
(55,'Brackenwall Village, Dustwallow Marsh'),
(56,'Stonard, Swamp of Sorrows'),
(57,'Fishing Village, Teldrassil'),
(58,'Zoram\'gar Outpost, Ashenvale'),
(59,'Dun Baldar, Alterac Valley'),
(60,'Frostwolf Keep, Alterac Valley'),
(61,'Splintertree Post, Ashenvale'),
(62,'Nighthaven, Moonglade'),
(63,'Nighthaven, Moonglade'),
(64,'Talrendis Point, Azshara'),
(65,'Talonbranch Glade, Felwood'),
(66,'Chillwind Camp, Western Plaguelands'),
(67,'Light\'s Hope Chapel, Eastern Plaguelands'),
(68,'Light\'s Hope Chapel, Eastern Plaguelands'),
(69,'Moonglade'),
(70,'Flame Crest, Burning Steppes'),
(71,'Morgan\'s Vigil, Burning Steppes'),
(72,'Cenarion Hold, Silithus'),
(73,'Cenarion Hold, Silithus'),
(74,'Thorium Point, Searing Gorge'),
(75,'Thorium Point, Searing Gorge'),
(76,'Revantusk Village, The Hinterlands'),
(77,'Camp Taurajo, The Barrens'),
(78,'Naxxramas'),
(79,'Marshal\'s Refuge, Un\'Goro Crater'),
(80,'Ratchet, The Barrens'),
(81,'Filming'),
(84,'Plaguewood Tower, Eastern Plaguelands'),
(85,'Northpass Tower, Eastern Plaguelands'),
(86,'Eastwall Tower, Eastern Plaguelands'),
(87,'Crown Guard Tower, Eastern Plaguelands'),
(175,'Dun Agrath, Wetlands'),
(176,'Ironforge Airfields, Dun Morogh'),
(180,'Mudsprocket'),
(182,'Lapidis, Caelan\'s Rest'),
(183,'Gilijim, Maul\'Ogg Refuge'),
(184,'Quel\'Thalas, Alah\'Talas'),
(185,'Tel\'Abim Island'),
(186,'Nordanaar, Hyjal'),
(187,'Ravenshire, Gilneas'),
(188,'Stillward Church, Gilneas'),
(196,'Zeppelin: Thunder Bluff to Orgrimmar'),
(197,'Stonetalon Mountains, Bael Hardul'),
(300,'Boat: Stormwind to Auberdine'),
(301,'Boat: Auberdine to Alahthalas'),
(302,'Boat: Alahthalas to Auberdine'),
(348,'Zeppelin: Orgrimmar to Thunder Bluff'),
(400,'Boat: Sparkwater to Revantusk Village'),
(401,'Boat: Revanstusk to Sparkwater'),
(500,'Boat: Reuse me!'),
(501,'Boat: Reuse me!'),
(502,'Zeppelin: Kargath to Orgrimmar'),
(503,'Zeppelin: Orgrimmar to Kargath'),
(508,'Blaskstone Island Landing Pod'),
(509,'Sparkwater Port Landing Pod');
/*!40000 ALTER TABLE `tw_x_locales_taxi_node` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

