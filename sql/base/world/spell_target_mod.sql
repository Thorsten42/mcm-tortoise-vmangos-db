-- mcm-tortoise-vmangos-db: converted world, table `spell_target_mod`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `spell_target_mod`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spell_target_mod` (
  `spell_id` int(10) unsigned NOT NULL,
  `eff_index` tinyint(3) unsigned NOT NULL,
  `radius` float NOT NULL DEFAULT 0 COMMENT 'yards, 0 = keep the spell''s own',
  `radius_aura` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'a spell id: the radius grows with that aura on the caster',
  `radius_from` float NOT NULL DEFAULT 0 COMMENT 'yards at the start of radius_aura',
  `radius_to` float NOT NULL DEFAULT 0 COMMENT 'yards at the end of radius_aura',
  `targets_min` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '0 with targets_max 0 = keep',
  `targets_max` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'the cap is urand(targets_min, targets_max)',
  `zero_condition` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'a conditions entry (source 14): passes = the unit takes 0 damage from this effect',
  PRIMARY KEY (`spell_id`,`eff_index`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise spell target mods (Tortoise repo; empty); read by the Tortoise core';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `spell_target_mod` WRITE;
/*!40000 ALTER TABLE `spell_target_mod` DISABLE KEYS */;
/*!40000 ALTER TABLE `spell_target_mod` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

