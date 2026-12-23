-- mcm-tortoise-vmangos-db: converted world, table `script_polygon`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `script_polygon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `script_polygon` (
  `id` mediumint(8) unsigned NOT NULL COMMENT 'the polygon''s id, 1-999999: the o of a TEMP_SUMMON_CREATURE step with position type 22',
  `point` tinyint(3) unsigned NOT NULL COMMENT 'the vertex''s place along the outline; a polygon needs 3 points or more',
  `x` double NOT NULL COMMENT 'the vertex''s world x',
  `y` double NOT NULL COMMENT 'the vertex''s world y',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`,`point`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Polygons in the x, y plane that script steps draw random points in';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `script_polygon` WRITE;
/*!40000 ALTER TABLE `script_polygon` DISABLE KEYS */;
INSERT INTO `script_polygon` VALUES
(249101,1,-145.547684,-66.676308,'Onyxia\'s Lair - the Onyxian Warder camp'),
(249101,2,-141.855316,-79.578644,''),
(249101,3,-148.508057,-94.943718,''),
(249101,4,-166.236832,-110.796234,''),
(249101,5,-183.326996,-107.137802,''),
(249101,6,-190.623413,-105.073563,''),
(249101,7,-199.040344,-93.546791,''),
(249101,8,-200.901123,-84.949928,''),
(249101,9,-200.090897,-72.266724,''),
(249101,10,-193.654831,-54.372437,''),
(249101,11,-182.009186,-48.023052,''),
(249101,12,-170.366592,-47.452789,''),
(249101,13,-153.490448,-53.985733,'');
/*!40000 ALTER TABLE `script_polygon` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

