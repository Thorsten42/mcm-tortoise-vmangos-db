-- Durotar (map 1): the scripts of mod-zone-durotar as rows -- the Lazy Peons 10556 of quest 5441 and the Den in the
-- Valley of Trials (160100, 160101, 160102, 160103, 160105). From fork/1181dev 0a0cddf88.
--
-- The C++ keeps its script names (LazyPeons, npc_den_commander, npc_den_recruit): mod-zone-durotar is the switch, read
-- once as the world starts. Loaded, a script found by name comes first (CreatureAISelector.cpp:45), so neither the
-- ai_name nor the creature_ai_* rows are ever read, and the commander's path is never started. Not loaded, the six units
-- run EventAI. Nothing here touches script_name or faction.
--
-- The C++ (durotar.cpp:33-418):
--   a Lazy Peon sleeps (Buff Sleep 17743, recast whenever missing). Whacked by Foreman's Blackjack 19938 while asleep, it
--   loses the aura 3 s later, and 2 s after that walks to the contact point of the nearest lumber pile 175784 within 20 yd
--   and says one of its two lines to the player. At the pile it faces it and works (emote state 234) for 120 s, then walks
--   home and sleeps again. The credit is the dummy hook's, one per whack of a sleeping peon.
--   the Den: every unit unselectable. The trainees 160100 and 160101 rooted, each set on the nearest of the other entry
--   within 3 yd, an emote (cry, roar, laugh) 51 times in 100 every 10-30 s. The archers 160103 Shoot 2480 at the nearest
--   target 160104 within 20 yd every 1-5 s. The commander 160102 walks a three-point loop with a line at each point and
--   a 10 s wait. The archer commander 160105 says his two lines together every 25-60 s.
-- As rows:
--   texts: 1400060 and 1400061, the peon's two lines as broadcast texts (the C++ says them from script_texts).
--   templates: ai_name EventAI on the six, unit_flags | 33554432 (NOT_SELECTABLE) on the five Den units, the value the
--   C++ sets in its constructors. An unselectable creature starts no attack, so the trainees no longer pull players.
--   the peon, phases 0 asleep, 1 awake and working, 2 on its way home: events 1400001 (asleep and no aura: the cast),
--   1400002 (the whack, while asleep under the sleeping tuple: phase 1 and, by a 3001 ms map timer, generic script
--   1400030: the aura off and two 2001 ms map timers, 1400032 the walk and the move, 1400033 the line), 1400003 (at the
--   pile: face it, emote state 234, and by a 120001 ms map timer generic script 1400031: the emote state 0, phase 2, the
--   walk home), 1400004 (home: the cast, phase 0), 1400005 (spawned: its spawn point kept in its object data 0-2, the home
--   of the walk back, phase 0). 1400001 checks the aura on every update, as the C++.
--   the timers of the trainees and of the archer commander are precise: each counts every update in ms, as the C++.
--   the trainees: 1400011 and 1400012 every 4 s (the partner within 3 yd targeted, one hit point down, a swing emote), 1400013 and
--   1400014 the emotes. The archers: 1400010 (spawned: no combat movement, the timers armed at 1 s), 1400015 (Shoot and the
--   threat every 1-5 s), 1400016 (the emotes). The commander: 1400020 (spawned: the path 160102, three points, 10 s waits),
--   1400021-1400023 (a line at each point). The archer commander: 1400025 (the two lines every 25-60 s).
-- Known differences from the C++ are in the README.
--
-- Ids: 1400001-1400099: free in the line's sql/, modules/ and src/.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at start,
-- and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted, so it is
-- safe to run twice. durotar_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10556 AND `ai_name` = '' AND `script_name` = 'LazyPeons';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 160100 AND `ai_name` = '' AND `script_name` = 'npc_den_recruit';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 160101 AND `ai_name` = '' AND `script_name` = 'npc_den_recruit';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 160102 AND `ai_name` = '' AND `script_name` = 'npc_den_commander';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 160103 AND `ai_name` = '' AND `script_name` = 'npc_den_recruit';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 160105 AND `ai_name` = '' AND `script_name` = 'npc_den_commander';
UPDATE `creature_template` SET `unit_flags` = 33554432 WHERE `entry` = 160100 AND `unit_flags` = 0 AND `script_name` = 'npc_den_recruit';
UPDATE `creature_template` SET `unit_flags` = 33554432 WHERE `entry` = 160101 AND `unit_flags` = 0 AND `script_name` = 'npc_den_recruit';
UPDATE `creature_template` SET `unit_flags` = 33558528 WHERE `entry` = 160102 AND `unit_flags` = 4096 AND `script_name` = 'npc_den_commander';
UPDATE `creature_template` SET `unit_flags` = 33554432 WHERE `entry` = 160103 AND `unit_flags` = 0 AND `script_name` = 'npc_den_recruit';
UPDATE `creature_template` SET `unit_flags` = 33558528 WHERE `entry` = 160105 AND `unit_flags` = 4096 AND `script_name` = 'npc_den_commander';

