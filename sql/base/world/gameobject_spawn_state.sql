-- mcm-tortoise-vmangos-db: converted world, table `gameobject_spawn_state`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `gameobject_spawn_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gameobject_spawn_state` (
  `guid` int(10) unsigned NOT NULL COMMENT 'gameobject.guid',
  `ord` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'rows apply in this order; later rows win',
  `condition_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, map-scoped only; 0 always',
  `state` tinyint(4) NOT NULL DEFAULT -1 COMMENT '-1 keeps the spawn''s own; 0 active (open), 1 ready (closed), 2 alternative',
  `flags_set` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'GAMEOBJECT_FLAGS to set',
  `flags_clear` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'GAMEOBJECT_FLAGS to clear',
  `despawn` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '1: not spawned while the condition holds',
  `script_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'generic_scripts.id started at spawn, the object source and target',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`guid`,`ord`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Tortoise gameobject spawn states (Tortoise repo); read by the Tortoise core, no vmangos reader';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `gameobject_spawn_state` WRITE;
/*!40000 ALTER TABLE `gameobject_spawn_state` DISABLE KEYS */;
INSERT INTO `gameobject_spawn_state` VALUES
(21,0,0,-1,0,0,0,5504031,'Darkmoon Faire music: the doodad starts its check'),
(6910,0,10070025,0,0,0,0,0,'the Final Chamber door: open as it is created once Thermaplugg is dead'),
(14393,0,10070024,-1,4,0,0,0,'Keystone: not usable again once it was used (0 = 3)'),
(14394,0,10070024,0,0,0,0,0,'Seal of Khaz\'Mul: open once the keystone is used (0 = 3)'),
(14411,0,10070025,0,0,0,0,0,'Temple Door (the keepers\'): open once they are dead (1 = 3)'),
(14422,0,43001,1,1,2,0,0,'The Ancient Vault: closed, flags 33 where the template has 34'),
(14422,1,70026,0,0,0,0,0,'The Ancient Vault: open once Archaedas is dead (2 = 3)'),
(14441,0,70026,0,0,0,0,0,'Temple Door (Archaedas\'s): open once he is dead (2 = 3)'),
(18926,0,43027,-1,0,0,1,0,'Darkmoon Faire chest: not until a player with Fortune Awaits complete enters (7 = 0)'),
(18927,0,43001,-1,0,0,1,0,'Darkmoon chest: not there until a player with 7938 complete enters'),
(20835,0,532001,0,0,0,0,0,'Courtyard Door: open once the prisoners are freed (1 = 3)'),
(26182,0,0,-1,16,0,0,0,'Heavy Door (..6646) -- Gilnid: not usable by hand (OnObjectCreate)'),
(26185,0,0,-1,16,0,0,0,'Heavy Door (..6649) -- Sneed: not usable by hand (OnObjectCreate)'),
(27086,0,10531017,2,0,0,0,0,'the end door: broken once Weegli\'s charge went off (the rows\' store only)'),
(28594,0,0,-1,0,0,0,5504031,'Darkmoon Faire music: the doodad starts its check'),
(30533,0,0,-1,16,0,0,0,'Factory Door -- Rhahk\'Zor: not usable by hand (OnObjectCreate)'),
(32682,0,48003,0,0,0,0,0,'Portal of Aku\'mai: open at spawn once the shrine and Kelris are done (OnObjectCreate)'),
(32892,0,532000,2,0,0,0,0,'Larva Spewer: destroyed once disarmed (0 = 3)'),
(33241,0,33003,0,0,0,0,0,'Arugal\'s Door: open once Nandos is dead (4 = 3)'),
(33785,0,532003,0,0,0,0,0,'Sorcerer\'s Door: open once Fenrus is dead (3 = 3)'),
(35698,0,532003,0,0,0,0,0,'Agathelos\'s ward: open where the last keeper opened it (slot 3 = 3; rfk-rows D6)'),
(58000,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58001,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58002,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58003,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58004,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58005,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58006,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58007,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58008,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58009,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58010,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58011,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58012,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58013,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58014,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(58015,0,0,-1,0,0,0,5502602,'Air Elemental Rift - as it spawns: its trigger creature'),
(363838,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(363878,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(363921,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(363949,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(364159,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(364174,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(364179,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(364221,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(365319,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(365320,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(365321,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(368426,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(368546,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(368551,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(368661,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(370458,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(370473,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(372755,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(372756,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(372757,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(372758,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(374419,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(374597,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(374607,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(374676,0,0,-1,0,0,0,5502801,'Fireworks Show: the speaker starts its show'),
(399323,0,230211,0,0,0,0,0,'Jammal\'an\'s barrier - open once the protectors are done (OnObjectCreate)'),
(399340,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399341,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399342,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399343,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399344,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399345,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399346,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399347,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399348,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399349,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399350,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399351,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399352,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399353,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399354,0,0,-1,0,0,0,5502601,'Fire Elemental Rift - as it spawns: its trigger creature'),
(399355,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399356,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399357,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399358,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399359,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399360,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399361,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399362,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399363,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399364,0,0,-1,0,0,0,5502603,'Earth Elemental Rift - as it spawns: its trigger creature'),
(399365,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(399366,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(399367,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(399368,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(399369,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(399370,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(399371,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(533006,1,818012,1,16,0,0,0,'Gothik\'s entry: shut and not usable while Razuvious is in progress'),
(3996149,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(3996150,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(3996151,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(3996152,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(3996153,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(3996154,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(3996155,0,0,-1,0,0,0,5502604,'Water Elemental Rift - as it spawns: its trigger creature'),
(4013011,0,10070024,0,0,0,0,0,'the Tomb of the Unrepentant: open as it is created once Marrowspike is dead'),
(4013110,0,10070025,0,0,0,0,0,'Pauper\'s Walk: open as it is created once Alarus is dead');
/*!40000 ALTER TABLE `gameobject_spawn_state` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

