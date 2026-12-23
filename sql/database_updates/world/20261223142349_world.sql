-- target: world
-- migration: 20261223142349_world
-- generated: 2026-12-23T13:23:49Z
-- files: tortoise_own_rows.sql
-- ==============================================
-- FILE: tortoise_own_rows.sql
-- ==============================================
-- Tortoise's own script rows that the converted world lost. The newer vmangos behaviour stays where the
-- Tortoise data equalled the old vmangos data. Idempotent; restart the world server after it.

-- 1. data_flags above 255 were clipped when the column was still a tinyint (25 rows).
UPDATE `creature_ai_scripts` SET `data_flags` = 257 WHERE `id` = 1166814 AND `delay` = 0 AND `priority` = 0 AND `command` = 26 AND `datalong` = 0 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1024 WHERE `id` = 1167301 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 4090012 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1024 WHERE `id` = 1167302 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 4090012 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1024 WHERE `id` = 1551001 AND `delay` = 0 AND `priority` = 1 AND `command` = 39 AND `datalong` = 5313007 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1024 WHERE `id` = 1551017 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5313007 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1028 WHERE `id` = 1593211 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5330029 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 257 WHERE `id` = 1551705 AND `delay` = 0 AND `priority` = 1 AND `command` = 20 AND `datalong` = 15 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 273 WHERE `id` = 1595216 AND `delay` = 0 AND `priority` = 1 AND `command` = 26 AND `datalong` = 0 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 273 WHERE `id` = 1595216 AND `delay` = 0 AND `priority` = 2 AND `command` = 75 AND `datalong` = 100 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1024 WHERE `id` = 1595412 AND `delay` = 0 AND `priority` = 1 AND `command` = 39 AND `datalong` = 5330226 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1024 WHERE `id` = 1599015 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5330377 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 1024 WHERE `id` = 1601111 AND `delay` = 0 AND `priority` = 1 AND `command` = 39 AND `datalong` = 5330275 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 273 WHERE `id` = 1601118 AND `delay` = 0 AND `priority` = 1 AND `command` = 26 AND `datalong` = 0 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606214 AND `delay` = 0 AND `priority` = 0 AND `command` = 29 AND `datalong` = 1 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606214 AND `delay` = 0 AND `priority` = 1 AND `command` = 75 AND `datalong` = 100 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606214 AND `delay` = 0 AND `priority` = 2 AND `command` = 26 AND `datalong` = 0 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606314 AND `delay` = 0 AND `priority` = 0 AND `command` = 29 AND `datalong` = 1 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606314 AND `delay` = 0 AND `priority` = 1 AND `command` = 75 AND `datalong` = 100 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606314 AND `delay` = 0 AND `priority` = 2 AND `command` = 26 AND `datalong` = 0 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606414 AND `delay` = 0 AND `priority` = 0 AND `command` = 29 AND `datalong` = 1 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606414 AND `delay` = 0 AND `priority` = 1 AND `command` = 75 AND `datalong` = 100 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606414 AND `delay` = 0 AND `priority` = 2 AND `command` = 26 AND `datalong` = 0 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606514 AND `delay` = 0 AND `priority` = 0 AND `command` = 29 AND `datalong` = 1 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606514 AND `delay` = 0 AND `priority` = 1 AND `command` = 75 AND `datalong` = 100 AND `data_flags` = 255;
UPDATE `creature_ai_scripts` SET `data_flags` = 272 WHERE `id` = 1606514 AND `delay` = 0 AND `priority` = 2 AND `command` = 26 AND `datalong` = 0 AND `data_flags` = 255;

-- 2. EventAI movement inform: POINT_MOTION_TYPE is 9 in this core (8 in Tortoise); these events never fired.
UPDATE `creature_ai_events` SET `event_param1` = 9 WHERE `id` IN (1201842, 1201843, 1523333, 1566703, 1598914, 1647413) AND `event_type` = 29 AND `event_param1` = 8;

