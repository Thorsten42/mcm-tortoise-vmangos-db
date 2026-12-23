-- mcm-tortoise-vmangos-db: converted world, table `mcm_dead_locales_gossip_menu_option`. Derived in part from Tortoise WoW data; see NOTICE.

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
DROP TABLE IF EXISTS `mcm_dead_locales_gossip_menu_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mcm_dead_locales_gossip_menu_option` (
  `mcm_rule` varchar(48) CHARACTER SET cp852 COLLATE cp852_general_ci DEFAULT NULL,
  `menu_id` mediumint(8) unsigned NOT NULL DEFAULT 0,
  `id` smallint(6) unsigned NOT NULL DEFAULT 0,
  `option_text_loc1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_text_loc2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_text_loc3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_text_loc4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_text_loc5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_text_loc6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_text_loc7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `option_text_loc8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc1` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc2` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc3` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc4` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc5` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc6` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc7` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `box_text_loc8` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `mcm_dead_locales_gossip_menu_option` WRITE;
/*!40000 ALTER TABLE `mcm_dead_locales_gossip_menu_option` DISABLE KEYS */;
INSERT INTO `mcm_dead_locales_gossip_menu_option` VALUES
('locales_gossip_option_orphan',435,9,NULL,'Maître d\'armes','Der Waffenlehrer','武器训练师',NULL,NULL,NULL,'Учитель оружейных навыков',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',435,10,NULL,'Quartier des officiers','Die Offiziersmesse','军官休息室',NULL,NULL,NULL,'Дом офицеров',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',2121,9,NULL,'Maître de guerre','Der Kampfmeister','战场军官',NULL,NULL,NULL,'Военачальник',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',2352,8,NULL,'Maître de guerre','Der Kampfmeister','战场军官',NULL,NULL,NULL,'Военачальник',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',1951,9,NULL,'Le quartier des officiers','Die Offiziersmesse','军官休息室',NULL,NULL,NULL,'Дом офицеров',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',1951,10,NULL,'Les maîtres de guerre','Der Kampfmeister','战场军官',NULL,NULL,NULL,'Военачальник',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',2849,9,NULL,NULL,'Kampfmeister','战场军官',NULL,NULL,NULL,'Военачальник',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',721,8,NULL,'Les maîtres de guerre','Der Kampfmeister','战场军官',NULL,NULL,NULL,'Военачальник',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,8,NULL,'Comment puis-je former une guilde ?','Wie gründe ich eine Gilde?','我如何建立一个工会？',NULL,NULL,NULL,'Как мне создать гильдию?',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,9,NULL,'Je désire créer une bannière de guilde.','Ich m?chte ein Gilddenwappen herstellen.','我想生成一个工会会徽',NULL,NULL,NULL,'Я хочу нарисовать герб гильдии.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,15,NULL,'Je désire que mon familier oublie ses compétences.','GOSSIP_OPTION_OUTDOORPVP','我想遗忘宠物的天赋',NULL,NULL,NULL,'Я хочу, чтобы мой питомец забыл кое-какие навыки.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,14,NULL,'Je voudrais oublier mes talents.','Ich m?chte meine Talente verlernen.','我想遗忘天赋',NULL,NULL,NULL,'Я хочу забыть свои умения.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,10,NULL,'Je désire me rendre sur le champ de bataille.','Ich m?chte das Schlachtfeld betreten.','我要进入战场',NULL,NULL,NULL,'Я хочу присоединиться к битве!',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,12,NULL,'Je désire laisser mon familier ici.','Ich h?tte gern einen Platz im Stall für meinen Begleiter.','我要寄存宠物',NULL,NULL,NULL,'Я хочу поставить питомца в это стойло.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,7,NULL,'Je désire regarder le contenu de mon coffre.','GOSSIP_OPTION_BANKER','银行家',NULL,NULL,NULL,'Я хотел бы проверить свою ячейку.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,4,NULL,'Ramenez-moi à la vie.','GOSSIP_OPTION_SPIRITHEALER','精神治疗',NULL,NULL,NULL,'Верните меня к жизни.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,6,NULL,'Faites de cette auberge votre foyer.','Ich m?chte dieses Gasthaus zu meinem Heimatort machen.','把这个旅馆设为我的家',NULL,NULL,NULL,'Я хочу остановиться здесь.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,3,NULL,'Je souhaiterais recevoir un entrainement.','Ich ben?tige eine Ausbildung.','训练我',NULL,NULL,NULL,'Обучите меня.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,2,NULL,'Je dois voyager.','Ich brauche einen Flug.','我需要一个坐骑',NULL,NULL,NULL,'Мне нужен транспорт.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,1,NULL,'Laissez-moi jeter un coup d\'œil sur vos marchandises.','Ich m?chte ein wenig in Euren Waren st?bern.','我想购买你的货物',NULL,NULL,NULL,'Я хочу посмотреть на ваши товары.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,0,NULL,'GOSSIP_OPTION_QUESTGIVER','GOSSIP_OPTION_QUESTGIVER','任务给予者',NULL,NULL,NULL,'GOSSIP_OPTION_QUESTGIVER',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,5,NULL,'GOSSIP_OPTION_SPIRITGUIDE','GOSSIP_OPTION_SPIRITGUIDE','精神指导',NULL,NULL,NULL,'Верните меня к жизни.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,11,NULL,'Je désire faire une offre.','Zeigt mir eure Auktionen.','我要拍卖',NULL,NULL,NULL,'Аукцион!',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',0,13,NULL,'GOSSIP_OPTION_ARMORER','GOSSIP_OPTION_ARMORER','我要购买武器',NULL,NULL,NULL,'Позвольте мне взглянуть на ваш товар.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',6957,9,NULL,NULL,NULL,'军官休息室',NULL,NULL,NULL,'Учитель оружейных навыков',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',6957,10,NULL,NULL,NULL,'战场军官',NULL,NULL,NULL,'Дом офицеров',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',6958,9,NULL,NULL,NULL,'军官休息室',NULL,NULL,NULL,'Учитель оружейных навыков',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',6958,10,NULL,NULL,NULL,'战场军官',NULL,NULL,NULL,'Дом офицеров',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',6999,8,NULL,NULL,NULL,'战场军官',NULL,NULL,NULL,'Учитель оружейных навыков',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
('locales_gossip_option_orphan',7035,9,NULL,NULL,NULL,'战场军官',NULL,NULL,NULL,'Учитель оружейных навыков',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `mcm_dead_locales_gossip_menu_option` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

