-- Dustwallow Marsh (map 1): the scripts of mod-zone-dustwallow-marsh as rows. Archmage Tervosh at Sentry Point
-- (trigger 1667 of 1265, his arrival, the guards' salute, the reward of 1265), Lady Jaina Proudmoore (her fight, her
-- gossip and the autograph of 558), Stinky Ignatz's escort (1222, 1270), Tabetha's Mana Surges (1957), Emberstrife's
-- fight and Balos Jacken's surrender. From the module as fixed at eb576216e (two commits on fork/1181dev).
--
-- The C++ keeps its script names, mod-zone-dustwallow-marsh is the switch. Loaded, a script found by name comes first, so
-- the ai_name, the menu and the creature_ai_* rows of the units are never read, the quest scripts step out on the
-- script-loaded test (230121), and the trigger's rows never run (the core starts them only where the C++ returns false).
-- Not loaded, the units run EventAI and the rows run. Nothing here touches script_name or script_waypoint. The Unforged
-- Seal needs no rows: its summoning spell ends it before its script would.
--
-- Known differences from the C++ are in the README.
--
-- Ids: 5500901-5500999 (each table numbers its own from 5500901, or a fixed id of the block), the quest scripts under 1222 and
-- 1270 (start), 1957 (one step after its own two) and 1265 (end), the path under 4880.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at
-- start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. dustwallow_marsh_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 4880 AND `ai_name` = '' AND `script_name` = 'npc_stinky_ignatz';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 4968 AND `ai_name` = '' AND `script_name` = 'npc_lady_jaina_proudmoore';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 6546 AND `ai_name` = '' AND `script_name` = 'npc_tabetha';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10321 AND `ai_name` = '' AND `script_name` = 'npc_emberstrife';
UPDATE `creature_template` SET `gossip_menu_id` = 5500930 WHERE `entry` = 4968 AND `gossip_menu_id` = 0 AND `script_name` = 'npc_lady_jaina_proudmoore';
UPDATE `creature_template` SET `faction` = 54 WHERE `entry` = 5089 AND `faction` = 84 AND `script_name` = 'npc_balos_jacken';

UPDATE `quest_template` SET `StartScript` = 1222 WHERE `entry` = 1222 AND `StartScript` IN (0, 1222);
UPDATE `quest_template` SET `StartScript` = 1270 WHERE `entry` = 1270 AND `StartScript` IN (0, 1270);
UPDATE `quest_template` SET `CompleteScript` = 1265 WHERE `entry` = 1265 AND `CompleteScript` IN (0, 1265);

DELETE FROM `broadcast_text` WHERE `entry` IN (5500980, 5500981, 5500982, 5500983);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(5500980, 'Nope, not here.', 'Nope, not here.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500981, 'Ah! There''s one!', 'Ah! There''s one!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500982, 'Come, $N! Let''s go over there and collect it!', 'Come, $N! Let''s go over there and collect it!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500983, 'I can make it from here. Thanks $N! And talk to my employer about a reward!', 'I can make it from here. Thanks $N! And talk to my employer about a reward!', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `locales_broadcast_text` WHERE `entry` IN (5500980, 5500981, 5500982, 5500983);
INSERT INTO `locales_broadcast_text`
(`entry`, `male_text_loc4`, `female_text_loc4`)
VALUES
(5500980, '不，不在这里。', '不，不在这里。'),
(5500981, '啊!有一个！', '啊!有一个！'),
(5500982, '来吧，$N！我们去那里收集吧！', '来吧，$N！我们去那里收集吧！'),
(5500983, '我可以从这里开始。谢谢$N！并与我的雇主讨论奖励事宜！', '我可以从这里开始。谢谢$N！并与我的雇主讨论奖励事宜！');

DELETE FROM `conditions` WHERE `condition_entry` IN (5500901, 5500902, 5500903, 5500904, 5500905, 5500906, 5500907, 5500908, 5500909, 5500910, 5500911, 5500912, 5500913, 5500914, 5500915, 5500916, 5500917, 5500918, 5500919, 5500920, 5500921, 5500922, 5500923, 5500924, 5500925, 5500926, 5500927, 5500928, 5500929, 5500930, 5500931, 5500932, 5500933, 5500934, 5500935, 5500936, 5500937, 5500938, 5500939, 5500940, 5500941, 5500942, 5500943, 5500944, 5500945, 5500946, 5500947, 5500948, 5500949, 5500950, 5500951, 5500952, 5500953, 5500954, 5500955);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5500901, 9, 1265, 1, 0, 0, 0),
(5500902, 16, 4967, 0, 0, 0, 2),
(5500903, 54, -3477, -4107, 17, 15, 0),
(5500904, 71, 0, 550914, 0, 0, 0),
(5500905, 71, 0, 550914, 0, 0, 1),
(5500906, 71, 0, 550912, 0, 0, 0),
(5500907, -1, 5500902, 116, 5500903, 5500905, 0),
(5500908, 80, 5500907, 50, 2, 1, 0),
(5500909, -1, 5500902, 116, 5500903, 5500904, 0),
(5500910, 80, 5500909, 50, 2, 1, 0),
(5500911, -3, 5500910, 0, 0, 0, 0),
(5500912, -1, 116, 5500903, 5500906, 0, 0),
(5500913, 71, 0, 550912, 0, 0, 2),
(5500914, 9, 1267, 2, 0, 0, 0),
(5500915, 8, 1267, 0, 0, 0, 0),
(5500916, -2, 5500914, 5500915, 0, 0, 0),
(5500917, 9, 558, 1, 0, 0, 0),
(5500918, 104, 0, 0, 0, 0, 3),
(5500919, 37, 0, 0, 0, 0, 2),
(5500920, -1, 116, 5500919, 309321, 0, 0),
(5500921, 80, 5500920, 25, 0, 1, 0),
(5500922, -3, 5500921, 0, 0, 0, 0),
(5500923, 16, 10955, 0, 0, 0, 2),
(5500924, 16, 4968, 0, 0, 0, 6),
(5500925, -1, 116, 5500923, 5500924, 0, 0),
(5500926, 80, 5500925, 150, 2, 1, 0),
(5500927, 66, -401810, -452524, 40, 0, 1),
(5500928, 36, 5500950, 0, 0, 0, 0),
(5500929, 25, 4, 100, 1222, 0, 0),
(5500930, 25, 4, 100, 1270, 0, 0),
(5500931, -1, 5500929, 5500930, 0, 0, 0),
(5500932, -1, 5500931, 999, 5500928, 0, 0),
(5500933, 9, 1222, 1, 0, 0, 0),
(5500934, 9, 1270, 1, 0, 0, 0),
(5500935, 9, 1222, 1, 0, 0, 1),
(5500936, -1, 5500935, 5500934, 0, 0, 0),
(5500937, 71, 0, 550960, 0, 0, 2),
(5500938, 71, 0, 550960, 0, 0, 3),
(5500939, 71, 1, 550901, 1, 0, 2),
(5500940, 71, 1, 550900, 0, 0, 2),
(5500941, -1, 5500940, 5500937, 0, 0, 0),
(5500942, 71, 2, 550902, 1, 0, 2),
(5500943, 71, 2, 550904, 1, 0, 2),
(5500944, 71, 2, 550906, 1, 0, 2),
(5500945, 9, 1957, 1, 0, 0, 0),
(5500946, 80, 5500945, 75, 1, 1, 0),
(5500947, -3, 5500946, 0, 0, 0, 0),
(5500948, 71, 0, 550975, 0, 0, 2),
(5500949, 71, 0, 550975, 0, 0, 3),
(5500950, 71, 1, 550976, 0, 0, 2),
(5500951, 41, 20, 2, 0, 0, 2),
(5500952, -1, 5500950, 5500951, 0, 0, 0),
(5500953, -2, 35023, 5500952, 0, 0, 0),
(5500954, -1, 5500953, 5500949, 0, 0, 0),
(5500955, 41, 59, 2, 0, 0, 3);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(999, 43, 0, 0, 0, 0, 3),
(1000, 46, 0, 0, 0, 0, 2),
(35023, 41, 19, 2, 0, 0, 2),
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(309321, 44, 0, 0, 0, 0, 0),
(329042, 41, 59, 2, 0, 0, 2),
(509001, 43, 0, 0, 0, 0, 2),
(3057030, 104, 0, 0, 0, 0, 2);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 1667 AND `script_id` = 5500910;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(1667, 5500910, 5500901, 3, 'Dustwallow Marsh - Sentry Point, a living player not a GM with 1265 incomplete');

