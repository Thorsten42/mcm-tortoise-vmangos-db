-- mcm-tortoise-vmangos-db: converted world, table `quest_relation_condition`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `quest_relation_condition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quest_relation_condition` (
  `giver_type` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '0 creature (creature_questrelation), 1 gameobject (gameobject_questrelation)',
  `giver_entry` mediumint(8) unsigned NOT NULL DEFAULT 0 COMMENT 'creature_template.entry or gameobject_template.entry, by giver_type',
  `quest` mediumint(8) unsigned NOT NULL DEFAULT 0 COMMENT 'quest_template.entry; the giver must start it (a row of its questrelation table)',
  `condition_id` mediumint(8) unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, asked of the player (target) with the giver as the source; when it fails the quest is left out of the giver''s quest menu',
  PRIMARY KEY (`giver_type`,`giver_entry`,`quest`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise quest relation conditions (Tortoise repo); read by the Tortoise core, no vmangos reader';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `quest_relation_condition` WRITE;
/*!40000 ALTER TABLE `quest_relation_condition` DISABLE KEYS */;
INSERT INTO `quest_relation_condition` VALUES
(0,4507,50316,5502934),
(0,15612,8732,5501897);
/*!40000 ALTER TABLE `quest_relation_condition` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

