-- MCM-1402 / manager-1354: values the repo (1181dev) has changed after the overlay package (core modules/mod-tortoise-db-scripts/sql/import 40,45,46) took
-- its rows from the lab world. The package REPLACEs whole rows and would put the older value back; apply this file AFTER 40..53.
-- Found by tools/db/overlay_check.py (overlay value == tw_world_cur value, differs from the repo). 22 cells.
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` IN (50513,50533,60737,62496,62497,62498,80935,80938,80970,987000,50112,60738,62664,91928);
UPDATE `creature_template` SET `npc_flags` = 0 WHERE `entry` IN (81048,91001);
UPDATE `creature_template` SET `gossip_menu_id` = 5502902 WHERE `entry` = 50533;
UPDATE `gameobject_template` SET `data3` = 5500191 WHERE `entry` = 2010883;
UPDATE `quest_template` SET `SpecialFlags` = 2 WHERE `entry` = 42085;
UPDATE `quest_template` SET `StartScript` = 40107 WHERE `entry` IN (40107,40115);
UPDATE `quest_template` SET `StartScript` = 50316 WHERE `entry` = 50316;
