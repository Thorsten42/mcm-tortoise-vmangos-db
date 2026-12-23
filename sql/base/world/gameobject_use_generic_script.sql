-- mcm-tortoise-vmangos-db: converted world, table `gameobject_use_generic_script`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `gameobject_use_generic_script`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gameobject_use_generic_script` (
  `entry` int(10) unsigned NOT NULL COMMENT 'gameobject_template.entry',
  `script_id` int(10) unsigned NOT NULL COMMENT 'generic_scripts.id, started with the object as source and the user as target',
  `condition_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the user (target), the map and the object (source); 0 always',
  `flags` int(10) unsigned NOT NULL DEFAULT 0 COMMENT '0x1 USE_HANDLED: the use ends here, no default handling of the type; 0x2 USE_HANDLED_IF_MET: the same, only when the condition passed; 0x4 USE_GATE: the use stops when the condition fails, needs a condition_id, not with 0x1 or 0x2; 0x8 ON_RESPAWN: not a use row; the script runs when an object of the entry respawns (its timer ran out and it is back on the map; not at the first spawn on a grid load), the object source and target; not with 0x1, 0x2 or 0x4; 0x10 ON_SUMMON: not a use row; the script runs when a spell summons an object of the entry (trans door, summon object slots and wild), the object source and the summoning unit the target, the condition read the same way; not with 0x1, 0x2, 0x4 or 0x8',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`entry`,`script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise gameobject use scripts (Tortoise repo); read by the Tortoise core, no vmangos reader';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `gameobject_use_generic_script` WRITE;
/*!40000 ALTER TABLE `gameobject_use_generic_script` DISABLE KEYS */;
INSERT INTO `gameobject_use_generic_script` VALUES
(17155,3600102,43001,2,'Defias Gunpowder: the use is the rows\' (GOHello returns true)'),
(21118,4800101,10048003,2,'Fire of Aku\'mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)'),
(21119,4800101,10048003,2,'Fire of Aku\'mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)'),
(21120,4800101,10048003,2,'Fire of Aku\'mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)'),
(21121,4800101,10048003,2,'Fire of Aku\'mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)'),
(101833,3600103,10036008,2,'Iron Clad Door lever: nothing while the door is not closed (GOHello)'),
(104593,10459301,10459304,2,'Mausoleum Trigger: on quest 1819 with the door near, the trigger goes active and the door loses its interact condition, the use ends there'),
(141812,14181201,230121,0,'Stone of Binding for Razelikh: Fel Curse on the servant while no script holds the stone, the goober use goes on'),
(141857,14185701,230121,0,'Stone of Binding for Grol: Fel Curse on the servant while no script holds the stone, the goober use goes on'),
(141858,14185801,230121,0,'Stone of Binding for Allistarj: Fel Curse on the servant while no script holds the stone, the goober use goes on'),
(141859,14185901,230121,0,'Stone of Binding for Sevine: Fel Curse on the servant while no script holds the stone, the goober use goes on'),
(142172,0,4900002,4,'Transpolyporter - only a player holding item 9173 uses it (go_transpolyporter)'),
(142176,0,4900002,4,'Transpolyporter - only a player holding item 9173 uses it (go_transpolyporter)'),
(142189,5500079,230121,2,'Inconspicuous Landmark - the pirates of 2882, the 10 minute lock'),
(148830,1090040,10109000,2,'Atal\'ai Statue S (148830): used while the statues are open and no go_atalai_light: the order, the light or a trap'),
(148831,1090041,10109000,2,'Atal\'ai Statue N (148831): used while the statues are open and no go_atalai_light: the order, the light or a trap'),
(148832,1090042,10109000,2,'Atal\'ai Statue SW (148832): used while the statues are open and no go_atalai_light: the order, the light or a trap'),
(148833,1090043,10109000,2,'Atal\'ai Statue SE (148833): used while the statues are open and no go_atalai_light: the order, the light or a trap'),
(148834,1090044,10109000,2,'Atal\'ai Statue NW (148834): used while the statues are open and no go_atalai_light: the order, the light or a trap'),
(148835,1090045,10109000,2,'Atal\'ai Statue NE (148835): used while the statues are open and no go_atalai_light: the order, the light or a trap'),
(164885,3610001,230121,8,'Corrupted plant 164885 - its respawn: the cleansed 164881 goes (go_corrupted_plant UpdateAI)'),
(164886,3610005,230121,8,'Corrupted plant 164886 - its respawn: the cleansed 164882 goes (go_corrupted_plant UpdateAI)'),
(164887,3610020,230121,8,'Corrupted plant 164887 - its respawn: the cleansed 164884 goes (go_corrupted_plant UpdateAI)'),
(164888,3610014,230121,8,'Corrupted plant 164888 - its respawn: the cleansed 164883 goes (go_corrupted_plant UpdateAI)'),
(171939,3610006,230121,8,'Corrupted plant 171939 - its respawn: the cleansed 171940 goes (go_corrupted_plant UpdateAI)'),
(171942,3610007,230121,8,'Corrupted plant 171942 - its respawn: the cleansed 171943 goes (go_corrupted_plant UpdateAI)'),
(173284,3610015,230121,8,'Corrupted plant 173284 - its respawn: the cleansed 174622 goes (go_corrupted_plant UpdateAI)'),
(173324,3610002,230121,8,'Corrupted plant 173324 - its respawn: the cleansed 173325 goes (go_corrupted_plant UpdateAI)'),
(173327,3610021,230121,8,'Corrupted plant 173327 - its respawn: the cleansed 173326 goes (go_corrupted_plant UpdateAI)'),
(174594,3610008,230121,8,'Corrupted plant 174594 - its respawn: the cleansed 174612 goes (go_corrupted_plant UpdateAI)'),
(174595,3610009,230121,8,'Corrupted plant 174595 - its respawn: the cleansed 174613 goes (go_corrupted_plant UpdateAI)'),
(174596,3610010,230121,8,'Corrupted plant 174596 - its respawn: the cleansed 174614 goes (go_corrupted_plant UpdateAI)'),
(174598,3610011,230121,8,'Corrupted plant 174598 - its respawn: the cleansed 174615 goes (go_corrupted_plant UpdateAI)'),
(174599,3610022,230121,8,'Corrupted plant 174599 - its respawn: the cleansed 174616 goes (go_corrupted_plant UpdateAI)'),
(174600,3610023,230121,8,'Corrupted plant 174600 - its respawn: the cleansed 174617 goes (go_corrupted_plant UpdateAI)'),
(174601,3610024,230121,8,'Corrupted plant 174601 - its respawn: the cleansed 174618 goes (go_corrupted_plant UpdateAI)'),
(174602,3610025,230121,8,'Corrupted plant 174602 - its respawn: the cleansed 174619 goes (go_corrupted_plant UpdateAI)'),
(174603,3610026,230121,8,'Corrupted plant 174603 - its respawn: the cleansed 174620 goes (go_corrupted_plant UpdateAI)'),
(174604,3610027,230121,8,'Corrupted plant 174604 - its respawn: the cleansed 174621 goes (go_corrupted_plant UpdateAI)'),
(174605,3610016,230121,8,'Corrupted plant 174605 - its respawn: the cleansed 174623 goes (go_corrupted_plant UpdateAI)'),
(174606,3610017,230121,8,'Corrupted plant 174606 - its respawn: the cleansed 174624 goes (go_corrupted_plant UpdateAI)'),
(174607,3610018,230121,8,'Corrupted plant 174607 - its respawn: the cleansed 174625 goes (go_corrupted_plant UpdateAI)'),
(174608,3610003,230121,8,'Corrupted plant 174608 - its respawn: the cleansed 174609 goes (go_corrupted_plant UpdateAI)'),
(174684,3610004,230121,8,'Corrupted plant 174684 - its respawn: the cleansed 174685 goes (go_corrupted_plant UpdateAI)'),
(174686,3610019,230121,8,'Corrupted plant 174686 - its respawn: the cleansed 174687 goes (go_corrupted_plant UpdateAI)'),
(174708,3610028,230121,8,'Corrupted plant 174708 - its respawn: the cleansed 174710 goes (go_corrupted_plant UpdateAI)'),
(174709,3610029,230121,8,'Corrupted plant 174709 - its respawn: the cleansed 174711 goes (go_corrupted_plant UpdateAI)'),
(174712,3610012,230121,8,'Corrupted plant 174712 - its respawn: the cleansed 174714 goes (go_corrupted_plant UpdateAI)'),
(174713,3610013,230121,8,'Corrupted plant 174713 - its respawn: the cleansed 174715 goes (go_corrupted_plant UpdateAI)'),
(176195,4000040,4000084,0,'Panther Cage - the panther attacks the opener (5151 incomplete)'),
(176581,5501001,230121,2,'Hand of Iruxos Crystal - the use on a world without the module'),
(176594,10459302,10459305,2,'Mausoleum door: on quest 1819 with the trigger near, the trigger is reset and Ulag comes if none lives, the door still opens'),
(177203,0,800041,4,'Karazhan Crypt Gate - refused without the Karazhan Crypt Key while its C++ is gone: nothing runs, the gate stays shut (karazhan_crypt_triggers.cpp:20, :26)'),
(177302,0,800042,4,'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177305,0,800042,4,'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177306,0,800042,4,'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177307,0,800042,4,'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177308,0,800042,4,'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177309,0,800042,4,'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177673,5501004,230121,2,'Serpent Statue - the use on a world without the module'),
(177746,5501045,230121,16,'Ghost Magnet - the waves on a world without the module'),
(178905,3490060,43001,0,'Vylestem Vine (178905): healed with the vial (21885) and no instance_maraudon: taken off the map'),
(179910,0,5500331,4,'Lard\'s Picnic Basket - off 7840 or open: the use stops'),
(179910,5500333,5500332,0,'Lard\'s Picnic Basket - the kidnappers'),
(2020173,4800052,4800034,2,'Dark Iron Gunpowder Keg - no gossip without the quest or while pending'),
(3000270,5503809,230121,2,'Defense Portal - used while no C++ script answers: Ostarius lists it no more, gone'),
(3000271,5503808,5503865,2,'Debilitating Device - used within 5 yd while no C++ script answers: active, checked in 3 s'),
(3000510,5500360,230121,2,'Corrupted Crystal - the show');
/*!40000 ALTER TABLE `gameobject_use_generic_script` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

