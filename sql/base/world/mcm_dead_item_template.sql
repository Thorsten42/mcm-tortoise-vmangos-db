-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_item_template`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_item_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_item_template` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `entry` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `patch` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT 'Content patch in which this exact version of the entry was added',
  `class` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `subclass` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `display_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `quality` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `buy_count` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `buy_price` int(10) unsigned NOT NULL DEFAULT 0,
  `sell_price` int(10) unsigned NOT NULL DEFAULT 0,
  `inventory_type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `allowable_class` mediumint(9) NOT NULL DEFAULT -1,
  `allowable_race` mediumint(9) NOT NULL DEFAULT -1,
  `item_level` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `required_level` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `required_skill` smallint(5) unsigned NOT NULL DEFAULT 0,
  `required_skill_rank` smallint(5) unsigned NOT NULL DEFAULT 0,
  `required_spell` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `required_honor_rank` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `required_city_rank` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `required_reputation_faction` smallint(5) unsigned NOT NULL DEFAULT 0,
  `required_reputation_rank` smallint(5) unsigned NOT NULL DEFAULT 0,
  `max_count` smallint(5) unsigned NOT NULL DEFAULT 0,
  `stackable` smallint(5) unsigned NOT NULL DEFAULT 1,
  `container_slots` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_type1` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value1` smallint(6) NOT NULL DEFAULT 0,
  `stat_type2` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value2` smallint(6) NOT NULL DEFAULT 0,
  `stat_type3` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value3` smallint(6) NOT NULL DEFAULT 0,
  `stat_type4` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value4` smallint(6) NOT NULL DEFAULT 0,
  `stat_type5` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value5` smallint(6) NOT NULL DEFAULT 0,
  `stat_type6` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value6` smallint(6) NOT NULL DEFAULT 0,
  `stat_type7` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value7` smallint(6) NOT NULL DEFAULT 0,
  `stat_type8` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value8` smallint(6) NOT NULL DEFAULT 0,
  `stat_type9` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value9` smallint(6) NOT NULL DEFAULT 0,
  `stat_type10` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `stat_value10` smallint(6) NOT NULL DEFAULT 0,
  `delay` smallint(5) unsigned NOT NULL DEFAULT 1000,
  `range_mod` float NOT NULL DEFAULT 0,
  `ammo_type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `dmg_min1` float NOT NULL DEFAULT 0,
  `dmg_max1` float NOT NULL DEFAULT 0,
  `dmg_type1` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `dmg_min2` float NOT NULL DEFAULT 0,
  `dmg_max2` float NOT NULL DEFAULT 0,
  `dmg_type2` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `dmg_min3` float NOT NULL DEFAULT 0,
  `dmg_max3` float NOT NULL DEFAULT 0,
  `dmg_type3` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `dmg_min4` float NOT NULL DEFAULT 0,
  `dmg_max4` float NOT NULL DEFAULT 0,
  `dmg_type4` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `dmg_min5` float NOT NULL DEFAULT 0,
  `dmg_max5` float NOT NULL DEFAULT 0,
  `dmg_type5` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `block` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `armor` smallint(5) NOT NULL DEFAULT 0,
  `holy_res` smallint(5) NOT NULL DEFAULT 0,
  `fire_res` smallint(5) NOT NULL DEFAULT 0,
  `nature_res` smallint(5) NOT NULL DEFAULT 0,
  `frost_res` smallint(5) NOT NULL DEFAULT 0,
  `shadow_res` smallint(5) NOT NULL DEFAULT 0,
  `arcane_res` smallint(5) NOT NULL DEFAULT 0,
  `spellid_1` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spelltrigger_1` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `spellcharges_1` tinyint(4) NOT NULL DEFAULT 0,
  `spellppmrate_1` float NOT NULL DEFAULT 0,
  `spellcooldown_1` int(11) NOT NULL DEFAULT -1,
  `spellcategory_1` smallint(5) unsigned NOT NULL DEFAULT 0,
  `spellcategorycooldown_1` int(11) NOT NULL DEFAULT -1,
  `spellid_2` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spelltrigger_2` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `spellcharges_2` tinyint(4) NOT NULL DEFAULT 0,
  `spellppmrate_2` float NOT NULL DEFAULT 0,
  `spellcooldown_2` int(11) NOT NULL DEFAULT -1,
  `spellcategory_2` smallint(5) unsigned NOT NULL DEFAULT 0,
  `spellcategorycooldown_2` int(11) NOT NULL DEFAULT -1,
  `spellid_3` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spelltrigger_3` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `spellcharges_3` tinyint(4) NOT NULL DEFAULT 0,
  `spellppmrate_3` float NOT NULL DEFAULT 0,
  `spellcooldown_3` int(11) NOT NULL DEFAULT -1,
  `spellcategory_3` smallint(5) unsigned NOT NULL DEFAULT 0,
  `spellcategorycooldown_3` int(11) NOT NULL DEFAULT -1,
  `spellid_4` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spelltrigger_4` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `spellcharges_4` tinyint(4) NOT NULL DEFAULT 0,
  `spellppmrate_4` float NOT NULL DEFAULT 0,
  `spellcooldown_4` int(11) NOT NULL DEFAULT -1,
  `spellcategory_4` smallint(5) unsigned NOT NULL DEFAULT 0,
  `spellcategorycooldown_4` int(11) NOT NULL DEFAULT -1,
  `spellid_5` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `spelltrigger_5` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `spellcharges_5` tinyint(4) NOT NULL DEFAULT 0,
  `spellppmrate_5` float NOT NULL DEFAULT 0,
  `spellcooldown_5` int(11) NOT NULL DEFAULT -1,
  `spellcategory_5` smallint(5) unsigned NOT NULL DEFAULT 0,
  `spellcategorycooldown_5` int(11) NOT NULL DEFAULT -1,
  `bonding` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `page_text` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `page_language` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `page_material` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `start_quest` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `lock_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `material` tinyint(4) NOT NULL DEFAULT 0,
  `sheath` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `random_property` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `set_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `max_durability` smallint(5) unsigned NOT NULL DEFAULT 0,
  `area_bound` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `map_bound` smallint(6) NOT NULL DEFAULT 0,
  `duration` int(11) unsigned NOT NULL DEFAULT 0,
  `bag_family` mediumint(9) NOT NULL DEFAULT 0,
  `disenchant_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `food_type` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `min_money_loot` int(10) unsigned NOT NULL DEFAULT 0,
  `max_money_loot` int(10) unsigned NOT NULL DEFAULT 0,
  `wrapped_gift` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `extra_flags` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `other_team_entry` int(11) unsigned DEFAULT 1,
  `script_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_item_template` WRITE;
/*!40000 ALTER TABLE `mcm_dead_item_template` DISABLE KEYS */;
INSERT INTO `mcm_dead_item_template` VALUES
('script_name_no_code_item',51021,0,15,0,'Speedy\'s Jukebox','Dance like no one\'s watching.',22303,3,0,1,200000,1,0,-1,-1,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1300,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,11593,0,0,0,900000,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,'item_radio'),
('script_name_no_code_item',80008,0,15,0,'Temporal Bronze Disc','Given to you by Chromie to close time rifts around the timeways, but where does the energy go?',20975,1,0,1,0,0,0,-1,-1,1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,500,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,31726,0,0,0,30000,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,0,0,0,0,-1,0,-1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,'item_temporal_bronze_disc');
/*!40000 ALTER TABLE `mcm_dead_item_template` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

