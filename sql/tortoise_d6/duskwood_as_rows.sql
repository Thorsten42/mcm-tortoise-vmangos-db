-- Duskwood (map 0): the scripts of mod-zone-duskwood as rows -- the Twilight Grove trigger 4017 and the Twilight
-- Corrupter 15625 (quest 8735), Lord Ello Ebonlocke 263 and Stitches 412 with the Night Watch (quest 252), Commander
-- Felstrom 771. From the module at c2019b532 (its parent on fork/1181dev).
--
-- The C++ keeps its script names (commander_felstrom, watcher_selkin, watcher_blomberg, npc_stitches,
-- npc_lord_ello_ebonlocke, at_twilight_grove, npc_twilight_corrupter): mod-zone-duskwood is the switch. Loaded, a script
-- found by name comes first, so the ai_name and the creature_ai_* rows of the units are never read, and the quest hook of
-- 252 decides (Player.cpp:15330): the end script runs only when it summoned Stitches. The trigger's C++ returns false, so
-- its row runs too (MiscHandler.cpp:799-804), and steps out when the C++ has just summoned the Corrupter. Not loaded, the
-- units run EventAI and the rows run. Nothing here touches script_name or script_waypoint.
--
-- The C++ (duskwood.cpp): trigger 4017, for a living player not a game master with 8735 incomplete and no living
-- Corrupter within 350 yd, summons one (dead despawn) that whispers 11271's words. The Corrupter says 11269 at each aggro,
-- casts Soul Corruption on himself 6-18 s in and then every 20-30 s, Creature of Nightmare on a random player 10-20 s in
-- and then every 35-40 s, stores that player's threat and puts it back once the aura is gone, and at a player kill says
-- 11270 and casts Swell of Souls on himself, triggered. Ello says 63 out of combat 20-30 s after a spawn or a return home,
-- then every 120 s. 3 s after his spawn he may summon, at the turn-in of 252 he summons Stitches (scale 2, active, walk)
-- unless one is out, and the lock comes back for 10 min once that Stitches is gone. Stitches walks the 66 points of
-- script_waypoint 412: zone yell 277 at 10, 29 and 61, the crier (the nearest within 400 yd of Ello at the launch) yells
-- 89 at 30, 90 at 35, 92 at 61, 91 when Stitches kills Selkin and 93 at his death. The watchers come at 31 (Hutchins and
-- Blomberg run to the camp, Blomberg 3 s on calls Dodds and Paige there), 34 (Cutford, to his spot from 40 yd or at
-- Stitches, yell 276), 39 (Selkin runs his 25 points, three in his formation) and 61 (Sarys and Corwin). At 65 he takes
-- the spot as home and wanders. He casts Aura of Rot on his victim every 3 s, roars 278 at one aggro in four, and at his
-- death the living watchers vanish and Dodds and Paige go home. 10 s after an evade he walks the path again when no walk
-- runs. Felstrom 1.5 s into a fight at or below 10 % health casts Felstrom Resurrection on himself once, and his own kill
-- leaves no loot.
-- Known differences from the C++ are in the README.
-- Stitches' attack filter (event 5500273, type 40, with the hardcore player state of 5500245) needs core
-- 3369fbb13 or later.
--
-- Ids: 5500201-5500299 (map events 5500280, 5500281 and 5500282, texts 5500290-5500296): free in the line's sql/, modules/ and src/.
-- Quest end script 252, the trigger 4017, the paths 412 and 1100 and the base AI rows 26301, 77101 and 1562501-1562505
-- under their own numbers.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at
-- start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. duskwood_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 412 AND `ai_name` = '' AND `script_name` = 'npc_stitches';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 1100 AND `ai_name` = '' AND `script_name` = 'watcher_selkin';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15625 AND `ai_name` = '' AND `script_name` = 'npc_twilight_corrupter';
UPDATE `creature_template` SET `spell_list_id` = 0 WHERE `entry` = 412 AND `spell_list_id` = 4120 AND `script_name` = 'npc_stitches';

