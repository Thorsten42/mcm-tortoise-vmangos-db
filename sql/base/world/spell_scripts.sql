-- mcm-tortoise-vmangos-db: converted world, table `spell_scripts`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `spell_scripts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spell_scripts` (
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `delay` int(10) unsigned NOT NULL DEFAULT 0,
  `priority` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `command` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `datalong` int(10) unsigned NOT NULL DEFAULT 0,
  `datalong2` int(10) unsigned NOT NULL DEFAULT 0,
  `datalong3` int(10) unsigned NOT NULL DEFAULT 0,
  `datalong4` int(10) unsigned NOT NULL DEFAULT 0,
  `target_param1` int(10) unsigned NOT NULL DEFAULT 0,
  `target_param2` int(10) unsigned NOT NULL DEFAULT 0,
  `target_type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `data_flags` smallint(5) unsigned NOT NULL DEFAULT 0,
  `dataint` int(11) NOT NULL DEFAULT 0,
  `dataint2` int(11) NOT NULL DEFAULT 0,
  `dataint3` int(11) NOT NULL DEFAULT 0,
  `dataint4` int(11) NOT NULL DEFAULT 0,
  `x` float NOT NULL DEFAULT 0,
  `y` float NOT NULL DEFAULT 0,
  `z` float NOT NULL DEFAULT 0,
  `o` float NOT NULL DEFAULT 0,
  `condition_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `comments` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `spell_scripts` WRITE;
/*!40000 ALTER TABLE `spell_scripts` DISABLE KEYS */;
INSERT INTO `spell_scripts` VALUES
(5784,0,0,15,31725,6,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,'Summon Felsteed - Cast Spell Summon Nightmare'),
(9055,0,0,9,3996126,30,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Spawn Bolt Charged Bramble pour quÃªte Mage 1948'),
(9439,0,0,39,9420010,0,0,0,0,0,0,1,100,0,0,0,0,0,0,0,9420014,'Trapped Bear - a player captures the bear (npc_rabid_thistle_bear)'),
(11513,0,0,17,9284,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Create object: Full Leaden Collection Phial'),
(13819,0,0,15,31726,6,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,'Summon Warhorse - Cast Spell Summon Holy Mount Visual'),
(14250,0,0,39,9420020,0,0,0,0,0,0,1,100,0,0,0,0,0,0,0,9420013,'Capture Grark - Grark at 25 % or less submits (npc_grark_lorkrub)'),
(15702,0,0,18,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,'Empty Pure Sample Jar - Despawn Creature'),
(15792,1,0,0,2,0,0,0,0,0,0,0,5614,0,0,0,0,0,0,0,0,'Summon Blackhand Veteran: Say Emote Text'),
(15794,1,0,0,2,0,0,0,0,0,0,0,5612,0,0,0,0,0,0,0,0,'Summon Blackhand Dreadweaver: Say Emote Text'),
(18987,1,0,10,14495,3600000,0,0,0,0,0,0,0,0,-1,1,1446.800048828125,-3694.27001953125,76.59660339355469,0.4015029966831207,0,'Summon Darrowshire Trigger'),
(19250,0,0,32,11000085,0,1,0,0,0,0,2,0,0,0,0,0,0,0,0,0,'compound at a mark - the script ends when the caster is not a player: condition 85 read on the caster (eastern_plaguelands.cpp:1766)'),
(19250,0,1,8,12247,0,2,0,12247,8,10,272,0,0,0,0,0,0,0,0,0,'compound at a mark - kill credit 12247 to the caster with the structure as its guid (eastern_plaguelands.cpp:1768-1770)'),
(19250,0,2,48,100,1,0,0,12247,8,10,278,0,0,0,0,0,0,0,0,0,'compound at a mark - that structure takes all its health as damage from itself (eastern_plaguelands.cpp:1768, 1771)'),
(19250,0,3,81,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'compound at a mark - the mark goes to GO_JUST_DEACTIVATED, off every screen at once (eastern_plaguelands.cpp:1774)'),
(19938,0,0,8,10556,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,9420012,'Awaken Peon - kill credit for a sleeping Lazy Peon (LazyPeons)'),
(20479,1,0,15,7,0,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,'Cast Spell suicide delay 1 sec'),
(22539,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22539,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22563,0,0,6,30,0,0,0,0,0,0,1,0,0,0,0,-1338,-293,91.0999984741211,0.09000000357627869,0,'Fix TP: ALTERAC HORDE'),
(22564,0,0,6,30,0,0,0,0,0,0,1,0,0,0,0,632,-47,43,3.6600000858306885,0,'Fix TP: ALTERAC ALLY'),
(22972,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22972,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22975,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22975,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22976,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22976,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22977,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22977,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22978,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22978,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22979,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22979,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22980,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22980,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22981,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22981,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22982,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22982,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22983,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22983,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22984,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22984,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(22985,0,0,32,469700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - Onyxia Scale Cloak 22683 protects: no burn'),
(22985,0,1,15,22682,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Shadow Flame - the burn 22682 on the target (every script effect, as the module)'),
(23161,0,0,15,31725,6,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,'Summon Dreadsteed - Cast Spell Summon Nightmare'),
(23214,0,0,15,31726,6,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,'Summon Charger - Cast Spell Summon Holy Mount Visual'),
(23424,0,0,39,9315001,9315002,9315003,9315004,0,0,0,16,25,25,25,25,0,0,0,0,0,'Corrupted Totems - one of four totem spells, a quarter each (spell_nefarian_corrupted_totems)'),
(24236,0,0,15,20548,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cast Root self (dure 3 sec)'),
(24236,3,0,15,15589,0,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,'Cast Whirlwind (Mandokir)'),
(24935,0,0,15,24934,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cast Summon RC Tank'),
(24935,2,0,15,24936,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cast RC Tank Control'),
(25813,0,0,10,15491,600000,0,0,0,0,0,1,0,5501250,-1,1,7881.72021484375,-2651.22998046875,493.2900085449219,0.4000000059604645,9420015,'Conjure Rift - Eranikus, Tyrant of the Dream (npc_keeper_remulos)'),
(26393,0,0,15,26394,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,0,'Elune\'s Blessing: Target - Cast Elune\'s BLessing (quest credit)'),
(26469,0,0,15,26045,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Summon Snowman'),
(26528,0,0,15,26529,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Summon Reindeer'),
(26532,0,0,15,26533,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Summon Green Helper'),
(26541,0,0,15,26536,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Summon Red Helper'),
(29126,0,0,15,29099,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,11000002,'Cleansing Flames - Create Flame of Darnassus'),
(29129,0,0,7,41110,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Arena Mark of Honor (Winner) - Complete Quest Victory in Blood Ring'),
(29135,0,0,15,29102,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,11000002,'Cleansing Flames - Create Flame of Ironforge'),
(29136,0,0,15,29130,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,11000003,'Cleansing Flames - Create Flame of Orgrimmar'),
(29137,0,0,15,29101,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,11000002,'Cleansing Flames - Create Flame of Stormwind'),
(29138,0,0,15,29132,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,11000003,'Cleansing Flames - Create Flame of Thunder Bluff'),
(29139,0,0,15,29133,0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,11000003,'Cleansing Flames - Create Flame of Undercity'),
(29201,0,0,15,29194,6,0,0,0,0,0,16,0,0,0,0,0,0,0,0,9315005,'Corrupted Mind - Loatheb casts 29194 on a priest or a druid (spell_loatheb_corrupted_mind)'),
(29201,0,1,15,29196,6,0,0,0,0,0,16,0,0,0,0,0,0,0,0,9315006,'Corrupted Mind - Loatheb casts 29196 on a paladin (spell_loatheb_corrupted_mind)'),
(29201,0,2,15,29198,6,0,0,0,0,0,16,0,0,0,0,0,0,0,0,9315007,'Corrupted Mind - Loatheb casts 29198 on a shaman (spell_loatheb_corrupted_mind)'),
(51083,0,0,61,9262001,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Flock of Ravens - the cast\'s counter, map event 9262001 for 5 s (spell_flock_of_ravens)'),
(51083,0,1,68,9262030,3,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,'Flock of Ravens - every player within 100 yd (spell_flock_of_ravens)'),
(51086,0,0,39,9262020,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,9262001,'Lunar Shift - the target has the Blue Moon: Blue to Red (spell_lunar_shift)'),
(51086,0,1,39,9262021,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,9262002,'Lunar Shift - the target has the Red Moon: Red to Blue (spell_lunar_shift)'),
(51185,0,0,39,9262001,9262002,9262003,0,0,0,0,0,33,33,34,0,0,0,0,0,0,'Ley-Line Disturbance - a pair of Affinities, a third each (spell_ley_line_disturbance)'),
(51199,0,0,74,22805,0,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,'Form Rift Elemental - the caster marks itself (spell_form_rift_elemental)'),
(51199,0,1,39,9262040,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,9262009,'Form Rift Elemental - the target is not the caster: the fusion (spell_form_rift_elemental)'),
(51199,0,2,14,22805,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Form Rift Elemental - the mark off (spell_form_rift_elemental)'),
(51203,0,0,48,6000,0,0,0,0,0,0,5,4,0,0,0,0,0,0,0,9262007,'Overflowing Hatred - 6000 damage unless the victim is Sanv Tas\'dal or a Rift Elemental (spell_overflowing_hatred)'),
(51205,0,0,48,12000,0,0,0,0,0,0,5,64,0,0,0,0,0,0,0,9262006,'Rift Feedback - 12000 damage unless the victim is Sanv Tas\'dal or has Curse of the Rift (spell_rift_feedback)'),
(51216,0,0,71,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,'Redemption - the dead Pawn stands up where it lies (spell_restore_creature_to_life)'),
(51961,0,0,58,51949,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Temporal Convergence'),
(51961,0,0,58,51950,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Temporal Convergence'),
(51961,0,0,58,51951,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Temporal Convergence'),
(51961,0,0,58,51952,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Temporal Convergence'),
(51961,0,0,58,51953,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Temporal Convergence'),
(51961,0,0,58,51954,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Temporal Convergence'),
(52500,0,0,58,51991,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Flash Freeze - Remove Icicles Rank 2 cooldown'),
(52500,0,0,58,51995,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Flash Freeze - Remove Icicles Rank 3 cooldown'),
(52500,0,0,58,51997,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Flash Freeze - Remove Icicles Rank 4 cooldown'),
(52500,0,0,58,52516,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Flash Freeze - Remove Icicles Rank 1 cooldown'),
(52713,0,0,14,52712,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,9420011,'Dragonfire Bomb - removes Skardyn Darkshield from Thromrar Darkflame (npc_thromrar_darkflame)');
/*!40000 ALTER TABLE `spell_scripts` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

