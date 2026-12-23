-- mcm-tortoise-vmangos-db: converted world, table `map_template`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `map_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `map_template` (
  `entry` smallint(5) unsigned NOT NULL,
  `patch` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'Content patch in which this exact version of the entry was added',
  `parent` int(10) unsigned NOT NULL DEFAULT 0,
  `map_type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `linked_zone` int(10) unsigned NOT NULL DEFAULT 0,
  `player_limit` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `reset_delay` int(10) unsigned NOT NULL DEFAULT 0,
  `ghost_entrance_map` smallint(5) NOT NULL DEFAULT -1,
  `ghost_entrance_x` float NOT NULL DEFAULT 0,
  `ghost_entrance_y` float NOT NULL DEFAULT 0,
  `map_name` varchar(128) NOT NULL DEFAULT '',
  `script_name` varchar(128) NOT NULL DEFAULT '',
  PRIMARY KEY (`entry`,`patch`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `map_template` WRITE;
/*!40000 ALTER TABLE `map_template` DISABLE KEYS */;
INSERT INTO `map_template` VALUES
(0,0,0,0,0,0,0,-1,0,0,'Eastern Kingdoms',''),
(1,0,0,0,0,0,0,-1,0,0,'Kalimdor',''),
(13,0,0,0,0,0,0,-1,0,0,'Testing',''),
(25,0,0,0,0,0,0,-1,0,0,'Scott Test',''),
(26,0,0,3,0,0,0,-1,0,0,'Blood Ring',''),
(27,0,0,3,0,10,0,-1,0,0,'Sunnyglade Valley',''),
(29,0,0,1,0,0,0,-1,0,0,'CashTest',''),
(30,0,0,3,0,40,0,-1,0,0,'Alterac Valley',''),
(31,0,0,0,31,0,0,-1,0,0,'PVPZone01OG',''),
(33,0,0,1,0,10,0,0,-230.98899841308594,1571.5699462890625,'Shadowfang Keep','instance_shadowfang_keep'),
(34,0,0,1,717,10,0,0,-8762.3798828125,848.010009765625,'Stormwind Stockade',''),
(35,0,0,1,5087,5,0,0,0,0,'Stormwind Vault','instance_stormwind_vault'),
(36,0,0,1,0,10,0,0,-11207.7998046875,1681.1500244140625,'Deadmines','instance_deadmines'),
(37,0,0,0,0,30,0,-1,0,0,'Azshara Crater',''),
(42,0,0,0,0,1,0,-1,0,0,'Collin\'s Test',''),
(43,0,0,1,718,10,0,1,-751.1309814453125,-2209.239990234375,'Wailing Caverns','instance_wailing_caverns'),
(44,0,0,2,0,40,7,-1,0,0,'Old Scarlet Citadel',''),
(45,0,0,2,0,40,7,-1,0,0,'Scarlet Citadel','instance_scarlet_citadel'),
(47,0,0,1,0,10,0,1,-4459.4501953125,-1660.2099609375,'Razorfen Kraul','instance_razorfen_kraul'),
(48,0,0,1,719,10,0,1,4249.1201171875,748.3870239257812,'Blackfathom Deeps','instance_blackfathom_deeps'),
(49,0,0,0,0,0,0,-1,0,0,'Quel\'Thalas Cut Scene',''),
(50,0,0,0,0,0,0,-1,0,0,'Silvermoon City Raid',''),
(70,0,0,1,1337,10,0,0,-6060.18017578125,-2955,'Uldaman','instance_uldaman'),
(90,0,0,1,721,10,0,0,-5162.66015625,931.5989990234375,'Gnomeregan','instance_gnomeregan'),
(109,0,0,1,1477,10,0,0,-10170.099609375,-3995.969970703125,'Sunken Temple','instance_sunken_temple'),
(129,0,0,1,0,10,0,1,-4662.8798828125,-2535.8701171875,'Razorfen Downs','instance_razorfen_downs'),
(150,0,0,0,0,0,0,-1,0,0,'Tamamo Map',''),
(169,0,0,0,0,40,0,-1,0,0,'Emerald Dream',''),
(189,0,0,1,0,10,0,0,2892.239990234375,-811.2639770507812,'Scarlet Monastery','instance_scarlet_monastery'),
(209,0,0,1,0,10,0,1,-6790.580078125,-2891.280029296875,'Zul\'Farrak','instance_zulfarrak'),
(229,0,0,1,1583,10,0,0,-7522.52978515625,-1233.0400390625,'Blackrock Spire','instance_blackrock_spire'),
(230,0,0,1,1584,10,0,0,-7178.10009765625,-928.6389770507812,'Blackrock Depths','instance_blackrock_depths'),
(249,0,0,2,2159,40,5,1,-4753.31005859375,-3752.419921875,'Onyxia\'s Lair','instance_onyxia_lair'),
(269,0,0,1,0,5,0,1,-8756.7998046875,-4191.2998046875,'Black Morass','instance_black_morass'),
(289,0,0,1,0,10,0,0,1274.780029296875,-2552.56005859375,'Scholomance','instance_scholomance'),
(309,0,0,2,1977,20,3,0,-11916.099609375,-1224.5799560546875,'Zul\'Gurub','instance_zulgurub'),
(329,0,0,1,0,10,0,0,3392.320068359375,-3378.47998046875,'Stratholme','instance_stratholme'),
(349,0,0,1,2100,10,0,1,-1432.699951171875,2924.97998046875,'Maraudon','instance_maraudon'),
(369,0,0,0,2257,0,0,-1,0,0,'Deeprun Tram',''),
(389,0,0,1,2437,10,0,1,1816.760009765625,-4423.3701171875,'Ragefire Chasm',''),
(409,0,0,2,2717,40,7,0,-7510.56005859375,-1036.699951171875,'Molten Core','instance_molten_core'),
(429,0,0,1,2557,10,0,1,-3908.030029296875,1130,'Dire Maul','instance_dire_maul'),
(449,0,0,0,2918,0,0,-1,0,0,'Champions\' Hall',''),
(450,0,0,0,2917,0,0,-1,0,0,'Hall of Legends',''),
(451,0,0,0,0,0,0,-1,0,0,'Development Land',''),
(469,0,0,2,2677,40,7,0,-7663.41015625,-1218.6700439453125,'Blackwing Lair','instance_blackwing_lair'),
(489,0,0,3,3277,10,0,-1,0,0,'Warsong Gulch',''),
(509,0,0,2,3429,20,3,1,-8114.4599609375,1526.3699951171875,'Ruins of Ahn\'Qiraj','instance_ruins_of_ahnqiraj'),
(529,0,0,3,3358,15,0,-1,0,0,'Arathi Basin',''),
(531,0,0,2,3428,40,7,1,-8111.72021484375,1526.7900390625,'Ahn\'Qiraj Temple','instance_temple_of_ahnqiraj'),
(532,0,0,2,3457,10,5,0,-11104.2998046875,-1999.4200439453125,'Lower Karazhan Halls','instance_lower_karazhan_halls'),
(533,0,0,2,3456,40,7,-1,0,0,'Naxxramas','instance_naxxramas'),
(800,0,0,1,5086,5,0,0,-11068.400390625,-1811.68994140625,'Karazhan Crypt','instance_karazhan_crypt'),
(801,0,0,0,0,0,0,-1,0,0,'Secret Cow Level',''),
(802,0,0,1,802,5,0,1,1722,-1272.5999755859375,'Crescent Grove','instance_crescent_grove'),
(804,0,0,0,804,0,0,-1,0,0,'Eldrethalas',''),
(806,0,0,1,0,5,0,-1,0,0,'Frostmane Retreat',''),
(807,0,0,2,0,40,7,-1,0,0,'Emerald Sanctum','instance_emerald_sanctum'),
(808,0,0,1,5103,5,0,0,-8173,-3114.570068359375,'Hateforge Quarry',''),
(809,0,0,0,0,0,0,-1,0,0,'Gnomeshrink',''),
(813,0,0,0,5130,0,0,-1,0,0,'Winter Veil Vale',''),
(814,0,0,2,3457,40,5,0,-11104.2998046875,-1999.4200439453125,'Tower of Karazhan',''),
(815,0,0,1,5179,10,0,0,-1765.489990234375,1607.010009765625,'Gilneas City','instance_gilneas_city'),
(816,0,0,1,5601,5,0,0,-3813.139892578125,-3587.639892578125,'Dragonmaw Retreat','instance_dragonmaw_retreat'),
(817,0,0,0,0,40,0,-1,0,0,'Tamotest2',''),
(818,0,0,1,5628,5,0,0,-8821.2099609375,2900.449951171875,'Stormwrought Ruins','instance_stormwrought_ruins'),
(819,0,0,2,5640,20,0,-1,0,0,'Timbermaw Hold',''),
(820,0,0,1,5641,5,0,-1,0,0,'Windhorn Canyon',''),
(821,0,0,3,5722,0,0,-1,0,0,'Thorn Gorge',''),
(822,0,0,1,5734,5,0,0,-5023.990234375,-1443.1300048828125,'Frostmane Hollow','');
/*!40000 ALTER TABLE `map_template` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

