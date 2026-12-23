-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_creature_ai_events`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_creature_ai_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_creature_ai_events` (
  `mcm_rule` varchar(48) DEFAULT NULL,
  `id` int(11) unsigned NOT NULL DEFAULT 0 COMMENT 'Identifier',
  `creature_id` int(11) unsigned NOT NULL DEFAULT 0 COMMENT 'Creature Template Identifier',
  `condition_id` mediumint(8) unsigned NOT NULL DEFAULT 0 COMMENT 'Condition id from conditions table',
  `event_type` tinyint(5) unsigned NOT NULL DEFAULT 0 COMMENT 'Event Type',
  `event_inverse_phase_mask` int(11) NOT NULL DEFAULT 0 COMMENT 'Mask which phases this event will not trigger in',
  `event_chance` int(10) unsigned NOT NULL DEFAULT 100,
  `event_flags` int(3) unsigned NOT NULL DEFAULT 0,
  `event_param1` int(11) NOT NULL DEFAULT 0,
  `event_param2` int(11) NOT NULL DEFAULT 0,
  `event_param3` int(11) NOT NULL DEFAULT 0,
  `event_param4` int(11) NOT NULL DEFAULT 0,
  `action1_script` int(11) unsigned NOT NULL DEFAULT 0,
  `action2_script` int(11) unsigned NOT NULL DEFAULT 0,
  `action3_script` int(11) unsigned NOT NULL DEFAULT 0,
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT 'Event Comment'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_creature_ai_events` WRITE;
/*!40000 ALTER TABLE `mcm_dead_creature_ai_events` DISABLE KEYS */;
INSERT INTO `mcm_dead_creature_ai_events` VALUES
('gnomeregan_superseded_creature_ai_events',620601,6206,0,4,0,100,0,0,0,0,0,620601,0,0,'Caverndeep Burrower - Set Phase 1 on Aggro'),
('gnomeregan_superseded_creature_ai_events',620602,6206,0,0,0,100,13,1100,4800,182900,184500,620602,0,0,'Caverndeep Burrower - Cast Defensive Stance'),
('gnomeregan_superseded_creature_ai_events',620603,6206,0,9,5,100,13,0,5,6100,9700,620603,0,0,'Caverndeep Burrower - Cast Sunder Armor (Phase 1)'),
('gnomeregan_superseded_creature_ai_events',620604,6206,0,24,5,100,1,7405,5,5000,5000,620604,0,0,'Caverndeep Burrower - Set Phase 2 on Target Max Sunder Armor Aura Stack (Phase 1)'),
('gnomeregan_superseded_creature_ai_events',620605,6206,0,28,3,100,1,7405,1,5000,5000,620605,0,0,'Caverndeep Burrower - Set Phase 1 on Target Missing Sunder Armor Aura Stack (Phase 2)'),
('gnomeregan_superseded_creature_ai_events',620606,6206,0,8,0,100,0,9798,-1,0,0,620606,0,0,'Caverndeep Burrower - Emote on Radiation Spellhit'),
('gnomeregan_superseded_creature_ai_events',620607,6206,0,2,0,100,4,15,0,0,0,620607,0,0,'Caverndeep Burrower - Flee at 15% HP'),
('gnomeregan_superseded_creature_ai_events',620608,6206,0,7,0,100,0,0,0,0,0,620608,0,0,'Caverndeep Burrower - Set Phase to 0 on Evade'),
('gnomeregan_superseded_creature_ai_events',620701,6207,0,9,0,100,12,0,5,0,0,620701,0,0,'Caverndeep Ambusher - Cast Backstab'),
('gnomeregan_superseded_creature_ai_events',620702,6207,0,8,0,100,0,9798,-1,0,0,620702,0,0,'Caverndeep Ambusher - Emote on Radiation Spellhit'),
('gnomeregan_superseded_creature_ai_events',621102,6211,0,9,0,100,13,0,5,1900,12100,621102,0,0,'Caverndeep Reaver - Cast Arcing Smash'),
('gnomeregan_superseded_creature_ai_events',621202,6212,0,8,0,100,0,9798,-1,0,0,621202,0,0,'Dark Iron Agent - Emote on Radiation Spellhit'),
('gnomeregan_superseded_creature_ai_events',621801,6218,0,11,0,100,0,0,0,0,0,621801,0,0,'Irradiated Slime - Cast Radiation Visual on Spawn'),
('gnomeregan_superseded_creature_ai_events',622301,6223,0,9,0,100,1,5,30,2000,2700,622301,0,0,'Leprous Defender - Cast Shoot and Set Ranged Weapon Model (Phase 1)'),
('gnomeregan_superseded_creature_ai_events',622302,6223,0,9,0,100,1,5,30,30000,45000,622302,0,0,'Leprous Defender - Cast Multi-Shot and Set Ranged Weapon Model (Phase 1)'),
('gnomeregan_superseded_creature_ai_events',622303,6223,0,9,0,100,1,0,5,0,0,622303,0,0,'Leprous Defender - Set Melee Weapon Model and Start Melee Below 5 Yards (Phase 1)'),
('gnomeregan_superseded_creature_ai_events',622304,6223,0,8,0,100,0,9798,-1,0,0,622304,0,0,'Leprous Defender - Emote on Radiation Spellhit'),
('gnomeregan_superseded_creature_ai_events',622305,6223,0,7,0,100,0,0,0,0,0,622305,0,0,'Leprous Defender - Set Phase 0 and Set Melee Weapon Model on Evade'),
('gnomeregan_superseded_creature_ai_events',622801,6228,0,4,0,100,0,0,0,0,0,622801,0,0,'Dark Iron Ambassador - Cast Summon Burning Servant'),
('gnomeregan_superseded_creature_ai_events',622802,6228,0,1,0,100,1,1000,1000,1800000,1800000,622802,0,0,'Dark Iron Ambassador - Cast Frost Armor on Spawn'),
('gnomeregan_superseded_creature_ai_events',623501,6235,0,4,0,100,0,0,0,0,0,623501,0,0,'Electrocutioner 6000 - Yell on Aggro'),
('gnomeregan_superseded_creature_ai_events',632901,6329,0,11,0,100,0,0,0,0,0,632901,0,0,'Irradiated Pillager - Cast Radiation Visual on Spawn'),
('gnomeregan_superseded_creature_ai_events',632902,6329,0,9,0,100,13,0,25,3600,7200,632902,0,0,'Irradiated Pillager - Cast Radiation Bolt'),
('gnomeregan_superseded_creature_ai_events',639101,6391,0,9,0,100,13,0,5,7000,10000,639101,0,0,'Holdout Warrior - Cast Strike'),
('gnomeregan_superseded_creature_ai_events',639103,6391,0,8,0,100,0,9798,-1,0,0,639103,0,0,'Holdout Warrior - Emote on Radiation Spellhit'),
('gnomeregan_superseded_creature_ai_events',639201,6392,0,1,0,100,1,20000,35000,30000,50000,639201,0,0,'Holdout Medic - Cast Heal OOC'),
('gnomeregan_superseded_creature_ai_events',639202,6392,0,1,0,100,1,1000,1000,1800000,1800000,639202,0,0,'Holdout Medic - Cast Power Word: Fortitude on Spawn'),
('gnomeregan_superseded_creature_ai_events',639203,6392,0,14,0,100,1,1000,40,12000,16000,639203,0,0,'Holdout Medic - Cast Renew on Friendlies'),
('gnomeregan_superseded_creature_ai_events',639204,6392,0,14,0,100,1,1500,40,14000,21000,639204,0,0,'Holdout Medic - Cast Heal on Friendlies'),
('gnomeregan_superseded_creature_ai_events',639205,6392,0,2,0,100,4,15,0,0,0,639205,0,0,'Holdout Medic - Flee at 15% HP'),
('gnomeregan_superseded_creature_ai_events',640701,6407,0,2,0,100,4,15,0,0,0,640701,0,0,'Holdout Technician - Flee at 15% HP'),
('gnomeregan_superseded_creature_ai_events',760301,7603,0,4,0,100,0,0,0,0,0,760301,0,0,'Leprous Assistant - Call for Help on Aggro'),
('gnomeregan_superseded_creature_ai_events',760302,7603,0,4,0,20,0,0,0,0,0,760302,0,0,'Leprous Assistant - Random Say on Aggro'),
('gnomeregan_superseded_creature_ai_events',760303,7603,0,8,0,100,0,9798,-1,0,0,760303,0,0,'Leprous Assistant - Emote on Radiation Spellhit'),
('gnomeregan_superseded_creature_ai_events',784901,7849,0,11,0,100,0,0,0,0,0,784901,0,0,'Mobile Alert System - Prevent Melee and Combat Movement on Spawn'),
('gnomeregan_superseded_creature_ai_events',784902,7849,0,0,0,100,0,0,0,0,0,784902,0,0,'Mobile Alert System - Yell Alert and Sound'),
('gnomeregan_superseded_creature_ai_events',784903,7849,0,0,0,100,0,2400,2400,0,0,784903,0,0,'Mobile Alert System - Yell Alert'),
('gnomeregan_superseded_creature_ai_events',784904,7849,0,0,0,100,0,4800,4800,0,0,784904,0,0,'Mobile Alert System - Yell Alert and Cast Flare'),
('gnomeregan_superseded_creature_ai_events',784905,7849,0,0,0,100,0,6800,6800,0,0,784905,0,0,'Mobile Alert System - Sound and Summon 2 Mechanized Sentry'),
('gnomeregan_superseded_creature_ai_events',791501,7915,0,9,0,100,12,0,5,0,0,791501,0,0,'Walking Bomb - Cast Walking Bomb Effect'),
('gnomeregan_superseded_creature_ai_events',799801,7998,230121,11,0,100,1,0,0,0,0,799801,0,0,'Blastmaster Emi Shortfuse - spawned: no gossip once Grubbis is down'),
('gnomeregan_superseded_creature_ai_events',799802,7998,901342,4,0,33,0,0,0,0,0,799802,0,0,'Blastmaster Emi Shortfuse - in a fight: a 1 in 3 chance of a line'),
('gnomeregan_superseded_creature_ai_events',799803,7998,901342,25,0,100,1,7361,0,0,0,799803,0,0,'Blastmaster Emi Shortfuse - Grubbis is dead: the finish'),
('gnomeregan_superseded_creature_ai_events',803501,8035,0,0,0,100,0,0,0,0,0,803501,0,0,'Dark Iron Land Mine - Text Emote on Spawn'),
('gnomeregan_superseded_creature_ai_events',803502,8035,0,0,0,100,0,5000,5000,0,0,803502,0,0,'Dark Iron Land Mine - Text Emote Countdown 1'),
('gnomeregan_superseded_creature_ai_events',803503,8035,0,0,0,100,0,10000,10000,0,0,803503,0,0,'Dark Iron Land Mine - Arm Mine'),
('gnomeregan_superseded_creature_ai_events',803504,8035,0,9,1,100,0,0,8,0,0,803504,0,0,'Dark Iron Land Mine - Cast Detonation and Despawn at 8 Yards'),
('gnomeregan_superseded_creature_ai_events',803505,8035,0,1,0,100,0,1000,1000,0,0,803509,0,0,'Dark Iron Land Mine - Despawn when Out of Combat'),
('gnomeregan_superseded_creature_ai_events',803507,8035,0,6,0,100,0,0,0,0,0,803507,0,0,'Dark Iron Land Mine - Despawn on Death'),
('gnomeregan_superseded_creature_ai_events',803508,8035,0,11,0,100,0,0,0,0,0,803508,0,0,'Dark Iron Land Mine - Prevent Rotation on Spawn'),
('gnomeregan_delete_creature_ai_events',623502,6235,0,9,0,100,13,0,30,14500,27400,623502,0,0,'Electrocutioner 6000 - Cast Megavolt'),
('gnomeregan_delete_creature_ai_events',622901,6229,0,9,0,100,13,0,5,17200,33400,622901,0,0,'Crowd Pummeler 9-60 - Cast Crowd Pummel'),
('gnomeregan_delete_creature_ai_events',780007,7800,230121,4,0,100,0,0,0,0,0,780007,0,0,'Mekgineer Thermaplugg - aggro: the yell, the slot, the door locked'),
('gnomeregan_delete_creature_ai_events',780008,7800,230121,0,268435454,100,9,17000,20000,17000,20000,780008,0,0,'Mekgineer Thermaplugg - Knock Away every 17-20 s'),
('gnomeregan_delete_creature_ai_events',780009,7800,230121,2,0,100,0,49,0,0,0,780009,0,0,'Mekgineer Thermaplugg - below 50 %: the second phase'),
('gnomeregan_delete_creature_ai_events',780010,7800,230121,0,268435453,100,9,1000,20000,12000,12000,780010,0,0,'Mekgineer Thermaplugg - the area Knock Away every 12 s (second phase)'),
('gnomeregan_delete_creature_ai_events',780011,7800,230121,0,268435454,100,9,10000,15000,12000,17000,780011,0,0,'Mekgineer Thermaplugg - Activate Bomb (the first phase)'),
('gnomeregan_delete_creature_ai_events',780012,7800,230121,0,268435453,100,9,1000,17000,6000,12000,780012,0,0,'Mekgineer Thermaplugg - Activate Bomb (the second phase)'),
('gnomeregan_delete_creature_ai_events',780016,7800,230121,0,0,100,1,10000,25000,10000,25000,780016,0,0,'Mekgineer Thermaplugg - bomb face 0: a bomb every 10-25 s while lit'),
('gnomeregan_delete_creature_ai_events',780017,7800,230121,0,0,100,1,10000,25000,10000,25000,780017,0,0,'Mekgineer Thermaplugg - bomb face 1: a bomb every 10-25 s while lit'),
('gnomeregan_delete_creature_ai_events',780018,7800,230121,0,0,100,1,10000,25000,10000,25000,780018,0,0,'Mekgineer Thermaplugg - bomb face 2: a bomb every 10-25 s while lit'),
('gnomeregan_delete_creature_ai_events',780019,7800,230121,0,0,100,1,10000,25000,10000,25000,780019,0,0,'Mekgineer Thermaplugg - bomb face 3: a bomb every 10-25 s while lit'),
('gnomeregan_delete_creature_ai_events',780020,7800,230121,0,0,100,1,10000,25000,10000,25000,780020,0,0,'Mekgineer Thermaplugg - bomb face 4: a bomb every 10-25 s while lit'),
('gnomeregan_delete_creature_ai_events',780021,7800,230121,0,0,100,1,10000,25000,10000,25000,780021,0,0,'Mekgineer Thermaplugg - bomb face 5: a bomb every 10-25 s while lit'),
('gnomeregan_delete_creature_ai_events',780013,7800,230121,5,0,100,1,0,0,1,0,780013,0,0,'Mekgineer Thermaplugg - a player killed: the yell'),
('gnomeregan_delete_creature_ai_events',780014,7800,230121,6,0,100,0,0,0,0,0,780014,0,0,'Mekgineer Thermaplugg - dead: the slot, the door, the faces'),
('gnomeregan_delete_creature_ai_events',780015,7800,230121,21,0,100,0,0,0,0,0,780015,0,0,'Mekgineer Thermaplugg - home again: the slot, the door, the faces, the bombs'),
('gnomeregan_delete_creature_ai_events',791502,7915,0,11,0,100,0,0,0,0,0,791502,0,0,'Walking bomb - prevent attack on spawn'),
('gnomeregan_delete_creature_ai_events',622601,6226,0,9,0,100,13,0,5,10900,20400,622601,0,0,'Mechano-Flamewalker - Cast Flame Spray'),
('gnomeregan_delete_creature_ai_events',622701,6227,0,9,0,100,13,0,30,26700,30700,622701,0,0,'Mechano-Frostwalker - Cast Hail Storm'),
('gnomeregan_delete_creature_ai_events',623001,6230,0,9,0,100,13,0,20,20500,25300,623001,0,0,'Peacekeeper Security Suit - Cast Net'),
('gnomeregan_delete_creature_ai_events',803509,8035,0,7,0,100,0,0,0,0,0,803509,0,0,'Dark Iron Land Mine - Despawn on Evade'),
('gnomeregan_delete_creature_ai_events',623401,6234,0,9,0,100,13,0,20,14500,19300,623401,0,0,'Mechanized Guardian - Cast Electrified Net'),
('gnomeregan_delete_creature_ai_events',620703,6207,0,2,0,100,4,15,0,0,0,620703,0,0,'Caverndeep Ambusher - Flee at 15% HP'),
('gnomeregan_delete_creature_ai_events',632904,6329,0,6,0,100,0,0,0,0,0,632904,0,0,'Irradiated Pillager - Emote and Cast Radiation on Death'),
('gnomeregan_delete_creature_ai_events',632905,6329,0,2,0,100,4,50,0,0,0,632905,0,0,'Irradiated Pillager - Cast Frenzy at 50% HP'),
('gnomeregan_delete_creature_ai_events',621103,6211,0,8,0,100,0,9798,-1,0,0,621103,0,0,'Caverndeep Reaver - Emote on Radiation Spellhit'),
('gnomeregan_delete_creature_ai_events',621104,6211,0,2,0,100,4,15,0,0,0,621104,0,0,'Caverndeep Reaver - Flee at 15% HP'),
('gnomeregan_delete_creature_ai_events',621802,6218,0,6,0,100,0,0,0,0,0,621802,0,0,'Irradiated Slime - Cast Radiation Cloud on Death'),
('gnomeregan_delete_creature_ai_events',621901,6219,0,9,0,100,13,0,5,11000,17000,621901,0,0,'Corrosive Lurker - Cast Corrosive Ooze'),
('gnomeregan_delete_creature_ai_events',622001,6220,0,11,0,100,0,0,0,0,0,622001,0,0,'Irradiated Horror - Cast Radiation Visual on Spawn'),
('gnomeregan_delete_creature_ai_events',784906,7849,0,0,0,100,0,7000,7000,0,0,784906,0,0,'Mobile Alert System - Enable Melee and Combat Movement and Flee'),
('gnomeregan_delete_creature_ai_events',639104,6391,0,2,0,100,4,15,0,0,0,639104,0,0,'Holdout Warrior - Flee at 15% HP');
/*!40000 ALTER TABLE `mcm_dead_creature_ai_events` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

