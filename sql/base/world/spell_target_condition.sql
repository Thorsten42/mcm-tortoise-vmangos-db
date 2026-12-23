-- mcm-tortoise-vmangos-db: converted world, table `spell_target_condition`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `spell_target_condition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spell_target_condition` (
  `spell_id` int(10) unsigned NOT NULL COMMENT 'spell_template.entry',
  `eff_index` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'the spell effect (0-2) the filter applies to; a spell with two effects that both need it has two rows',
  `condition_id` int(10) unsigned NOT NULL COMMENT 'conditions.condition_entry; a unit that does not meet it is not a target of that effect',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`,`eff_index`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise spell target conditions; read by mod-spell-tw-tables (core Spell.cpp)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `spell_target_condition` WRITE;
/*!40000 ALTER TABLE `spell_target_condition` DISABLE KEYS */;
INSERT INTO `spell_target_condition` VALUES
(11362,0,4900002,'Transpolyporter - only a player holding item 9173 (go_transpolyporter)'),
(11409,0,4900002,'Transpolyporter - only a player holding item 9173 (go_transpolyporter)'),
(27831,0,7019002,'Shadow Bolt Volley: only a unit with Shadow Mark 27825 (spell_unrelenting_rider_shadow_bolt_volley)'),
(29484,0,7019007,'Web Spray: not on a unit with Petrification 17624 or Web Wrap 28622 (spell_maexxna_web_spray), effect 0'),
(29484,1,7019007,'Web Spray: not on a unit with Petrification 17624 or Web Wrap 28622 (spell_maexxna_web_spray), effect 1');
/*!40000 ALTER TABLE `spell_target_condition` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

