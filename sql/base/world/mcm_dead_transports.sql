-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_transports`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_transports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_transports` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `entry` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `build` smallint(5) unsigned NOT NULL DEFAULT 0,
  `name` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `period` mediumint(8) unsigned NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_transports` WRITE;
/*!40000 ALTER TABLE `mcm_dead_transports` DISABLE KEYS */;
INSERT INTO `mcm_dead_transports` VALUES
('transport_period_calculated',20808,0,'Ratchet and Booty Bay',350818),
('transport_period_calculated',176244,0,'Teldrassil and Auberdine',316251),
('transport_period_calculated',176231,0,'Menethil Harbor and Theramore Isle',329313),
('transport_period_calculated',181646,0,'Stormwind and Auberdine',350818),
('transport_period_calculated',177233,0,'Forgotton Coast and Feathermoon Stronghold',317038),
('transport_period_calculated',175080,0,'Grom\'Gol Base Camp and Orgrimmar',303463),
('transport_period_calculated',190549,0,'Orgrimmar and Thunder Bluff',350818),
('transport_period_calculated',190550,0,'Sparkwater Port and Revantusk Village',150818),
('transport_period_calculated',190552,0,'Orgrimmar and Kargath',150818),
('transport_period_calculated',176250,0,'Alah\'Thalas and Auberdine',199313),
('transport_period_calculated',20809,0,'Spadowprey Village and Moonhoof Village',355000);
/*!40000 ALTER TABLE `mcm_dead_transports` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

