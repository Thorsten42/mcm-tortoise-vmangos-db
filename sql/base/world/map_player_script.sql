-- mcm-tortoise-vmangos-db: converted world, table `map_player_script`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `map_player_script`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `map_player_script` (
  `map_id` int(10) unsigned NOT NULL COMMENT 'map_template.entry',
  `event` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '0 a player enters the map, 1 one leaves it (its steps at once only), 2 a tick every `interval` ms for each player in the map',
  `script_id` int(10) unsigned NOT NULL COMMENT 'generic_scripts.id; the player is its source and target',
  `condition_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the player and the map; 0 always',
  `flags` int(10) unsigned NOT NULL DEFAULT 0 COMMENT '0x1 alive only, 0x2 not for a game master, 0x4 (event 2) the first passing player only',
  `interval` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'event 2 only: ms between two ticks, counted on the map from its first update; above 0',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`map_id`,`event`,`script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='A map starting generic script rows for a player entering or leaving it';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `map_player_script` WRITE;
/*!40000 ALTER TABLE `map_player_script` DISABLE KEYS */;
INSERT INTO `map_player_script` VALUES
(1,1,5502929,5502990,0,0,'Mirage Raceway: a booked player or racer leaves map 1'),
(1,2,6300001,6300007,3,250,'Moonwhisper Coast: the first caravan, credit 51691 within 5 yd of the spot (every 250 ms)'),
(36,0,3600104,10036012,0,0,'Darkmoon chest: a player with 7938 complete enters (OnPlayerEnter)'),
(36,0,3690001,0,1,0,'Deadmines entered: Mark of the Wild, Arcane Intellect 5 s later'),
(36,1,3690002,0,0,0,'Deadmines left: Mark of the Wild taken off'),
(43,0,367853,43028,0,0,'Wailing Caverns: Fortune Awaits complete shows the Darkmoon Faire chest'),
(189,2,397620,10189023,5,5000,'Scarlet Monastery - the Ashbringer poll: the bearer, the event not begun'),
(269,0,269002,43001,0,0,'The Black Morass: its music for the player entering'),
(269,0,269003,10026909,0,0,'The Black Morass: An Unknown Entity, by the first player in'),
(309,0,3091001,309700,1,0,'Zul\'Gurub entered with none of the madness events running: the first starts'),
(329,2,3291029,10329130,7,1000,'Stratholme rat trap A (Scarlet side): a player within 6 yd, the trap cool'),
(329,2,3291035,329133,7,1000,'Stratholme rat trap B (Undead side): a player within 6 yd, the trap cool'),
(329,2,3291037,10329135,7,1000,'Stratholme: a player within 10 yd of the Unforgiven spot, he not yet summoned'),
(429,1,4295012,0,1,0,'a player leaves Dire Maul: King of the Gordok goes'),
(469,0,4690012,10070024,0,0,'a player enters Blackwing Lair with Razorgore done: the six bosses after him loaded (inst:836-847)'),
(469,1,4690164,10469237,0,0,'a red-marked player leaves Blackwing Lair: Chroma Heal (chrom:394-397)'),
(469,2,4690049,469190,2,100,'Razorgore\'s room: a player out of it before he is done is put back'),
(509,2,5090046,10509028,5,1000,'General Andorov loaded once Kurinnaxx is down (the C++\'s per-update poll, here each second)'),
(531,0,5310027,43001,1,0,'A player enters the Temple of Ahn\'Qiraj: C\'Thun\'s whispers\' clock starts (once), module off'),
(531,1,5317021,43001,0,0,'A player leaves the Temple of Ahn\'Qiraj: off C\'Thun\'s stomach list, module off'),
(531,2,5317020,43001,0,100,'C\'Thun\'s stomach: every 100 ms for each player (the dead and game masters too), module off'),
(533,0,5330352,43001,1,0,'Naxxramas: a player enters, the Thaddius screams begin (module off)'),
(533,0,5338004,43001,0,0,'Naxxramas: a player enters, a Thaddius transition (12 = 4) the instance loaded becomes failed (12 = 2) (module off)'),
(533,2,5330350,43001,5,6000,'Naxxramas: three Living Poisons every 6 s in the Construct quarter tunnel (module off)'),
(815,0,815001,43001,0,0,'Gilneas City: rain on the zone of the player entering');
/*!40000 ALTER TABLE `map_player_script` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

