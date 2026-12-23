-- Redridge Mountains (map 0): the quest 219 "Missing In Action" of mod-zone-redridge-mountains as rows -- Corporal Keeshan (349),
-- his escort and his two combat spells. From fork/1181dev 465a56dbd.
--
-- The C++ keeps its script name (npc_corporal_keeshan): mod-zone-redridge-mountains is the switch, read once as the world starts
-- (mod_zone_redridge_mountains_loader.cpp:15, mod-zone-redridge-mountains.Enable). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so his ai_name and the creature_ai_* rows are never read, and the quest's start script ends at its
-- first step (TERMINATE_CONDITION on condition 230121, SCRIPT_LOADED reversed on Keeshan: true only while no script holds the name).
-- Not loaded, he runs EventAI (ai_name) and the quest start script runs on. Nothing here touches script_name or script_waypoint.
--
-- The C++ (redridge_mountains.cpp:64-146): accepting 219 says text 25, sets faction 10 and starts the base escort over the 54 points
-- of script_waypoint 349. At point 26 he sits and says 26, 16 s later he stands and says 27, at point 53 he says 29 and the group
-- gets the credit, 4 s later he says 30, at point 54 the path ends and he disappears. In combat he casts Mocking Blow 21008 every
-- 5 s and Shield Bash 11972 every 8 s on his victim.
-- As rows, one map event 3490020 that runs from the accept to the end:
--   quest start script 219: text, faction, no quest giver flag, the map event (an hour, fails by 3490031), walk, the path of entry 349.
--   events 3490001, 3490002 and 3490003 (MOVEMENT_INFORM, waypoint, inform keys 25, 52 and 53 = template points 26, 53 and 54, only while the map event runs, condition 3490032).
--   generic scripts 3490011, 3490012 and 3490013: what the C++ does after its wait (seconds from the point). 3490014: the failure script.
--   3490011 counts the 16 s of point 26 itself, one step a second that waits while he has a victim (data_flags 0x80): he stands idle
--   there with his home on the spot, so a fight ends with him back at point 26, and at second 16 he says 27, stands and walks on
--   from point 27. 3490013 and 3490014 put his home back at his spawn before he goes (dated update 20261110175000).
--   conditions 3490030 (the starter dead or away, and he is out of combat), 3490031 (he is dead, or 3490030) and 3490032 (the event runs).
--   events 3490004 and 3490005: the two spells, a timer in combat, repeating, whether or not he escorts.
--   creature_movement_template 349: the 54 points of script_waypoint 349 as points 1-54 (the same numbers), waits as the dump has them.
-- Known differences from the C++ are in the README.
--
-- Ids: events and scripts and conditions 3490001-3490032, map event 3490020: free in the line's sql/, modules/ and src/. Quest start script 219 is the quest's number.
-- Load: run into the world database, then restart the world server (the template, the quest and the rule tables are read at start,
-- and a standing Keeshan keeps the AI he was made with until a respawn). Each id is deleted before it is inserted, so it is safe
-- to run twice. redridge_mountains_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 349 AND `ai_name` = '' AND `script_name` = 'npc_corporal_keeshan';

UPDATE `quest_template` SET `StartScript` = 219 WHERE `entry` = 219 AND `StartScript` IN (0, 219);

DELETE FROM `conditions` WHERE `condition_entry` IN (3490030, 3490031, 3490032);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(3490030, -1, 230126, 999, 0, 0, 0),
(3490031, -2, 230130, 3490030, 0, 0, 0),
(3490032, 36, 3490020, 0, 0, 0, 0);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0);

