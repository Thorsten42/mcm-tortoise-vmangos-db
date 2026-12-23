-- mcm-tortoise-vmangos-db: converted world, table `spellchaineffects`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `spellchaineffects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spellchaineffects` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `avgSegLen` float NOT NULL DEFAULT 0,
  `width` float NOT NULL DEFAULT 0,
  `noiseScale` float NOT NULL DEFAULT 0,
  `texCoordScale` float NOT NULL DEFAULT 0,
  `segDuration` int(11) NOT NULL DEFAULT 0,
  `segDelay` int(11) NOT NULL DEFAULT 0,
  `texture` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `jointCount` int(10) unsigned NOT NULL DEFAULT 0,
  `jointOffsetRadius` float NOT NULL DEFAULT 0,
  `jointsPerMinorJoint` int(11) NOT NULL DEFAULT 0,
  `minorJointsPerMajorPoint` int(11) NOT NULL DEFAULT 0,
  `minorJointScale` float NOT NULL DEFAULT 0,
  `majorJointScale` float NOT NULL DEFAULT 0,
  `jointMoveSpeed` float NOT NULL DEFAULT 0,
  `jointSmoothness` float NOT NULL DEFAULT 0,
  `minDurationBetweenJointJumps` float NOT NULL DEFAULT 0,
  `maxDurationBetweenJointJumps` float NOT NULL DEFAULT 0,
  `waveHeight` float NOT NULL DEFAULT 0,
  `waveFreq` float NOT NULL DEFAULT 0,
  `waveSpeed` float NOT NULL DEFAULT 0,
  `minWaveAngle` float NOT NULL DEFAULT 0,
  `maxWaveAngle` float NOT NULL DEFAULT 0,
  `minWaveSpin` float NOT NULL DEFAULT 0,
  `maxWaveSpin` float NOT NULL DEFAULT 0,
  `arcHeight` float NOT NULL DEFAULT 0,
  `minArcAngle` float NOT NULL DEFAULT 0,
  `maxArcAngle` float NOT NULL DEFAULT 0,
  `minArcSpin` float NOT NULL DEFAULT 0,
  `maxArcSpin` float NOT NULL DEFAULT 0,
  `delayBetweenEffects` float NOT NULL DEFAULT 0,
  `minFlickerOnDuration` float NOT NULL DEFAULT 0,
  `maxFlickerOnDuration` float NOT NULL DEFAULT 0,
  `minFlickerOffDuration` float NOT NULL DEFAULT 0,
  `maxFlickerOffDuration` float NOT NULL DEFAULT 0,
  `pulseSpeed` float NOT NULL DEFAULT 0,
  `pulseOnLength` float NOT NULL DEFAULT 0,
  `pulseFadeLength` float NOT NULL DEFAULT 0,
  `alpha` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `red` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `green` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `blue` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `blendMode` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `combo` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `renderLayer` int(11) NOT NULL DEFAULT 0,
  `textureLength` float NOT NULL DEFAULT 0,
  `wavePhase` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `spellchaineffects` WRITE;
/*!40000 ALTER TABLE `spellchaineffects` DISABLE KEYS */;
/*!40000 ALTER TABLE `spellchaineffects` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

