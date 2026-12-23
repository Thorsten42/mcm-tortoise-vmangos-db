-- mcm-tortoise-vmangos-db: converted world, table `spell_damage_falloff`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `spell_damage_falloff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spell_damage_falloff` (
  `spell_id` int(10) unsigned NOT NULL COMMENT 'spell_template.entry',
  `eff_index` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'the school damage effect (0-2) the falloff applies to',
  `add_max` float NOT NULL DEFAULT 0 COMMENT 'the most the falloff adds to the effect''s damage, at full_until_yd or nearer',
  `full_until_yd` float NOT NULL DEFAULT 0 COMMENT 'yards up to which add_max is added whole',
  `per_yd` float NOT NULL DEFAULT 0 COMMENT 'points taken off the addition per yard beyond full_until_yd, down to 0',
  `skip_caster` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '1 the caster itself takes 0 from this effect',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`,`eff_index`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise spell damage falloff; read by mod-spell-tw-tables (core SpellModMgr)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `spell_damage_falloff` WRITE;
/*!40000 ALTER TABLE `spell_damage_falloff` DISABLE KEYS */;
INSERT INTO `spell_damage_falloff` VALUES
(51099,0,7000,1,69.69696807861328,1,'Arcane Bomb: spell_arcane_bomb of mod-upper-karazhan-halls as a row');
/*!40000 ALTER TABLE `spell_damage_falloff` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

