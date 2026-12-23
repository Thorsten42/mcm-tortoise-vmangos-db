-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_gossip_menu_option`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_gossip_menu_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_gossip_menu_option` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `menu_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `id` smallint(6) unsigned NOT NULL DEFAULT 0,
  `option_icon` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `option_text` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_broadcast_text` mediumint(6) unsigned NOT NULL DEFAULT 0,
  `option_id` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `npc_option_npcflag` int(10) unsigned NOT NULL DEFAULT 0,
  `action_menu_id` mediumint(8) NOT NULL DEFAULT 0,
  `action_poi_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `action_script_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `box_coded` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `box_money` int(11) unsigned NOT NULL DEFAULT 0,
  `box_text` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_broadcast_text` mediumint(6) unsigned NOT NULL DEFAULT 0,
  `condition_id` mediumint(8) unsigned NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_gossip_menu_option` WRITE;
/*!40000 ALTER TABLE `mcm_dead_gossip_menu_option` DISABLE KEYS */;
INSERT INTO `mcm_dead_gossip_menu_option` VALUES
('gossip_option_no_menu',0,15,2,'I wish to unlearn my pet\'s skills.',0,17,16,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,14,0,'I wish to unlearn my talents.',8271,16,16,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,13,1,'GOSSIP_OPTION_ARMORER',3370,15,16384,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,12,0,'I wish to stable my pet.',8912,14,8192,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,11,6,'GOSSIP_OPTION_AUCTIONEER',0,13,4096,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,10,9,'I wish to join the battle!',10553,12,2048,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,9,8,'I want to create a guild crest.',3415,11,1024,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,8,7,'How do I form a guild?',3413,10,512,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,7,6,'I would like to check my deposit box.',3398,9,256,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,6,5,'Make this inn your home.',2822,8,128,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,5,4,'GOSSIP_OPTION_SPIRITGUIDE',0,7,64,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,4,4,'Return me to life.',2547,6,32,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,3,3,'Train me.',3266,5,16,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,2,2,'I need a ride.',3409,4,8,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,1,1,'I want to browse your goods.',3370,3,4,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',0,0,0,'GOSSIP_OPTION_QUESTGIVER',0,2,2,0,0,0,0,0,NULL,0,0),
('gossip_option_no_menu',62403,0,1,'I want to browse your goods.',3370,3,4,0,0,0,0,0,'',0,0),
('gossip_option_no_menu',62987,0,0,'<Inspect the hunter\'s body.>',6298701,1,1,0,0,0,0,0,'',0,0);
/*!40000 ALTER TABLE `mcm_dead_gossip_menu_option` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

