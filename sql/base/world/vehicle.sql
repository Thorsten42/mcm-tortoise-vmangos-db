-- mcm-tortoise-vmangos-db: converted world, table `vehicle`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `vehicle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vehicle` (
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `turnSpeed` float NOT NULL DEFAULT 0,
  `pitchSpeed` float NOT NULL DEFAULT 0,
  `pitchMin` float NOT NULL DEFAULT 0,
  `pitchMax` float NOT NULL DEFAULT 0,
  `seatID1` int(10) unsigned NOT NULL DEFAULT 0,
  `seatID2` int(10) unsigned NOT NULL DEFAULT 0,
  `seatID3` int(10) unsigned NOT NULL DEFAULT 0,
  `seatID4` int(10) unsigned NOT NULL DEFAULT 0,
  `seatID5` int(10) unsigned NOT NULL DEFAULT 0,
  `seatID6` int(10) unsigned NOT NULL DEFAULT 0,
  `seatID7` int(10) unsigned NOT NULL DEFAULT 0,
  `seatID8` int(10) unsigned NOT NULL DEFAULT 0,
  `mouseLookOffsetPitch` float NOT NULL DEFAULT 0,
  `cameraFadeDistScalarMin` float NOT NULL DEFAULT 0,
  `cameraFadeDistScalarMax` float NOT NULL DEFAULT 0,
  `cameraPitchOffset` float NOT NULL DEFAULT 0,
  `facingLimitRight` float NOT NULL DEFAULT 0,
  `facingLimitLeft` float NOT NULL DEFAULT 0,
  `msslTrgtTurnLingering` float NOT NULL DEFAULT 0,
  `msslTrgtPitchLingering` float NOT NULL DEFAULT 0,
  `msslTrgtMouseLingering` float NOT NULL DEFAULT 0,
  `msslTrgtEndOpacity` float NOT NULL DEFAULT 0,
  `msslTrgtArcSpeed` float NOT NULL DEFAULT 0,
  `msslTrgtArcRepeat` float NOT NULL DEFAULT 0,
  `msslTrgtArcWidth` float NOT NULL DEFAULT 0,
  `msslTrgtImpactRadius1` float NOT NULL DEFAULT 0,
  `msslTrgtImpactRadius2` float NOT NULL DEFAULT 0,
  `msslTrgtArcTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `msslTrgtImpactTexture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `msslTrgtImpactModel1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `msslTrgtImpactModel2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `cameraYawOffset` float NOT NULL DEFAULT 0,
  `uiLocomotionType` int(10) unsigned NOT NULL DEFAULT 0,
  `msslTrgtImpactTexRadius` float NOT NULL DEFAULT 0,
  `uiSeatIndicatorType` int(10) unsigned NOT NULL DEFAULT 0,
  `PowerDisplay1` int(11) NOT NULL DEFAULT 0,
  `PowerDisplay2` int(11) NOT NULL DEFAULT 0,
  `PowerDisplay3` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `vehicle` WRITE;
/*!40000 ALTER TABLE `vehicle` DISABLE KEYS */;
/*!40000 ALTER TABLE `vehicle` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

