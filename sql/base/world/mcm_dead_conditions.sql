-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_conditions`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_conditions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_conditions` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `condition_entry` mediumint(8) unsigned NOT NULL DEFAULT 0 COMMENT 'Identifier',
  `type` smallint(6) NOT NULL DEFAULT 0,
  `value1` int(11) NOT NULL DEFAULT 0 COMMENT 'data field one for the condition',
  `value2` int(11) NOT NULL DEFAULT 0 COMMENT 'data field two for the condition',
  `value3` int(11) NOT NULL DEFAULT 0 COMMENT 'data field three for the condition',
  `value4` int(11) NOT NULL DEFAULT 0 COMMENT 'data field four for the condition',
  `flags` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'general condition flags'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_conditions` WRITE;
/*!40000 ALTER TABLE `mcm_dead_conditions` DISABLE KEYS */;
INSERT INTO `mcm_dead_conditions` VALUES
('conditions_db_guid_missing',1204701,52,190243,0,0,0,0),
('conditions_db_guid_missing',1127702,52,300335,0,0,0,0),
('conditions_db_guid_missing',1127701,52,300338,0,0,0,0),
('conditions_db_guid_missing',516,52,301271,724,566,301274,0),
('conditions_db_guid_missing',301312,52,301312,0,0,0,0),
('conditions_db_guid_missing',301313,52,301313,0,0,0,0),
('conditions_db_guid_missing',301314,52,301314,0,0,0,0),
('conditions_db_guid_missing',301315,52,301315,0,0,0,0),
('conditions_db_guid_missing',1678803,52,301774,0,0,0,0),
('conditions_db_guid_missing',15981,52,302449,302453,302462,302469,0),
('conditions_db_guid_missing',15982,52,302477,302489,0,0,0),
('conditions_quest_missing',7642,8,7670,0,0,0,0),
('conditions_dangling_link_1',10036002,50,30534,10036001,0,0,0),
('conditions_dangling_link_1',7643,-2,7641,7642,0,0,0),
('conditions_dangling_link_1',15983,-2,15981,15982,0,0,0);
/*!40000 ALTER TABLE `mcm_dead_conditions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

