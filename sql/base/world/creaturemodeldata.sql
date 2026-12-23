-- mcm-tortoise-vmangos-db: converted world, table `creaturemodeldata`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `creaturemodeldata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `creaturemodeldata` (
  `id` int(10) unsigned NOT NULL DEFAULT 0,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `modelPath` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `sizeClass` int(10) unsigned NOT NULL DEFAULT 0,
  `modelScale` float NOT NULL DEFAULT 0,
  `bloodId` int(10) unsigned NOT NULL DEFAULT 0,
  `footprintTextureId` int(10) unsigned NOT NULL DEFAULT 0,
  `footprintTextureLength` float NOT NULL DEFAULT 0,
  `footprintTextureWidth` float NOT NULL DEFAULT 0,
  `footprintParticleScale` float NOT NULL DEFAULT 0,
  `foleyMaterialId` int(10) unsigned NOT NULL DEFAULT 0,
  `footstepShakeSize` int(10) unsigned NOT NULL DEFAULT 0,
  `deathThudShakeSize` int(10) unsigned NOT NULL DEFAULT 0,
  `soundData` int(10) unsigned NOT NULL DEFAULT 0,
  `collisionWidth` float NOT NULL DEFAULT 0,
  `collisionHeight` float NOT NULL DEFAULT 0,
  `mountHeight` float NOT NULL DEFAULT 0,
  `geoBoxMinX` float NOT NULL DEFAULT 0,
  `geoBoxMinY` float NOT NULL DEFAULT 0,
  `geoBoxMinZ` float NOT NULL DEFAULT 0,
  `geoBoxMaxX` float NOT NULL DEFAULT 0,
  `geoBoxMaxY` float NOT NULL DEFAULT 0,
  `geoBoxMaxZ` float NOT NULL DEFAULT 0,
  `worldEffectScale` float NOT NULL DEFAULT 0,
  `attachedEffectScale` float NOT NULL DEFAULT 0,
  `MissileCollisionRadius` float NOT NULL DEFAULT 0,
  `MissileCollisionPush` float NOT NULL DEFAULT 0,
  `MissileCollisionRaise` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='Tortoise client DBC dump table (empty in the original world DB); no reader found in the vmangos core (copy)';
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `creaturemodeldata` WRITE;
/*!40000 ALTER TABLE `creaturemodeldata` DISABLE KEYS */;
/*!40000 ALTER TABLE `creaturemodeldata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