DELETE FROM `broadcast_text` WHERE `entry` IN (1400060, 1400061);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(1400060, 'Ow! Ok, I''ll get back to work, $N!', 'Ow! Ok, I''ll get back to work, $N!', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(1400061, 'Sleepy... so sleepy...', 'Sleepy... so sleepy...', 0, 0, 1, 0, 0, 0, 0, 0, 0);

DELETE FROM `conditions` WHERE `condition_entry` IN (1400050, 1400051);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(1400050, 1, 17743, 0, 0, 0, 3);
SET @peon_sleeps = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 17743 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 1400051, 1, 17743, 0, 0, 0, 2 FROM DUAL WHERE @peon_sleeps IS NULL;
SET @peon_sleeps = IFNULL(@peon_sleeps, 1400051);

DELETE FROM `creature_ai_events` WHERE `id` IN (1400001, 1400002, 1400003, 1400004, 1400005, 1400010, 1400011, 1400012, 1400013, 1400014, 1400015, 1400016, 1400020, 1400021, 1400022, 1400023, 1400025);
SET @peon_sleeps = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 17743 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2);
SET @peon_sleeps = IFNULL(@peon_sleeps, 1400051);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1400001, 10556, 1400050, 1, 6, 100, 129, 0, 0, 1, 1, 1400001, 0, 0, 'Lazy Peon - asleep and the sleep aura missing, checked every update'),
(1400002, 10556, @peon_sleeps, 8, 6, 100, 1, 19938, 127, 0, 0, 1400002, 0, 0, 'Lazy Peon - whacked by Foreman''s Blackjack while asleep'),
(1400003, 10556, 0, 29, 5, 100, 1, 8, 1, 0, 0, 1400003, 0, 0, 'Lazy Peon - at the lumber pile'),
(1400004, 10556, 0, 29, 3, 100, 1, 8, 2, 0, 0, 1400004, 0, 0, 'Lazy Peon - home again'),
(1400005, 10556, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1400005, 0, 0, 'Lazy Peon - spawned: its home point, asleep'),
(1400010, 160103, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1400010, 0, 0, 'Den Trainee 160103 - spawned: no chase, the timers armed'),
(1400011, 160100, 0, 1, 0, 100, 129, 1000, 1000, 4000, 4000, 1400011, 0, 0, 'Den Trainee 160100 - spars with the nearest 160101 within 3 yd'),
(1400012, 160101, 0, 1, 0, 100, 129, 1000, 1000, 4000, 4000, 1400012, 0, 0, 'Den Trainee 160101 - spars with the nearest 160100 within 3 yd'),
(1400013, 160100, 0, 1, 0, 51, 129, 1000, 1000, 10000, 30000, 1400013, 0, 0, 'Den Trainee 160100 - an emote, 51 in 100, every 10-30 s'),
(1400014, 160101, 0, 1, 0, 51, 129, 1000, 1000, 10000, 30000, 1400014, 0, 0, 'Den Trainee 160101 - an emote, 51 in 100, every 10-30 s'),
(1400015, 160103, 0, 38, 0, 100, 129, 0, 0, 1000, 5000, 1400015, 0, 0, 'Den Trainee 160103 - a shot every 1-5 s, in combat or out'),
(1400016, 160103, 0, 38, 0, 51, 129, 0, 0, 10000, 30000, 1400016, 0, 0, 'Den Trainee 160103 - an emote, 51 in 100, every 10-30 s'),
(1400020, 160102, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1400020, 0, 0, 'Den Commander - spawned: the loop'),
(1400021, 160102, 0, 29, 0, 100, 1, 2, 0, 0, 0, 1400021, 0, 0, 'Den Commander - at point 1'),
(1400022, 160102, 0, 29, 0, 100, 1, 2, 1, 0, 0, 1400022, 0, 0, 'Den Commander - at point 2'),
(1400023, 160102, 0, 29, 0, 100, 1, 2, 2, 0, 0, 1400023, 0, 0, 'Den Commander - at point 3'),
(1400025, 160105, 0, 1, 0, 100, 129, 1000, 1000, 25000, 60000, 1400025, 0, 0, 'Den Archer Commander - his two lines every 25-60 s');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1400001, 1400002, 1400003, 1400004, 1400005, 1400010, 1400011, 1400012, 1400013, 1400014, 1400015, 1400016, 1400020, 1400021, 1400022, 1400023, 1400025);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1400001, 0, 0, 15, 17743, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - Buff Sleep on itself whenever it is missing while asleep (durotar.cpp:97-99)'),
(1400002, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - awake: no second wake-up, no sleep recast (durotar.cpp:88)'),
(1400002, 0, 1, 113, 1400030, 3001, 3001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - the wake-up 3 s on, a map timer in ms, source the peon and target the whacking player (durotar.cpp:113-155)'),
(1400003, 0, 0, 35, 0, 0, 0, 0, 175784, 20, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - faces the lumber pile (durotar.cpp:170-171)'),
(1400003, 0, 1, 2, 148, 234, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - works, emote state 234 (durotar.cpp:172)'),
(1400003, 0, 2, 113, 1400031, 120001, 120001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - home after 120 s of work, a map timer in ms (durotar.cpp:102, :173)'),
(1400004, 0, 0, 15, 17743, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - home: Buff Sleep on itself (durotar.cpp:177-178)'),
(1400004, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - asleep (durotar.cpp:177)'),
(1400005, 0, 0, 114, 0, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - keeps its spawn point x, the home of the walk back (durotar.cpp:107)'),
(1400005, 0, 1, 114, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - keeps its spawn point y'),
(1400005, 0, 2, 114, 2, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - keeps its spawn point z'),
(1400005, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - asleep at every spawn (durotar.cpp:62)'),
(1400010, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160103 - never chases, the root of the C++ (durotar.cpp:316)'),
(1400010, 0, 1, 115, 1400015, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160103 - the first shot at 1 s (durotar.cpp:324)'),
(1400010, 0, 2, 115, 1400016, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160103 - the first emote roll at 1 s (durotar.cpp:321, :365)'),
(1400015, 0, 0, 15, 2480, 5, 0, 0, 160104, 20, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160103 - Shoot at the nearest target dummy within 20 yd (durotar.cpp:405-408)'),
(1400015, 0, 1, 75, 5000, 0, 0, 0, 160104, 20, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160103 - 5000 threat on it (durotar.cpp:407)'),
(1400016, 0, 0, 1, 18, 15, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160103 - cries, roars or laughs (durotar.cpp:367-384)'),
(1400020, 0, 0, 60, 2, 0, 1000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Commander - the three-point loop, the first leg at 1 s (durotar.cpp:220, :229-271)'),
(1400021, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66162, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Commander - at the first point (durotar.cpp:239)'),
(1400022, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66160, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Commander - at the second point (durotar.cpp:252)'),
(1400023, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66161, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Commander - at the third point (durotar.cpp:265)'),
(1400025, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66158, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Archer Commander - the first line (durotar.cpp:284)'),
(1400025, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66159, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Archer Commander - the second at once, as the C++ plays it (durotar.cpp:290-292)'),
(1400011, 0, 0, 120, 0, 0, 0, 0, 160101, 3, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160100 - targets the nearest 160101 within 3 yd, no turn packet (durotar.cpp:350)'),
(1400011, 0, 1, 94, 1, 4, 0, 0, 160101, 3, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160100 - its partner one hit point down, never to 0 (the sparring, durotar.cpp:399)'),
(1400011, 0, 2, 1, 36, 0, 0, 0, 160101, 3, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160100 - a swing at it'),
(1400013, 0, 0, 1, 18, 15, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160100 - cries, roars or laughs (durotar.cpp:367-384)'),
(1400012, 0, 0, 120, 0, 0, 0, 0, 160100, 3, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160101 - targets the nearest 160100 within 3 yd, no turn packet (durotar.cpp:358)'),
(1400012, 0, 1, 94, 1, 4, 0, 0, 160100, 3, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160101 - its partner one hit point down, never to 0 (the sparring, durotar.cpp:399)'),
(1400012, 0, 2, 1, 36, 0, 0, 0, 160100, 3, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160101 - a swing at it'),
(1400014, 0, 0, 1, 18, 15, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Den Trainee 160101 - cries, roars or laughs (durotar.cpp:367-384)');

DELETE FROM `generic_scripts` WHERE `id` IN (1400030, 1400031);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1400030, 0, 0, 14, 17743, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - Buff Sleep off as the 3 s end (durotar.cpp:114-116)'),
(1400030, 0, 1, 113, 1400032, 2001, 2001, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - the walk 2 s on, a map timer in ms, the peon its own target (durotar.cpp:118, :125)'),
(1400030, 0, 2, 113, 1400033, 2001, 2001, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - the line 2 s on, a map timer in ms, while the whacking player is on the map (durotar.cpp:144)'),
(1400031, 0, 0, 2, 148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - stops working (durotar.cpp:105)'),
(1400031, 0, 1, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - on its way home (durotar.cpp:104)'),
(1400031, 0, 2, 3, 14, 0, 2, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - walks to its spawn point, point 2 (durotar.cpp:106-108)');

DELETE FROM `creature_movement_template` WHERE `entry` = 160102;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(160102, 1, -580.9, -4305.14, 38.91, 100, 10000, 0, 0),
(160102, 2, -576.38, -4297.83, 39.17, 100, 10000, 0, 0),
(160102, 3, -571.19, -4288.76, 39.18, 5.59, 10000, 0, 0);

-- 1400032: the walk to the lumber pile, 2 s after the aura goes, the peon its own target. 1400033: the line to the
-- whacking player at the same time, skipped once he is off the map.
DELETE FROM `generic_scripts` WHERE `id` IN (1400032, 1400033);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1400032, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - walks (durotar.cpp:129)'),
(1400032, 0, 1, 3, 2, 0, 3, 2, 175784, 20, 11, 16, 1, 0, 0, 0, 0.9976, 0, 0, -1, 0, 'Lazy Peon - to the contact point of the nearest lumber pile within 20 yd, point 1 (durotar.cpp:127-139)'),
(1400033, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 1400060, 1400061, 0, 0, 0, 0, 0, 0, 0, 'Lazy Peon - one of its two lines while the whacking player is on the map (durotar.cpp:144-150)');
