-- mcm-tortoise-vmangos-db: converted world, table `scripted_areatrigger`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `scripted_areatrigger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `scripted_areatrigger` (
  `entry` mediumint(9) NOT NULL,
  `script_name` char(64) NOT NULL,
  PRIMARY KEY (`entry`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ROW_FORMAT=FIXED COMMENT='Tortoise areatrigger script names; read by the Tortoise core (ScriptMgr.cpp:2236), vmangos uses areatrigger_template.script_name';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `scripted_areatrigger` WRITE;
/*!40000 ALTER TABLE `scripted_areatrigger` DISABLE KEYS */;
INSERT INTO `scripted_areatrigger` VALUES
(171,'at_huldar_miran'),
(522,'at_twiggy_flathead'),
(962,'at_zumrah'),
(1526,'at_ring_of_law'),
(1667,'at_sentry_point'),
(1726,'at_scent_larkorwi'),
(1727,'at_scent_larkorwi'),
(1728,'at_scent_larkorwi'),
(1729,'at_scent_larkorwi'),
(1730,'at_scent_larkorwi'),
(1731,'at_scent_larkorwi'),
(1732,'at_scent_larkorwi'),
(1733,'at_scent_larkorwi'),
(1734,'at_scent_larkorwi'),
(1735,'at_scent_larkorwi'),
(1736,'at_scent_larkorwi'),
(1737,'at_scent_larkorwi'),
(1738,'at_scent_larkorwi'),
(1739,'at_scent_larkorwi'),
(1740,'at_scent_larkorwi'),
(1766,'at_scent_larkorwi'),
(1786,'at_shadowforge_bridge'),
(1966,'at_murloc_camp'),
(2026,'at_blackrock_spire'),
(2046,'at_blackrock_spire'),
(2066,'at_ubrs_the_beast'),
(3066,'at_ravenholdt'),
(3546,'at_childrens_week_spot'),
(3547,'at_childrens_week_spot'),
(3548,'at_childrens_week_spot'),
(3549,'at_childrens_week_spot'),
(3550,'at_childrens_week_spot'),
(3552,'at_childrens_week_spot'),
(3587,'at_irontree_wood'),
(3626,'at_enter_vael_room'),
(3847,'at_orb_of_command'),
(4016,'at_shade_of_eranikus'),
(4017,'at_twilight_grove'),
(4033,'at_temple_ahnqiraj'),
(4034,'at_temple_ahnqiraj'),
(4036,'at_temple_ahnqiraj'),
(4047,'at_temple_ahnqiraj'),
(4052,'at_temple_ahnqiraj'),
(4112,'at_naxxramas'),
(4113,'at_naxxramas'),
(4115,'at_naxxramas'),
(4117,'at_naxxramas'),
(4156,'at_naxxramas'),
(5660,'at_moonwhisper_missing_caravans'),
(5661,'at_moonwhisper_missing_caravans');
/*!40000 ALTER TABLE `scripted_areatrigger` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