-- 3. Rifttorn Nether Imp and Growth of Mycellekos: their zone pull event needs EventAI.
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` IN (62672, 62675) AND `ai_name` = '';

-- 4. Script ids whose Tortoise rows are newer than the converted ones: each id is written again whole.

DELETE FROM `generic_scripts` WHERE `id` IN (5331615, 5400021, 5500237, 5500432, 5500433, 5500438, 5500439, 5500602, 5500604, 5500605, 5500607, 5500721, 5500722, 5500723, 5500731, 5500732, 5500733, 5500736, 5500746, 5500747, 5500748, 5500749, 5500750, 5500754, 5500760, 5500763, 5500764, 5500837, 5500838, 5500839, 5500840, 5501501, 5501502, 5501503, 5501504, 5501505, 5501506, 5501507, 5501508, 5501509, 5501510, 5501511, 5501512, 5501714, 5501716, 5501719, 5501816, 5501817, 5501818, 5501819, 5501820, 5501939, 5501940, 5501941, 5501942, 5501943, 5501944, 5501945, 5501947, 5502331, 5502332, 5502333, 5502334, 5502335, 5502336, 5502337, 5502338, 5502339, 5502340, 5502341, 5502342, 5502343, 5502344, 5502345, 5502346, 5502347, 5502348, 5502349);
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5331615, 1500, 0, 50, 0, 0, 0, 0, 0, 0, 0, 528, 0, 0, 0, 0, 10, 0, 0, 0, 0, 'Dark Touched Warrior - at the steed: calls for help, 1.5 s after the arrival'),
(5331615, 1500, 1, 20, 6, 1, 0, 0, 0, 0, 0, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Touched Warrior - chases its victim again after the call');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5400021, 0, 0, 70, 1651, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(5400021, 0, 1, 68, 5400027, 2, 6180, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Defias Raider of the map runs the clear (westfall.cpp:344-348, :113-117)'),
(5400021, 0, 2, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'the quest giver flag back if alive, a corpse keeps none (ScriptedEscortAI.cpp:332-349, Creature.cpp:2182)'),
(5400021, 0, 3, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point before she goes (the core keeps it into the respawn)'),
(5400021, 0, 4, 71, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'she disappears if alive and is back at her spawn at once (ScriptedEscortAI.cpp:340-348)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500237, 0, 0, 63, 5500280, 0, 0, 0, 0, 0, 0, 4, 0, 5500235, 0, 0, 0, 0, 0, 0, 0, 'Watcher Blomberg - on the list (duskwood.cpp:546)'),
(5500237, 0, 1, 3, 0, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, -10902.2001953125, -375.4880065917969, 40.000999450683594, 0, 0, 'Watcher Blomberg - to the camp (duskwood.cpp:558)'),
(5500237, 0, 2, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -10902.2001953125, -375.4880065917969, 40.000999450683594, 0, 0, 'Watcher Blomberg - home there (duskwood.cpp:560)'),
(5500237, 0, 3, 114, 1, 550203, 0, 0, 0, 0, 132, 2, 0, 0, 0, 0, 0, 0, 0, 0, 5500221, 'Stitches - Dodds within 200 yd of Blomberg is his (duskwood.cpp:562-563)'),
(5500237, 0, 4, 114, 2, 550204, 0, 0, 0, 0, 132, 2, 0, 0, 0, 0, 0, 0, 0, 0, 5500222, 'Stitches - Paige within 200 yd of Blomberg is his (duskwood.cpp:564-565)'),
(5500237, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16896, 66163, 0, 0, 0, 0, 0, 0, 0, 0, 'Watcher Blomberg - 3 s on, the call (duskwood.cpp:207-209)'),
(5500237, 3000, 1, 3, 0, 0, 1, 2, 888, 200, 10, 16914, 0, 0, 0, 0, -10903, -377.53900146484375, 40.065799713134766, 1.190000057220459, 1000, 'Watcher Dodds - to the camp (duskwood.cpp:212-215)'),
(5500237, 3000, 2, 3, 0, 0, 1, 2, 499, 200, 10, 16914, 0, 0, 0, 0, -10906.2001953125, -375.9570007324219, 39.96030044555664, 1.190000057220459, 1000, 'Watcher Paige - to the camp (duskwood.cpp:219-222)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500432, 0, 0, 0, 0, 0, 0, 0, 14470, 20, 10, 18, 5500476, 0, 0, 0, 0, 0, 0, 0, 0, 'Impsy - the emote (felwood.cpp:177)'),
(5500432, 0, 1, 0, 0, 0, 0, 0, 14470, 20, 10, 18, 5500477, 0, 0, 0, 0, 0, 0, 0, 0, 'Impsy - the line (felwood.cpp:178)'),
(5500432, 2500, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(5500432, 2500, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(5500432, 2500, 2, 0, 0, 0, 0, 0, 0, 0, 0, 16896, 5500478, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - death by chicken (felwood.cpp:189)'),
(5500432, 42500, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(5500432, 42500, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(5500432, 42500, 2, 20, 7, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - home (felwood.cpp:193)'),
(5500432, 42500, 3, 4, 147, 2, 1, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - quest giver again (felwood.cpp:194)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500433, 40000, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(5500433, 40000, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(5500433, 40000, 2, 20, 7, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - home (felwood.cpp:193)'),
(5500433, 40000, 3, 4, 147, 2, 1, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - quest giver again (felwood.cpp:194)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500438, 4000, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - dead or gone: the dialogue is over, a dead unit has no AI update (felwood.cpp:674-676, Creature.cpp:998-1105)'),
(5500438, 4000, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - a quest giver again: respawned, the dialogue is off (ScriptedEscortAI.cpp:184-195, felwood.cpp:552-556)'),
(5500438, 4000, 2, 15, 5337, 16384, 0, 0, 0, 0, 1, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - Wither Strike on a victim, if any (felwood.cpp:585-586)'),
(5500438, 4000, 3, 0, 0, 0, 0, 0, 5500428, 0, 23, 16912, 5500495, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - Ashenvale, without waiting on the cast (felwood.cpp:587-588)'),
(5500438, 4000, 4, 0, 0, 0, 0, 0, 0, 0, 0, 16912, 5500496, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - something strange (felwood.cpp:591)'),
(5500438, 11000, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - dead or gone: the dialogue is over, a dead unit has no AI update (felwood.cpp:674-676, Creature.cpp:998-1105)'),
(5500438, 11000, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - a quest giver again: respawned, the dialogue is off (ScriptedEscortAI.cpp:184-195, felwood.cpp:552-556)'),
(5500438, 11000, 2, 39, 5500499, 0, 0, 0, 0, 0, 0, 16916, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - 7 s on, the transform (felwood.cpp:592-600)'),
(5500438, 16000, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - dead or gone: the dialogue is over, a dead unit has no AI update (felwood.cpp:674-676, Creature.cpp:998-1105)'),
(5500438, 16000, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - a quest giver again: respawned, the dialogue is off (ScriptedEscortAI.cpp:184-195, felwood.cpp:552-556)'),
(5500438, 16000, 2, 0, 0, 0, 0, 0, 5500428, 0, 23, 16912, 5500498, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - thanks, to the player (felwood.cpp:603-605)'),
(5500438, 16000, 3, 7, 4261, 0, 2, 0, 5500428, 0, 23, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - 4261 to the group (felwood.cpp:606)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500439, 19001, 0, 32, 5500402, 0, 1, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the escort over already: nothing'),
(5500439, 19001, 1, 62, 5500428, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the end of her path (ScriptedEscortAI.cpp:256-261)'),
(5500439, 19001, 2, 4, 147, 2, 1, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - quest giver again (ScriptedEscortAI.cpp:278)'),
(5500439, 19001, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - gone (ScriptedEscortAI.cpp:279)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500602, 7501, 0, 62, 5500601, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gilthares - the end of his path (ScriptedEscortAI.cpp:270-283)'),
(5500602, 7501, 1, 4, 147, 2, 1, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gilthares - a quest giver again (ScriptedEscortAI.cpp:278)'),
(5500602, 7501, 2, 34, 2, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gilthares - his home back at his spawn row: the end of his path set it at its last point (WaypointMovementGenerator.cpp:202); the C++ walks by points and keeps it (ScriptedEscortAI.cpp:296-298)'),
(5500602, 7501, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gilthares - gone until his respawn (ScriptedEscortAI.cpp:279)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500604, 5000, 0, 0, 0, 0, 0, 0, 5500602, 0, 23, 16912, 5500604, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - the start of point 9, the line to the player (the_barrens.cpp:630-632)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500605, 7000, 0, 0, 0, 0, 0, 0, 5500602, 0, 23, 18960, 5500606, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - the start of point 18, the line to the player; the wait counts only out of a fight (the_barrens.cpp:634-636, ScriptedEscortAI.cpp:252)'),
(5500605, 7000, 1, 25, 1, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - the start of point 18, runs; the wait counts only out of a fight (the_barrens.cpp:637)'),
(5500605, 7000, 2, 60, 2, 18, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - the start of point 18: its path goes on from point 18 (ScriptedEscortAI.cpp:294-301)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500607, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18948, 5500607, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - the post event, 1 s in (the_barrens.cpp:661-662)'),
(5500607, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18948, 5500608, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - 5 s on (the_barrens.cpp:664-665)'),
(5500607, 11000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18948, 5500609, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - 5 s on (the_barrens.cpp:667-668)'),
(5500607, 16000, 0, 7, 863, 0, 2, 0, 5500602, 0, 23, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - 863 to the group (the_barrens.cpp:671-672)'),
(5500607, 16000, 1, 10, 3451, 180000, 0, 0, 0, 0, 0, 18944, 0, 0, -1, 3, 0, 0, 0, 0, 0, 'Pilot Wizzlecrank - at the shredder, 3 min (the_barrens.cpp:673)'),
(5500607, 16000, 2, 28, 7, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - down at the pilot''s summon (the_barrens.cpp:644-645)'),
(5500607, 16000, 3, 34, 2, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - its home back at its spawn row (the_barrens.cpp:674)'),
(5500607, 40001, 0, 62, 5500602, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - the end of its path (ScriptedEscortAI.cpp:270-283)'),
(5500607, 40001, 1, 34, 2, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - its home back at its spawn row: the end of its path set it at its last point (WaypointMovementGenerator.cpp:202), after the reset at 16 s'),
(5500607, 40001, 2, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wizzlecrank''s Shredder - gone until its respawn (ScriptedEscortAI.cpp:279)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500721, 0, 0, 7, 7622, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - 7622 done for the defender (:546-547)'),
(5500721, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 9728, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the end line (:549)'),
(5500721, 0, 2, 81, 0, 0, 0, 0, 179693, 30, 13, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the light gone (:551-552)'),
(5500721, 0, 3, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - combat stop (:554-558)'),
(5500721, 0, 4, 68, 5500728, 2, 14484, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14484 within 150 yd despawned (:283-305)'),
(5500721, 0, 5, 68, 5500728, 2, 14485, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14485 within 150 yd despawned (:283-305)'),
(5500721, 0, 6, 68, 5500728, 2, 14486, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14486 within 150 yd despawned (:283-305)'),
(5500721, 0, 7, 68, 5500728, 2, 14489, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14489 within 150 yd despawned (:283-305)'),
(5500721, 0, 8, 68, 5500730, 0, 179694, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179694 despawned (:307-312)'),
(5500721, 0, 9, 68, 5500730, 0, 179695, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179695 despawned (:307-312)'),
(5500721, 0, 10, 68, 5500730, 0, 179696, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179696 despawned (:307-312)'),
(5500721, 0, 11, 68, 5500730, 0, 179698, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179698 despawned (:307-312)'),
(5500721, 0, 12, 68, 5500730, 0, 179699, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179699 despawned (:307-312)'),
(5500721, 0, 13, 115, 5500702, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500721, 0, 14, 115, 5500703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500721, 0, 15, 115, 5500704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500721, 0, 16, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the wave count back to 0 (:193)'),
(5500721, 0, 17, 115, 5500772, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her combat timer stopped');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500722, 0, 0, 70, 7622, 1, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - 7622 failed while incomplete (:421-422)'),
(5500722, 0, 1, 81, 0, 0, 0, 0, 179693, 100, 13, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the light gone (:429-430)'),
(5500722, 0, 2, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - combat stop (:432-434)'),
(5500722, 0, 3, 68, 5500728, 2, 14484, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14484 within 150 yd despawned (:283-305)'),
(5500722, 0, 4, 68, 5500728, 2, 14485, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14485 within 150 yd despawned (:283-305)'),
(5500722, 0, 5, 68, 5500728, 2, 14486, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14486 within 150 yd despawned (:283-305)'),
(5500722, 0, 6, 68, 5500728, 2, 14489, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14489 within 150 yd despawned (:283-305)'),
(5500722, 0, 7, 68, 5500730, 0, 179694, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179694 despawned (:307-312)'),
(5500722, 0, 8, 68, 5500730, 0, 179695, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179695 despawned (:307-312)'),
(5500722, 0, 9, 68, 5500730, 0, 179696, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179696 despawned (:307-312)'),
(5500722, 0, 10, 68, 5500730, 0, 179698, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179698 despawned (:307-312)'),
(5500722, 0, 11, 68, 5500730, 0, 179699, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179699 despawned (:307-312)'),
(5500722, 0, 12, 115, 5500702, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500722, 0, 13, 115, 5500703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500722, 0, 14, 115, 5500704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500722, 0, 15, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the wave count back to 0 (:193)'),
(5500722, 0, 16, 39, 5500724, 5500725, 0, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - one of her two fail lines (:424-427)'),
(5500722, 0, 17, 115, 5500772, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her combat timer stopped');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500723, 0, 0, 70, 7622, 1, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - 7622 failed while incomplete (:421-422)'),
(5500723, 0, 1, 81, 0, 0, 0, 0, 179693, 100, 13, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the light gone (:429-430)'),
(5500723, 0, 2, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - combat stop (:432-434)'),
(5500723, 0, 3, 68, 5500728, 2, 14484, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14484 within 150 yd despawned (:283-305)'),
(5500723, 0, 4, 68, 5500728, 2, 14485, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14485 within 150 yd despawned (:283-305)'),
(5500723, 0, 5, 68, 5500728, 2, 14486, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14486 within 150 yd despawned (:283-305)'),
(5500723, 0, 6, 68, 5500728, 2, 14489, 150, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - every living 14489 within 150 yd despawned (:283-305)'),
(5500723, 0, 7, 68, 5500730, 0, 179694, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179694 despawned (:307-312)'),
(5500723, 0, 8, 68, 5500730, 0, 179695, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179695 despawned (:307-312)'),
(5500723, 0, 9, 68, 5500730, 0, 179696, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179696 despawned (:307-312)'),
(5500723, 0, 10, 68, 5500730, 0, 179698, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179698 despawned (:307-312)'),
(5500723, 0, 11, 68, 5500730, 0, 179699, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the Death Posts 179699 despawned (:307-312)'),
(5500723, 0, 12, 115, 5500702, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500723, 0, 13, 115, 5500703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500723, 0, 14, 115, 5500704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her timers stopped'),
(5500723, 0, 15, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - the wave count back to 0 (:193)'),
(5500723, 0, 16, 39, 5500726, 5500727, 0, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eris - one of her two fail lines (:424-427)'),
(5500723, 0, 17, 115, 5500772, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Eris - her combat timer stopped');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500731, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7358, 0, 0, 0, 0, 0, 0, 0, 0, 'Defender - the call (:1461)'),
(5500731, 0, 1, 22, 495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defender - the escort faction (:1137)'),
(5500731, 0, 2, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defender - run (:1462)'),
(5500731, 0, 3, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1484.6800537109375, -3668.739990234375, 80.69529724121094, 0.23656700551509857, 0, 'Defender - home at the first defence spot (:1463)'),
(5500731, 0, 4, 3, 0, 300, 1, 6, 0, 0, 0, 0, 20, 0, 0, 0, 1484.6800537109375, -3668.739990234375, 80.69529724121094, 0.23656700551509857, 0, 'Defender - to the first defence spot (:1464)'),
(5500731, 0, 5, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - the first defender joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500732, 0, 0, 22, 495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort faction (:1137)'),
(5500732, 0, 1, 20, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'wanders (:1142)'),
(5500732, 0, 2, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - a defender, a disciple or a militia joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500733, 0, 0, 22, 495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Militia - the escort faction (:1137)'),
(5500733, 0, 1, 20, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Militia - wanders (:1142)'),
(5500733, 0, 2, 39, 5500734, 5500735, 0, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Militia - one of eight lines (:1373-1402)'),
(5500733, 0, 3, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - the first militia joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500736, 0, 0, 20, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'wanders (:1142)'),
(5500736, 0, 1, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - a marauding corpse, skeleton or a servant of horgus joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500746, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodletter - walk (:1145)'),
(5500746, 0, 1, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1493.530029296875, -3695.010009765625, 80.13469696044922, 0.2640550136566162, 0, 'Bloodletter - home (:1146)'),
(5500746, 0, 2, 3, 0, 500, 1, 6, 0, 0, 0, 0, 10, 0, 0, 0, 1493.530029296875, -3695.010009765625, 80.13469696044922, 0.2640550136566162, 0, 'Bloodletter - on its round (:1147)'),
(5500746, 0, 3, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - a bloodletter joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500747, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7343, 0, 0, 0, 0, 0, 0, 0, 0, 'Davil - his call (:1474)'),
(5500747, 0, 1, 22, 495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Davil - the escort faction (:1151)'),
(5500747, 0, 2, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Davil - run (:1152)'),
(5500747, 0, 3, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1484.6800537109375, -3668.739990234375, 80.69529724121094, 0.23656700551509857, 0, 'Davil - home (:1153)'),
(5500747, 0, 4, 3, 0, 500, 1, 6, 0, 0, 0, 0, 12, 0, 0, 0, 1484.6800537109375, -3668.739990234375, 80.69529724121094, 0.23656700551509857, 0, 'Davil - on his round (:1154)'),
(5500747, 0, 5, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - davil lightfire joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500748, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7344, 0, 0, 0, 0, 0, 0, 0, 0, 'Horgus - his call (:1502)'),
(5500748, 0, 1, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - horgus the ravager joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500749, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7355, 0, 0, 0, 0, 0, 0, 0, 0, 'Captain Redpath - his call (:1519)'),
(5500749, 0, 1, 22, 495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Redpath - the escort faction (:1151)'),
(5500749, 0, 2, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Redpath - run (:1152)'),
(5500749, 0, 3, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1484.6800537109375, -3668.739990234375, 80.69529724121094, 0.23656700551509857, 0, 'Redpath - home (:1153)'),
(5500749, 0, 4, 3, 0, 500, 1, 6, 0, 0, 0, 0, 12, 0, 0, 0, 1484.6800537109375, -3668.739990234375, 80.69529724121094, 0.23656700551509857, 0, 'Redpath - on his round (:1154)'),
(5500749, 0, 5, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - captain redpath joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500750, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7471, 0, 0, 0, 0, 0, 0, 0, 0, 'Marduk - his call (:1553)'),
(5500750, 0, 1, 4, 46, 33554946, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marduk - out of reach (:1157)'),
(5500750, 0, 2, 18, 12000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marduk - gone in 12 s (:1158)'),
(5500750, 0, 3, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - marduk the black joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500754, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7357, 0, 0, 0, 0, 0, 0, 0, 0, 'Redpath the Corrupted - his call (:1540)'),
(5500754, 0, 1, 188, 0, 0, 0, 0, 0, 0, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger''s summon list - redpath the corrupted joins it (eastern_plaguelands.cpp:1130)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500760, 0, 0, 68, 5500729, 7, 0, 0, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'the battle - every living unit of the trigger''s summon list despawned in 5 s (:1110-1113)'),
(5500760, 0, 7, 68, 5500728, 7, 10939, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the battle - Marduk of the trigger''s summon list despawned (:1116-1120)'),
(5500760, 0, 8, 68, 5500728, 7, 10937, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the battle - Captain Redpath of the trigger''s summon list despawned (:1116-1120)'),
(5500760, 0, 9, 68, 5500728, 7, 10938, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the battle - the corrupted Redpath of the trigger''s summon list despawned (:1116-1120)'),
(5500760, 0, 10, 68, 5500728, 7, 10944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the battle - Davil Lightfire of the trigger''s summon list despawned (:1116-1120)'),
(5500760, 0, 11, 68, 5500728, 7, 10946, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the battle - Horgus of the trigger''s summon list despawned (:1116-1120)'),
(5500760, 0, 12, 68, 5500728, 2, 10947, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the battle - the Betrayers despawned (:1121)'),
(5500760, 0, 13, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the trigger gone (:1122)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500763, 3000, 0, 0, 0, 0, 0, 0, 10926, 150, 10, 16914, 7399, 0, 0, 0, 0, 0, 0, 0, 0, 'Pamela - her line (:1683-1685)'),
(5500763, 3000, 1, 3, 0, 400, 1, 6, 10926, 150, 10, 16914, 0, 0, 0, 0, 1450.72998046875, -3599.969970703125, 85.62100219726562, 0, 0, 'Pamela - runs to him (:1686)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500764, 2000, 0, 0, 0, 0, 0, 0, 10926, 150, 10, 16914, 7401, 0, 0, 0, 0, 0, 0, 0, 0, 'Pamela - her line (:1694-1699)'),
(5500764, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16896, 7398, 0, 0, 0, 0, 0, 0, 0, 0, 'Joseph - his line (:1704-1706)'),
(5500764, 10000, 0, 0, 0, 0, 0, 0, 10926, 150, 10, 16914, 7402, 0, 0, 0, 0, 0, 0, 0, 0, 'Pamela - her line (:1711-1716)'),
(5500764, 14000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16896, 7403, 0, 0, 0, 0, 0, 0, 0, 0, 'Joseph - his last line (:1721)'),
(5500764, 14000, 1, 4, 147, 1, 1, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Joseph - gossip back (:1722)'),
(5500764, 14000, 2, 18, 6000, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Joseph - gone in 6 s (:1723)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500837, 5001, 0, 32, 5500801, 0, 1, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the escort over already: nothing'),
(5500837, 5001, 1, 62, 5500835, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the end of her path (ScriptedEscortAI)'),
(5500837, 5001, 2, 4, 147, 2, 1, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - quest giver again'),
(5500837, 5001, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - gone (ScriptedEscortAI)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500838, 1000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 1000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 1000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 1000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 1000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 1000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 18944, 5402, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the first line (ungoro_crater.cpp:298)'),
(5500838, 4000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 4000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 4000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 4000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 4000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 4000, 5, 0, 0, 0, 0, 0, 0, 0, 131, 18962, 5500898, 0, 0, 0, 0, 0, 0, 0, 0, 'Spraggle - his line (ungoro_crater.cpp:302)'),
(5500838, 9000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 9000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 9000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 9000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 9000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 9000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 18944, 5403, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his line (ungoro_crater.cpp:306)'),
(5500838, 10000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 10000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 10000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 10000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 10000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 10000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 18944, 5500891, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the faint emote (ungoro_crater.cpp:310)'),
(5500838, 10000, 6, 28, 3, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - asleep (SetFaint in the show, no line)'),
(5500838, 10000, 7, 22, 35, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - faction 35'),
(5500838, 19000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 19000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 19000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 19000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 19000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 19000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 18944, 5500892, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the wake emote (ungoro_crater.cpp:315)'),
(5500838, 19000, 6, 28, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - stand (ClearFaint in the show)'),
(5500838, 19000, 7, 22, 113, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - faction 113 (ClearFaint, before its return)'),
(5500838, 20000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 20000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 20000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 20000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 20000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 20000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 18944, 5404, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his line (ungoro_crater.cpp:320)'),
(5500838, 23000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 23000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 23000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 23000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 23000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 23000, 5, 0, 0, 0, 0, 0, 0, 0, 131, 18962, 5500899, 0, 0, 0, 0, 0, 0, 0, 0, 'Spraggle - his line (ungoro_crater.cpp:324)'),
(5500838, 33000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 33000, 1, 114, 1, 0, 0, 0, 0, 0, 131, 18960, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 33000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 33000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 33000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 33000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 18944, 5500893, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the last emote (ungoro_crater.cpp:328)'),
(5500838, 38000, 0, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the show done (ungoro_crater.cpp:331)'),
(5500838, 38000, 1, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - gone (FollowerAI SetFollowComplete)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500839, 0, 0, 20, 15, 0, 0, 0, 5500836, 0, 23, 16, 0, 0, 0, 0, 2, 0, 0, 1.5707999467849731, 0, 'Ringo - back to his player (FollowerAI RETURNING)'),
(5500839, 1001, 1, 62, 5500836, 1, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - no Spraggle kept: the show over'),
(5500839, 1001, 2, 18, 0, 0, 0, 0, 0, 0, 0, 18944, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - gone (FollowerAI SetFollowComplete)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5500840, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser not found yet'),
(5500840, 0, 1, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - no kept Precious found yet'),
(5500840, 5000, 0, 1, 5, 0, 0, 0, 0, 0, 0, 16900, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Simone - the shout at 5 s (ungoro_crater.cpp:900, 894, while she is alive)'),
(5500840, 10001, 0, 114, 1, 550808, 0, 0, 0, 0, 131, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser still on the map (ungoro_crater.cpp:837)'),
(5500840, 10001, 1, 114, 2, 550809, 0, 0, 1, 0, 131, 16912, 0, 0, 0, 0, 0, 0, 0, 0, 5500837, 'Simone - the kept Precious alive (ungoro_crater.cpp:851)'),
(5500840, 10001, 2, 10, 14533, 0, 0, 0, 0, 0, 0, 16896, 262144, 0, -1, 7, 0, 0, 0, 6.28318977355957, 5500825, 'the Seductress - at her (ungoro_crater.cpp:849)'),
(5500840, 10001, 3, 10, 14538, 0, 0, 0, 1, 0, 131, 16912, 65538, 0, -1, 7, 0, 0, 0, 6.28318977355957, 5500838, 'the Devourer - at the kept Precious (ungoro_crater.cpp:866)'),
(5500840, 10001, 4, 10, 14538, 0, 0, 0, 14528, 100, 10, 16912, 65538, 0, -1, 7, 0, 0, 0, 6.28318977355957, 5500842, 'the Devourer - at the nearest Precious within 100 yd when none kept is alive (ungoro_crater.cpp:852)'),
(5500840, 10001, 5, 103, 0, 0, 0, 0, 1, 0, 131, 16914, 0, 0, 0, 0, 0, 0, 0, 0, 5500839, 'Precious - the kept one hidden (ungoro_crater.cpp:878)'),
(5500840, 10001, 6, 18, 0, 0, 0, 0, 1, 0, 131, 16914, 0, 0, 0, 0, 0, 0, 0, 0, 5500839, 'Precious - the kept one despawned (ungoro_crater.cpp:878)'),
(5500840, 10001, 7, 103, 0, 0, 0, 0, 14528, 100, 10, 16914, 0, 0, 0, 0, 0, 0, 0, 0, 5500843, 'Precious - the nearest within 100 yd hidden, when none kept is alive (ungoro_crater.cpp:852)'),
(5500840, 10001, 8, 18, 0, 0, 0, 0, 14528, 100, 10, 16914, 0, 0, 0, 0, 0, 0, 0, 0, 5500843, 'Precious - the nearest within 100 yd despawned, when none kept is alive (ungoro_crater.cpp:852)'),
(5500840, 10001, 9, 103, 0, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 5500825, 'Simone - (ungoro_crater.cpp:860) hidden'),
(5500840, 10001, 10, 18, 0, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 5500825, 'Simone - (ungoro_crater.cpp:860) despawned'),
(5500840, 10001, 11, 32, 5500825, 0, 0, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - transformed: nothing more'),
(5500840, 10001, 12, 2, 147, 1, 0, 0, 0, 0, 0, 16900, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Simone - the chooser gone: gossip again (ungoro_crater.cpp:839, 894, while she is alive)'),
(5500840, 10001, 13, 20, 2, 1, 0, 1, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - her walk again (ungoro_crater.cpp:843)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501501, 0, 0, 10, 15203, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15203 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501501, 0, 1, 10, 15203, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15203 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501501, 0, 2, 10, 15203, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15203 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501501, 0, 3, 10, 15203, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501340, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15203 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501501, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501502, 0, 0, 10, 15204, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15204 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501502, 0, 1, 10, 15204, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15204 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501502, 0, 2, 10, 15204, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15204 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501502, 0, 3, 10, 15204, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501340, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15204 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501502, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501503, 0, 0, 10, 15205, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15205 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501503, 0, 1, 10, 15205, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15205 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501503, 0, 2, 10, 15205, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15205 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501503, 0, 3, 10, 15205, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501340, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15205 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501503, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501504, 0, 0, 10, 15206, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15206 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501504, 0, 1, 10, 15206, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15206 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501504, 0, 2, 10, 15206, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15206 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501504, 0, 3, 10, 15206, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501339, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15206 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501504, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501505, 0, 0, 10, 15207, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15207 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501505, 0, 1, 10, 15207, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15207 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501505, 0, 2, 10, 15207, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15207 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501505, 0, 3, 10, 15207, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501339, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15207 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501505, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501506, 0, 0, 10, 15208, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15208 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501506, 0, 1, 10, 15208, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15208 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501506, 0, 2, 10, 15208, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15208 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501506, 0, 3, 10, 15208, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501339, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15208 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501506, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501507, 0, 0, 10, 15209, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15209 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501507, 0, 1, 10, 15209, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15209 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501507, 0, 2, 10, 15209, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15209 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501507, 0, 3, 10, 15209, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501338, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15209 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501507, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501508, 0, 0, 10, 15211, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15211 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501508, 0, 1, 10, 15211, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15211 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501508, 0, 2, 10, 15211, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15211 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501508, 0, 3, 10, 15211, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501338, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15211 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501508, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501509, 0, 0, 10, 15212, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15212 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501509, 0, 1, 10, 15212, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15212 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501509, 0, 2, 10, 15212, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15212 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501509, 0, 3, 10, 15212, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501338, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15212 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501509, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501510, 0, 0, 10, 15220, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15220 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501510, 0, 1, 10, 15220, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15220 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501510, 0, 2, 10, 15220, 60000, 0, 0, 0, 0, 0, 0, 0, 5501339, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15220 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501510, 0, 3, 10, 15220, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501339, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15220 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501510, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501511, 0, 0, 10, 15305, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15305 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501511, 0, 1, 10, 15305, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15305 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501511, 0, 2, 10, 15305, 60000, 0, 0, 0, 0, 0, 0, 0, 5501340, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15305 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501511, 0, 3, 10, 15305, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501340, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15305 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501511, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501512, 0, 0, 10, 15307, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -7927.47998046875, 1935.300048828125, 5.610000133514404, 4.764750003814697, 5501368, 'Wind stone - 15307 for 60 s at the fixed spot of 180461 (silithus.cpp:238)'),
(5501512, 0, 1, 10, 15307, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6998.52001953125, 1223.02001953125, 9.15999984741211, 4.764750003814697, 5501369, 'Wind stone - 15307 for 60 s at the fixed spot of 180534 (silithus.cpp:238)'),
(5501512, 0, 2, 10, 15307, 60000, 0, 0, 0, 0, 0, 0, 0, 5501338, -1, 146800641, -6716.81982421875, 1674.3599853515625, 8.510000228881836, 4.764750003814697, 5501370, 'Wind stone - 15307 for 60 s at the fixed spot of 180554 (silithus.cpp:238)'),
(5501512, 0, 3, 10, 15307, 60000, 0, 0, 0, 0, 0, 0, 262144, 5501338, -1, 146800641, 0, 0, 0, 0, 5501399, 'Wind stone - 15307 for 60 s on any other stone, its facing (silithus.cpp:238)'),
(5501512, 0, 4, 81, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Wind stone - the stone despawns, back at its respawn time (silithus.cpp:266)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501714, 100, 0, 10, 15382, 0, 0, 0, 0, 0, 0, 512, 0, 5501728, -1, 5, -8029.2998046875, 1534.6099853515625, 2.6089999675750732, 3.121000051498413, 0, 'Anachronos - summons Fandral (DoSummonDragons, silithus.cpp:1831)'),
(5501714, 100, 1, 10, 15380, 0, 0, 0, 0, 0, 0, 512, 64, 5501728, -1, 5, -8034.22998046875, 1536.5799560546875, 2.6089999675750732, 6.160999774932861, 0, 'Anachronos - summons Arygos (DoSummonDragons, silithus.cpp:1831)'),
(5501714, 100, 2, 10, 15379, 0, 0, 0, 0, 0, 0, 512, 64, 5501728, -1, 5, -8031.93994140625, 1532.6600341796875, 2.6089999675750732, 1.0119999647140503, 0, 'Anachronos - summons Caelestrasz (DoSummonDragons, silithus.cpp:1831)'),
(5501714, 100, 3, 10, 15378, 0, 0, 0, 0, 0, 0, 512, 64, 5501728, -1, 5, -8034.10986328125, 1534.219970703125, 2.6089999675750732, 0.28999999165534973, 0, 'Anachronos - summons Merithra (DoSummonDragons, silithus.cpp:1831)'),
(5501714, 2100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 10909, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - says text 10909 (silithus.cpp:1836)'),
(5501714, 2100, 1, 1, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the text''s emote 1 (script_texts -1000753)'),
(5501714, 5100, 0, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 1, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 2, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 3, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 4, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 5, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 6, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 7, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 8, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 9, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 10, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 11, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 12, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 13, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 14, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 15, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 16, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 17, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 18, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 19, 10, 15423, 0, 0, 0, 0, 0, 0, 512, 655360, 5501729, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Kaldorei Infantry at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1607-1608)'),
(5501714, 5100, 20, 10, 15414, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15414 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 21, 10, 15421, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15421 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 22, 10, 15422, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15422 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 23, 10, 15414, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15414 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 24, 10, 15421, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15421 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 25, 10, 15422, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15422 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 26, 10, 15414, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15414 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 27, 10, 15421, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15421 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 28, 10, 15422, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15422 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 29, 10, 15414, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15414 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 30, 10, 15421, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15421 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 31, 10, 15422, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15422 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 32, 10, 15414, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15414 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 33, 10, 15421, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15421 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 34, 10, 15422, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15422 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 35, 10, 15414, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15414 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 36, 10, 15421, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15421 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 37, 10, 15422, 0, 0, 0, 0, 0, 0, 512, 655360, 5501730, -1, 512005, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - a Qiraji 15422 at his random point within 20 yd of the middle spot, facing 0 (silithus.cpp:1614-1621)'),
(5501714, 5100, 38, 10, 15424, 0, 0, 0, 0, 0, 0, 512, 0, 5501730, -1, 5, -8092.1201171875, 1508.3199462890625, 2.940000057220459, 0, 0, 'Anachronos - an Anubisath Conqueror on his spot (silithus.cpp:1625-1626)'),
(5501714, 5100, 39, 10, 15424, 0, 0, 0, 0, 0, 0, 512, 0, 5501730, -1, 5, -8096.5400390625, 1525.8399658203125, 2.8299999237060547, 0, 0, 'Anachronos - an Anubisath Conqueror on his spot (silithus.cpp:1625-1626)'),
(5501714, 5100, 40, 10, 15424, 0, 0, 0, 0, 0, 0, 512, 0, 5501730, -1, 5, -8097.81005859375, 1541.739990234375, 2.880000114440918, 0, 0, 'Anachronos - an Anubisath Conqueror on his spot (silithus.cpp:1625-1626)'),
(5501714, 5100, 41, 114, 1, 1, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - his data 1 = 1: the gates found (GateGuid, silithus.cpp:1514-1519)'),
(5501714, 5100, 42, 114, 1, 2, 0, 0, 176146, 200, 13, 512, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Anachronos - a closed barrier: his data 1 = 2, the gates close again at the end (AQopen false, silithus.cpp:1550-1552)'),
(5501714, 5100, 43, 103, 0, 2, 0, 0, 176146, 200, 13, 514, 0, 0, 0, 0, 0, 0, 0, 0, 5500328, 'Anachronos - a closed barrier hidden before it opens (AQ_OPEN_IF_CLOSED, silithus.cpp:1843, 1550, 1556)'),
(5501714, 5100, 44, 80, 0, 0, 0, 0, 176146, 200, 13, 512, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Anachronos - a closed barrier opens (silithus.cpp:1555)'),
(5501714, 5100, 45, 114, 1, 2, 0, 0, 176148, 200, 13, 512, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Anachronos - a closed runes: his data 1 = 2, the gates close again at the end (AQopen false, silithus.cpp:1550-1552)'),
(5501714, 5100, 46, 103, 0, 2, 0, 0, 176148, 200, 13, 514, 0, 0, 0, 0, 0, 0, 0, 0, 5500328, 'Anachronos - a closed runes hidden before it opens (AQ_OPEN_IF_CLOSED, silithus.cpp:1843, 1550, 1556)'),
(5501714, 5100, 47, 80, 0, 0, 0, 0, 176148, 200, 13, 512, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Anachronos - a closed runes opens (silithus.cpp:1555)'),
(5501714, 5100, 48, 114, 1, 2, 0, 0, 176147, 200, 13, 512, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Anachronos - a closed roots: his data 1 = 2, the gates close again at the end (AQopen false, silithus.cpp:1550-1552)'),
(5501714, 5100, 49, 103, 0, 2, 0, 0, 176147, 200, 13, 514, 0, 0, 0, 0, 0, 0, 0, 0, 5500328, 'Anachronos - a closed roots hidden before it opens (AQ_OPEN_IF_CLOSED, silithus.cpp:1843, 1550, 1556)'),
(5501714, 5100, 50, 80, 0, 0, 0, 0, 176147, 200, 13, 512, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'Anachronos - a closed roots opens (silithus.cpp:1555)'),
(5501714, 5100, 51, 1, 22, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - shout (silithus.cpp:1840)'),
(5501714, 8100, 0, 35, 0, 0, 0, 0, 15382, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Fandral faces him (silithus.cpp:1848)'),
(5501714, 8100, 1, 0, 0, 0, 0, 0, 15382, 200, 10, 514, 10910, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Fandral says text 10910 (silithus.cpp:1848)'),
(5501714, 14100, 0, 39, 5501732, 0, 0, 0, 15378, 200, 10, 514, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Fandral faces Merithra (silithus.cpp:1860)'),
(5501714, 14100, 1, 0, 0, 0, 0, 0, 15378, 200, 10, 514, 10912, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Merithra says text 10912 (silithus.cpp:1856)'),
(5501714, 16100, 0, 0, 0, 0, 0, 0, 15378, 200, 10, 514, 10911, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Merithra says text 10911 (silithus.cpp:1866)'),
(5501714, 16100, 1, 1, 22, 0, 0, 0, 15378, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Merithra the text''s emote 22 (script_texts -1000755)'),
(5501714, 19100, 0, 0, 0, 0, 0, 0, 15380, 200, 10, 514, 10913, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos says text 10913 (silithus.cpp:1871)'),
(5501714, 19100, 1, 1, 273, 0, 0, 0, 15380, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos nods (EMOTE_ONESHOT_YES, silithus.cpp:1871)'),
(5501714, 23100, 0, 0, 0, 0, 0, 0, 15379, 200, 10, 514, 10914, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Caelestrasz says text 10914 (silithus.cpp:1879)'),
(5501714, 23100, 1, 1, 1, 0, 0, 0, 15379, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Caelestrasz the text''s emote 1 (script_texts -1000757)'),
(5501714, 32100, 0, 0, 0, 0, 0, 0, 15378, 200, 10, 514, 10908, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Merithra says text 10908 (silithus.cpp:1884)'),
(5501714, 32100, 1, 1, 1, 0, 0, 0, 15378, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Merithra the text''s emote 1 (script_texts -1000759)'),
(5501714, 37100, 0, 25, 1, 0, 0, 0, 15378, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Merithra runs (silithus.cpp:1889)'),
(5501714, 37100, 1, 3, 0, 0, 0, 3, 15378, 200, 10, 514, 0, 0, 0, 0, -8075.68017578125, 1523.5799560546875, 2.6094400882720947, 0, 0, 'Anachronos - Merithra to the trigger, point 0 (silithus.cpp:1889)'),
(5501714, 37100, 2, 4, 46, 33554946, 1, 0, 15378, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Merithra not selectable, spawning, immune to creatures (silithus.cpp:1889)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501716, 4000, 0, 15, 25107, 4, 0, 0, 15380, 200, 10, 518, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos takes his dragon form (silithus.cpp:1960)'),
(5501716, 6000, 0, 1, 254, 0, 0, 0, 15380, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos lifts off (silithus.cpp:1965)'),
(5501716, 7000, 0, 74, 17131, 0, 0, 0, 15380, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos hovers (silithus.cpp:1970)'),
(5501716, 7000, 1, 15, 25149, 4, 0, 0, 15380, 200, 10, 518, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos casts Arygos''s Vengeance (silithus.cpp:1970)'),
(5501716, 10000, 0, 68, 5501734, 2, 15424, 200, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the vengeance visual on each 15424 (silithus.cpp:1979)'),
(5501716, 10000, 1, 68, 5501734, 2, 15421, 200, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the vengeance visual on each 15421 (silithus.cpp:1979)'),
(5501716, 10000, 2, 68, 5501734, 2, 15422, 200, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the vengeance visual on each 15422 (silithus.cpp:1979)'),
(5501716, 10000, 3, 68, 5501734, 2, 15414, 200, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the vengeance visual on each 15414 (silithus.cpp:1979)'),
(5501716, 13000, 0, 103, 1, 2, 0, 0, 176146, 200, 13, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the barrier shown before the close (AQ_PREPARE_CLOSE, silithus.cpp:1985, 1563)'),
(5501716, 13000, 1, 103, 1, 2, 0, 0, 176148, 200, 13, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the runes shown before the close (AQ_PREPARE_CLOSE, silithus.cpp:1985, 1563)'),
(5501716, 13000, 2, 103, 1, 2, 0, 0, 176147, 200, 13, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the roots shown before the close (AQ_PREPARE_CLOSE, silithus.cpp:1985, 1563)'),
(5501716, 13000, 3, 77, 1, 0, 0, 0, 15380, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos flies (silithus.cpp:1984)'),
(5501716, 13000, 4, 3, 0, 0, 0, 3, 15380, 200, 10, 514, 1, 0, 0, 0, -8250.9501953125, 1500.239990234375, 110, 0, 0, 'Anachronos - Arygos flies off, point 1 (silithus.cpp:1984)'),
(5501716, 13000, 5, 18, 20000, 0, 0, 0, 15380, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Arygos gone in 20 s (silithus.cpp:1984)'),
(5501716, 14000, 0, 0, 0, 0, 0, 0, 15379, 200, 10, 514, 10907, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Caelestrasz says text 10907 (silithus.cpp:1996)'),
(5501716, 14000, 1, 1, 1, 0, 0, 0, 15379, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Caelestrasz the text''s emote 1 (script_texts -1000763)'),
(5501716, 15000, 0, 25, 1, 0, 0, 0, 15379, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Caelestrasz runs (silithus.cpp:2001)'),
(5501716, 15000, 1, 3, 0, 0, 0, 3, 15379, 200, 10, 514, 0, 0, 0, 0, -8075.68017578125, 1523.5799560546875, 2.6094400882720947, 0, 0, 'Anachronos - Caelestrasz to the trigger, point 0 (silithus.cpp:2001)'),
(5501716, 15000, 2, 4, 46, 33554946, 1, 0, 15379, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Caelestrasz not selectable, spawning, immune to creatures (silithus.cpp:2001)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501719, 0, 0, 68, 5501737, 2, 15423, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15423 gone (DoUnsummonArmy, silithus.cpp:1791)'),
(5501719, 0, 1, 68, 5501737, 2, 15414, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15414 gone (DoUnsummonArmy, silithus.cpp:1791)'),
(5501719, 0, 2, 68, 5501737, 2, 15421, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15421 gone (DoUnsummonArmy, silithus.cpp:1791)'),
(5501719, 0, 3, 68, 5501737, 2, 15422, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15422 gone (DoUnsummonArmy, silithus.cpp:1791)'),
(5501719, 0, 4, 68, 5501737, 2, 15424, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15424 gone (DoUnsummonArmy, silithus.cpp:1791)'),
(5501719, 0, 5, 80, 0, 0, 0, 0, 176146, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501701, 'Anachronos - the barrier open again unless it was closed before the scene (AQ_RESET, silithus.cpp:1792, 1581-1588)'),
(5501719, 0, 6, 103, 0, 2, 0, 0, 176146, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 533589, 'Anachronos - the barrier hidden after it opens again, unless closed before the scene (AQ_RESET, silithus.cpp:1792, 1587)'),
(5501719, 0, 7, 103, 1, 2, 0, 0, 176146, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 533589, 'Anachronos - the barrier shown again (AQ_RESET, silithus.cpp:1792, 1588)'),
(5501719, 0, 8, 80, 0, 0, 0, 0, 176148, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501701, 'Anachronos - the runes open again unless it was closed before the scene (AQ_RESET, silithus.cpp:1792, 1581-1588)'),
(5501719, 0, 9, 103, 0, 2, 0, 0, 176148, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 533589, 'Anachronos - the runes hidden after it opens again, unless closed before the scene (AQ_RESET, silithus.cpp:1792, 1587)'),
(5501719, 0, 10, 103, 1, 2, 0, 0, 176148, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 533589, 'Anachronos - the runes shown again (AQ_RESET, silithus.cpp:1792, 1588)'),
(5501719, 0, 11, 80, 0, 0, 0, 0, 176147, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501701, 'Anachronos - the roots open again unless it was closed before the scene (AQ_RESET, silithus.cpp:1792, 1581-1588)'),
(5501719, 0, 12, 103, 0, 2, 0, 0, 176147, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 533589, 'Anachronos - the roots hidden after it opens again, unless closed before the scene (AQ_RESET, silithus.cpp:1792, 1587)'),
(5501719, 0, 13, 103, 1, 2, 0, 0, 176147, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 533589, 'Anachronos - the roots shown again (AQ_RESET, silithus.cpp:1792, 1588)'),
(5501719, 8000, 0, 3, 0, 0, 0, 3, 15382, 200, 10, 514, 1, 0, 0, 0, -7997.7900390625, 1548.6600341796875, 3.73799991607666, 0, 0, 'Anachronos - Fandral to his exit, point 1 (silithus.cpp:2171)'),
(5501719, 8000, 1, 18, 15000, 0, 0, 0, 15382, 200, 10, 514, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - Fandral gone in 15 s (silithus.cpp:2171)'),
(5501719, 12000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 10933, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - says text 10933 (silithus.cpp:2179)'),
(5501719, 12000, 1, 1, 25, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the text''s emote 25 (script_texts -1000781)'),
(5501719, 13000, 0, 25, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - he walks (silithus.cpp:2183)'),
(5501719, 13000, 1, 3, 0, 0, 0, 3, 0, 0, 0, 512, 4, 0, 0, 0, -8115.27001953125, 1515.9300537109375, 3.305000066757202, 0, 0, 'Anachronos - to the first fragments, point 4 (silithus.cpp:2183)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501816, 0, 0, 26, 0, 2, 0, 0, 0, 0, 1, 272, 0, 0, 0, 0, 0, 0, 0, 0, 5500659, 'assist - forced attack (the threat and the fight of EnterCombatWithTarget) on the victim of the target while it fights another (Creature.cpp:4017-4020)'),
(5501816, 0, 1, 26, 0, 2, 0, 0, 0, 0, 1, 272, 0, 0, 0, 0, 0, 0, 0, 0, 5500003, 'assist - attacks the victim of the target without a victim (Creature.cpp:4015-4016), forced as EnterCombatWithTarget (no validity test)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501817, 0, 0, 26, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500659, 'assist - forced attack (the threat and the fight of EnterCombatWithTarget) on the target while it fights another (Creature.cpp:4017-4020)'),
(5501817, 0, 1, 26, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500003, 'assist - attacks the target without a victim (Creature.cpp:4015-4016), forced as EnterCombatWithTarget (no validity test)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501818, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 11427, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the champion named to the world, the ringing player (silithus.cpp:2400-2401)'),
(5501818, 1000, 0, 87, 0, 0, 0, 0, 176147, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots reset (silithus.cpp:2340, 2304)'),
(5501818, 1000, 2, 11, 0, 0, 1, 0, 176147, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots open, a button with no autoclose (silithus.cpp:2340, 2305)'),
(5501818, 1000, 3, 16, 7114, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7114 (silithus.cpp:2340, 2307)'),
(5501818, 6000, 0, 87, 0, 0, 0, 0, 176148, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes reset (silithus.cpp:2346, 2304)'),
(5501818, 6000, 2, 11, 0, 0, 1, 0, 176148, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes open, a button with no autoclose (silithus.cpp:2346, 2305)'),
(5501818, 6000, 3, 16, 7116, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7116 (silithus.cpp:2346, 2307)'),
(5501818, 14000, 0, 87, 0, 0, 0, 0, 176146, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier reset (silithus.cpp:2351, 2304)'),
(5501818, 14000, 1, 11, 0, 0, 0, 0, 176146, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier open, a door with no autoclose (silithus.cpp:2351, 2305)'),
(5501818, 14000, 2, 16, 7115, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7115 (silithus.cpp:2351, 2307)'),
(5501818, 24000, 0, 54, 30052, 0, 2, 2, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the war''s gong time now, the game events at the next tick (silithus.cpp:2362-2364, ObjectMgr.h:624)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501819, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 11427, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the champion named to the world, the ringing player (silithus.cpp:2400-2401)'),
(5501819, 9000, 0, 87, 0, 0, 0, 0, 176147, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots reset (silithus.cpp:2340, 2304)'),
(5501819, 9000, 2, 11, 0, 0, 1, 0, 176147, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the roots open, a button with no autoclose (silithus.cpp:2340, 2305)'),
(5501819, 9000, 3, 16, 7114, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7114 (silithus.cpp:2340, 2307)'),
(5501819, 14000, 0, 87, 0, 0, 0, 0, 176148, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes reset (silithus.cpp:2346, 2304)'),
(5501819, 14000, 2, 11, 0, 0, 1, 0, 176148, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the runes open, a button with no autoclose (silithus.cpp:2346, 2305)'),
(5501819, 14000, 3, 16, 7116, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7116 (silithus.cpp:2346, 2307)'),
(5501819, 22000, 0, 87, 0, 0, 0, 0, 176146, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier reset (silithus.cpp:2351, 2304)'),
(5501819, 22000, 1, 11, 0, 0, 0, 0, 176146, 150, 13, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the barrier open, a door with no autoclose (silithus.cpp:2351, 2305)'),
(5501819, 22000, 2, 16, 7115, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - sound 7115 (silithus.cpp:2351, 2307)'),
(5501819, 32000, 0, 54, 30052, 0, 2, 2, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gong - the war''s gong time now, the game events at the next tick (silithus.cpp:2362-2364, ObjectMgr.h:624)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501820, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501714, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 1, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501715, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 2, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501716, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 3, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501717, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 4, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501718, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 5, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501719, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 6, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501720, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 7, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501721, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 8, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501722, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - the scene''s steps cancelled at the gong (silithus.cpp:1480-1481)'),
(5501820, 0, 9, 68, 5501737, 2, 15423, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15423 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 10, 68, 5501737, 2, 15414, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15414 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 11, 68, 5501737, 2, 15421, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15421 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 12, 68, 5501737, 2, 15422, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15422 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 13, 68, 5501737, 2, 15424, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15424 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 14, 68, 5501737, 2, 15382, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15382 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 15, 68, 5501737, 2, 15378, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15378 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 16, 68, 5501737, 2, 15379, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15379 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 17, 68, 5501737, 2, 15380, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - each 15380 gone at the gong (silithus.cpp:1483-1496)'),
(5501820, 0, 18, 103, 0, 2, 0, 0, 176146, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 531731, 'Anachronos - the barrier hidden for the quiet close at the gong once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1575)'),
(5501820, 0, 19, 87, 0, 0, 0, 0, 176146, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the barrier reset once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1574-1577)'),
(5501820, 0, 20, 80, 1, 0, 0, 0, 176146, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the barrier closed once the gates were found at the gong (silithus.cpp:1499, 1569-1570)'),
(5501820, 0, 21, 103, 1, 2, 0, 0, 176146, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 531731, 'Anachronos - the barrier shown after the quiet close at the gong (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1577)'),
(5501820, 0, 22, 103, 0, 2, 0, 0, 176148, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 531731, 'Anachronos - the runes hidden for the quiet close at the gong once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1575)'),
(5501820, 0, 23, 87, 0, 0, 0, 0, 176148, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the runes reset once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1574-1577)'),
(5501820, 0, 24, 80, 1, 0, 0, 0, 176148, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the runes closed once the gates were found at the gong (silithus.cpp:1499, 1569-1570)'),
(5501820, 0, 25, 103, 1, 2, 0, 0, 176148, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 531731, 'Anachronos - the runes shown after the quiet close at the gong (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1577)'),
(5501820, 0, 26, 103, 0, 2, 0, 0, 176147, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 531731, 'Anachronos - the roots hidden for the quiet close at the gong once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1575)'),
(5501820, 0, 27, 87, 0, 0, 0, 0, 176147, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the roots reset once the gates were found (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1574-1577)'),
(5501820, 0, 28, 80, 1, 0, 0, 0, 176147, 200, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4276001, 'Anachronos - the roots closed once the gates were found at the gong (silithus.cpp:1499, 1569-1570)'),
(5501820, 0, 29, 103, 1, 2, 0, 0, 176147, 200, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 531731, 'Anachronos - the roots shown after the quiet close at the gong (AQ_CLOSE_QUIETLY, silithus.cpp:1499, 1577)'),
(5501820, 0, 30, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - invisible at the gong (silithus.cpp:1503)'),
(5501820, 0, 31, 18, 900000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Anachronos - gone for 15 minutes at the gong (silithus.cpp:1504)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501939, 0, 0, 4, 147, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, the summoned Blackanvil - no gossip, no quests (trigger_field_duty_alliance.cpp:221-222)'),
(5501939, 0, 1, 112, 1, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, the summoned Blackanvil - he calls no help, SetNoCallAssistance(true) (trigger_field_duty_alliance.cpp:224), and SetCallsForHelp(false) (:223)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501940, 0, 0, 112, 1, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, a footman on the abomination - he calls no help, SetNoCallAssistance(true) (trigger_field_duty_alliance.cpp:693), and SetCallsForHelp(false) (:692)'),
(5501940, 0, 1, 26, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, a footman on the abomination - he attacks the abomination (trigger_field_duty_alliance.cpp:694), forced as EnterCombatWithTarget (no validity test)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501941, 0, 0, 26, 0, 2, 0, 0, 15440, 200, 10, 259, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, Blackanvil engages - Blackanvil attacks the abomination (trigger_field_duty_alliance.cpp:707), forced as EnterCombatWithTarget (no validity test)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501942, 0, 0, 26, 0, 2, 0, 0, 15444, 200, 10, 259, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, all engage - Nozzlespring attacks the abomination (trigger_field_duty_alliance.cpp:724), forced as EnterCombatWithTarget (no validity test)'),
(5501942, 0, 1, 26, 0, 2, 0, 0, 15443, 200, 10, 259, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, all engage - Janela attacks the abomination (trigger_field_duty_alliance.cpp:725), forced as EnterCombatWithTarget (no validity test)'),
(5501942, 0, 2, 26, 0, 2, 0, 0, 15903, 200, 10, 259, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, all engage - Carnes attacks the abomination (trigger_field_duty_alliance.cpp:726), forced as EnterCombatWithTarget (no validity test)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501943, 0, 0, 26, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, a soldier on the abomination - he attacks it (trigger_field_duty_alliance.cpp:434), forced as EnterCombatWithTarget (no validity test)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501944, 0, 0, 26, 0, 2, 0, 0, 15443, 200, 10, 275, 0, 0, 0, 0, 0, 0, 0, 0, 5500003, 'Field Duty, back on the abomination - Janela with no victim attacks it (trigger_field_duty_alliance.cpp:399), forced as EnterCombatWithTarget (no validity test)'),
(5501944, 0, 1, 26, 0, 2, 0, 0, 15903, 200, 10, 275, 0, 0, 0, 0, 0, 0, 0, 0, 5500003, 'Field Duty, back on the abomination - Carnes with no victim attacks it (trigger_field_duty_alliance.cpp:406), forced as EnterCombatWithTarget (no validity test)'),
(5501944, 0, 2, 26, 0, 2, 0, 0, 15444, 200, 10, 275, 0, 0, 0, 0, 0, 0, 0, 0, 5500003, 'Field Duty, back on the abomination - Nozzlespring with no victim attacks it (trigger_field_duty_alliance.cpp:413), forced as EnterCombatWithTarget (no validity test)'),
(5501944, 0, 3, 68, 5501943, 2, 15442, 50, 0, 0, 0, 1, 5501435, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, back on the abomination - each live footman within 50 yd of the trigger with no victim (trigger_field_duty_alliance.cpp:423)'),
(5501944, 0, 4, 68, 5501943, 2, 15441, 50, 0, 0, 0, 1, 5501435, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, back on the abomination - each live rifleman within 50 yd of the trigger with no victim (trigger_field_duty_alliance.cpp:432)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501945, 0, 0, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7164.31005859375, 1387.010009765625, 2.8415699005126953, 1.9896800518035889, 5501450, 'Field Duty, a footman home at the end - spawn 42911 runs to its spawn spot (trigger_field_duty_alliance.cpp:330)'),
(5501945, 0, 1, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7172.89013671875, 1381.3199462890625, 2.9267001152038574, 1.937309980392456, 5501451, 'Field Duty, a footman home at the end - spawn 42912 runs to its spawn spot (trigger_field_duty_alliance.cpp:330)'),
(5501945, 0, 2, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7166.91015625, 1391.5999755859375, 2.9267001152038574, 5.131269931793213, 5501452, 'Field Duty, a footman home at the end - spawn 42913 runs to its spawn spot (trigger_field_duty_alliance.cpp:330)'),
(5501945, 0, 3, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7173.259765625, 1392.8599853515625, 2.6812000274658203, 2.2933900356292725, 5501453, 'Field Duty, a footman home at the end - spawn 2582817 runs to its spawn spot (trigger_field_duty_alliance.cpp:330)'),
(5501945, 0, 4, 112, 0, 2, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, a footman home at the end - he calls help again, SetNoCallAssistance(false) (trigger_field_duty_alliance.cpp:332), and SetCallsForHelp(true) (:331)'),
(5501945, 0, 5, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, a footman home at the end - he stops fighting (trigger_field_duty_alliance.cpp:333)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5501947, 0, 0, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7164.31005859375, 1387.010009765625, 2.8415699005126953, 1.9896800518035889, 5501450, 'Field Duty, a footman home at the reset - spawn 42911 runs to its spawn spot (trigger_field_duty_alliance.cpp:171)'),
(5501947, 0, 1, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7172.89013671875, 1381.3199462890625, 2.9267001152038574, 1.937309980392456, 5501451, 'Field Duty, a footman home at the reset - spawn 42912 runs to its spawn spot (trigger_field_duty_alliance.cpp:171)'),
(5501947, 0, 2, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7166.91015625, 1391.5999755859375, 2.9267001152038574, 5.131269931793213, 5501452, 'Field Duty, a footman home at the reset - spawn 42913 runs to its spawn spot (trigger_field_duty_alliance.cpp:171)'),
(5501947, 0, 3, 3, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, -7173.259765625, 1392.8599853515625, 2.6812000274658203, 2.2933900356292725, 5501453, 'Field Duty, a footman home at the reset - spawn 2582817 runs to its spawn spot (trigger_field_duty_alliance.cpp:171)'),
(5501947, 0, 4, 112, 0, 2, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Field Duty, a footman home at the reset - he calls help again, SetNoCallAssistance(false) (trigger_field_duty_alliance.cpp:173), and SetCallsForHelp(true) (:172)');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502331, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502331, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502331, 0, 2, 76, 181247, 24, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 24 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502332, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502332, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502332, 0, 2, 76, 181247, 25, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 25 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502333, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502333, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502333, 0, 2, 76, 181247, 26, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 26 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502334, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502334, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502334, 0, 2, 76, 181247, 27, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 27 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502335, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502335, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502335, 0, 2, 76, 181247, 28, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 28 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502336, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502336, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502336, 0, 2, 76, 181247, 29, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 29 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502337, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502337, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502337, 0, 2, 76, 181247, 30, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 30 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502338, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502338, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502338, 0, 2, 76, 181247, 31, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 31 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502339, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502339, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502339, 0, 2, 76, 181247, 32, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 32 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502340, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502340, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502340, 0, 2, 76, 181247, 33, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 33 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502341, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502341, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502341, 0, 2, 76, 181247, 34, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 34 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502342, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502342, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502342, 0, 2, 76, 181247, 35, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 35 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502343, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502343, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502343, 0, 2, 76, 181247, 36, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 36 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502344, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502344, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502344, 0, 2, 76, 181247, 37, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 37 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502345, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502345, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502345, 0, 2, 76, 181247, 38, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 38 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502346, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502346, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502346, 0, 2, 76, 181247, 39, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 39 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502347, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502347, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502347, 0, 2, 76, 181247, 40, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 40 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502348, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502348, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502348, 0, 2, 76, 181247, 41, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 41 s');
INSERT IGNORE INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(5502349, 0, 0, 74, 865, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: Frost Nova 865 on the player (still alive)'),
(5502349, 0, 1, 16, 3075, 1, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Snowball - the block event: the sound, to the player only'),
(5502349, 0, 2, 76, 181247, 42, 21, 0, 0, 0, 0, 18, 0, 0, 0, 0, 4, 0, 0, 0, 116, 'Snowball - the block event: an Ice Block of the boss 4 yd along the player facing, for 42 s');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1615611);
INSERT IGNORE INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`) VALUES
(1615611, 0, 0, 3, 1, 0, 1, 10, 16067, 100, 10, 24, 0, 5331615, 0, 0, 0, 0, 0, 0, 0, 'Dark Touched Warrior - runs to the nearest Skeletal Steed within 100 yd, then calls for help at it');