DELETE FROM `broadcast_text` WHERE `entry` IN (5500290, 5500291, 5500292, 5500293, 5500294, 5500295, 5500296);
DELETE FROM `locales_broadcast_text` WHERE `entry` IN (5500290, 5500291, 5500292, 5500293, 5500294, 5500295, 5500296);
-- the copies take the words of the texts the C++ names, in every locale
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5500290, `male_text`, `female_text`, 6, 0, 0, 0, 0, 0, 0, 0, 0 FROM `broadcast_text` WHERE `entry` = 89;
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5500291, `male_text`, `female_text`, 6, 0, 0, 0, 0, 0, 0, 0, 0 FROM `broadcast_text` WHERE `entry` = 90;
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5500292, `male_text`, `female_text`, 6, 0, 0, 0, 0, 0, 0, 0, 0 FROM `broadcast_text` WHERE `entry` = 91;
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5500293, `male_text`, `female_text`, 6, 0, 0, 0, 0, 0, 0, 0, 0 FROM `broadcast_text` WHERE `entry` = 92;
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5500294, `male_text`, `female_text`, 6, 0, 0, 0, 0, 0, 0, 0, 0 FROM `broadcast_text` WHERE `entry` = 93;
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5500296, `male_text`, `female_text`, 1, 0, 0, 0, 0, 0, 0, 0, 0 FROM `broadcast_text` WHERE `entry` = 276;
INSERT INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
SELECT 5500295, `male_text`, `female_text`, 6, 0, 0, 0, 0, 0, 0, 0, 0 FROM `broadcast_text` WHERE `entry` = 277;
INSERT INTO `locales_broadcast_text` (`entry`, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8`)
SELECT 5500290, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8` FROM `locales_broadcast_text` WHERE `entry` = 89;
INSERT INTO `locales_broadcast_text` (`entry`, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8`)
SELECT 5500291, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8` FROM `locales_broadcast_text` WHERE `entry` = 90;
INSERT INTO `locales_broadcast_text` (`entry`, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8`)
SELECT 5500292, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8` FROM `locales_broadcast_text` WHERE `entry` = 91;
INSERT INTO `locales_broadcast_text` (`entry`, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8`)
SELECT 5500293, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8` FROM `locales_broadcast_text` WHERE `entry` = 92;
INSERT INTO `locales_broadcast_text` (`entry`, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8`)
SELECT 5500294, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8` FROM `locales_broadcast_text` WHERE `entry` = 93;
INSERT INTO `locales_broadcast_text` (`entry`, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8`)
SELECT 5500296, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8` FROM `locales_broadcast_text` WHERE `entry` = 276;
INSERT INTO `locales_broadcast_text` (`entry`, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8`)
SELECT 5500295, `male_text_loc0`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`, `female_text_loc0`, `female_text_loc1`, `female_text_loc2`, `female_text_loc3`, `female_text_loc4`, `female_text_loc5`, `female_text_loc6`, `female_text_loc7`, `female_text_loc8` FROM `locales_broadcast_text` WHERE `entry` = 277;

DELETE FROM `conditions` WHERE `condition_entry` IN (5500201, 5500202, 5500203, 5500204, 5500206, 5500207, 5500208, 5500209, 5500210, 5500211, 5500212, 5500213, 5500214, 5500215, 5500216, 5500217, 5500218, 5500219, 5500220, 5500221, 5500222, 5500223, 5500224, 5500244, 5500245, 5500246, 5500247, 5500248, 5500249);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5500201, 62, 0, 0, 0, 0, 2),
(5500202, 9, 8735, 1, 0, 0, 0),
(5500203, 20, 15625, 350, 0, 0, 0),
(5500204, 1, 25806, -1, 0, 0, 1),
(5500206, 16, 771, 0, 0, 0, 2),
(5500207, 16, 1100, 0, 0, 0, 2),
(5500208, 71, 0, 550201, 0, 0, 3),
(5500209, 36, 5500280, 0, 0, 0, 0),
(5500210, 36, 5500281, 0, 0, 0, 0),
(5500211, 36, 5500282, 0, 0, 0, 0),
(5500212, -2, 5500209, 5500208, 0, 0, 0),
(5500213, 20, 468, 400, 0, 0, 2),
(5500214, 20, 468, 400, 0, 0, 3),
(5500215, 71, 0, 550202, 0, 0, 0),
(5500216, -1, 1000, 5500215, 0, 0, 0),
(5500217, 71, 1, 550203, 0, 0, 0),
(5500218, -1, 1000, 5500217, 0, 0, 0),
(5500219, 71, 2, 550204, 0, 0, 0),
(5500220, -1, 1000, 5500219, 0, 0, 0),
(5500221, 20, 888, 200, 0, 0, 0),
(5500222, 20, 499, 200, 0, 0, 0),
(5500223, 38, 40, 1, 1, 0, 0),
(5500224, 38, 40, 1, 1, 0, 1),
(5500244, 38, 50, 2, 12, 0, 0),
(5500245, 90, 4, 0, 0, 0, 1),
(5500246, -2, 5500245, 119, 0, 0, 0),
(5500247, -1, 5500244, 5500246, 0, 0, 0),
(5500248, 67, 0, 0, 0, 0, 0),
(5500249, -2, 5500247, 5500248, 0, 0, 0);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(999, 43, 0, 0, 0, 0, 3),
(1000, 46, 0, 0, 0, 0, 2),
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(35024, 41, 9, 2, 0, 0, 2);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 4017 AND `script_id` = 5500230;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(4017, 5500230, 5500202, 3, 'Twilight Grove - quest 8735 taken: the Twilight Corrupter (at_twilight_grove)');

DELETE FROM `quest_end_scripts` WHERE `id` = 252;
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(252, 0, 0, 39, 5500232, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 230121, 'Translation to Ello - no module: the Stitches start (duskwood.cpp:737-746)'),
(252, 30, 0, 10, 1436, 65000, 0, 0, 0, 0, 0, 0, 1, 1436, -1, 1, -10604.2, -1179.31, 27.995, 0.16, 5500201, 'Translation to Ello - Spawn Watcher Cutford');

DELETE FROM `creature_ai_events` WHERE `id` IN (26301, 77101, 1562501, 1562502, 1562503, 1562504, 1562505, 5500250, 5500251, 5500252, 5500253, 5500254, 5500255, 5500256, 5500257, 5500258, 5500259, 5500260, 5500261, 5500262, 5500263, 5500264, 5500265, 5500266, 5500267, 5500268, 5500269, 5500270, 5500271, 5500272, 5500273);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(26301, 263, 0, 1, 0, 100, 129, 20000, 30000, 120000, 120000, 26301, 0, 0, 'Lord Ello Ebonlocke - Random Say'),
(77101, 771, 35024, 0, 0, 100, 128, 1500, 1500, 0, 0, 77101, 0, 0, 'Commander Felstrom - 1.5 s into the fight, at or below 10 % health: Felstrom Resurrection, once'),
(1562502, 15625, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1562502, 0, 0, 'Twilight Corrupter - Yell on Aggro'),
(1562503, 15625, 0, 0, 0, 100, 137, 6000, 18000, 20000, 30000, 1562503, 0, 0, 'Twilight Corrupter - Cast Soul Corruption'),
(1562505, 15625, 0, 5, 0, 100, 1, 0, 0, 1, 0, 1562505, 0, 0, 'Twilight Corrupter - Yell and Cast Swell of Souls on Player Kill'),
(5500250, 15625, 0, 0, 0, 100, 129, 0, 0, 1, 1, 5500250, 0, 0, 'Twilight Corrupter - every update: the threat back once the aura is gone'),
(5500251, 15625, 0, 0, 0, 100, 137, 10000, 20000, 35000, 40000, 5500251, 0, 0, 'Twilight Corrupter - Creature of Nightmare on a random player'),
(5500252, 771, 5500206, 6, 0, 100, 0, 0, 0, 0, 0, 5500252, 0, 0, 'Commander Felstrom - his own kill: the body not lootable'),
(5500253, 263, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5500253, 0, 0, 'Lord Ello Ebonlocke - spawned: the lock, off in 3 s'),
(5500254, 263, 0, 38, 0, 100, 128, 0, 0, 0, 0, 5500254, 0, 0, 'Lord Ello Ebonlocke - the lock off'),
(5500255, 263, 0, 25, 0, 100, 1, 412, 0, 0, 0, 5500255, 0, 0, 'Lord Ello Ebonlocke - Stitches died: 10 min'),
(5500256, 263, 116, 26, 0, 100, 1, 412, 0, 0, 0, 5500255, 0, 0, 'Lord Ello Ebonlocke - Stitches removed alive: 10 min'),
(5500257, 412, 0, 0, 0, 100, 137, 0, 0, 3000, 3000, 5500257, 0, 0, 'Stitches - Aura of Rot every 3 s'),
(5500258, 412, 0, 4, 0, 25, 0, 0, 0, 0, 0, 5500258, 0, 0, 'Stitches - aggro: the roar, one in four'),
(5500259, 412, 5500207, 5, 0, 100, 257, 0, 0, 0, 0, 5500259, 0, 0, 'Stitches - Selkin killed: the crier'),
(5500260, 412, 5500210, 29, 0, 100, 1, 2, 10, 0, 0, 5500260, 0, 0, 'Stitches - point 10 of his walk'),
(5500261, 412, 5500210, 29, 0, 100, 1, 2, 29, 0, 0, 5500260, 0, 0, 'Stitches - point 29 of his walk'),
(5500262, 412, 5500210, 29, 0, 100, 1, 2, 30, 0, 0, 5500262, 0, 0, 'Stitches - point 30 of his walk'),
(5500263, 412, 5500210, 29, 0, 100, 1, 2, 31, 0, 0, 5500263, 0, 0, 'Stitches - point 31 of his walk'),
(5500264, 412, 5500210, 29, 0, 100, 1, 2, 34, 0, 0, 5500264, 0, 0, 'Stitches - point 34 of his walk'),
(5500265, 412, 5500210, 29, 0, 100, 1, 2, 35, 0, 0, 5500265, 0, 0, 'Stitches - point 35 of his walk'),
(5500266, 412, 5500210, 29, 0, 100, 1, 2, 39, 0, 0, 5500266, 0, 0, 'Stitches - point 39 of his walk'),
(5500267, 412, 5500210, 29, 0, 100, 1, 2, 61, 0, 0, 5500267, 0, 0, 'Stitches - point 61 of his walk'),
(5500268, 412, 5500210, 29, 0, 100, 1, 2, 65, 0, 0, 5500268, 0, 0, 'Stitches - point 65 of his walk'),
(5500269, 412, 0, 7, 0, 100, 1024, 0, 0, 0, 0, 5500269, 0, 0, 'Stitches - every evade: the launch check in 10 s'),
(5500270, 412, 0, 38, 0, 100, 128, 0, 0, 0, 0, 5500270, 0, 0, 'Stitches - the launch check: the walk again when it is over'),
(5500271, 412, 0, 6, 0, 100, 0, 0, 0, 0, 0, 5500271, 0, 0, 'Stitches - death: the crier, the watchers, Dodds and Paige'),
(5500273, 412, 5500249, 40, 0, 100, 0, 1, 0, 0, 0, 0, 0, 0, 'Stitches - a player beyond 50 yd or hardcore out of combat is refused (duskwood.cpp:490-502)'),
(5500272, 1100, 5500211, 29, 0, 100, 1, 2, 24, 0, 0, 5500272, 0, 0, 'Watcher Selkin - the last point of his run');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (26301, 77101, 1562501, 1562502, 1562503, 1562504, 1562505, 5500250, 5500251, 5500252, 5500253, 5500254, 5500255, 5500257, 5500258, 5500259, 5500260, 5500262, 5500263, 5500264, 5500265, 5500266, 5500267, 5500268, 5500269, 5500270, 5500271, 5500272);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1562502, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11269, 0, 0, 0, 0, 0, 0, 0, 0, 'Twilight Corrupter - Say Text'),
(1562503, 0, 0, 15, 25805, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twilight Corrupter - Soul Corruption on himself (duskwood.cpp:119-122)'),
(1562505, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11270, 0, 0, 0, 0, 0, 0, 0, 0, 'Twilight Corrupter - Say Text'),
(1562505, 0, 1, 15, 21307, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twilight Corrupter - Swell of Souls on himself, triggered (duskwood.cpp:110)'),
(5500250, 0, 0, 98, 3, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500204, 'Twilight Corrupter - the aura gone: his threat back (duskwood.cpp:127-136)'),
(5500250, 0, 1, 107, 0, 1, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500204, 'Twilight Corrupter - and forgotten (duskwood.cpp:135-136)'),
(5500251, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 8, 0, 0, 0, 0, 0, 0, 0, 0, 85, 'Twilight Corrupter - a random target, a player (duskwood.cpp:148-151)'),
(5500251, 0, 1, 98, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twilight Corrupter - his threat kept (duskwood.cpp:152)'),
(5500251, 0, 2, 15, 25806, 16384, 0, 0, 0, 0, 31, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Twilight Corrupter - Creature of Nightmare on him (duskwood.cpp:153-154)'),
(77101, 0, 0, 15, 3488, 16385, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Commander Felstrom - Felstrom Resurrection on himself (duskwood.cpp:296)'),
(5500252, 0, 0, 110, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Commander Felstrom - killed by himself: no loot, no loot recipient (duskwood.cpp:281-282)'),
(26301, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Ello Ebonlocke - Say Text'),
(5500253, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Ello Ebonlocke - the lock on (duskwood.cpp:352)'),
(5500253, 0, 1, 115, 5500254, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Ello Ebonlocke - off in 3 s (duskwood.cpp:353)'),
(5500254, 0, 0, 32, 5500209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Ello Ebonlocke - not while a Stitches is out (duskwood.cpp:384)'),
(5500254, 0, 1, 114, 0, 550201, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Ello Ebonlocke - the lock off (duskwood.cpp:386-387)'),
(5500255, 0, 0, 115, 5500254, 600000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lord Ello Ebonlocke - Stitches gone: off in 10 min (duskwood.cpp:356-359, 369-370)'),
(5500257, 0, 0, 15, 3106, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - Aura of Rot on his victim (duskwood.cpp:675-678)'),
(5500258, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 278, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - the roar, one in four (duskwood.cpp:650-651)'),
(5500259, 0, 0, 0, 6, 0, 0, 0, 4185, 0, 9, 18, 5500292, 0, 0, 0, 0, 0, 0, 0, 5500216, 'Town Crier - Selkin killed (duskwood.cpp:506-510)'),
(5500260, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 5500295, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - points 10 and 29 (duskwood.cpp:595-597)'),
(5500262, 0, 0, 0, 6, 0, 0, 0, 4185, 0, 9, 18, 5500290, 0, 0, 0, 0, 0, 0, 0, 5500216, 'Town Crier - point 30 (duskwood.cpp:599-603)'),
(5500263, 0, 0, 10, 1001, 10000, 0, 0, 0, 0, 0, 0, 3, 5500236, -1, 7, -10912.09, -394.11, 41.11, 5.93, 0, 'Watcher Hutchins - point 31 (duskwood.cpp:607, 551)'),
(5500263, 0, 1, 10, 1000, 10000, 0, 0, 0, 0, 0, 0, 3, 5500237, -1, 7, -10909.53, -397.48, 41.14, 5.93, 0, 'Watcher Blomberg - point 31 (duskwood.cpp:608, 557)'),
(5500264, 0, 2, 10, 1436, 10000, 0, 0, 0, 0, 0, 0, 3, 5500238, -1, 7, -10910.27, -519.03, 52.99, 5.93, 0, 'Watcher Cutford - point 34 (duskwood.cpp:611, 568)'),
(5500265, 0, 0, 0, 6, 0, 0, 0, 4185, 0, 9, 18, 5500291, 0, 0, 0, 0, 0, 0, 0, 5500216, 'Town Crier - point 35 (duskwood.cpp:613-617)'),
(5500266, 0, 3, 10, 1100, 10000, 0, 0, 0, 0, 0, 0, 3, 5500239, -1, 7, -10618.22, -1185.36, 28.58, 5.93, 0, 'Watcher Selkin - point 39 (duskwood.cpp:622, 626-627)'),
(5500266, 0, 4, 10, 1099, 10000, 0, 0, 0, 0, 0, 0, 2, 5500240, -1, 7, -10618.9, -1182.15, 28.57, 5.93, 0, 'Watcher Gelwin - point 39 (duskwood.cpp:623)'),
(5500266, 0, 5, 10, 1098, 10000, 0, 0, 0, 0, 0, 0, 2, 5500241, -1, 7, -10616.64, -1181.67, 28.49, 5.93, 0, 'Watcher Merant - point 39 (duskwood.cpp:624)'),
(5500266, 0, 6, 10, 1101, 10000, 0, 0, 0, 0, 0, 0, 2, 5500242, -1, 7, -10615.99, -1184.56, 28.46, 5.93, 0, 'Watcher Thayer - point 39 (duskwood.cpp:625)'),
(5500267, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 5500295, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - point 61 (duskwood.cpp:632)'),
(5500267, 0, 7, 10, 1203, 10000, 0, 0, 0, 0, 0, 0, 2, 5500243, -1, 7, -10574.31, -1179.06, 28.03, 3.05, 0, 'Watcher Sarys - point 61 (duskwood.cpp:633)'),
(5500267, 0, 8, 10, 1204, 10000, 0, 0, 0, 0, 0, 0, 2, 5500243, -1, 7, -10575.13, -1170.07, 28.25, 3.61, 0, 'Watcher Corwin - point 61 (duskwood.cpp:634)'),
(5500267, 0, 9, 0, 6, 0, 0, 0, 4185, 0, 9, 18, 5500293, 0, 0, 0, 0, 0, 0, 0, 5500216, 'Town Crier - point 61 (duskwood.cpp:635-637)'),
(5500268, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10560.3, -1187.79, 28.084, 1.64, 0, 'Stitches - home at the last point (duskwood.cpp:641)'),
(5500268, 0, 1, 62, 5500281, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - the walk over (duskwood.cpp:642)'),
(5500268, 0, 2, 20, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - wanders (duskwood.cpp:643)'),
(5500269, 0, 0, 115, 5500270, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - an evade: the launch check in 10 s (duskwood.cpp:460-464)'),
(5500270, 0, 0, 32, 5500210, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - walking: nothing (duskwood.cpp:660)'),
(5500270, 0, 1, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - in a fight: no start (ScriptedEscortAI Start)'),
(5500270, 0, 2, 61, 5500281, 4294967295, 0, 6, 0, 0, 0, 4, 0, 0, 230130, 0, 0, 0, 0, 0, 0, 'Stitches - the walk again (duskwood.cpp:663)'),
(5500270, 0, 3, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - walk (duskwood.cpp:663)'),
(5500270, 0, 4, 60, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - the path from its first point (duskwood.cpp:663)'),
(5500271, 0, 0, 0, 6, 0, 0, 0, 4185, 0, 9, 18, 5500294, 0, 0, 0, 0, 0, 0, 0, 5500216, 'Town Crier - the beast is slain (duskwood.cpp:469-471)'),
(5500271, 0, 1, 62, 5500280, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - dead: the living watchers despawn (duskwood.cpp:473)'),
(5500271, 0, 2, 20, 6, 0, 0, 0, 5937, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 5500218, 'Watcher Dodds - home (duskwood.cpp:475-477)'),
(5500271, 0, 3, 20, 6, 0, 0, 0, 5938, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 5500220, 'Watcher Paige - home (duskwood.cpp:479-481)'),
(5500272, 0, 0, 62, 5500282, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Selkin - the run over (ScriptedEscortAI.cpp:278)'),
(5500272, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Selkin - the quest flag (ScriptedEscortAI.cpp:278)'),
(5500272, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Selkin - gone (ScriptedEscortAI.cpp:279)');

DELETE FROM `generic_scripts` WHERE `id` IN (5500230, 5500231, 5500232, 5500233, 5500234, 5500235, 5500236, 5500237, 5500238, 5500239, 5500240, 5500241, 5500242, 5500243);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500230, 0, 0, 32, 5500203, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a living Corrupter within 350 yd: none called (duskwood.cpp:42)'),
(5500230, 0, 1, 10, 15625, 0, 0, 0, 0, 0, 0, 0, 0, 5500231, -1, 7, -10335.9, -489.051, 50.6233, 2.59373, 0, 'the Twilight Corrupter (duskwood.cpp:45-46)'),
(5500231, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 11271, 0, 0, 0, 0, 0, 0, 0, 0, 'Twilight Corrupter - the whisper to the player (duskwood.cpp:55-58)'),
(5500232, 0, 0, 32, 5500212, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Stitches out or the lock on: no summon and no Cutford (duskwood.cpp:698-702)'),
(5500232, 0, 1, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ello - the lock on (duskwood.cpp:706)'),
(5500232, 0, 2, 10, 412, 0, 0, 0, 0, 0, 0, 0, 2, 5500233, -1, 7, -10277.63, 54.27, 42.2, 4.22, 5500213, 'Stitches, a crier within 400 yd of Ello (duskwood.cpp:704, 721-722)'),
(5500232, 0, 3, 10, 412, 0, 0, 0, 0, 0, 0, 0, 2, 5500234, -1, 7, -10277.63, 54.27, 42.2, 4.22, 5500214, 'Stitches, no crier near Ello (duskwood.cpp:704)'),
(5500232, 30, 0, 10, 1436, 65000, 0, 0, 0, 0, 0, 0, 1, 1436, -1, 1, -10604.2, -1179.31, 27.995, 0.16, 0, 'Translation to Ello - Spawn Watcher Cutford (the end script 252 on a summon)'),
(5500233, 0, 0, 114, 0, 550202, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - the crier is his (duskwood.cpp:721-722)'),
(5500233, 0, 1, 125, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Stitches - scale 2 (duskwood.cpp:708)'),
(5500233, 0, 2, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - walk (duskwood.cpp:726)'),
(5500233, 0, 3, 61, 5500280, 4294967295, 0, 0, 0, 0, 0, 4, 0, 0, 230130, 0, 0, 0, 0, 0, 0, 'Stitches - out, until his death or his loss (duskwood.cpp:707)'),
(5500233, 0, 4, 61, 5500281, 4294967295, 0, 6, 0, 0, 0, 4, 0, 0, 230130, 0, 0, 0, 0, 0, 0, 'Stitches - the walk as an escort (duskwood.cpp:726)'),
(5500233, 0, 5, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - the 66 points (duskwood.cpp:726)'),
(5500234, 0, 1, 125, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Stitches - scale 2 (duskwood.cpp:708)'),
(5500234, 0, 2, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - walk (duskwood.cpp:726)'),
(5500234, 0, 3, 61, 5500280, 4294967295, 0, 0, 0, 0, 0, 4, 0, 0, 230130, 0, 0, 0, 0, 0, 0, 'Stitches - out, until his death or his loss (duskwood.cpp:707)'),
(5500234, 0, 4, 61, 5500281, 4294967295, 0, 6, 0, 0, 0, 4, 0, 0, 230130, 0, 0, 0, 0, 0, 0, 'Stitches - the walk as an escort (duskwood.cpp:726)'),
(5500234, 0, 5, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stitches - the 66 points (duskwood.cpp:726)'),
(5500235, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'a living watcher despawns at Stitches death (duskwood.cpp:514-524)'),
(5500236, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher Hutchins - on the list (duskwood.cpp:546)'),
(5500236, 0, 1, 3, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, -10905.52, -374.1, 39.88, 0, 0, 'Watcher Hutchins - to the camp (duskwood.cpp:552)'),
(5500236, 0, 2, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10905.52, -374.1, 39.88, 0, 0, 'Watcher Hutchins - home there (duskwood.cpp:554)'),
(5500237, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher Blomberg - on the list (duskwood.cpp:546)'),
(5500237, 0, 1, 3, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, -10902.211914, -375.488495, 40.000954, 0, 0, 'Watcher Blomberg - to the camp (duskwood.cpp:558)'),
(5500237, 0, 2, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10902.211914, -375.488495, 40.000954, 0, 0, 'Watcher Blomberg - home there (duskwood.cpp:560)'),
(5500237, 0, 3, 114, 1, 550203, 0, 0, 0, 0, 32, 2, 0, 0, 0, 0, 0, 0, 0, 0, 5500221, 'Stitches - Dodds within 200 yd of Blomberg is his (duskwood.cpp:562-563)'),
(5500237, 0, 4, 114, 2, 550204, 0, 0, 0, 0, 32, 2, 0, 0, 0, 0, 0, 0, 0, 0, 5500222, 'Stitches - Paige within 200 yd of Blomberg is his (duskwood.cpp:564-565)'),
(5500237, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 66163, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Blomberg - 3 s on, the call (duskwood.cpp:207-209)'),
(5500237, 3000, 1, 3, 0, 0, 1, 2, 888, 200, 8, 530, 0, 0, 0, 0, -10903.043945, -377.539124, 40.065773, 1.19, 1000, 'Watcher Dodds - to the camp (duskwood.cpp:212-215)'),
(5500237, 3000, 2, 3, 0, 0, 1, 2, 499, 200, 8, 530, 0, 0, 0, 0, -10906.22168, -375.957214, 39.960278, 1.19, 1000, 'Watcher Paige - to the camp (duskwood.cpp:219-222)'),
(5500238, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher Cutford - on the list (duskwood.cpp:546)'),
(5500238, 0, 1, 3, 0, 0, 1, 2, 0, 0, 32, 0, 0, 0, 0, 0, -10904.632, -425.087, 42.189217, 0, 5500223, 'Watcher Cutford - 40 yd or more from Stitches: to his spot (duskwood.cpp:569-571)'),
(5500238, 0, 2, 34, 0, 0, 0, 0, 0, 0, 32, 0, 0, 0, 0, 0, -10904.632, -425.087, 42.189217, 0, 5500223, 'Watcher Cutford - home there (duskwood.cpp:573)'),
(5500238, 0, 3, 26, 0, 0, 0, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500224, 'Watcher Cutford - closer: at Stitches (duskwood.cpp:575-576)'),
(5500238, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500296, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Cutford - the warning (duskwood.cpp:577)'),
(5500239, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher Selkin - on the list (duskwood.cpp:546)'),
(5500239, 0, 1, 61, 5500282, 4294967295, 0, 2, 0, 0, 0, 4, 0, 0, 230130, 0, 0, 0, 0, 0, 0, 'Watcher Selkin - his run as an escort (duskwood.cpp:581)'),
(5500239, 0, 2, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Selkin - run (duskwood.cpp:581, 627)'),
(5500239, 0, 3, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Selkin - the 25 points (duskwood.cpp:581)'),
(5500240, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher 1099 - on the list (duskwood.cpp:546)'),
(5500240, 0, 1, 78, 7, 0, 0, 0, 1100, 10, 8, 0, 0, 0, 0, 0, 4, 0, 0, -4.150452, 0, 'Watcher 1099 - in Selkin formation at 4 yd (duskwood.cpp:535-541, 623-625)'),
(5500241, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher 1098 - on the list (duskwood.cpp:546)'),
(5500241, 0, 1, 78, 7, 0, 0, 0, 1100, 10, 8, 0, 0, 0, 0, 0, 4, 0, 0, -4.763768, 0, 'Watcher 1098 - in Selkin formation at 4 yd (duskwood.cpp:535-541, 623-625)'),
(5500242, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher 1101 - on the list (duskwood.cpp:546)'),
(5500242, 0, 1, 78, 7, 0, 0, 0, 1100, 10, 8, 0, 0, 0, 0, 0, 4, 0, 0, -5.585556, 0, 'Watcher 1101 - in Selkin formation at 4 yd (duskwood.cpp:535-541, 623-625)'),
(5500243, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher Sarys or Corwin - on the list (duskwood.cpp:546)');

DELETE FROM `creature_movement_template` WHERE `entry` IN (412, 1100);
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(412, 1, -10277.6, 54.27, 42.2, 100, 5000, 0, 0),
(412, 2, -10301.3, 61.2281, 41.6227, 100, 0, 0, 0),
(412, 3, -10303, 90.1979, 37.9904, 100, 0, 0, 0),
(412, 4, -10339, 117.446, 29.0969, 100, 0, 0, 0),
(412, 5, -10351.5, 123.068, 30.4421, 100, 0, 0, 0),
(412, 6, -10370.2, 150.839, 35.2507, 100, 0, 0, 0),
(412, 7, -10388.7, 203.77, 33.8711, 100, 0, 0, 0),
(412, 8, -10420.9, 226.142, 33.7127, 100, 0, 0, 0),
(412, 9, -10453.4, 242.73, 31.3118, 100, 0, 0, 0),
(412, 10, -10491.1, 281.42, 32.1841, 100, 0, 0, 0),
(412, 11, -10536.2, 295.187, 30.9005, 100, 0, 0, 0),
(412, 12, -10625.6, 293.057, 33.9319, 100, 0, 0, 0),
(412, 13, -10635.4, 288.561, 36.2511, 100, 0, 0, 0),
(412, 14, -10651.6, 274.232, 39.925, 100, 0, 0, 0),
(412, 15, -10664.9, 270.728, 40.4314, 100, 0, 0, 0),
(412, 16, -10687.9, 283.994, 40.3164, 100, 0, 0, 0),
(412, 17, -10701.6, 284.716, 40.3482, 100, 0, 0, 0),
(412, 18, -10727.9, 281.341, 41.5488, 100, 0, 0, 0),
(412, 19, -10735.3, 284.107, 40.7814, 100, 0, 0, 0),
(412, 20, -10750.9, 301.799, 39.2853, 100, 0, 0, 0),
(412, 21, -10765.3, 310.253, 36.9858, 100, 0, 0, 0),
(412, 22, -10795.7, 308.84, 32.6619, 100, 0, 0, 0),
(412, 23, -10802.5, 301.769, 31.3551, 100, 0, 0, 0),
(412, 24, -10804.2, 282.183, 30.6729, 100, 0, 0, 0),
(412, 25, -10787.7, 202.287, 30.2021, 100, 0, 0, 0),
(412, 26, -10755.3, 137.25, 29.0085, 100, 0, 0, 0),
(412, 27, -10750.8, 120.197, 28.5755, 100, 0, 0, 0),
(412, 28, -10754.1, 71.1714, 29.1834, 100, 0, 0, 0),
(412, 29, -10783.5, -4.87522, 30.1126, 100, 0, 0, 0),
(412, 30, -10810.1, -93.3187, 29.072, 100, 0, 0, 0),
(412, 31, -10835.3, -164.599, 33.8591, 100, 0, 0, 0),
(412, 32, -10850, -219.687, 38.0445, 100, 0, 0, 0),
(412, 33, -10863.3, -282.047, 38.1141, 100, 0, 0, 0),
(412, 34, -10867.7, -298.216, 37.8923, 100, 0, 0, 0),
(412, 35, -10901.5, -373.583, 39.92, 100, 0, 0, 0),
(412, 36, -10905.3, -423.588, 42.1482, 100, 0, 0, 0),
(412, 37, -10909.5, -499.136, 51.2137, 100, 0, 0, 0),
(412, 38, -10912, -520.589, 53.2373, 100, 0, 0, 0),
(412, 39, -10919.5, -547.104, 53.9189, 100, 0, 0, 0),
(412, 40, -10930.1, -571.311, 54.14, 100, 0, 0, 0),
(412, 41, -10948.6, -595.613, 55.0908, 100, 0, 0, 0),
(412, 42, -10955, -609.983, 55.2477, 100, 0, 0, 0),
(412, 43, -10957.9, -637.303, 55.182, 100, 0, 0, 0),
(412, 44, -10954.8, -650.701, 55.4006, 100, 0, 0, 0),
(412, 45, -10927.5, -687.849, 55.4896, 100, 0, 0, 0),
(412, 46, -10908.5, -724.489, 54.7121, 100, 0, 0, 0),
(412, 47, -10890.9, -746.88, 55.4449, 100, 0, 0, 0),
(412, 48, -10844.5, -796.238, 56.1618, 100, 0, 0, 0),
(412, 49, -10828, -828.656, 55.5704, 100, 0, 0, 0),
(412, 50, -10814.2, -856.816, 55.9057, 100, 0, 0, 0),
(412, 51, -10798.1, -911.533, 55.946, 100, 0, 0, 0),
(412, 52, -10795.3, -924.007, 55.7429, 100, 0, 0, 0),
(412, 53, -10798.2, -945.427, 56.5852, 100, 0, 0, 0),
(412, 54, -10807.3, -970.333, 56.2262, 100, 0, 0, 0),
(412, 55, -10804.6, -1033.15, 46.6068, 100, 0, 0, 0),
(412, 56, -10803.3, -1043.84, 44.6945, 100, 0, 0, 0),
(412, 57, -10786.5, -1081.55, 36.1924, 100, 0, 0, 0),
(412, 58, -10777.6, -1115.75, 29.8918, 100, 0, 0, 0),
(412, 59, -10760.7, -1142.26, 26.9919, 100, 0, 0, 0),
(412, 60, -10705.8, -1180.28, 26.4369, 100, 0, 0, 0),
(412, 61, -10678.3, -1190.96, 27.3871, 100, 0, 0, 0),
(412, 62, -10658.8, -1193.38, 28.4673, 100, 0, 0, 0),
(412, 63, -10618.9, -1182.64, 28.586, 100, 0, 0, 0),
(412, 64, -10593.9, -1177.6, 28.3581, 100, 0, 0, 0),
(412, 65, -10573.9, -1175.1, 28.003, 100, 0, 0, 0),
(412, 66, -10560.3, -1187.79, 28.084, 100, 0, 0, 0),
(1100, 1, -10618.2, -1185.35, 28.577, 100, 0, 0, 0),
(1100, 2, -10653.7, -1192.26, 28.486, 100, 0, 0, 0),
(1100, 3, -10689.5, -1186.75, 27.227, 100, 0, 0, 0),
(1100, 4, -10746.6, -1152.2, 26.514, 100, 0, 0, 0),
(1100, 5, -10771.4, -1127, 28.342, 100, 0, 0, 0),
(1100, 6, -10780.4, -1105.5, 31.711, 100, 0, 0, 0),
(1100, 7, -10789.7, -1069.27, 38.874, 100, 0, 0, 0),
(1100, 8, -10802.8, -1037.89, 45.726, 100, 0, 0, 0),
(1100, 9, -10807.5, -981.94, 55.335, 100, 0, 0, 0),
(1100, 10, -10802, -957.14, 56.383, 100, 0, 0, 0),
(1100, 11, -10794.5, -931.9, 55.991, 100, 0, 0, 0),
(1100, 12, -10796.1, -912.86, 55.861, 100, 0, 0, 0),
(1100, 13, -10811, -863.068, 55.8616, 100, 0, 0, 0),
(1100, 14, -10828.9, -821.049, 56.0904, 100, 300000, 0, 0),
(1100, 15, -10868.6, -772.222, 55.6331, 100, 0, 0, 0),
(1100, 16, -10898.4, -739.738, 55.345, 100, 0, 0, 0),
(1100, 17, -10918.6, -706.129, 55.587, 100, 0, 0, 0),
(1100, 18, -10934.6, -677.592, 55.604, 100, 0, 0, 0),
(1100, 19, -10957.2, -648.819, 55.3365, 100, 0, 0, 0),
(1100, 20, -10960.2, -628.713, 55.1653, 100, 0, 0, 0),
(1100, 21, -10951.6, -602.768, 55.289, 100, 0, 0, 0),
(1100, 22, -10928.4, -564.199, 54.0784, 100, 0, 0, 0),
(1100, 23, -10915.6, -534.164, 53.903, 100, 0, 0, 0),
(1100, 24, -10911, -496.998, 51.0605, 100, 0, 0, 0),
(1100, 25, -10907.2, -374.86, 39.8722, 100, 0, 0, 0);