DELETE FROM `quest_start_scripts` WHERE `id` = 219;
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(219, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_corporal_keeshan: its C++ runs the escort (redridge_mountains.cpp:134-146)'),
(219, 0, 1, 32, 3490032, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:468)'),
(219, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 'Corporal Keeshan - the accept text 25 to the accepting player (redridge_mountains.cpp:140)'),
(219, 0, 3, 22, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 10 until he respawns (redridge_mountains.cpp:141)'),
(219, 0, 4, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(219, 0, 5, 61, 3490020, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 3490031, 3490014, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails with him or the player (ScriptedEscortAI.cpp:168-178 and :307-327)'),
(219, 0, 6, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (redridge_mountains.cpp:142 Start(false))'),
(219, 0, 7, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:26-46)');

DELETE FROM `creature_ai_events` WHERE `id` IN (3490001, 3490002, 3490003, 3490004, 3490005);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(3490001, 349, 3490032, 29, 0, 100, 1, 2, 25, 0, 0, 3490001, 0, 0, 'Corporal Keeshan - point 26 reached: sits and says 26'),
(3490002, 349, 3490032, 29, 0, 100, 1, 2, 52, 0, 0, 3490002, 0, 0, 'Corporal Keeshan - point 53 reached: says 29 and the group credit'),
(3490003, 349, 3490032, 29, 0, 100, 1, 2, 53, 0, 0, 3490003, 0, 0, 'Corporal Keeshan - point 54 reached: the end of the path'),
(3490004, 349, 0, 0, 0, 100, 1, 5000, 5000, 5000, 5000, 3490004, 0, 0, 'Corporal Keeshan - Mocking Blow every 5 s in combat'),
(3490005, 349, 0, 0, 0, 100, 1, 8000, 8000, 8000, 8000, 3490005, 0, 0, 'Corporal Keeshan - Shield Bash every 8 s in combat');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (3490001, 3490002, 3490003, 3490004, 3490005);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3490001, 0, 0, 28, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'sits at point 26 (redridge_mountains.cpp:91)'),
(3490001, 0, 1, 0, 0, 0, 0, 0, 3490020, 0, 21, 16, 26, 0, 0, 0, 0, 0, 0, 0, 0, 'text 26 to the player (redridge_mountains.cpp:93)'),
(3490001, 0, 2, 39, 3490011, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 16 s wait of the point over: text 27 and up (redridge_mountains.cpp:72-77)'),
(3490002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 'text 29, no target (redridge_mountains.cpp:96)'),
(3490002, 0, 1, 7, 219, 0, 2, 0, 3490020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (redridge_mountains.cpp:98)'),
(3490002, 0, 2, 39, 3490012, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 4 s wait of the point over: text 30 (redridge_mountains.cpp:80-81)'),
(3490003, 0, 0, 39, 3490013, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 4 s wait of the last point over: the end of the path (ScriptedEscortAI.cpp:252-283)'),
(3490004, 0, 0, 15, 21008, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mocking Blow on the victim (redridge_mountains.cpp:109-112)'),
(3490005, 0, 0, 15, 11972, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shield Bash on the victim (redridge_mountains.cpp:117-120)');

DELETE FROM `generic_scripts` WHERE `id` IN (3490011, 3490012, 3490013, 3490014);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3490011, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3490032, 'stands at point 26: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(3490011, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3490032, 'home where he sits: a fight here ends with him back at point 26 (ScriptedEscortAI.cpp:210)'),
(3490011, 1, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 2, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 3, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 4, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 5, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 6, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 7, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 8, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 9, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 10, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 11, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 11 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 12, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 12 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 13, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 13 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 14, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 14 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 15, 0, 32, 3490032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 15 of 16, counted only while he has no victim (over with the escort)'),
(3490011, 16, 0, 0, 0, 0, 0, 0, 3490020, 0, 21, 144, 27, 0, 0, 0, 0, 0, 0, 0, 3490032, 'text 27 to the player (redridge_mountains.cpp:76)'),
(3490011, 16, 1, 28, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 3490032, 'stands again (redridge_mountains.cpp:77)'),
(3490011, 16, 2, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(3490011, 16, 3, 60, 2, 26, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 3490032, 'walks on from point 26 to 27 (key 26 = template point 27, redridge_mountains.cpp:72-77)'),
(3490012, 4, 0, 0, 0, 0, 0, 0, 3490020, 0, 21, 16, 30, 0, 0, 0, 0, 0, 0, 0, 3490032, 'text 30 to the player (redridge_mountains.cpp:81)'),
(3490013, 4, 0, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3490032, 'the quest giver flag back (ScriptedEscortAI.cpp:252-283)'),
(3490013, 4, 1, 62, 3490020, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3490032, 'the escort ends in success'),
(3490013, 4, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn, Creature.cpp:483)'),
(3490013, 4, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(3490014, 0, 0, 70, 219, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter fails the quest (ScriptedEscortAI.cpp:168-178)'),
(3490014, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:332-349)'),
(3490014, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn, Creature.cpp:483)'),
(3490014, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-349)');

DELETE FROM `creature_movement_template` WHERE `entry` = 349;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(349, 1, -8769.59, -2185.73, 141.975, 100, 0, 0, 0),
(349, 2, -8776.54, -2193.78, 140.96, 100, 0, 0, 0),
(349, 3, -8783.29, -2194.82, 140.462, 100, 0, 0, 0),
(349, 4, -8792.52, -2188.8, 142.078, 100, 0, 0, 0),
(349, 5, -8807.55, -2186.1, 141.504, 100, 0, 0, 0),
(349, 6, -8818, -2184.8, 139.153, 100, 0, 0, 0),
(349, 7, -8825.81, -2188.84, 138.459, 100, 0, 0, 0),
(349, 8, -8827.52, -2199.81, 139.622, 100, 0, 0, 0),
(349, 9, -8821.14, -2212.64, 143.126, 100, 0, 0, 0),
(349, 10, -8809.18, -2230.46, 143.438, 100, 0, 0, 0),
(349, 11, -8797.04, -2240.72, 146.548, 100, 0, 0, 0),
(349, 12, -8795.24, -2251.81, 146.808, 100, 0, 0, 0),
(349, 13, -8780.16, -2258.62, 148.554, 100, 0, 0, 0),
(349, 14, -8762.65, -2259.56, 151.144, 100, 0, 0, 0),
(349, 15, -8754.36, -2253.74, 152.243, 100, 0, 0, 0),
(349, 16, -8741.87, -2251, 154.486, 100, 0, 0, 0),
(349, 17, -8733.22, -2251.01, 154.36, 100, 0, 0, 0),
(349, 18, -8717.47, -2245.04, 154.686, 100, 0, 0, 0),
(349, 19, -8712.24, -2246.83, 154.709, 100, 0, 0, 0),
(349, 20, -8693.84, -2240.41, 152.91, 100, 0, 0, 0),
(349, 21, -8681.82, -2245.33, 155.518, 100, 0, 0, 0),
(349, 22, -8669.86, -2252.77, 154.854, 100, 0, 0, 0),
(349, 23, -8670.56, -2264.69, 156.978, 100, 0, 0, 0),
(349, 24, -8676.56, -2269.2, 155.411, 100, 0, 0, 0),
(349, 25, -8673.34, -2288.65, 157.054, 100, 0, 0, 0),
(349, 26, -8677.76, -2302.56, 155.917, 100, 16000, 0, 0),
(349, 27, -8682.46, -2321.69, 155.917, 100, 0, 0, 0),
(349, 28, -8690.4, -2331.78, 155.971, 100, 0, 0, 0),
(349, 29, -8715.1, -2353.95, 156.188, 100, 0, 0, 0),
(349, 30, -8748.04, -2370.7, 157.988, 100, 0, 0, 0),
(349, 31, -8780.9, -2421.37, 156.109, 100, 0, 0, 0),
(349, 32, -8792.01, -2453.38, 142.746, 100, 0, 0, 0),
(349, 33, -8804.78, -2472.43, 134.192, 100, 0, 0, 0),
(349, 34, -8841.35, -2503.63, 132.276, 100, 0, 0, 0),
(349, 35, -8867.57, -2529.89, 134.739, 100, 0, 0, 0),
(349, 36, -8870.67, -2542.08, 131.044, 100, 0, 0, 0),
(349, 37, -8922.05, -2585.31, 132.446, 100, 0, 0, 0),
(349, 38, -8949.08, -2596.87, 132.537, 100, 0, 0, 0),
(349, 39, -8993.46, -2604.04, 130.756, 100, 0, 0, 0),
(349, 40, -9006.71, -2598.47, 127.966, 100, 0, 0, 0),
(349, 41, -9038.96, -2572.71, 124.748, 100, 0, 0, 0),
(349, 42, -9046.92, -2560.64, 124.447, 100, 0, 0, 0),
(349, 43, -9066.69, -2546.63, 123.11, 100, 0, 0, 0),
(349, 44, -9077.54, -2541.67, 121.17, 100, 0, 0, 0),
(349, 45, -9125.32, -2490.06, 116.057, 100, 0, 0, 0),
(349, 46, -9145.06, -2442.24, 108.232, 100, 0, 0, 0),
(349, 47, -9158.2, -2425.36, 105.5, 100, 0, 0, 0),
(349, 48, -9151.92, -2393.67, 100.856, 100, 0, 0, 0),
(349, 49, -9165.19, -2376.03, 94.8215, 100, 0, 0, 0),
(349, 50, -9187.1, -2360.52, 89.9231, 100, 0, 0, 0),
(349, 51, -9235.44, -2305.24, 77.9253, 100, 0, 0, 0),
(349, 52, -9264.73, -2292.92, 70.0089, 100, 0, 0, 0),
(349, 53, -9277.47, -2296.19, 68.0896, 100, 4000, 0, 0),
(349, 54, -9277.47, -2296.19, 68.0896, 100, 4000, 0, 0);
