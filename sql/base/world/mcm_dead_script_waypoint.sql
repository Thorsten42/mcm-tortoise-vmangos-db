-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_script_waypoint`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_script_waypoint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_script_waypoint` (
  `mcm_rule` varchar(48) DEFAULT NULL,
  `entry` mediumint(8) unsigned NOT NULL DEFAULT 0 COMMENT 'creature_template entry',
  `pointid` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `location_x` float NOT NULL DEFAULT 0,
  `location_y` float NOT NULL DEFAULT 0,
  `location_z` float NOT NULL DEFAULT 0,
  `waittime` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'waittime in millisecs',
  `point_comment` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_script_waypoint` WRITE;
/*!40000 ALTER TABLE `mcm_dead_script_waypoint` DISABLE KEYS */;
INSERT INTO `mcm_dead_script_waypoint` VALUES
('gnomeregan_delete_script_waypoint',7998,1,-510.1300048828125,-132.69000244140625,-152.5,0,''),
('gnomeregan_delete_script_waypoint',7998,2,-511.0989990234375,-129.74000549316406,-153.84500122070312,0,''),
('gnomeregan_delete_script_waypoint',7998,3,-511.7900085449219,-127.47599792480469,-155.55099487304688,0,''),
('gnomeregan_delete_script_waypoint',7998,4,-512.968994140625,-124.9260025024414,-156.11500549316406,5000,''),
('gnomeregan_delete_script_waypoint',7998,5,-513.9719848632812,-120.23600006103516,-156.11599731445312,0,''),
('gnomeregan_delete_script_waypoint',7998,6,-514.3880004882812,-115.19000244140625,-156.11700439453125,0,''),
('gnomeregan_delete_script_waypoint',7998,7,-514.3040161132812,-111.47799682617188,-155.52000427246094,0,''),
('gnomeregan_delete_script_waypoint',7998,8,-514.8400268554688,-107.66300201416016,-154.89300537109375,0,''),
('gnomeregan_delete_script_waypoint',7998,9,-518.9940185546875,-101.41600036621094,-154.6479949951172,27000,''),
('gnomeregan_delete_script_waypoint',7998,10,-526.9979858398438,-98.1488037109375,-155.625,0,''),
('gnomeregan_delete_script_waypoint',7998,11,-534.5689697265625,-105.41000366210938,-155.98899841308594,30000,''),
('gnomeregan_delete_script_waypoint',7998,12,-535.5339965820312,-104.69499969482422,-155.9709930419922,0,''),
('gnomeregan_delete_script_waypoint',7998,13,-541.6300048828125,-98.6583023071289,-155.85800170898438,25000,''),
('gnomeregan_delete_script_waypoint',7998,14,-535.0919799804688,-99.9175033569336,-155.9739990234375,0,''),
('gnomeregan_delete_script_waypoint',7998,15,-519.010009765625,-101.51000213623047,-154.677001953125,3000,''),
('gnomeregan_delete_script_waypoint',7998,16,-504.46600341796875,-97.8479995727539,-150.9550018310547,30000,''),
('gnomeregan_delete_script_waypoint',7998,17,-506.9070129394531,-89.14739990234375,-151.08299255371094,23000,''),
('gnomeregan_delete_script_waypoint',7998,18,-512.7579956054688,-101.9020004272461,-153.197998046875,0,''),
('gnomeregan_delete_script_waypoint',7998,19,-519.9879760742188,-124.8479995727539,-156.1280059814453,86400000,'this npc should not reset on wp end');
/*!40000 ALTER TABLE `mcm_dead_script_waypoint` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

