-- mcm-tortoise-vmangos-db: converted world, table `instance_hook_script`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `instance_hook_script`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `instance_hook_script` (
  `map` int(10) unsigned NOT NULL COMMENT 'map_template.entry, a dungeon or raid',
  `event` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '0 creature create (source and target the creature), 1 creature death (source the creature, target its killer), 2 custom spell cast (source the caster, target the target), 3 player death (source and target the dead player; entry 0)',
  `entry` int(10) unsigned NOT NULL COMMENT 'creature_template.entry (events 0 and 1), spell_template.entry (event 2) or 0 (event 3)',
  `script_id` int(10) unsigned NOT NULL COMMENT 'generic_scripts.id',
  `condition_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the target, the map and the source; 0 always',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`map`,`event`,`entry`,`script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Generic script rows started by an instance hook, where no instance script is loaded for the map';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `instance_hook_script` WRITE;
/*!40000 ALTER TABLE `instance_hook_script` DISABLE KEYS */;
INSERT INTO `instance_hook_script` VALUES
(47,0,4625,4700101,0,'Death\'s Head Ward Keeper - created: counted, as OnCreatureCreate'),
(48,1,12876,4800108,0,'Baron Aquanis: dead -> slot 12 = 3 (OnCreatureDeath; the rows\' store only)'),
(109,0,5709,1090035,229237,'Shade of Eranikus - created before Jammal\'an is dead: asleep'),
(109,0,5720,1090036,229237,'Weaver - created before Jammal\'an is dead: hidden'),
(109,0,5721,1090036,229237,'Dreamscythe - created before Jammal\'an is dead: hidden'),
(109,0,8580,1090034,230064,'Atal\'alarion - created before the sixth statue: hidden'),
(109,1,5710,1090038,0,'Jammal\'an - dead: Eranikus wakes to selectable, the dragons come'),
(109,1,5712,1090037,109060,'Zolo - dead: the barrier and the yell once all six are dead'),
(109,1,5713,1090037,109060,'Gasher - dead: the barrier and the yell once all six are dead'),
(109,1,5714,1090037,109060,'Loro - dead: the barrier and the yell once all six are dead'),
(109,1,5715,1090037,109060,'Hukku - dead: the barrier and the yell once all six are dead'),
(109,1,5716,1090037,109060,'Zul\'Lor - dead: the barrier and the yell once all six are dead'),
(109,1,5717,1090037,109060,'Mijan - dead: the barrier and the yell once all six are dead'),
(230,0,8893,2300064,10070024,'Arena crowd (8893) - created with the Ring done: neutral'),
(230,0,8894,2300064,10070024,'Arena crowd (8894) - created with the Ring done: neutral'),
(230,0,8895,2300064,10070024,'Arena crowd (8895) - created with the Ring done: neutral'),
(230,0,8896,2300064,10070024,'Arena crowd (8896) - created with the Ring done: neutral'),
(230,0,8902,2300064,10070024,'Arena crowd (8902) - created with the Ring done: neutral'),
(230,0,8904,2300064,10070024,'Arena crowd (8904) - created with the Ring done: neutral'),
(230,0,8916,2300064,10070024,'Arena crowd (8916) - created with the Ring done: neutral'),
(230,0,9545,2300059,230217,'Grim Patron - created with Plugger done: hostile, standing'),
(230,0,9547,2300059,230217,'Guzzling Patron - created with Plugger done: hostile, standing'),
(230,0,9554,2300059,230217,'Hammered Patron - created with Plugger done: hostile, standing'),
(230,1,8904,2300063,0,'Shadowforge Senator - dead: the Emperor yells, once in 45 s'),
(230,2,27517,2300133,230242,'Summon Thelrin DND: the challenge, once per instance (Q4)'),
(249,4,176510,2490229,0,'Onyxian whelp spawner: a whelp at the egg'),
(309,0,11347,3091002,469110,'creature 11347 created with slot 8 done: gone for a week (instance_zulgurub OnCreatureCreate)'),
(309,0,14507,3091002,532003,'creature 14507 created with slot 3 done: gone for a week (instance_zulgurub OnCreatureCreate)'),
(309,0,14510,3091002,33003,'creature 14510 created with slot 4 done: gone for a week (instance_zulgurub OnCreatureCreate)'),
(309,0,14515,3091002,532001,'creature 14515 created with slot 1 done: gone for a week (instance_zulgurub OnCreatureCreate)'),
(309,0,14599,3091002,230040,'creature 14599 created with slot 6 done: gone for a week (instance_zulgurub OnCreatureCreate)'),
(309,0,14834,3091002,229243,'creature 14834 created with slot 9 done: gone for a week (instance_zulgurub OnCreatureCreate)'),
(409,5,0,4099001,0,'the lab marks Sulfuron done (.lab instance done 0): the boss and his adds gone, his rune doused'),
(409,5,1,4099002,0,'the lab marks Geddon done (.lab instance done 1): the boss and his adds gone, his rune doused'),
(409,5,2,4099003,0,'the lab marks Shazzrah done (.lab instance done 2): the boss and his adds gone, his rune doused'),
(409,5,3,4099004,0,'the lab marks Golemagg done (.lab instance done 3): the boss and his adds gone, his rune doused'),
(409,5,4,4099005,0,'the lab marks Garr done (.lab instance done 4): the boss and his adds gone, his rune doused'),
(409,5,5,4099006,0,'the lab marks Magmadar done (.lab instance done 5): the boss and his adds gone, his rune doused'),
(409,5,6,4099007,0,'the lab marks Gehennas done (.lab instance done 6): the boss and his adds gone, his rune doused'),
(409,5,7,4099008,0,'the lab marks Lucifron done (.lab instance done 7): the boss and his adds gone'),
(409,5,8,4099009,0,'the lab marks Majordomo done (.lab instance done 8): the boss and his adds gone'),
(409,5,9,4099010,0,'the lab marks Ragnaros done (.lab instance done 9): the boss and his adds gone'),
(409,5,23,4099023,0,'the lab calls Majordomo Executus (.lab instance done 23, as the last rune does)'),
(469,0,12458,4690286,10469521,'a Blackwing Taskmaster created with the three drakes done: gone for a week (inst:400-415; it runs a core script, no EventAI)'),
(469,3,0,4690168,43001,'a player dies in Blackwing Lair: the red-marked or mutated one heals Chromaggus (chrom:375-409)'),
(469,5,0,4789001,0,'the lab marks Razorgore done (.lab instance done 0): his doors, the six bosses, the eggs and the room gone'),
(469,5,6,4789011,0,'the lab marks Chromaggus done (.lab instance done 6): his doors open, slot 6 DONE for Lord Victor\'s gossip'),
(532,0,61204,6120433,532007,'Dark Rider Champion - created with slot 5 done and 1 not: Lord Blackwald II back'),
(533,0,16142,5335007,533946,'Bile Sludge created with more than 20 within 50 yd: gone at once (module off; instance_naxxramas.cpp:398-406)'),
(533,0,16145,5337002,0,'Deathknight Captain created once Gothik is done (slot 7): gone for a week (module off; instance_naxxramas.cpp:725-748)'),
(533,0,16163,5337002,0,'Deathknight Cavalier created once Gothik is done (slot 7): gone for a week (module off; instance_naxxramas.cpp:725-748)'),
(533,0,16164,5337002,533159,'Shade of Naxxramas guid 88470 created once Gothik is done (slot 7): gone for a week (module off; instance_naxxramas.cpp:725-748)'),
(533,0,16165,5337002,0,'Necro Knight created once Gothik is done (slot 7): gone for a week (module off; instance_naxxramas.cpp:725-748)'),
(533,0,16194,5337002,0,'Unholy Axe created once Gothik is done (slot 7): gone for a week (module off; instance_naxxramas.cpp:725-748)'),
(533,0,16215,5337002,0,'Unholy Staff created once Gothik is done (slot 7): gone for a week (module off; instance_naxxramas.cpp:725-748)'),
(533,0,16216,5337002,0,'Unholy Swords created once Gothik is done (slot 7): gone for a week (module off; instance_naxxramas.cpp:725-748)'),
(533,1,16024,5330389,0,'Embalming Slime died: gone 30 s on (module off)'),
(533,1,16034,5330388,0,'Plague Beast died: gone 10 s on (module off)'),
(533,1,16036,5330388,0,'Frenzied Bat died: gone 10 s on (module off)'),
(533,1,16037,5330388,0,'Plagued Bat died: gone 10 s on (module off)'),
(533,1,16297,5330388,0,'Mutated Grub died: gone 10 s on (module off)'),
(533,1,16385,5330390,0,'Lightning Totem died: gone 0 s on (module off)'),
(533,1,16998,5330387,0,'Mr. Bigglesworth died: Kel\'Thuzad\'s curse 1 s on, unless he is done (module off)'),
(533,3,0,5330201,822002,'Naxxramas - a player died in Anub\'Rekhan\'s fight: five Corpse Scarabs');
/*!40000 ALTER TABLE `instance_hook_script` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

