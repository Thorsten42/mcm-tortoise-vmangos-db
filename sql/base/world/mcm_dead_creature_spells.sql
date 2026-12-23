-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_creature_spells`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_creature_spells`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_creature_spells` (
  `mcm_rule` varchar(48) DEFAULT NULL,
  `entry` int(11) unsigned NOT NULL DEFAULT 0,
  `name` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `spellId_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_1` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_1` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_1` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spellId_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_2` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_2` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_2` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spellId_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_3` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_3` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_3` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spellId_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_4` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_4` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_4` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spellId_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_5` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_5` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_5` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spellId_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_6` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_6` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_6` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_6` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spellId_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_7` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_7` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_7` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_7` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spellId_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `probability_8` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `castTarget_8` tinyint(2) unsigned NOT NULL DEFAULT 1,
  `targetParam1_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `targetParam2_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `castFlags_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMin_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayInitialMax_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMin_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `delayRepeatMax_8` smallint(5) unsigned NOT NULL DEFAULT 0,
  `scriptId_8` mediumint(8) unsigned NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_creature_spells` WRITE;
/*!40000 ALTER TABLE `mcm_dead_creature_spells` DISABLE KEYS */;
INSERT INTO `mcm_dead_creature_spells` VALUES
('gnomeregan_superseded_creature_spells',62110,'Gnomeregan - Caverndeep Reaver',7366,100,0,0,0,0,1,3,240,241,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62120,'Gnomeregan - Dark Iron Agent',11802,100,0,0,0,0,20,24,21,34,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62200,'Gnomeregan - Irradiated Horror',8211,100,1,0,0,0,15,19,9,21,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62260,'Gnomeregan - Mechano-Flamewalker',11970,100,0,0,0,0,10,18,14,25,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62270,'Gnomeregan - Mechano-Frostwalker',11264,100,0,0,0,0,17,17,21,34,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62280,'Gnomeregan - Dark Iron Ambassador',184,100,19,0,184,0,1,1,60,65,0,9053,100,1,0,0,8,1,2,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62290,'Gnomeregan - Crowd Pummeler 9-60',5568,100,0,0,0,0,9,22,16,33,0,8374,100,1,0,0,0,11,13,8,18,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62300,'Gnomeregan - Peacekeeper Security Suit',10730,100,4,0,0,0,8,24,18,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62320,'Gnomeregan - Arcane Nullifier X-21',10831,100,0,0,0,0,15,22,20,43,0,10832,100,0,0,0,0,17,32,24,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',62350,'Gnomeregan - Electrocutioner 6000',15605,100,4,0,0,0,15,26,10,27,0,11085,100,4,0,0,0,17,33,17,38,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',63290,'Gnomeregan - Irradiated Pillager',9770,100,0,0,0,0,0,0,2,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',63910,'Gnomeregan - Holdout Warrior',12555,100,1,0,0,256,0,0,11,15,0,0,100,1,0,0,0,0,0,0,0,0,0,100,1,0,0,0,0,0,0,0,0,0,100,1,0,0,0,0,0,0,0,0,0,100,1,0,0,0,0,0,0,0,0,0,100,1,0,0,0,0,0,0,0,0,0,100,1,0,0,0,0,0,0,0,0,0,100,1,0,0,0,0,0,0,0,0),
('gnomeregan_superseded_creature_spells',77380,'Gnomeregan - Burning Servant',10869,100,0,0,0,0,2,2,20,30,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `mcm_dead_creature_spells` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

