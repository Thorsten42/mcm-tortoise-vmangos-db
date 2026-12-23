-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_locales_gameobject`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_locales_gameobject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_locales_gameobject` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `entry` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `name_loc1` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `name_loc2` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `name_loc3` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `name_loc4` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `name_loc5` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `name_loc6` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `name_loc7` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `name_loc8` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_locales_gameobject` WRITE;
/*!40000 ALTER TABLE `mcm_dead_locales_gameobject` DISABLE KEYS */;
INSERT INTO `mcm_dead_locales_gameobject` VALUES
('locales_gameobject_orphan',3000250,'','','','特斯琳娜搜索：法师塔','','','',''),
('locales_gameobject_orphan',3000251,'','','','特斯利纳搜索：法师区','','','',''),
('locales_gameobject_orphan',3000252,'','','','Teslinah 搜索：法师区酒馆','','','',''),
('locales_gameobject_orphan',3000253,'','','','Teslinah 搜索：法师区酒馆地下室','','','',''),
('locales_gameobject_orphan',3000254,'','','','特斯利纳搜索：暴风城公园月井','','','',''),
('locales_gameobject_orphan',3000255,'','','','特斯利纳搜索：矮人区','','','',''),
('locales_gameobject_orphan',3000256,'','','','特斯利纳搜索：矮人区大使馆','','','',''),
('locales_gameobject_orphan',3000257,'','','','特斯琳娜搜索：小银月城','','','',''),
('locales_gameobject_orphan',3000258,'','','','Teslinah 搜索：Deeprun 电车入口','','','',''),
('locales_gameobject_orphan',3000259,'','','','特斯利纳搜索：暴风要塞','','','',''),
('locales_gameobject_orphan',3000260,'','','','Teslinah 搜索：旧城区','','','',''),
('locales_gameobject_orphan',3000261,'','','','Teslinah 搜索：老城酒馆','','','',''),
('locales_gameobject_orphan',3000262,'','','','特斯利纳搜索：旧城军营','','','',''),
('locales_gameobject_orphan',3000263,'','','','Teslinah 搜索：大教堂广场','','','',''),
('locales_gameobject_orphan',3000264,'','','','Teslinah 搜索：孤儿院','','','',''),
('locales_gameobject_orphan',3000265,'','','','Teslinah 搜索：大教堂','','','',''),
('locales_gameobject_orphan',3000266,'','','','Teslinah 搜索：大教堂地下室','','','',''),
('locales_gameobject_orphan',3000267,'','','','特斯利纳搜索：大教堂地下墓穴','','','',''),
('locales_gameobject_orphan',3000268,'','','','Teslinah 搜索：贸易区','','','',''),
('locales_gameobject_orphan',3000269,'','','','特斯利纳搜索：暴风城游客中心','','','','');
/*!40000 ALTER TABLE `mcm_dead_locales_gameobject` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

