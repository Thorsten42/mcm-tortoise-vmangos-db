-- mcm-tortoise-vmangos-db: converted world, table `vehicleseat`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `vehicleseat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vehicleseat` (
  `ID` int(10) unsigned NOT NULL DEFAULT 0,
  `flags` int(11) NOT NULL DEFAULT 0,
  `attachmentID` int(11) NOT NULL DEFAULT 0,
  `attachmentOffsetX` float NOT NULL DEFAULT 0,
  `attachmentOffsetY` float NOT NULL DEFAULT 0,
  `attachmentOffsetZ` float NOT NULL DEFAULT 0,
  `enterPreDelay` float NOT NULL DEFAULT 0,
  `enterSpeed` float NOT NULL DEFAULT 0,
  `enterGravity` float NOT NULL DEFAULT 0,
  `enterMinDuration` float NOT NULL DEFAULT 0,
  `enterMaxDuration` float NOT NULL DEFAULT 0,
  `enterMinArcHeight` float NOT NULL DEFAULT 0,
  `enterMaxArcHeight` float NOT NULL DEFAULT 0,
  `enterAnimStart` int(11) NOT NULL DEFAULT 0,
  `enterAnimLoop` int(11) NOT NULL DEFAULT 0,
  `rideAnimStart` int(11) NOT NULL DEFAULT 0,
  `rideAnimLoop` int(11) NOT NULL DEFAULT 0,
  `rideUpperAnimStart` int(11) NOT NULL DEFAULT 0,
  `rideUpperAnimLoop` int(11) NOT NULL DEFAULT 0,
  `exitPreDelay` float NOT NULL DEFAULT 0,
  `exitSpeed` float NOT NULL DEFAULT 0,
  `exitGravity` float NOT NULL DEFAULT 0,
  `exitMinDuration` float NOT NULL DEFAULT 0,
  `exitMaxDuration` float NOT NULL DEFAULT 0,
  `exitMinArcHeight` float NOT NULL DEFAULT 0,
  `exitMaxArcHeight` float NOT NULL DEFAULT 0,
  `exitAnimStart` int(11) NOT NULL DEFAULT 0,
  `exitAnimLoop` int(11) NOT NULL DEFAULT 0,
  `exitAnimEnd` int(11) NOT NULL DEFAULT 0,
  `passengerYaw` float NOT NULL DEFAULT 0,
  `passengerPitch` float NOT NULL DEFAULT 0,
  `passengerRoll` float NOT NULL DEFAULT 0,
  `passengerAttachmentID` int(11) NOT NULL DEFAULT 0,
  `vehicleEnterAnim` int(11) NOT NULL DEFAULT 0,
  `vehicleExitAnim` int(11) NOT NULL DEFAULT 0,
  `vehicleRideAnimLoop` int(11) NOT NULL DEFAULT 0,
  `vehicleEnterAnimBone` int(11) NOT NULL DEFAULT 0,
  `vehicleExitAnimBone` int(11) NOT NULL DEFAULT 0,
  `vehicleRideAnimLoopBone` int(11) NOT NULL DEFAULT 0,
  `vehicleEnterAnimDelay` float NOT NULL DEFAULT 0,
  `vehicleExitAnimDelay` float NOT NULL DEFAULT 0,
  `vehicleAbilityDisplay` int(10) unsigned NOT NULL DEFAULT 0,
  `enterUISoundID` int(10) unsigned NOT NULL DEFAULT 0,
  `exitUISoundID` int(10) unsigned NOT NULL DEFAULT 0,
  `uiSkin` int(10) unsigned NOT NULL DEFAULT 0,
  `flagsB` int(11) NOT NULL DEFAULT 0,
  `cameraEnteringDelay` float NOT NULL DEFAULT 0,
  `cameraEnteringDuration` float NOT NULL DEFAULT 0,
  `cameraExitingDelay` float NOT NULL DEFAULT 0,
  `cameraExitingDuration` float NOT NULL DEFAULT 0,
  `cameraOffsetX` float NOT NULL DEFAULT 0,
  `cameraOffsetY` float NOT NULL DEFAULT 0,
  `cameraOffsetZ` float NOT NULL DEFAULT 0,
  `cameraPosChaseRate` float NOT NULL DEFAULT 0,
  `cameraFacingChaseRate` float NOT NULL DEFAULT 0,
  `cameraEnteringZoom` float NOT NULL DEFAULT 0,
  `cameraSeatZoomMin` float NOT NULL DEFAULT 0,
  `cameraSeatZoomMax` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `vehicleseat` WRITE;
/*!40000 ALTER TABLE `vehicleseat` DISABLE KEYS */;
/*!40000 ALTER TABLE `vehicleseat` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

