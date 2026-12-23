-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_creature_template`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_creature_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_creature_template` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `entry` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `patch` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'Content patch in which this exact version of the entry was added',
  `name` char(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '0',
  `subname` char(100) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `level_min` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `level_max` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `faction` smallint(5) unsigned NOT NULL DEFAULT 0,
  `npc_flags` int(10) unsigned NOT NULL DEFAULT 0,
  `gossip_menu_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_id1` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_id2` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_id3` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_id4` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `display_scale1` float NOT NULL DEFAULT 0,
  `display_scale2` float NOT NULL DEFAULT 0,
  `display_scale3` float NOT NULL DEFAULT 0,
  `display_scale4` float NOT NULL DEFAULT 0,
  `display_probability1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `display_probability2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `display_probability3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `display_probability4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `display_total_probability` smallint(5) unsigned NOT NULL DEFAULT 0,
  `mount_display_id` smallint(5) unsigned NOT NULL DEFAULT 0,
  `speed_walk` float NOT NULL DEFAULT 1 COMMENT 'Result of 2.5/2.5, most common value',
  `speed_run` float NOT NULL DEFAULT 1.14286 COMMENT 'Result of 8.0/7.0, most common value',
  `detection_range` float NOT NULL DEFAULT 18,
  `call_for_help_range` float NOT NULL DEFAULT 5,
  `leash_range` float NOT NULL DEFAULT 0,
  `type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `pet_family` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `rank` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `unit_class` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `xp_multiplier` float NOT NULL DEFAULT 1,
  `health_multiplier` double NOT NULL DEFAULT 1,
  `mana_multiplier` float NOT NULL DEFAULT 1,
  `armor_multiplier` float NOT NULL DEFAULT 1,
  `damage_multiplier` float NOT NULL DEFAULT 1,
  `damage_variance` float NOT NULL DEFAULT 0.14,
  `damage_school` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `base_attack_time` int(10) unsigned NOT NULL DEFAULT 2000,
  `ranged_attack_time` int(10) unsigned NOT NULL DEFAULT 2000,
  `holy_res` smallint(5) NOT NULL DEFAULT 0,
  `fire_res` smallint(5) NOT NULL DEFAULT 0,
  `nature_res` smallint(5) NOT NULL DEFAULT 0,
  `frost_res` smallint(5) NOT NULL DEFAULT 0,
  `shadow_res` smallint(5) NOT NULL DEFAULT 0,
  `arcane_res` smallint(5) NOT NULL DEFAULT 0,
  `trainer_type` bigint(20) NOT NULL DEFAULT 0,
  `trainer_spell` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `trainer_class` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `trainer_race` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `loot_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `pickpocket_loot_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `skinning_loot_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `gold_min` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `gold_max` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spell_list_id` int(11) unsigned NOT NULL DEFAULT 0,
  `pet_spell_list_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spawn_spell_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `totem_spell_id` smallint(5) unsigned NOT NULL DEFAULT 0 COMMENT 'Spell that will be used by totems.',
  `auras` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ai_name` char(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `movement_type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `inhabit_type` tinyint(3) unsigned NOT NULL DEFAULT 3,
  `civilian` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `racial_leader` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `equipment_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `trainer_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `vendor_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `mechanic_immune_mask` int(10) unsigned NOT NULL DEFAULT 0,
  `school_immune_mask` int(10) unsigned NOT NULL DEFAULT 0,
  `immunity_flags` int(10) unsigned NOT NULL DEFAULT 0,
  `static_flags1` int(10) unsigned NOT NULL DEFAULT 0,
  `static_flags2` int(10) unsigned NOT NULL DEFAULT 0,
  `flags_extra` int(10) unsigned NOT NULL DEFAULT 0,
  `script_name` char(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `unit_flags_residual` int(10) unsigned NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_creature_template` WRITE;
/*!40000 ALTER TABLE `mcm_dead_creature_template` DISABLE KEYS */;
INSERT INTO `mcm_dead_creature_template` VALUES
('creature_no_menu',51666,0,'Bray Harley','Innkeeper',30,30,1693,135,18983,5034,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,18,5,0,7,0,0,1,1,1.6806282997131348,1,1.034482717514038,0.9617817997932434,0.11578947305679321,0,1000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'EventAI',0,3,0,0,0,0,1500153,0,0,0,272629824,0,524298,'',0),
('creature_no_menu',62403,0,'Vohand Blundergate','Gunsmith',33,33,55,16391,62403,21010,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,18,5,0,7,0,0,1,1,1.2099099159240723,1,0.9516257047653198,1.0209710597991943,0.11538463830947876,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'EventAI',0,3,0,0,20699,0,0,0,0,0,268435456,0,0,'',0),
('creature_no_menu',62962,0,'Hellador Swiftluck','Survival Trainer',50,50,371,21,62962,18226,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,18,5,0,7,0,0,1,1,0.9625282287597656,1,0.45674386620521545,1.0555272102355957,0.12371132522821426,0,2000,2000,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'EventAI',0,3,0,0,62962,0,1500024,0,0,0,268435456,0,0,'',0),
('script_name_no_code_creature',9939,0,'Mr. Shang','GM Island Cat',1,1,35,0,0,9989,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1.428570032119751,18,5,0,1,0,0,1,1,1.6666666269302368,1,1,7.312672138214111,0.047619063407182693,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,NULL,'',0,3,0,0,0,0,0,0,0,0,268435456,0,2,'npc_kitten',0),
('script_name_no_code_creature',40020,0,'High Elf Orphan','',5,5,35,2,0,18003,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,18,5,0,7,0,0,1,1,0.686274528503418,1,0.19417475163936615,0.3658922016620636,0,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'',0,3,0,0,0,0,0,0,0,0,268435552,0,2,'npc_teslinah',0),
('script_name_no_code_creature',60670,0,'Captain James Darrowmont','',60,60,150,3,41094,4835,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,8,5,40,7,0,1,1,1,3.5674967765808105,1,0.4039238393306732,0.3229781687259674,0.1267605870962143,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'EventAI',0,1,0,0,3385,0,0,0,0,0,0,0,0,'npc_breanna_darrowmont',0),
('script_name_no_code_creature',60673,0,'Lady Ripper','',60,60,21,0,0,18498,0,0,0,1.5,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,20,5,40,6,0,0,1,1,3.5674967765808105,1,0.4039238393306732,0.8188179135322571,0.04444446042180061,0,480,480,50,0,0,0,50,25,0,0,0,0,0,0,0,503,2517,0,0,0,0,NULL,'EventAI',0,1,0,0,0,0,0,0,0,0,0,0,0,'npc_lady_ripper',0),
('script_name_no_code_creature',60674,0,'Dre\'gheor Frostshiv','',60,60,21,0,0,7919,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,20,5,0,6,0,1,1,1,6.956094264984131,1,1.0937680006027222,3.821150302886963,0.0714285746216774,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,503,2517,0,0,0,0,NULL,'EventAI',0,3,0,0,0,0,0,0,0,0,268435456,0,0,'npc_frostshiv',0),
('script_name_no_code_creature',60677,0,'Ranger-Captain Nasuna Dawnbringer','',60,60,231,2,0,18214,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,20,5,40,7,0,1,1,1,360.4194030761719,1,1.2668782472610474,0.013646965846419334,0.3333333432674408,0,2000,2000,0,0,0,0,0,0,0,0,0,0,2000101,0,0,139,187,108240,0,0,0,NULL,'EventAI',0,3,0,0,10824,0,0,0,0,0,268435456,0,0,'npc_nasuna',0),
('script_name_no_code_creature',61121,0,'Chieftain Icepaw','',45,45,35,3,41288,18740,0,0,0,1.5,0,0,0,1,0,0,0,1,0,1,1.1471400260925293,18,5,0,7,0,0,1,1,1.3198051452636719,1,1.0213643312454224,1.0814331769943237,0.0982658788561821,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,84,115,0,0,0,0,NULL,'EventAI',0,3,0,0,0,0,0,0,0,0,268435456,0,0,'npc_chieftain_icepaw',0),
('script_name_no_code_creature',80265,0,'Teslinah','',5,5,371,2,0,18003,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,18,5,0,7,0,0,1,1,0.686274528503418,1,0.19417475163936615,0.3658922016620636,0,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'',0,3,0,0,0,0,0,0,0,0,268435552,0,2,'npc_teslinah',0),
('script_name_no_code_creature',81033,0,'Naznik Sharpshear','Goblin\'s Plastic Surgeon',30,30,35,1,0,7192,0,0,0,0,0,0,0,1,0,0,0,1,0,1.0800000429153442,1.1428600549697876,18,5,0,7,0,0,1,1,1.8492146730422974,1,1.034482717514038,1.057960033416748,0.11578945815563202,0,1000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'EventAI',0,3,0,0,0,0,0,0,0,0,272629824,0,10,'npc_surgeon_go',0),
('script_name_no_code_creature',81264,0,'Shalandis Isle: Distance Trigger','',1,1,35,0,0,6908,0,0,0,0.20000000298023224,0,0,0,1,0,0,0,1,0,0.9100000262260437,1.1428600549697876,20,5,0,8,7,0,1,0,0.0238095223903656,1,0,4.875114440917969,0,0,2000,2200,0,15,15,15,15,15,0,0,0,0,0,0,0,0,0,0,0,0,0,NULL,'NullAI',0,4,0,0,0,0,0,2147483648,0,0,2163200,0,0,'npc_distance_trigger',0),
('script_name_no_code_creature',91003,0,'Chromie','',63,63,35,1,0,10008,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,20,5,0,2,0,3,2,1,37.006004333496094,18.48244285583496,1.1952054500579834,11.070701599121094,0.14068441092967987,0,2200,1500,0,0,0,0,0,0,0,0,0,0,0,0,0,33403,63403,0,0,0,0,NULL,'',0,1,0,0,10667,0,0,617299931,0,2,0,0,32769,'npc_chromie_dialogue',0),
('script_name_no_code_creature',2000090,0,'Tirion Fordring','',61,61,250,3,60900,9477,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,20,5,0,7,0,1,2,1,11,1,0.3848324418067932,4.550696849822998,0.48468849062919617,0,2000,2000,0,10,10,10,10,10,0,0,0,0,0,0,0,0,0,0,0,0,0,'17622','',0,3,0,0,1855,0,0,3167436667,0,0,268435456,0,0,'duplicate_tirion_fordring',0),
('script_name_no_code_creature',2000091,0,'Spirit of Alexandros Mograine','The Ashbringer',83,83,35,3,60901,18675,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,20,5,0,10,0,3,2,1,5232.6455078125,812.5953979492188,3.6448631286621094,163.66958618164062,0.159714013338089,0,1500,1700,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'17622','',0,3,0,0,0,0,0,3167436667,0,0,268435456,0,0,'npc_alexandros_mograine',0),
('script_name_zero_creature',61110,0,'Wrex Ozzlelight','Innkeeper',46,46,35,133,41280,7180,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,18,5,0,7,0,0,1,1,1.3746743202209473,1,1.0209327936172485,1.059683084487915,0.0982658788561821,0,2000,2000,0,0,0,0,0,0,0,0,0,0,0,0,0,87,119,0,0,0,0,NULL,'EventAI',0,3,0,0,20264,0,1500143,0,0,0,268435456,0,0,'0',0),
('script_name_zero_creature',61567,0,'Refrik','Hand of Corthan',40,40,14,2,0,18940,0,0,0,1,0,0,0,1,0,0,0,1,0,1,1.1428600549697876,18,5,0,6,0,0,1,1,1.3943569660186768,1,1.026123285293579,1.8347136974334717,0.08457352966070175,0,2000,2000,0,0,0,0,0,0,0,0,0,0,61567,0,0,29,147,0,0,0,0,'9617','EventAI',0,3,0,0,91933,0,0,0,0,0,268435456,0,0,'0',0);
/*!40000 ALTER TABLE `mcm_dead_creature_template` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

