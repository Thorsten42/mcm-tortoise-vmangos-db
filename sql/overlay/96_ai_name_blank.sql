-- creature_template.ai_name: entries that have no AI name and no script in the reference world run no EventAI there (ai_name_blank.py).
-- Their ai_name goes back to ''. Old values stay in creature_template_ai_name_ref (first run only); reruns change nothing.
CREATE TABLE IF NOT EXISTS `creature_template_ai_name_ref` (`entry` int(10) unsigned NOT NULL, `patch` tinyint(3) unsigned NOT NULL DEFAULT 0, `ai_name` char(64) NOT NULL,
  PRIMARY KEY (`entry`, `patch`));
INSERT IGNORE INTO `creature_template_ai_name_ref` (`entry`, `patch`, `ai_name`)
 SELECT `entry`, `patch`, `ai_name` FROM `creature_template` WHERE `ai_name` = 'EventAI' AND (`entry` IN (1892, 1893, 1896, 3284, 3285, 3385, 5661, 6047, 11064, 11746, 16390) OR (`entry` IN (17055, 14599) AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` e WHERE e.`creature_id` = `entry`)));
UPDATE `creature_template` SET `ai_name` = '' WHERE `ai_name` = 'EventAI' AND (`entry` IN (1892, 1893, 1896, 3284, 3285, 3385, 5661, 6047, 11064, 11746, 16390) OR (`entry` IN (17055, 14599) AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` e WHERE e.`creature_id` = `entry`)));
