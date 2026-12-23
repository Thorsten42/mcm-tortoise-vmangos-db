-- Arathi Highlands (map 0): the scripts of mod-zone-arathi-highlands as rows -- Professor Phizzlethorpe's 2768 escort of
-- quest 665 "Sunken Treasure", Shakes O'Breen's 2610 stand of quest 667 "Death From Below" and Kinelory's 2713 escort of
-- quest 660 "Hints of a New Plague?". From fork/1181dev ad8d142a7.
--
-- The C++ keeps its script names (npc_professor_phizzlethorpe, npc_shakes_o_breen, npc_kinelory): mod-zone-arathi-highlands
-- is the switch, read once as the world starts (mod_zone_arathi_highlands_loader.cpp:15, mod-zone-arathi-highlands.Enable).
-- Loaded, a script found by name comes first (CreatureAISelector.cpp:45), so the ai_name and the creature_ai_* rows of the
-- three are never read, and the three quest start scripts end at their first step (condition 230121, SCRIPT_LOADED reversed
-- on the quest giver: true only while no script holds the name). Not loaded, the three run EventAI and the rows run. Nothing
-- here touches script_name or script_waypoint.
--
-- The C++ (arathi_highlands.cpp): accepting 665 gives Phizzlethorpe faction 113, says 845 and starts the base escort over
-- the 21 points of script_waypoint 2768 (walk, the first move 2.5 s after the accept). He talks at points 4, 5, 8, 10, 11
-- and 19, two Vengeful Surges 2776 (timed or corpse, 600 s) appear in the cave at point 9 and attack him, he runs from point
-- 11, at point 20 the group gets the credit, and after its 2 s wait he disappears and is back at once. Accepting 667 makes
-- Shakes yell and stand (a paused escort): 20 s on, then every 20 s, three waves of Daggerspine naga (timed or dead, 60 s,
-- no XP) run to him and attack him, the first raider yells, Shakes speaks before wave 3, and 20 s after it, once no naga
-- lives, the group gets the credit and he gives quests again. Accepting 660 makes Kinelory speak, drop her immunity to NPCs
-- and walk the 35 points of script_waypoint 2713 through Hammerfall: lines at 9 and 16-18, she runs from 18, her pack to
-- Quae at 33, the credit at 34, then she disappears (60 s). Each escort joins a player's fight within 40 yd, and fails when
-- it dies, or the player is dead or 100 yd away while it is out of combat (Shakes also beyond 150 yd).
-- As rows:
--   quest start scripts 665, 667 and 660: the refusals first, then the C++ accept, then a map event each (4500020,
--   4500040, 4500060: an hour, failure conditions 4500011, 4500012, 4500013, failure scripts 4500021, 4500041, 4500061). 667's waves are
--   delayed steps of its start script, and the step at 80 s arms the success condition 4500008 with success script 4500045.
--   events on the path's inform keys (= the C++ points) start the clocks 4500022, 4500023, 4500024, 4500062, 4500063 and 4500064: one held
--   step a second (data_flags 0x80) that counts only while the escort has no victim, the C++ lines at their seconds, then the
--   walk on. The naga's point events attack Shakes. Each escort gets an assist event (each second out of combat).
--   creature_movement_template 2768 and 2713: the points of script_waypoint as points 1-21 and 1-35, waits as the dump has
--   them. Kinelory's event 271302 and spell list 27130 retimed to the C++ timers, and her immunity back at each respawn.
-- Known differences from the C++ are in the README.
--
-- Ids: 4500001-4500099 (map events 4500020, 4500040 and 4500060): free in the line's sql/, modules/ and src/. Quest start scripts 660,
-- 665 and 667 are the quests' numbers.
-- Load: run into the world database, then restart the world server (the templates, the quests and the rule tables are read
-- at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is
-- inserted, so it is safe to run twice. arathi_highlands_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2610 AND `ai_name` = '' AND `script_name` = 'npc_shakes_o_breen';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2768 AND `ai_name` = '' AND `script_name` = 'npc_professor_phizzlethorpe';

UPDATE `quest_template` SET `StartScript` = 660 WHERE `entry` = 660 AND `StartScript` IN (0, 660);
UPDATE `quest_template` SET `StartScript` = 665 WHERE `entry` = 665 AND `StartScript` IN (0, 665);
UPDATE `quest_template` SET `StartScript` = 667 WHERE `entry` = 667 AND `StartScript` IN (0, 667);

DELETE FROM `conditions` WHERE `condition_entry` IN (4500001, 4500002, 4500003, 4500004, 4500005, 4500006, 4500007, 4500008, 4500009, 4500010, 4500011, 4500012, 4500013, 4500014);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(4500001, 36, 4500020, 0, 0, 0, 0),
(4500002, 36, 4500040, 0, 0, 0, 0),
(4500003, 36, 4500060, 0, 0, 0, 0),
(4500004, -1, 230126, 999, 4500001, 0, 0),
(4500005, 25, 0, 150, 0, 0, 0),
(4500006, 20, 2595, 100, 0, 0, 3),
(4500007, 20, 2596, 100, 0, 0, 3),
(4500008, -1, 4500006, 4500007, 0, 0, 0),
(4500009, -1, 230126, 999, 4500002, 0, 0),
(4500010, -1, 230126, 999, 4500003, 0, 0),
(4500011, -2, 230130, 4500004, 0, 0, 0),
(4500012, -2, 230130, 4500009, 4500005, 0, 0),
(4500013, -2, 230130, 4500010, 0, 0, 0),
(4500014, 16, 2733, 0, 0, 0, 3);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0);

