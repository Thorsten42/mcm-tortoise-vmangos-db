-- mcm-tortoise-vmangos-db: converted world, table `areatrigger_generic_script`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `areatrigger_generic_script`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `areatrigger_generic_script` (
  `trigger_id` int(10) unsigned NOT NULL COMMENT 'areatrigger_template.id',
  `script_id` int(10) unsigned NOT NULL COMMENT 'generic_scripts.id; the player is its source and target',
  `condition_id` int(10) unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the player; 0 always',
  `flags` int(10) unsigned NOT NULL DEFAULT 0 COMMENT '0x1 alive only, 0x2 not for a game master',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`trigger_id`,`script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='An area trigger starting generic script rows';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `areatrigger_generic_script` WRITE;
/*!40000 ALTER TABLE `areatrigger_generic_script` DISABLE KEYS */;
INSERT INTO `areatrigger_generic_script` VALUES
(171,3800001,3800002,3,'Loch Modan - Huldar and Miran ambushed while 273 is incomplete'),
(522,5500608,5500622,0,'The Barrens - the Affray, a living player with 1719 incomplete near Twiggy'),
(962,2090005,209021,0,'Zum\'rah\'s sanctum: the witch doctor turns on a player near while he is not hostile to him'),
(1526,2300125,10230228,1,'Ring of Law: the first player in starts the event, Grimstone summoned at the gate'),
(1526,2300126,10230229,1,'Ring of Law: a player back after a wipe, the gate shut and the boss set on him'),
(1667,5500910,5500901,3,'Dustwallow Marsh - Sentry Point, a living player not a GM with 1265 incomplete'),
(1726,5500844,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1727,5500845,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1728,5500846,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1729,5500847,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1730,5500848,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1731,5500849,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1732,5500850,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1733,5500851,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1734,5500852,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1735,5500853,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1736,5500854,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1737,5500855,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1738,5500856,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1739,5500857,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1740,5500858,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1766,5500859,5500831,3,'Lar\'korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1786,2300024,230080,3,'Shadowforge bridge: two Anvilrage Guardsmen at the first player across, alive and no game master'),
(1966,5500515,5500572,3,'Darkshore - the murloc camp, a living player not a GM with 4740 incomplete'),
(2026,2290061,229416,3,'The stadium: a player in, the stadium neither on nor done'),
(2046,2290017,229404,3,'The UBRS door: a player with the Seal of Ascension, the door shut'),
(2046,2290081,0,3,'The room event: an alive player crossing, the event not started (the C++ sorted before the Seal check)'),
(2066,2290018,0,3,'The Beast\'s hall: the Beast at the first player in, alive, not a GM'),
(3587,5500440,5500426,0,'Irontree Woods - a Hunter with 7632 complete and no Hastat near: the ancients (at_irontree_wood)'),
(3626,4690003,469000,2,'Vaelastrasz\'s room: its event done as the first player walks in, no game master'),
(3626,4690012,532000,0,'Vaelastrasz\'s room: the six bosses after Razorgore loaded again once he is done (after a restart)'),
(3746,3746,3600104,1,'Deadmines entrance: Power Word: Fortitude, once per instance'),
(3847,4690281,469516,0,'the Orb of Command: a dead player with quest 7761 rewarded and a corpse in the lair is raised and put at the orb'),
(4016,1090001,10109010,1,'Shade of Eranikus: Malfurion Stormrage for a player on the scepter quest line, alive'),
(4017,5500230,5500202,3,'Twilight Grove - quest 8735 taken: the Twilight Corrupter (at_twilight_grove)'),
(4033,5317022,0,3,'C\'Thun\'s stomach, 4033, the stomach\'s ground: a punt creature (once at a time) (module off; no game master, no dead player)'),
(4034,5317023,0,3,'C\'Thun\'s stomach, 4034, the air above the knockback spot: the player to 4036 (module off; no game master, no dead player)'),
(4036,5317024,0,3,'C\'Thun\'s stomach, 4036, above the stomach: the knockback (module off; no game master, no dead player)'),
(4047,5310043,0,3,'The twins\' trigger: the intro, once (module off; no game master, no dead player)'),
(4052,5310042,0,3,'Sartura\'s trigger: she is pulled into the zone (module off; no game master, no dead player)'),
(4112,5330369,469244,3,'The entrance of Kel\'Thuzad\'s room: the pull while he is not started (module off; no game master, no dead player)'),
(4113,5330354,0,3,'The entrance of Thaddius\'s hall: his greeting once (module off; no game master, no dead player)'),
(4115,5330402,0,3,'The entrance of Faerlina\'s hall: her greeting once (module off; no game master, no dead player)'),
(4117,5330406,0,3,'The entrance of the Deathknight wing: Thane\'s call and the Horsemen\'s answers once (module off; no game master, no dead player)'),
(4156,5330042,0,3,'The hub to the Frostwyrm Lair once the wings are cleared (module off; no game master, no dead player)'),
(5660,6300002,6300008,3,'Moonwhisper Coast: the second caravan, credit 51692'),
(5661,6300003,6300008,3,'Moonwhisper Coast: the third caravan, credit 51693');
/*!40000 ALTER TABLE `areatrigger_generic_script` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