DELETE FROM `gossip_menu` WHERE `entry` IN (5500930, 5500932);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(5500930, 3157, 0, 0),
(5500930, 3158, 0, 5500916),
(5500932, 7012, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 5500930 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(5500930, 0, 0, 'I know this is rather silly but i have a young ward who is a bit shy and would like your autograph.', 0, 1, 1, 5500932, 0, 5500931, 0, 0, '', 0, 5500917);

DELETE FROM `gossip_scripts` WHERE `id` IN (5500931);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500931, 0, 0, 15, 23122, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - the player casts Jaina''s Autograph on himself (dustwallow_marsh.cpp:439)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (1222, 1270);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1222, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the module loaded: its hook did it'),
(1222, 0, 1, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - in a fight: no start (dustwallow_marsh.cpp:570)'),
(1222, 0, 2, 32, 5500928, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - an escort on: no second'),
(1222, 0, 3, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - no npc flags while escorting (ScriptedEscortAI.cpp:517)'),
(1222, 0, 4, 61, 5500950, 4294967295, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 5500951, 0, 0, 0, 0, 0, 'Stinky Ignatz - the escort, failed at his death or the loss of the escort'),
(1222, 0, 5, 22, 113, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - escorting: faction 113 (dustwallow_marsh.cpp:574)'),
(1222, 0, 6, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - stands (dustwallow_marsh.cpp:575)'),
(1222, 0, 7, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - walks (dustwallow_marsh.cpp:571)'),
(1222, 0, 8, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the path, the first move after 2.5 s'),
(1222, 0, 9, 115, 5500950, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the player check, first at 1 s (ScriptedEscortAI.cpp:523)'),
(1270, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the module loaded: its hook did it'),
(1270, 0, 1, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - in a fight: no start (dustwallow_marsh.cpp:570)'),
(1270, 0, 2, 32, 5500928, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - an escort on: no second'),
(1270, 0, 3, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - no npc flags while escorting (ScriptedEscortAI.cpp:517)'),
(1270, 0, 4, 61, 5500950, 4294967295, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 5500951, 0, 0, 0, 0, 0, 'Stinky Ignatz - the escort, failed at his death or the loss of the escort'),
(1270, 0, 5, 22, 113, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - escorting: faction 113 (dustwallow_marsh.cpp:574)'),
(1270, 0, 6, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - stands (dustwallow_marsh.cpp:575)'),
(1270, 0, 7, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - walks (dustwallow_marsh.cpp:571)'),
(1270, 0, 8, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the path, the first move after 2.5 s'),
(1270, 0, 9, 115, 5500950, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the player check, first at 1 s (ScriptedEscortAI.cpp:523)');
-- 1957 keeps its two line rows: the rows' one step after them starts the surges
DELETE FROM `quest_start_scripts` WHERE `id` = 1957 AND `command` = 39 AND `datalong` = 5500960;
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1957, 0, 10, 39, 5500960, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230121, 'Tabetha - the surges, at every accept (dustwallow_marsh.cpp:793)');

DELETE FROM `quest_end_scripts` WHERE `id` IN (1265);
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1265, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - the module loaded: its hook did it'),
(1265, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1751, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - the line at the reward of 1265 (dustwallow_marsh.cpp:209)'),
(1265, 0, 2, 15, 7120, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - Proudmoore''s Defense on the player, triggered (dustwallow_marsh.cpp:213)');

DELETE FROM `creature_ai_events` WHERE `id` IN (5500910, 5500930, 5500931, 5500932, 5500950, 5500951, 5500952, 5500953, 5500954, 5500955, 5500956, 5500957, 5500960, 5500961, 5500962, 5500963, 5500964, 5500965, 5500966, 5500967, 5500968, 5500970, 5500971, 5500972, 5500973, 5500975, 5500976, 5500977, 5500978, 5500979);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5500910, 4967, 5500913, 38, 0, 100, 128, 0, 0, 0, 0, 5500910, 0, 0, 'Archmage Tervosh - the end of his wait at Sentry Point'),
(5500930, 4968, 0, 0, 0, 100, 129, 0, 0, 1, 1, 5500930, 0, 0, 'Lady Jaina Proudmoore - every update: casting or not'),
(5500931, 4968, 0, 0, 2, 100, 132, 15000, 15000, 0, 0, 5500931, 0, 0, 'Lady Jaina Proudmoore - her special, first in 15 s, counted out of a cast (dustwallow_marsh.cpp:331)'),
(5500932, 4968, 0, 0, 2, 100, 132, 3000, 3000, 0, 0, 5500932, 0, 0, 'Lady Jaina Proudmoore - her spell, first in 3 s, counted out of a cast (dustwallow_marsh.cpp:330)'),
(5500950, 4880, 5500928, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 5500950, 0, 0, 'Stinky Ignatz - the escort player check, out of a fight'),
(5500951, 4880, 5500928, 6, 0, 100, 0, 0, 0, 0, 0, 5500951, 0, 0, 'Stinky Ignatz - death during the escort'),
(5500952, 4880, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5500952, 0, 0, 'Stinky Ignatz - aggro, every fight'),
(5500953, 4880, 5500928, 29, 0, 100, 1, 2, 0, 0, 0, 5500953, 0, 0, 'Stinky Ignatz - point 0'),
(5500954, 4880, 5500928, 29, 0, 100, 1, 2, 8, 0, 0, 5500954, 0, 0, 'Stinky Ignatz - point 8'),
(5500955, 4880, 5500928, 29, 0, 100, 1, 2, 16, 0, 0, 5500955, 0, 0, 'Stinky Ignatz - point 16'),
(5500956, 4880, 5500928, 29, 0, 100, 1, 2, 18, 0, 0, 5500956, 0, 0, 'Stinky Ignatz - point 18'),
(5500957, 4880, 5500928, 29, 0, 100, 1, 2, 24, 0, 0, 5500957, 0, 0, 'Stinky Ignatz - point 24'),
(5500960, 6546, 1000, 38, 0, 100, 129, 0, 0, 60000, 60000, 5500960, 0, 0, 'Tabetha - every 60 s, her flags'),
(5500961, 6546, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5500961, 0, 0, 'Tabetha - her spawn'),
(5500962, 6546, 0, 7, 0, 100, 1024, 0, 0, 0, 0, 5500962, 0, 0, 'Tabetha - her evade'),
(5500963, 6546, 0, 17, 0, 100, 1, 6550, 0, 0, 0, 5500963, 0, 0, 'Tabetha - a Mana Surge summoned'),
(5500964, 6546, 5500939, 25, 0, 100, 1, 6550, 0, 0, 0, 5500964, 0, 0, 'Tabetha - a Mana Surge dead'),
(5500965, 6546, 5500937, 38, 0, 100, 128, 0, 0, 0, 0, 5500965, 0, 0, 'Tabetha - a wave'),
(5500966, 6546, 5500937, 38, 0, 100, 129, 0, 0, 1000, 1000, 5500966, 0, 0, 'Tabetha - the player check, every second'),
(5500967, 6546, 5500937, 38, 0, 100, 128, 0, 0, 0, 0, 5500967, 0, 0, 'Tabetha - the end of the 10 min'),
(5500968, 6546, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5500968, 0, 0, 'Tabetha - aggro, every fight'),
(5500970, 10321, 0, 0, 0, 100, 137, 6000, 8000, 6000, 8000, 5500970, 0, 0, 'Emberstrife - Cleave, every 6-8 s'),
(5500971, 10321, 0, 0, 0, 100, 137, 8000, 12000, 8000, 12000, 5500971, 0, 0, 'Emberstrife - Flame Breath, every 8-12 s'),
(5500972, 10321, 0, 0, 0, 100, 129, 0, 0, 1, 1, 5500972, 0, 0, 'Emberstrife - every update: below 60 % or not'),
(5500973, 10321, 329042, 0, 2, 100, 137, 0, 0, 120500, 120500, 5500973, 0, 0, 'Emberstrife - Frenzy below 60 %, again after 120.5 s counted below 60 % (dustwallow_marsh.cpp:856, 863)'),
(5500975, 5089, 5500954, 0, 0, 100, 128, 0, 0, 0, 0, 5500975, 0, 0, 'Balos Jacken - with a victim, every update: below 20 %, or the last hit left him at 20 % or below and he is below 21 % (dustwallow_marsh.cpp:951)'),
(5500976, 5089, 5500948, 38, 0, 100, 128, 0, 0, 0, 0, 5500976, 0, 0, 'Balos Jacken - the end of his 90 s'),
(5500977, 5089, 0, 37, 0, 100, 1, 100, 0, 0, 0, 5500977, 0, 0, 'Balos Jacken - every hit, before the next rule'),
(5500978, 5089, 0, 37, 0, 100, 1, 20, 0, 0, 0, 5500978, 0, 0, 'Balos Jacken - a hit that leaves him at 20 % or below: health left * 100 <= max * 20'),
(5500979, 5089, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5500979, 0, 0, 'Balos Jacken - his spawn and every respawn');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5500910, 5500930, 5500931, 5500932, 5500950, 5500951, 5500952, 5500953, 5500954, 5500955, 5500956, 5500957, 5500960, 5500961, 5500962, 5500963, 5500964, 5500965, 5500966, 5500967, 5500968, 5500970, 5500971, 5500972, 5500973, 5500975, 5500976, 5500977, 5500978, 5500979);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500910, 0, 0, 114, 0, 550914, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - teleports back (dustwallow_marsh.cpp:169)'),
(5500910, 0, 1, 15, 7077, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - the leaving visual (dustwallow_marsh.cpp:165)'),
(5500910, 0, 2, 39, 5500914, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - gone in 2 s'),
(5500930, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3057030, 'Lady Jaina Proudmoore - casting: her timers wait (dustwallow_marsh.cpp:336)'),
(5500930, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500918, 'Lady Jaina Proudmoore - not casting: her timers count'),
(5500931, 0, 0, 39, 5500936, 5500937, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - the Water Elemental 1 in 5, else the Teleport (dustwallow_marsh.cpp:341)'),
(5500932, 0, 0, 39, 5500933, 5500934, 5500935, 0, 0, 0, 0, 0, 40, 40, 20, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - Fireball, Fire Blast or Blizzard: 2 in 5, 2 in 5, 1 in 5 (dustwallow_marsh.cpp:370)'),
(5500950, 0, 0, 62, 5500950, 0, 0, 0, 5500950, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500932, 'Stinky Ignatz - the player and his group lost: the escort fails'),
(5500950, 0, 1, 115, 5500950, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500928, 'Stinky Ignatz - the next check in 5 s (ScriptedEscortAI.cpp:327)'),
(5500951, 0, 0, 70, 1222, 0, 0, 0, 5500950, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the death fails 1222 for the group (ScriptedEscortAI.cpp:178)'),
(5500951, 0, 1, 70, 1270, 0, 0, 0, 5500950, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the death fails 1270 for the group'),
(5500951, 0, 2, 62, 5500950, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the escort over, its failure script not run twice'),
(5500952, 0, 0, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - no melee (dustwallow_marsh.cpp:559)'),
(5500953, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1610, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the start line (dustwallow_marsh.cpp:490)'),
(5500954, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500980, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - point 8 (dustwallow_marsh.cpp:493)'),
(5500955, 0, 0, 9, 11757, 900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the Bogbean Plant within 40 yd back (dustwallow_marsh.cpp:499)'),
(5500955, 0, 1, 39, 5500953, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - point 16, his lines out of a fight (dustwallow_marsh.cpp:496)'),
(5500956, 0, 0, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - kneels (dustwallow_marsh.cpp:503)'),
(5500956, 0, 1, 39, 5500954, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - point 18, the plant out of a fight (dustwallow_marsh.cpp:502)'),
(5500957, 0, 0, 0, 0, 0, 0, 0, 5500950, 0, 21, 16, 5500983, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the end line to the player (dustwallow_marsh.cpp:508)'),
(5500957, 0, 1, 7, 1222, 0, 2, 0, 5500950, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500933, 'Stinky Ignatz - 1222 for the group of a player on it (dustwallow_marsh.cpp:510)'),
(5500957, 0, 2, 7, 1270, 0, 2, 0, 5500950, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500936, 'Stinky Ignatz - else 1270 (dustwallow_marsh.cpp:512)'),
(5500957, 0, 3, 39, 5500952, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the end of his path in the same update (ScriptedEscortAI.cpp:433)'),
(5500960, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 509001, 'Tabetha - in a fight: evades (dustwallow_marsh.cpp:702)'),
(5500960, 0, 1, 2, 147, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - gossip and quest giver (dustwallow_marsh.cpp:704)'),
(5500960, 0, 2, 2, 46, 768, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - immune to players and npcs (dustwallow_marsh.cpp:705)'),
(5500961, 0, 0, 39, 5500961, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - her spawn: reset (dustwallow_marsh.cpp:609)'),
(5500962, 0, 0, 39, 5500961, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - her evade: reset'),
(5500963, 0, 0, 114, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - one more alive (dustwallow_marsh.cpp:674)'),
(5500964, 0, 0, 114, 1, 4294967295, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - one fewer, only above 0 (dustwallow_marsh.cpp:656)'),
(5500964, 0, 1, 115, 5500965, 1000, 0, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500941, 'Tabetha - the last one dead: the next wave in 1-5 s (dustwallow_marsh.cpp:741)'),
(5500965, 0, 0, 10, 6550, 600000, 0, 0, 0, 0, 0, 0, 786432, 0, -1, 76801, -4019.22, -3383.91, 38.2265, 0, 0, 'Tabetha - Mana Surge 1, within 3 yd of the point, a random facing, for 10 min (dustwallow_marsh.cpp:749, 670, 671)'),
(5500965, 0, 1, 10, 6550, 600000, 0, 0, 0, 0, 0, 0, 786432, 0, -1, 76801, -4019.22, -3383.91, 38.2265, 0, 0, 'Tabetha - Mana Surge 2, within 3 yd of the point, a random facing, for 10 min (dustwallow_marsh.cpp:749, 670, 671)'),
(5500965, 0, 2, 10, 6550, 600000, 0, 0, 0, 0, 0, 0, 786432, 0, -1, 76801, -4019.22, -3383.91, 38.2265, 0, 5500942, 'Tabetha - Mana Surge 3, within 3 yd of the point, a random facing, for 10 min (dustwallow_marsh.cpp:753, 670, 671)'),
(5500965, 0, 3, 10, 6550, 600000, 0, 0, 0, 0, 0, 0, 786432, 0, -1, 76801, -4019.22, -3383.91, 38.2265, 0, 5500943, 'Tabetha - Mana Surge 4, within 3 yd of the point, a random facing, for 10 min (dustwallow_marsh.cpp:757, 670, 671)'),
(5500965, 0, 4, 10, 6550, 600000, 0, 0, 0, 0, 0, 0, 786432, 0, -1, 76801, -4019.22, -3383.91, 38.2265, 0, 5500944, 'Tabetha - Mana Surge 5, within 3 yd of the point, a random facing, for 10 min (dustwallow_marsh.cpp:760, 670, 671)'),
(5500965, 0, 5, 114, 2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - one more wave (dustwallow_marsh.cpp:764)'),
(5500966, 0, 0, 39, 5500962, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 5500947, 'Tabetha - no player with 1957 incomplete within 75 yd: the end (dustwallow_marsh.cpp:717)'),
(5500967, 0, 0, 39, 5500962, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - 10 min over: the end (dustwallow_marsh.cpp:772)'),
(5500968, 0, 0, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - no melee'),
(5500970, 0, 0, 15, 19983, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emberstrife - Cleave on the victim (dustwallow_marsh.cpp:840)'),
(5500971, 0, 0, 15, 9573, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emberstrife - Flame Breath on the victim (dustwallow_marsh.cpp:849)'),
(5500972, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500955, 'Emberstrife - 60 % or more: the frenzy timer waits (dustwallow_marsh.cpp:856)'),
(5500972, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329042, 'Emberstrife - below 60 %: the frenzy timer counts'),
(5500973, 0, 0, 15, 8269, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Emberstrife - Frenzy (dustwallow_marsh.cpp:860)'),
(5500973, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7797, 0, 0, 0, 0, 0, 0, 0, 0, 'Emberstrife - the frenzy emote (dustwallow_marsh.cpp:862)'),
(5500975, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1756, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - his surrender line (dustwallow_marsh.cpp:952)'),
(5500975, 0, 1, 22, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - friendly (dustwallow_marsh.cpp:953)'),
(5500975, 0, 2, 73, 0, 0, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - his victim stops fighting (dustwallow_marsh.cpp:955)'),
(5500975, 0, 3, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - he stops fighting (dustwallow_marsh.cpp:956)'),
(5500975, 0, 4, 3, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, -3919.62, -2834.91, 43.1518, 4.67061, 0, 'Balos Jacken - walks back to his spawn (dustwallow_marsh.cpp:962)'),
(5500975, 0, 5, 114, 0, 550975, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - surrendered'),
(5500975, 0, 6, 115, 5500976, 90000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - back in 90 s (dustwallow_marsh.cpp:922)'),
(5500976, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - no longer surrendered'),
(5500976, 0, 1, 71, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - gone and back at once (dustwallow_marsh.cpp:940)'),
(5500977, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - a hit: not yet at 20 %'),
(5500978, 0, 0, 114, 1, 550976, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - this hit leaves him at 20 % or below (dustwallow_marsh.cpp:951)'),
(5500979, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Balos Jacken - a new life: no hit yet (the object data outlives a death)');

DELETE FROM `generic_scripts` WHERE `id` IN (5500910, 5500911, 5500912, 5500913, 5500914, 5500915, 5500933, 5500934, 5500935, 5500936, 5500937, 5500951, 5500952, 5500953, 5500954, 5500960, 5500961, 5500962, 5500963);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500910, 0, 0, 7, 1265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - 1265 complete for the player (dustwallow_marsh.cpp:234)'),
(5500910, 0, 1, 68, 5500915, 2, 4967, 50, 0, 0, 0, 0, 5500912, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - one waiting at the point waits 60 s again (dustwallow_marsh.cpp:270)'),
(5500910, 0, 2, 32, 5500908, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - one at the point still in the event: no other (dustwallow_marsh.cpp:247)'),
(5500910, 0, 3, 10, 4967, 0, 0, 0, 0, 0, 0, 0, 2, 5500911, -1, 8, -3476.86084, -4106.740723, 17.107151, 5.420159, 5500911, 'Archmage Tervosh - none there: summoned at the point, active (dustwallow_marsh.cpp:250)'),
(5500910, 0, 4, 10, 4967, 0, 0, 0, 0, 0, 0, 0, 2, 5500912, -1, 8, -3476.86084, -4106.740723, 17.107151, 5.420159, 5500910, 'Archmage Tervosh - one teleporting back: a new one, invisible first (dustwallow_marsh.cpp:275)'),
(5500911, 0, 0, 4, 46, 640, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - not attackable, immune to npcs (dustwallow_marsh.cpp:259)'),
(5500911, 0, 1, 114, 0, 550911, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - in the event (dustwallow_marsh.cpp:263)'),
(5500911, 1001, 2, 15, 7141, 0, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - the arrival visual (dustwallow_marsh.cpp:124)'),
(5500911, 3002, 3, 68, 5500913, 2, 5085, 10, 0, 0, 0, 516, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - the guards within 10 yd, alive and out of a fight, salute him (dustwallow_marsh.cpp:140, 145)'),
(5500911, 3002, 4, 114, 0, 550912, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - waits (dustwallow_marsh.cpp:154)'),
(5500911, 3002, 5, 115, 5500910, 60000, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - for 60 s (dustwallow_marsh.cpp:51)'),
(5500912, 0, 0, 4, 46, 640, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - not attackable, immune to npcs (dustwallow_marsh.cpp:259)'),
(5500912, 0, 1, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - invisible (dustwallow_marsh.cpp:284)'),
(5500912, 0, 2, 114, 0, 550913, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - in the event, before his arrival (dustwallow_marsh.cpp:290)'),
(5500912, 3001, 3, 103, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - visible after 3 s (dustwallow_marsh.cpp:289, 110)'),
(5500912, 4002, 4, 15, 7141, 0, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - the arrival visual (dustwallow_marsh.cpp:124)'),
(5500912, 6003, 5, 68, 5500913, 2, 5085, 10, 0, 0, 0, 516, 1100, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - the guards within 10 yd, alive and out of a fight, salute him (dustwallow_marsh.cpp:140, 145)'),
(5500912, 6003, 6, 114, 0, 550912, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - waits (dustwallow_marsh.cpp:154)'),
(5500912, 6003, 7, 115, 5500910, 60000, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - for 60 s (dustwallow_marsh.cpp:51)'),
(5500913, 0, 0, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theramore Guard - faces Tervosh (dustwallow_marsh.cpp:148)'),
(5500913, 0, 1, 1, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Theramore Guard - salutes (dustwallow_marsh.cpp:150)'),
(5500914, 2001, 0, 18, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - gone 2 s after the visual (dustwallow_marsh.cpp:168, 180)'),
(5500915, 0, 0, 115, 5500910, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archmage Tervosh - a new player: 60 s again (dustwallow_marsh.cpp:87)'),
(5500933, 0, 0, 115, 5500932, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - a failed cast leaves the timer due'),
(5500933, 0, 1, 15, 20678, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - 20678 on the victim (dustwallow_marsh.cpp:375)'),
(5500933, 0, 2, 115, 5500932, 3000, 0, 10000, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - cast: the next in 3-10 s'),
(5500934, 0, 0, 115, 5500932, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - a failed cast leaves the timer due'),
(5500934, 0, 1, 15, 20679, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - 20679 on the victim (dustwallow_marsh.cpp:382)'),
(5500934, 0, 2, 115, 5500932, 3000, 0, 10000, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - cast: the next in 3-10 s'),
(5500935, 0, 0, 115, 5500932, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - no target or a failed cast leaves the timer due'),
(5500935, 0, 1, 32, 5500922, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - no unfriendly unit within 25 yd (dustwallow_marsh.cpp:388)'),
(5500935, 0, 2, 15, 20680, 16384, 0, 0, 25, 16, 36, 8, 0, 0, 0, 0, 0, 0, 0, 0, 5500920, 'Lady Jaina Proudmoore - Blizzard on a random one within 25 yd (dustwallow_marsh.cpp:390)'),
(5500935, 0, 3, 115, 5500932, 1000, 0, 3000, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - cast: the next in 1-3 s (dustwallow_marsh.cpp:391)'),
(5500936, 0, 0, 39, 5500937, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 5500926, 'Lady Jaina Proudmoore - her Water Elemental out: the Teleport instead'),
(5500936, 0, 1, 32, 5500926, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - her Water Elemental out'),
(5500936, 0, 2, 115, 5500931, 10000, 0, 20000, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - the next special in 10-20 s, cast or not (dustwallow_marsh.cpp:345)'),
(5500936, 0, 3, 15, 20681, 16384, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - the Water Elemental (dustwallow_marsh.cpp:344)'),
(5500937, 0, 0, 115, 5500931, 10000, 0, 30000, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - the next special in 10-30 s, cast or not (dustwallow_marsh.cpp:349)'),
(5500937, 0, 1, 15, 20682, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Jaina Proudmoore - the Teleport on the victim (dustwallow_marsh.cpp:350)'),
(5500937, 0, 2, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -101, 0, 0, 0, 5500927, 'Lady Jaina Proudmoore - herself beyond 40 yd of her tower: the victim dropped from her threat (dustwallow_marsh.cpp:354, 360)'),
(5500951, 0, 0, 70, 1222, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - lost or dead: 1222 failed'),
(5500951, 0, 1, 70, 1270, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - lost or dead: 1270 failed'),
(5500951, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - his home his spawn point'),
(5500951, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Stinky Ignatz - gone, back at his respawn (ScriptedEscortAI.cpp:336)'),
(5500952, 0, 0, 62, 5500950, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - the end of his path (ScriptedEscortAI.cpp:262)'),
(5500952, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - a quest giver again'),
(5500952, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - his home his spawn point'),
(5500952, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - gone until his respawn'),
(5500953, 3001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 5500981, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - 3 s on, out of a fight (dustwallow_marsh.cpp:535)'),
(5500953, 4001, 1, 0, 0, 0, 0, 0, 5500950, 0, 21, 2576, 5500982, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - 4 s on, to the player (dustwallow_marsh.cpp:529)'),
(5500954, 1001, 0, 81, 11757, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - 1 s on, the plant within 10 yd gone (dustwallow_marsh.cpp:550)'),
(5500954, 1001, 1, 28, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - stands (dustwallow_marsh.cpp:551)'),
(5500954, 2001, 2, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 1617, 0, 0, 0, 0, 0, 0, 0, 0, 'Stinky Ignatz - 2 s on (dustwallow_marsh.cpp:542)'),
(5500960, 0, 0, 9, 28294, 600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500938, 'Tabetha - the Mana Rift within 50 yd there for 10 min (dustwallow_marsh.cpp:733)'),
(5500960, 0, 1, 115, 5500965, 1000, 0, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500938, 'Tabetha - the first wave in 1-5 s'),
(5500960, 0, 2, 114, 0, 550960, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - the surges run (dustwallow_marsh.cpp:638)'),
(5500960, 0, 3, 115, 5500967, 600100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - for 10 min again (dustwallow_marsh.cpp:635)'),
(5500960, 0, 4, 115, 5500966, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - the player check in 1 s'),
(5500961, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - no surges (dustwallow_marsh.cpp:631)'),
(5500961, 0, 1, 114, 1, 550900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - none alive (dustwallow_marsh.cpp:629)'),
(5500961, 0, 2, 114, 2, 550900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - the first wave next (dustwallow_marsh.cpp:628)'),
(5500961, 0, 3, 115, 5500965, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Tabetha - no wave'),
(5500961, 0, 4, 115, 5500967, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Tabetha - no end'),
(5500961, 0, 5, 115, 5500966, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Tabetha - no check'),
(5500961, 0, 6, 115, 5500960, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - her flags put back in 60 s (dustwallow_marsh.cpp:697)'),
(5500962, 0, 0, 68, 5500963, 2, 6550, 75, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - the living Mana Surges within 75 yd gone (dustwallow_marsh.cpp:682)'),
(5500962, 0, 1, 39, 5500961, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Tabetha - reset'),
(5500963, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mana Surge - gone (dustwallow_marsh.cpp:688)');

DELETE FROM `creature_movement_template` WHERE `entry` = 4880;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(4880, 1, -2646.43, -3436.07, 35.3732, 100, 0, 0, 0),
(4880, 2, -2682.3, -3457.25, 34.7593, 100, 0, 0, 0),
(4880, 3, -2713.53, -3457.03, 34.2385, 100, 0, 0, 0),
(4880, 4, -2725.97, -3458.33, 34.5506, 100, 0, 0, 0),
(4880, 5, -2758.55, -3460.63, 31.5362, 100, 3000, 0, 0),
(4880, 6, -2776.27, -3484.48, 32.2331, 100, 0, 0, 0),
(4880, 7, -2786.71, -3492.94, 31.0815, 100, 0, 0, 0),
(4880, 8, -2792.46, -3492.61, 30.9467, 100, 0, 0, 0),
(4880, 9, -2796.86, -3487.91, 30.6505, 100, 5000, 0, 0),
(4880, 10, -2788.68, -3502.16, 30.8896, 100, 0, 0, 0),
(4880, 11, -2788.7, -3510.47, 30.8427, 100, 0, 0, 0),
(4880, 12, -2795.91, -3521.22, 31.1912, 100, 0, 0, 0),
(4880, 13, -2806.05, -3515.57, 29.5638, 100, 0, 0, 0),
(4880, 14, -2809.99, -3513.27, 30.3906, 100, 0, 0, 0),
(4880, 15, -2826.27, -3531.41, 33.0932, 100, 0, 0, 0),
(4880, 16, -2830.66, -3567.24, 29.6191, 100, 0, 0, 0),
(4880, 17, -2815.27, -3566.94, 30.3434, 100, 3000, 0, 0),
(4880, 18, -2819.56, -3591.9, 30.3798, 100, 0, 0, 0),
(4880, 19, -2820.35, -3594.76, 31.1295, 100, 3000, 0, 0),
(4880, 20, -2838.22, -3589.1, 35.6264, 100, 0, 0, 0),
(4880, 21, -2848.4, -3571.17, 37.6296, 100, 0, 0, 0),
(4880, 22, -2855.69, -3557.87, 40.0811, 100, 0, 0, 0),
(4880, 23, -2864.5, -3550.97, 41.4712, 100, 0, 0, 0),
(4880, 24, -2885.06, -3535.7, 34.445, 100, 0, 0, 0),
(4880, 25, -2894.79, -3540.09, 34.2761, 100, 0, 0, 0);

-- 2026-11-16 Dustwallow Marsh rows, the common conditions they borrow by id (999, 1000, 35023, 230121, 230130, 309321,
-- 329042, 509001, 3057030): `conditions` is unique on (type, value1-4, flags), so where another id already holds the
-- same values the rows' INSERT IGNORE was ignored and every row naming the id was skipped at load. Each id is looked
-- up by its values here, and the rows the Dustwallow Marsh rows wrote that name it point at the id holding them.
-- Nothing changes where the id holds its values itself. An AND / OR operand must be lower than its own entry, so it
-- is pointed only at a lower holder. 35023 is named only by the OR 5500953, and its holder can be higher: the rows
-- move off it to an own leaf 5500956 of the same values with flag 0x4 (inert for a health percent), a new OR 5500957
-- and AND 5500958 above it, Balos Jacken's event on 5500958, and 5500953 and 5500954 gone. Safe to run twice; a
-- restart loads the conditions.
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3);
UPDATE `conditions` SET `value2` = @shared_cond WHERE ((`condition_entry` = 5500932)) AND `type` < 0 AND `value2` = 999 AND @shared_cond IS NOT NULL AND @shared_cond <> 999 AND @shared_cond < `condition_entry`;
UPDATE `quest_start_scripts` SET `datalong` = @shared_cond WHERE ((`id` = 1222 AND `delay` = 0 AND `priority` = 1 AND `command` = 32) OR (`id` = 1270 AND `delay` = 0 AND `priority` = 1 AND `command` = 32)) AND `command` IN (32) AND `datalong` = 999 AND @shared_cond IS NOT NULL AND @shared_cond <> 999;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2);
UPDATE `creature_ai_events` SET `condition_id` = @shared_cond WHERE ((`id` = 5500960)) AND `condition_id` = 1000 AND @shared_cond IS NOT NULL AND @shared_cond <> 1000;
UPDATE `generic_scripts` SET `condition_id` = @shared_cond WHERE ((`id` = 5500951 AND `delay` = 0 AND `priority` = 3 AND `command` = 18 AND `datalong` = 0)) AND `condition_id` = 1000 AND @shared_cond IS NOT NULL AND @shared_cond <> 1000;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3);
UPDATE `quest_end_scripts` SET `datalong` = @shared_cond WHERE ((`id` = 1265 AND `delay` = 0 AND `priority` = 0 AND `command` = 32)) AND `command` IN (32) AND `datalong` = 230121 AND @shared_cond IS NOT NULL AND @shared_cond <> 230121;
UPDATE `quest_start_scripts` SET `condition_id` = @shared_cond WHERE ((`id` = 1957 AND `delay` = 0 AND `priority` = 10 AND `command` = 39 AND `datalong` = 5500960)) AND `condition_id` = 230121 AND @shared_cond IS NOT NULL AND @shared_cond <> 230121;
UPDATE `quest_start_scripts` SET `datalong` = @shared_cond WHERE ((`id` = 1222 AND `delay` = 0 AND `priority` = 0 AND `command` = 32) OR (`id` = 1270 AND `delay` = 0 AND `priority` = 0 AND `command` = 32)) AND `command` IN (32) AND `datalong` = 230121 AND @shared_cond IS NOT NULL AND @shared_cond <> 230121;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 25 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
UPDATE `quest_start_scripts` SET `dataint3` = @shared_cond WHERE ((`id` = 1222 AND `delay` = 0 AND `priority` = 4 AND `command` = 61 AND `datalong` = 5500950) OR (`id` = 1270 AND `delay` = 0 AND `priority` = 4 AND `command` = 61 AND `datalong` = 5500950)) AND `command` IN (61, 63, 69) AND `dataint3` = 230130 AND @shared_cond IS NOT NULL AND @shared_cond <> 230130;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 44 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
UPDATE `conditions` SET `value3` = @shared_cond WHERE ((`condition_entry` = 5500920)) AND `type` < 0 AND `value3` = 309321 AND @shared_cond IS NOT NULL AND @shared_cond <> 309321 AND @shared_cond < `condition_entry`;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 41 AND `value1` = 59 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2);
UPDATE `creature_ai_events` SET `condition_id` = @shared_cond WHERE ((`id` = 5500973)) AND `condition_id` = 329042 AND @shared_cond IS NOT NULL AND @shared_cond <> 329042;
UPDATE `creature_ai_scripts` SET `condition_id` = @shared_cond WHERE ((`id` = 5500972 AND `delay` = 0 AND `priority` = 1 AND `command` = 44 AND `datalong` = 0)) AND `condition_id` = 329042 AND @shared_cond IS NOT NULL AND @shared_cond <> 329042;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2);
UPDATE `creature_ai_scripts` SET `condition_id` = @shared_cond WHERE ((`id` = 5500960 AND `delay` = 0 AND `priority` = 0 AND `command` = 33 AND `datalong` = 0)) AND `condition_id` = 509001 AND @shared_cond IS NOT NULL AND @shared_cond <> 509001;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 104 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2);
UPDATE `creature_ai_scripts` SET `condition_id` = @shared_cond WHERE ((`id` = 5500930 AND `delay` = 0 AND `priority` = 0 AND `command` = 44 AND `datalong` = 1)) AND `condition_id` = 3057030 AND @shared_cond IS NOT NULL AND @shared_cond <> 3057030;
SET @shared_lift = (SELECT COUNT(*) FROM `conditions` WHERE (`condition_entry` = 5500953 AND `type` = -2 AND `value1` = 35023 AND `value2` = 5500952 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0) OR (`condition_entry` = 5500954 AND `type` = -1 AND `value1` = 5500953 AND `value2` = 5500949 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0));
DELETE FROM `conditions` WHERE `condition_entry` IN (5500956, 5500957, 5500958) AND @shared_lift > 0;
SET @shared_leaf = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 41 AND `value1` = 19 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 6);
SET @shared_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @shared_lift > 0 AND @shared_leaf >= 5500957);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`) SELECT 5500956, 41, 19, 2, 0, 0, 6 FROM DUAL WHERE @shared_lift > 0 AND @shared_leaf IS NULL;
SET @shared_leaf = IFNULL(@shared_leaf, 5500956);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`) SELECT 5500957, -2, @shared_leaf, 5500952, 0, 0, 0 FROM DUAL WHERE @shared_lift > 0;
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`) SELECT 5500958, -1, 5500957, 5500949, 0, 0, 0 FROM DUAL WHERE @shared_lift > 0;
DELETE FROM `conditions` WHERE @shared_lift > 0 AND ((`condition_entry` = 5500953 AND `type` = -2 AND `value1` = 35023 AND `value2` = 5500952 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0) OR (`condition_entry` = 5500954 AND `type` = -1 AND `value1` = 5500953 AND `value2` = 5500949 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0));
UPDATE `creature_ai_events` SET `condition_id` = 5500958 WHERE `id` = 5500975 AND `condition_id` = 5500954 AND EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5500958 AND `type` = -1 AND `value1` = 5500957 AND `value2` = 5500949 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);

-- Lady Jaina Proudmoore's quest window (update 20261118460000): while 1324 is complete or rewarded, 1267 is neither and 558
-- is not incomplete, her menu opens the quest window (gossip option 20), as the C++ does.
DELETE FROM `conditions` WHERE `condition_entry` IN (5500959, 5500960, 5500961, 5500962, 5500963, 5500964) AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
-- 5500959: 1324 complete, not rewarded
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500959, 9, 1324, 2, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
-- 5500960: 1324 rewarded
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500960, 8, 1324, 0, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
-- 5500961: 1324 complete or rewarded (QUEST_STATUS_COMPLETE)
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500961, -2, 5500959, 5500960, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
-- 5500962: 1267 neither complete nor rewarded
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500962, -2, 5500914, 5500915, 0, 0, 1 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
-- 5500963: 558 not incomplete
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500963, 9, 558, 1, 0, 0, 1 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
-- 5500964: the quest window
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500964, -1, 5500961, 5500962, 5500963, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
DELETE FROM `gossip_menu_option` WHERE `menu_id` = 5500930 AND `id` = 1 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
INSERT INTO `gossip_menu_option` (`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
SELECT 5500930, 1, 0, '', 0, 20, 2, 0, 0, 0, 0, 0, '', 0, 5500964 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4880 AND `script_name` = 'npc_stinky_ignatz') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4967 AND `script_name` = 'npc_archmage_tervosh') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 4968 AND `script_name` = 'npc_lady_jaina_proudmoore') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 5089 AND `script_name` = 'npc_balos_jacken') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 6546 AND `script_name` = 'npc_tabetha') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10321 AND `script_name` = 'npc_emberstrife') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1667 AND `script_name` = 'at_sentry_point') AND EXISTS (SELECT 1 FROM `gossip_menu` WHERE `entry` = 5500930 AND `text_id` = 3158 AND `condition_id` = 5500916);