DELETE FROM `quest_start_scripts` WHERE `id` IN (660, 665, 667);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(665, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_professor_phizzlethorpe: its C++ runs the escort (arathi_highlands.cpp:115-126)'),
(665, 0, 1, 32, 4500001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(665, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while he is in combat (the C++ Start is refused then, ScriptedEscortAI.cpp:470)'),
(665, 0, 3, 22, 113, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 113 until he respawns (arathi_highlands.cpp:119)'),
(665, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 845, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 845 to the player (arathi_highlands.cpp:120)'),
(665, 0, 5, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the talk emote of the line (script_texts -1000264)'),
(665, 0, 6, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(665, 0, 7, 61, 4500020, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 4500011, 4500021, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails with him or the player (ScriptedEscortAI.cpp:168 and :307-327)'),
(665, 0, 8, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (arathi_highlands.cpp:123 Start(false))'),
(665, 0, 9, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)'),
(667, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_shakes_o_breen: its C++ runs the stand (arathi_highlands.cpp:298-311)'),
(667, 0, 1, 32, 4500002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the stand already runs (ScriptedEscortAI.cpp:476)'),
(667, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while he is in combat (ScriptedEscortAI.cpp:470)'),
(667, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6372, 0, 0, 0, 0, 0, 0, 0, 0, 'Shakes - text 6372 as a yell, the words of the C++ line (arathi_highlands.cpp:305)'),
(667, 0, 4, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag during the stand (ScriptedEscortAI.cpp:513)'),
(667, 0, 6, 61, 4500040, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 4500012, 4500041, 0, 0, 0, 0, 0, 'the stand: one hour, its success armed after wave 3, fails with him or the player (arathi_highlands.cpp:264-290)'),
(667, 20, 0, 10, 2595, 60000, 0, 0, 0, 0, 0, 0, 33, 4500042, -1, 1, -2154.049, -1969.738, 15.371, 5.54, 4500002, 'wave 1 - raider at spot 0, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 20, 1, 10, 2595, 60000, 0, 0, 0, 0, 0, 0, 33, 4500043, -1, 1, -2157.606, -1972.53, 15.552, 5.54, 4500002, 'wave 1 - raider at spot 1, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 20, 2, 10, 2596, 60000, 0, 0, 0, 0, 0, 0, 33, 4500043, -1, 1, -2157.533, -1968.904, 15.41, 5.54, 4500002, 'wave 1 - sorceress at spot 2, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 40, 0, 10, 2595, 60000, 0, 0, 0, 0, 0, 0, 33, 4500043, -1, 1, -2154.049, -1969.738, 15.371, 5.54, 4500002, 'wave 2 - raider at spot 0, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 40, 1, 10, 2595, 60000, 0, 0, 0, 0, 0, 0, 33, 4500043, -1, 1, -2157.606, -1972.53, 15.552, 5.54, 4500002, 'wave 2 - raider at spot 1, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 863, 0, 0, 0, 0, 0, 0, 0, 4500002, 'Shakes - text 863, the words of the C++ line before wave 3 (arathi_highlands.cpp:198-199)'),
(667, 60, 1, 10, 2595, 60000, 0, 0, 0, 0, 0, 0, 33, 4500043, -1, 1, -2154.049, -1969.738, 15.371, 5.54, 4500002, 'wave 3 - raider at spot 0, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 60, 2, 10, 2595, 60000, 0, 0, 0, 0, 0, 0, 33, 4500043, -1, 1, -2157.606, -1972.53, 15.552, 5.54, 4500002, 'wave 3 - raider at spot 1, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 60, 3, 10, 2596, 60000, 0, 0, 0, 0, 0, 0, 33, 4500043, -1, 1, -2157.533, -1968.904, 15.41, 5.54, 4500002, 'wave 3 - sorceress at spot 2, timed or dead 60 s, no XP (arathi_highlands.cpp:186-212, :240)'),
(667, 80, 0, 69, 4500040, 0, 0, 0, 0, 0, 0, 0, 4500008, 4500045, -1, -1, 0, 0, 0, 0, 4500002, '20 s after wave 3 the success is armed: no living naga within 100 yd (arathi_highlands.cpp:283-288)'),
(660, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_kinelory: its C++ runs the escort (arathi_highlands.cpp:444-455)'),
(660, 0, 1, 32, 4500003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (ScriptedEscortAI.cpp:476)'),
(660, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while she is in combat (ScriptedEscortAI.cpp:470)'),
(660, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 816, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 816 (arathi_highlands.cpp:450)'),
(660, 0, 4, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to NPCs (arathi_highlands.cpp:451)'),
(660, 0, 5, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while she walks (ScriptedEscortAI.cpp:513)'),
(660, 0, 6, 61, 4500060, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 4500013, 4500061, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails with her or the player (ScriptedEscortAI.cpp:168 and :307-327)'),
(660, 0, 7, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (arathi_highlands.cpp:452 Start(false))'),
(660, 0, 8, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of her entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)');

DELETE FROM `creature_ai_events` WHERE `id` IN (4500030, 4500031, 4500032, 4500033, 4500034, 4500050, 4500051, 4500052, 4500070, 4500071, 4500072, 4500073, 4500074, 4500075, 4500076);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(4500030, 2768, 4500001, 29, 0, 100, 1, 2, 4, 0, 0, 4500030, 0, 0, 'Phizzlethorpe - point 4 reached: two lines, 6 s'),
(4500031, 2768, 4500001, 29, 0, 100, 1, 2, 8, 0, 0, 4500031, 0, 0, 'Phizzlethorpe - point 8 reached: the goggles, the surges, two lines, 42 s'),
(4500032, 2768, 4500001, 29, 0, 100, 1, 2, 19, 0, 0, 4500032, 0, 0, 'Phizzlethorpe - point 19 reached: the lines, the credit, the end'),
(4500033, 2768, 0, 4, 0, 100, 0, 0, 0, 0, 0, 4500033, 0, 0, 'Phizzlethorpe - aggro: his line'),
(4500034, 2768, 4500001, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 4500034, 0, 0, 'Phizzlethorpe - every second out of combat while he escorts: help the player'),
(4500050, 2595, 4500002, 29, 0, 100, 1, 8, 0, 0, 0, 4500050, 0, 0, 'Daggerspine Raider - point 0 reached while the stand runs: attack Shakes'),
(4500051, 2596, 4500002, 29, 0, 100, 1, 8, 0, 0, 0, 4500051, 0, 0, 'Daggerspine Sorceress - point 0 reached while the stand runs: attack Shakes'),
(4500052, 2610, 4500002, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 4500052, 0, 0, 'Shakes - every second out of combat while the stand runs: help the player'),
(4500070, 2713, 4500003, 29, 0, 100, 1, 2, 9, 0, 0, 4500070, 0, 0, 'Kinelory - point 9 reached: her line, 5 s'),
(4500071, 2713, 4500003, 29, 0, 100, 1, 2, 16, 0, 0, 4500071, 0, 0, 'Kinelory - point 16 reached: the search, three lines, 10 s'),
(4500072, 2713, 4500003, 29, 0, 100, 1, 2, 33, 0, 0, 4500072, 0, 0, 'Kinelory - point 33 reached: Quae, 5 s'),
(4500073, 2713, 4500003, 29, 0, 100, 1, 2, 34, 0, 0, 4500073, 0, 0, 'Kinelory - point 34 reached: the credit, the end'),
(4500074, 2713, 4500014, 4, 0, 10, 0, 0, 0, 0, 0, 4500074, 0, 0, 'Kinelory - aggro, not by Jorell, 10 pct: her line'),
(4500075, 2713, 0, 11, 0, 100, 1, 2, 0, 0, 0, 4500075, 0, 0, 'Kinelory - respawned: immune to NPCs again'),
(4500076, 2713, 4500003, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 4500076, 0, 0, 'Kinelory - every second out of combat while she escorts: help the player');
-- Kinelory's Rejuvenation on the C++ rule: on herself below 80 pct, again after 15-25 s
UPDATE `creature_ai_events` SET `event_type` = 2, `event_flags` = 13, `event_param1` = 79, `event_param2` = 0, `event_param3` = 15000, `event_param4` = 25000 WHERE `id` = 271302 AND `creature_id` = 2713 AND `event_type` = 14 AND `event_flags` = 0 AND `event_param1` = 800 AND `event_param2` = 40 AND `event_param3` = 0 AND `event_param4` = 0;

DELETE FROM `creature_ai_scripts` WHERE `id` IN (4500030, 4500031, 4500032, 4500033, 4500034, 4500050, 4500051, 4500052, 4500070, 4500071, 4500072, 4500073, 4500074, 4500075, 4500076);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4500030, 0, 0, 39, 4500022, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the waits of points 4 and 5 (2 s and 4 s on one spot)'),
(4500031, 0, 0, 39, 4500023, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the waits of points 8 to 11 (10, 20, 10 and 2 s on one spot)'),
(4500032, 0, 0, 39, 4500024, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the waits of points 19 and 20 (6 s and 2 s on one spot)'),
(4500033, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 859, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 859 (arathi_highlands.cpp:106)'),
(4500034, 0, 0, 72, 0, 0, 0, 0, 4500020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the player foe within 40 yd (ScriptedEscortAI.cpp:95, the player of the escort only)'),
(4500050, 0, 0, 26, 0, 0, 0, 0, 2610, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'at its point the raider attacks Shakes (arathi_highlands.cpp:253-258)'),
(4500051, 0, 0, 26, 0, 0, 0, 0, 2610, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'at its point the sorceress attacks Shakes (arathi_highlands.cpp:253-258)'),
(4500052, 0, 0, 72, 0, 0, 0, 0, 4500040, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the player foe within 40 yd (ScriptedEscortAI.cpp:95, the player of the stand only)'),
(4500070, 0, 0, 39, 4500062, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait of point 9 (5 s)'),
(4500071, 0, 0, 39, 4500063, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the waits of points 16 to 18 (3, 5 and 2 s on one spot)'),
(4500072, 0, 0, 39, 4500064, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait of point 33 (5 s)'),
(4500073, 0, 0, 7, 660, 0, 2, 0, 4500060, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and his group near her (arathi_highlands.cpp:396-398)'),
(4500073, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(4500073, 0, 2, 62, 4500060, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'the escort ends in success'),
(4500073, 0, 3, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point before she goes'),
(4500073, 0, 4, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'she disappears, back after her 60 s (ScriptedEscortAI.cpp:275)'),
(4500074, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 897, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 897 (arathi_highlands.cpp:407-408)'),
(4500075, 0, 0, 4, 46, 512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'immune to NPCs again at her respawn (arathi_highlands.cpp:362-364)'),
(4500076, 0, 0, 72, 0, 0, 0, 0, 4500060, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the player foe within 40 yd (ScriptedEscortAI.cpp:95, the player of the escort only)');
-- the Rejuvenation cast on herself
UPDATE `creature_ai_scripts` SET `data_flags` = 4 WHERE `id` = 271302 AND `command` = 15 AND `datalong` = 3627 AND `data_flags` = 0;

DELETE FROM `generic_scripts` WHERE `id` IN (4500021, 4500022, 4500023, 4500024, 4500041, 4500042, 4500043, 4500045, 4500061, 4500062, 4500063, 4500064);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4500022, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'he stops at the point: idle, the path dropped, so no evade walks on'),
(4500022, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'home on the spot: a fight here ends back at the point (ScriptedEscortAI.cpp:210)'),
(4500022, 0, 2, 0, 0, 0, 0, 0, 4500020, 0, 21, 16, 846, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 846 to the player (point 4, arathi_highlands.cpp:74)'),
(4500022, 0, 3, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the talk emote of the line (script_texts -1000265)'),
(4500022, 1, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 6, counted only while no victim (over with the escort)'),
(4500022, 2, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 6, counted only while no victim (over with the escort)'),
(4500022, 2, 1, 0, 0, 0, 0, 0, 4500020, 0, 21, 144, 847, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 847 to the player (point 5, arathi_highlands.cpp:77)'),
(4500022, 2, 2, 1, 1, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the talk emote of the line (script_texts -1000266)'),
(4500022, 3, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 6, counted only while no victim (over with the escort)'),
(4500022, 4, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 6, counted only while no victim (over with the escort)'),
(4500022, 5, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 6, counted only while no victim (over with the escort)'),
(4500022, 6, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 6, counted only while no victim (over with the escort)'),
(4500022, 6, 1, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(4500022, 6, 2, 60, 2, 6, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'walks on from point 5 to 6 (key 6 = template point 7)'),
(4500023, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'he stops at the point: idle, the path dropped, so no evade walks on'),
(4500023, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'home on the spot: a fight here ends back at the point (ScriptedEscortAI.cpp:210)'),
(4500023, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 848, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 848 (point 8, arathi_highlands.cpp:80)'),
(4500023, 1, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 42, counted only while no victim (over with the escort)'),
(4500023, 2, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 42, counted only while no victim (over with the escort)'),
(4500023, 3, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 42, counted only while no victim (over with the escort)'),
(4500023, 4, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 42, counted only while no victim (over with the escort)'),
(4500023, 5, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 42, counted only while no victim (over with the escort)'),
(4500023, 6, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 42, counted only while no victim (over with the escort)'),
(4500023, 7, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 42, counted only while no victim (over with the escort)'),
(4500023, 8, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 42, counted only while no victim (over with the escort)'),
(4500023, 9, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 42, counted only while no victim (over with the escort)'),
(4500023, 10, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 42, counted only while no victim (over with the escort)'),
(4500023, 10, 1, 10, 2776, 600000, 0, 0, 0, 0, 0, 16, 0, 0, 6, 2, -2056.41, -2144.01, 20.59, 5.7, 0, 'a Vengeful Surge 2776 at the C++ spot, timed or corpse 600 s, it attacks him (arathi_highlands.cpp:83-84, :111)'),
(4500023, 10, 2, 10, 2776, 600000, 0, 0, 0, 0, 0, 16, 0, 0, 6, 2, -2050.17, -2140.02, 19.54, 5.17, 0, 'a Vengeful Surge 2776 at the C++ spot, timed or corpse 600 s, it attacks him (arathi_highlands.cpp:83-84, :111)'),
(4500023, 11, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 11 of 42, counted only while no victim (over with the escort)'),
(4500023, 12, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 12 of 42, counted only while no victim (over with the escort)'),
(4500023, 13, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 13 of 42, counted only while no victim (over with the escort)'),
(4500023, 14, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 14 of 42, counted only while no victim (over with the escort)'),
(4500023, 15, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 15 of 42, counted only while no victim (over with the escort)'),
(4500023, 16, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 16 of 42, counted only while no victim (over with the escort)'),
(4500023, 17, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 17 of 42, counted only while no victim (over with the escort)'),
(4500023, 18, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 18 of 42, counted only while no victim (over with the escort)'),
(4500023, 19, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 19 of 42, counted only while no victim (over with the escort)'),
(4500023, 20, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 20 of 42, counted only while no victim (over with the escort)'),
(4500023, 21, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 21 of 42, counted only while no victim (over with the escort)'),
(4500023, 22, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 22 of 42, counted only while no victim (over with the escort)'),
(4500023, 23, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 23 of 42, counted only while no victim (over with the escort)'),
(4500023, 24, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 24 of 42, counted only while no victim (over with the escort)'),
(4500023, 25, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 25 of 42, counted only while no victim (over with the escort)'),
(4500023, 26, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 26 of 42, counted only while no victim (over with the escort)'),
(4500023, 27, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 27 of 42, counted only while no victim (over with the escort)'),
(4500023, 28, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 28 of 42, counted only while no victim (over with the escort)'),
(4500023, 29, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 29 of 42, counted only while no victim (over with the escort)'),
(4500023, 30, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 30 of 42, counted only while no victim (over with the escort)'),
(4500023, 30, 1, 0, 0, 0, 0, 0, 4500020, 0, 21, 144, 849, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 849 to the player (point 10, arathi_highlands.cpp:87)'),
(4500023, 30, 2, 1, 1, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the talk emote of the line (script_texts -1000269)'),
(4500023, 31, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 31 of 42, counted only while no victim (over with the escort)'),
(4500023, 32, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 32 of 42, counted only while no victim (over with the escort)'),
(4500023, 33, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 33 of 42, counted only while no victim (over with the escort)'),
(4500023, 34, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 34 of 42, counted only while no victim (over with the escort)'),
(4500023, 35, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 35 of 42, counted only while no victim (over with the escort)'),
(4500023, 36, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 36 of 42, counted only while no victim (over with the escort)'),
(4500023, 37, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 37 of 42, counted only while no victim (over with the escort)'),
(4500023, 38, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 38 of 42, counted only while no victim (over with the escort)'),
(4500023, 39, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 39 of 42, counted only while no victim (over with the escort)'),
(4500023, 40, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 40 of 42, counted only while no victim (over with the escort)'),
(4500023, 40, 1, 0, 0, 0, 0, 0, 4500020, 0, 21, 144, 850, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 850 to the player (point 11, arathi_highlands.cpp:90)'),
(4500023, 40, 2, 1, 1, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the talk emote of the line (script_texts -1000270)'),
(4500023, 40, 3, 25, 1, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs from here (arathi_highlands.cpp:91)'),
(4500023, 41, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 41 of 42, counted only while no victim (over with the escort)'),
(4500023, 42, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 42 of 42, counted only while no victim (over with the escort)'),
(4500023, 42, 1, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(4500023, 42, 2, 60, 2, 12, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'walks on from point 11 to 12 (key 12 = template point 13)'),
(4500024, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'he stops at the point: idle, the path dropped, so no evade walks on'),
(4500024, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'home on the spot: a fight here ends back at the point (ScriptedEscortAI.cpp:210)'),
(4500024, 0, 2, 0, 0, 0, 0, 0, 4500020, 0, 21, 16, 851, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 851 to the player (point 19, arathi_highlands.cpp:94)'),
(4500024, 0, 3, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the talk emote of the line (script_texts -1000271)'),
(4500024, 1, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 8, counted only while no victim (over with the escort)'),
(4500024, 2, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 8, counted only while no victim (over with the escort)'),
(4500024, 3, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 8, counted only while no victim (over with the escort)'),
(4500024, 4, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 8, counted only while no victim (over with the escort)'),
(4500024, 5, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 8, counted only while no victim (over with the escort)'),
(4500024, 6, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 8, counted only while no victim (over with the escort)'),
(4500024, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 144, 889, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 889 (point 20, arathi_highlands.cpp:97)'),
(4500024, 6, 2, 0, 0, 0, 0, 0, 4500020, 0, 21, 144, 890, 0, 0, 0, 0, 0, 0, 0, 0, 'Phizzlethorpe - text 890 to the player (point 20, arathi_highlands.cpp:98)'),
(4500024, 6, 3, 1, 1, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the talk emote of the line (script_texts -1000273)'),
(4500024, 6, 4, 7, 665, 0, 2, 0, 4500020, 0, 21, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and his group near him (arathi_highlands.cpp:99)'),
(4500024, 7, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 8, counted only while no victim (over with the escort)'),
(4500024, 8, 0, 32, 4500001, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 8, counted only while no victim (over with the escort)'),
(4500024, 8, 1, 4, 147, 2, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(4500024, 8, 2, 62, 4500020, 1, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 4500001, 'the escort ends in success'),
(4500024, 8, 3, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes'),
(4500024, 8, 4, 18, 0, 1, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and is back after 1 s (ScriptedEscortAI.cpp:275, :280-281)'),
(4500021, 0, 0, 70, 665, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail 665 (ScriptedEscortAI.cpp:168-178)'),
(4500021, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'the quest giver flag back if alive (ScriptedEscortAI.cpp:336)'),
(4500021, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes'),
(4500021, 0, 3, 18, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and is back after 1 s (ScriptedEscortAI.cpp:345-348)'),
(4500042, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 854, 0, 0, 0, 0, 0, 0, 0, 0, 'Daggerspine Raider - text 854 as a yell, the words of the C++ line (arathi_highlands.cpp:235-236)'),
(4500042, 0, 1, 3, 0, 0, 5, 2, 0, 0, 0, 0, 0, 0, 0, 0, -2109.839, -2017.029, 6.008, 0, 0, 'runs to Shakes by the path, point 0 (arathi_highlands.cpp:242-243)'),
(4500043, 0, 0, 3, 0, 0, 5, 2, 0, 0, 0, 0, 0, 0, 0, 0, -2109.839, -2017.029, 6.008, 0, 0, 'runs to Shakes by the path, point 0 (arathi_highlands.cpp:242-243)'),
(4500045, 0, 0, 7, 667, 0, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and his group near him (arathi_highlands.cpp:221)'),
(4500045, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (arathi_highlands.cpp:229-230, :179)'),
(4500041, 0, 0, 70, 667, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail 667 (ScriptedEscortAI.cpp:168-178, also at the 150 yd check)'),
(4500041, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive, back after his 400 s (ScriptedEscortAI.cpp:345, arathi_highlands.cpp:225)'),
(4500062, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'she stops at the point: idle, the path dropped, so no evade walks on'),
(4500062, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'home on the spot: a fight here ends back at the point (ScriptedEscortAI.cpp:210)'),
(4500062, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 817, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 817 (point 9, arathi_highlands.cpp:373)'),
(4500062, 1, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while no victim (over with the escort)'),
(4500062, 2, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while no victim (over with the escort)'),
(4500062, 3, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while no victim (over with the escort)'),
(4500062, 4, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while no victim (over with the escort)'),
(4500062, 5, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 5, counted only while no victim (over with the escort)'),
(4500062, 5, 1, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(4500062, 5, 2, 60, 2, 10, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'walks on from point 9 to 10 (key 10 = template point 11)'),
(4500063, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'she stops at the point: idle, the path dropped, so no evade walks on'),
(4500063, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'home on the spot: a fight here ends back at the point (ScriptedEscortAI.cpp:210)'),
(4500063, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 818, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 818 (point 16, arathi_highlands.cpp:376)'),
(4500063, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 819, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 819 (point 16, arathi_highlands.cpp:377)'),
(4500063, 1, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 10, counted only while no victim (over with the escort)'),
(4500063, 2, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 10, counted only while no victim (over with the escort)'),
(4500063, 3, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 10, counted only while no victim (over with the escort)'),
(4500063, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 144, 821, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 821 (point 17, arathi_highlands.cpp:380)'),
(4500063, 4, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 10, counted only while no victim (over with the escort)'),
(4500063, 5, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 10, counted only while no victim (over with the escort)'),
(4500063, 6, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 10, counted only while no victim (over with the escort)'),
(4500063, 7, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 10, counted only while no victim (over with the escort)'),
(4500063, 8, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 10, counted only while no victim (over with the escort)'),
(4500063, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0, 144, 822, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 822 (point 18, arathi_highlands.cpp:383)'),
(4500063, 8, 2, 35, 0, 0, 0, 0, 4500060, 0, 21, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faces the player (arathi_highlands.cpp:384-385)'),
(4500063, 8, 3, 25, 1, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs from here (arathi_highlands.cpp:386)'),
(4500063, 9, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 10, counted only while no victim (over with the escort)'),
(4500063, 10, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 10, counted only while no victim (over with the escort)'),
(4500063, 10, 1, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(4500063, 10, 2, 60, 2, 19, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'walks on from point 18 to 19 (key 19 = template point 20)'),
(4500064, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'she stops at the point: idle, the path dropped, so no evade walks on'),
(4500064, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'home on the spot: a fight here ends back at the point (ScriptedEscortAI.cpp:210)'),
(4500064, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 892, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 892 (point 33, arathi_highlands.cpp:389)'),
(4500064, 0, 3, 0, 0, 0, 0, 0, 2712, 10, 8, 16, 891, 0, 0, 0, 0, 0, 0, 0, 0, 'Kinelory - text 891 (point 33, arathi_highlands.cpp:392)'),
(4500064, 0, 4, 35, 0, 0, 0, 0, 2712, 10, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faces Quae within 10 yd (arathi_highlands.cpp:390, :393)'),
(4500064, 1, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while no victim (over with the escort)'),
(4500064, 2, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while no victim (over with the escort)'),
(4500064, 3, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while no victim (over with the escort)'),
(4500064, 4, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while no victim (over with the escort)'),
(4500064, 5, 0, 32, 4500003, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 5, counted only while no victim (over with the escort)'),
(4500064, 5, 1, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(4500064, 5, 2, 60, 2, 34, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 4500003, 'walks on from point 33 to 34 (key 34 = template point 35)'),
(4500061, 0, 0, 70, 660, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail 660 (ScriptedEscortAI.cpp:168-178)'),
(4500061, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'the quest giver flag back if alive (ScriptedEscortAI.cpp:336)'),
(4500061, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point before she goes'),
(4500061, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'she disappears if alive, back after her 60 s (ScriptedEscortAI.cpp:345)');

DELETE FROM `creature_movement_template` WHERE `entry` IN (2713, 2768);
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(2768, 1, -2077.73, -2091.17, 9.49, 100, 0, 0, 0),
(2768, 2, -2077.99, -2105.33, 13.24, 100, 0, 0, 0),
(2768, 3, -2074.6, -2109.67, 14.24, 100, 0, 0, 0),
(2768, 4, -2076.6, -2117.46, 16.67, 100, 0, 0, 0),
(2768, 5, -2073.51, -2123.46, 18.42, 100, 2000, 0, 0),
(2768, 6, -2073.51, -2123.46, 18.42, 100, 4000, 0, 0),
(2768, 7, -2066.6, -2131.85, 21.56, 100, 0, 0, 0),
(2768, 8, -2053.85, -2143.19, 20.31, 100, 0, 0, 0),
(2768, 9, -2043.49, -2153.73, 20.2, 100, 10000, 0, 0),
(2768, 10, -2043.49, -2153.73, 20.2, 100, 20000, 0, 0),
(2768, 11, -2043.49, -2153.73, 20.2, 100, 10000, 0, 0),
(2768, 12, -2043.49, -2153.73, 20.2, 100, 2000, 0, 0),
(2768, 13, -2053.85, -2143.19, 20.31, 100, 0, 0, 0),
(2768, 14, -2066.6, -2131.85, 21.56, 100, 0, 0, 0),
(2768, 15, -2073.51, -2123.46, 18.42, 100, 0, 0, 0),
(2768, 16, -2076.6, -2117.46, 16.67, 100, 0, 0, 0),
(2768, 17, -2074.6, -2109.67, 14.24, 100, 0, 0, 0),
(2768, 18, -2077.99, -2105.33, 13.24, 100, 0, 0, 0),
(2768, 19, -2077.73, -2091.17, 9.49, 100, 0, 0, 0),
(2768, 20, -2066.41, -2086.21, 8.97, 100, 6000, 0, 0),
(2768, 21, -2066.41, -2086.21, 8.97, 100, 2000, 0, 0),
(2713, 1, -1416.91, -3044.12, 36.21, 100, 0, 0, 0),
(2713, 2, -1408.43, -3051.35, 37.79, 100, 0, 0, 0),
(2713, 3, -1399.45, -3069.2, 31.25, 100, 0, 0, 0),
(2713, 4, -1400.28, -3083.14, 27.06, 100, 0, 0, 0),
(2713, 5, -1405.3, -3096.72, 26.36, 100, 0, 0, 0),
(2713, 6, -1406.12, -3105.95, 24.82, 100, 0, 0, 0),
(2713, 7, -1417.41, -3106.8, 16.61, 100, 0, 0, 0),
(2713, 8, -1433.06, -3101.55, 12.56, 100, 0, 0, 0),
(2713, 9, -1439.86, -3086.36, 12.29, 100, 0, 0, 0),
(2713, 10, -1450.48, -3065.16, 12.58, 100, 5000, 0, 0),
(2713, 11, -1456.15, -3055.53, 12.54, 100, 0, 0, 0),
(2713, 12, -1459.41, -3035.16, 12.11, 100, 0, 0, 0),
(2713, 13, -1472.47, -3034.18, 12.44, 100, 0, 0, 0),
(2713, 14, -1495.57, -3034.48, 12.55, 100, 0, 0, 0),
(2713, 15, -1524.91, -3035.47, 13.15, 100, 0, 0, 0),
(2713, 16, -1549.05, -3037.77, 12.98, 100, 0, 0, 0),
(2713, 17, -1555.69, -3028.02, 13.64, 100, 3000, 0, 0),
(2713, 18, -1555.69, -3028.02, 13.64, 100, 5000, 0, 0),
(2713, 19, -1555.69, -3028.02, 13.64, 100, 2000, 0, 0),
(2713, 20, -1551.19, -3037.78, 12.96, 100, 0, 0, 0),
(2713, 21, -1584.6, -3048.77, 13.67, 100, 0, 0, 0),
(2713, 22, -1602.14, -3042.82, 15.12, 100, 0, 0, 0),
(2713, 23, -1610.68, -3027.42, 17.22, 100, 0, 0, 0),
(2713, 24, -1601.65, -3007.97, 24.65, 100, 0, 0, 0),
(2713, 25, -1581.05, -2992.32, 30.85, 100, 0, 0, 0),
(2713, 26, -1559.95, -2979.51, 34.3, 100, 0, 0, 0),
(2713, 27, -1536.51, -2969.78, 32.64, 100, 0, 0, 0),
(2713, 28, -1511.81, -2961.09, 29.12, 100, 0, 0, 0),
(2713, 29, -1484.83, -2960.87, 32.54, 100, 0, 0, 0),
(2713, 30, -1458.23, -2966.8, 40.52, 100, 0, 0, 0),
(2713, 31, -1440.2, -2971.2, 43.15, 100, 0, 0, 0),
(2713, 32, -1427.85, -2989.15, 38.09, 100, 0, 0, 0),
(2713, 33, -1420.27, -3008.91, 35.01, 100, 0, 0, 0),
(2713, 34, -1427.58, -3032.53, 32.31, 100, 5000, 0, 0),
(2713, 35, -1427.4, -3035.17, 32.26, 100, 0, 0, 0);

UPDATE `creature_spells` SET `delayInitialMin_1` = 5, `delayInitialMax_1` = 7, `delayRepeatMin_1` = 25, `delayRepeatMax_1` = 30 WHERE `entry` = 27130 AND `spellId_1` = 4948 AND `delayInitialMin_1` = 1 AND `delayInitialMax_1` = 3 AND `delayRepeatMin_1` = 30 AND `delayRepeatMax_1` = 38;
