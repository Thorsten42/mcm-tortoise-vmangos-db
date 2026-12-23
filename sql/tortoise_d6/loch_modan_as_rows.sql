-- Loch Modan (map 0): the scripts of mod-zone-loch-modan as rows -- the camp ambush of quest 273 "Resupplying the
-- Excavation" at area trigger 171 (Saean 1380 turns on Miran, two Dark Iron Ambushers 1981), and Miran's 1379 escort of
-- quest 309 "Protecting the Shipment". From fork/1181dev 32c6046b7.
--
-- The C++ keeps its script names (npc_miran, npc_saean, at_huldar_miran): mod-zone-loch-modan is the switch, read once as the
-- world starts (mod_zone_loch_modan_loader.cpp:15, mod-zone-loch-modan.Enable). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so the ai_name and the creature_ai_* rows are never read, the quest's start script ends at its
-- first step (condition 230121, SCRIPT_LOADED reversed on Miran: true only while no script holds the name), and the trigger's
-- C++ completes 273 before the trigger's rows are asked (loch_modan.cpp:212, MiscHandler.cpp:799-804), so their condition
-- (273 incomplete) is false. Not loaded, Miran and Saean run EventAI and the rows run. Nothing here touches script_name,
-- scripted_areatrigger or script_waypoint.
--
-- The C++ (loch_modan.cpp:61-289): a player with 273 incomplete or failed who steps into trigger 171 completes it. If a
-- living Huldar 2057 and a living Miran within 60 yd of him are there, Miran does not escort, neither is in combat, and a
-- living Saean within 60 yd has no ambush running, Saean turns hostile (54, until he respawns), summons two ambushers 1981
-- (timed or dead, 25 s) and attacks Miran, until he dies. Accepting 309 starts the base escort over the 24 points of
-- script_waypoint 1379 (walk, the first move 2.5 s after the accept). At point 19 Miran says 510 and summons two raiders 2149
-- (180 s) that attack him, the first says 1936, and when both are dead he says 511. At point 23 he says 498, the group gets
-- the credit, he waits 30 s out of combat, walks to point 24, where the path ends and he disappears. He joins a player's
-- fight within 40 yd. The escort fails when he dies, or the player is dead or 100 yd away while Miran is out of combat.
-- As rows:
--   area trigger 171: generic script 3800001 under condition 3800002 (273 incomplete), alive only, not a GM: 273 complete, the
--   checks, the ambush's map event 3800040 on Saean, his faction, the two ambushers, his attack (3800010).
--   event 3800035: Saean's death ends 3800040 (condition 3800005).
--   quest start script 309: no quest giver flag, the map event 3800020 (an hour, fails by 3800007), walk, the path of entry 1379.
--   events 3800030, 3800031 and 3800032 (MOVEMENT_INFORM, waypoint, inform keys 18, 22 and 23 = template points 19, 23 and 24, only
--   while the map event runs, condition 3800004). Event 3800033: each second out of combat, the starter's foe is his. Event 3800034:
--   a raider he summoned died, 511 when no living raider is within 60 yd.
--   generic scripts 3800011 (the first raider's 1936), 3800012 (the 30 s of point 23 as a clock, one step a second that waits while
--   he has a victim, data_flags 0x80), 3800013 (the end of the path), 3800021 (the failure script).
--   conditions 3800002, 3800004 and 3800005 (each map event runs), 3800006 (he is alive and out of combat, the starter dead or away), 3800007
--   (he is dead, or 3800006).
--   creature_movement_template 1379: the 24 points of script_waypoint 1379 as points 1-24, waits as the dump has them.
-- Known differences from the C++ are in the README.
--
-- Ids: 3800001-3800099 (map events 3800020 and 3800040): free in the line's sql/, modules/ and src/. Quest start script 309 is the
-- quest's number.
-- Load: run into the world database, then restart the world server (the templates, the quest and the rule tables are read
-- at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. loch_modan_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 1379 AND `ai_name` = '' AND `script_name` = 'npc_miran';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 1380 AND `ai_name` = '' AND `script_name` = 'npc_saean';

UPDATE `quest_template` SET `StartScript` = 309 WHERE `entry` = 309 AND `StartScript` IN (0, 309);

DELETE FROM `conditions` WHERE `condition_entry` IN (3800002, 3800004, 3800005, 3800006, 3800007);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(3800002, 9, 273, 1, 0, 0, 0),
(3800004, 36, 3800020, 0, 0, 0, 0),
(3800005, 36, 3800040, 0, 0, 0, 0),
(3800006, -1, 1000, 999, 230126, 0, 0),
(3800007, -2, 230130, 3800006, 0, 0, 0);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 171 AND `script_id` = 3800001;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(171, 3800001, 3800002, 3, 'Loch Modan - Huldar and Miran ambushed while 273 is incomplete');

DELETE FROM `quest_start_scripts` WHERE `id` = 309;
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(309, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_miran: its C++ runs the escort (loch_modan.cpp:115-123)'),
(309, 0, 1, 32, 3800004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(309, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while Miran is in combat (the C++ Start is refused then, ScriptedEscortAI.cpp:470)'),
(309, 0, 3, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(309, 0, 4, 61, 3800020, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 3800007, 3800021, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails with him or the player (ScriptedEscortAI.cpp:168-178 and :307-327)'),
(309, 0, 5, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (loch_modan.cpp:120 Start(false))'),
(309, 0, 6, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)');

DELETE FROM `creature_ai_events` WHERE `id` IN (3800030, 3800031, 3800032, 3800033, 3800034, 3800035);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(3800030, 1379, 3800004, 29, 0, 100, 1, 2, 18, 0, 0, 3800030, 0, 0, 'Miran - point 19 reached: 510 and the two raiders'),
(3800031, 1379, 3800004, 29, 0, 100, 1, 2, 22, 0, 0, 3800031, 0, 0, 'Miran - point 23 reached: 498, the group credit, the 30 s wait'),
(3800032, 1379, 3800004, 29, 0, 100, 1, 2, 23, 0, 0, 3800032, 0, 0, 'Miran - point 24 reached: the end of the path'),
(3800033, 1379, 3800004, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 3800033, 0, 0, 'Miran - every second out of combat while he escorts: help the player'),
(3800034, 1379, 0, 25, 0, 100, 1, 2149, 0, 0, 0, 3800034, 0, 0, 'Miran - a raider he summoned died: 511 when none is left'),
(3800035, 1380, 3800005, 6, 0, 100, 0, 0, 0, 0, 0, 3800035, 0, 0, 'Saean - died while the ambush runs: it is over');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (3800030, 3800031, 3800032, 3800033, 3800034, 3800035);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3800030, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 510, 0, 0, 0, 0, 0, 0, 0, 0, 'Miran - text 510 (loch_modan.cpp:81)'),
(3800030, 0, 1, 10, 2149, 180000, 0, 0, 0, 0, 0, 0, 0, 3800011, 6, 3, -5691.93, -3745.91, 319.159, 2.21, 0, 'Miran summons Dark Iron Raider 1, timed 180 s, it attacks him (loch_modan.cpp:82, :110)'),
(3800030, 0, 2, 10, 2149, 180000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 3, -5706.98, -3745.39, 318.728, 1.04, 0, 'Miran summons Dark Iron Raider 2, timed 180 s, it attacks him (loch_modan.cpp:83, :110)'),
(3800031, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 498, 0, 0, 0, 0, 0, 0, 0, 0, 'Miran - text 498 (loch_modan.cpp:86)'),
(3800031, 0, 1, 7, 309, 0, 2, 0, 3800020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (loch_modan.cpp:87-88)'),
(3800031, 0, 2, 39, 3800012, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 30 s wait of point 23, out of combat (ScriptedEscortAI.cpp:248)'),
(3800032, 0, 0, 39, 3800013, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the end of the path (ScriptedEscortAI.cpp:252-283)'),
(3800033, 0, 0, 72, 0, 0, 0, 0, 3800020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the player foe within 40 yd (ScriptedEscortAI.cpp:95-134, the player of the escort only)'),
(3800034, 0, 0, 31, 2149, 60, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while a living raider is within 60 yd of him (loch_modan.cpp:97-98, the dying one is dead already)'),
(3800034, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 511, 0, 0, 0, 0, 0, 0, 0, 0, 'Miran - text 511 (loch_modan.cpp:99)'),
(3800035, 0, 0, 62, 3800040, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ambush is over, a new one can start (loch_modan.cpp:183-191)');

DELETE FROM `generic_scripts` WHERE `id` IN (3800001, 3800010, 3800011, 3800012, 3800013, 3800021);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3800001, 0, 0, 7, 273, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '273 complete for him, before any check (loch_modan.cpp:212-213)'),
(3800001, 0, 1, 31, 2057, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over with no living Huldar 2057 within 60 yd of him (loch_modan.cpp:216-223)'),
(3800001, 0, 2, 31, 1379, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over with no living Miran 1379 within 60 yd of him (loch_modan.cpp:226-230, :243-244)'),
(3800001, 0, 3, 32, 3800004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while the escort runs (loch_modan.cpp:238-239)'),
(3800001, 0, 4, 32, 119, 0, 0, 0, 1379, 60, 8, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while Miran is in combat (loch_modan.cpp:247-248)'),
(3800001, 0, 5, 32, 119, 0, 0, 0, 2057, 60, 8, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while Huldar is in combat (loch_modan.cpp:247-248)'),
(3800001, 0, 6, 31, 1380, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over with no living Saean 1380 within 60 yd of him (loch_modan.cpp:251-254)'),
(3800001, 0, 7, 32, 3800005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while the ambush runs, the C++ m_eventStarted (loch_modan.cpp:260)'),
(3800001, 0, 8, 61, 3800040, 8640000, 0, 0, 1380, 60, 8, 26, 0, 0, 230130, 0, 0, 0, 0, 0, 0, 'the ambush runs on Saean until he dies (loch_modan.cpp:263, :183-191)'),
(3800001, 0, 9, 22, 54, 1, 0, 0, 1380, 60, 8, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Saean hostile 54 until he respawns (loch_modan.cpp:266)'),
(3800001, 0, 10, 10, 1981, 25000, 0, 0, 1380, 60, 8, 26, 0, 0, -1, 1, -5759.852051, -3441.279053, 305.573212, 2.174024, 0, 'Saean summons Dark Iron Ambusher 1, timed or dead 25 s, no attack order (loch_modan.cpp:273)'),
(3800001, 0, 11, 10, 1981, 25000, 0, 0, 1380, 60, 8, 26, 0, 0, -1, 1, -5757.629883, -3437.680908, 304.265106, 2.610265, 0, 'Saean summons Dark Iron Ambusher 2, timed or dead 25 s, no attack order (loch_modan.cpp:274)'),
(3800001, 0, 12, 39, 3800010, 0, 0, 0, 1380, 60, 8, 26, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Saean attacks Miran (loch_modan.cpp:276)'),
(3800010, 0, 0, 26, 0, 0, 0, 0, 1379, 60, 8, 272, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Saean attacks the Miran nearest the player within 60 yd (loch_modan.cpp:226, :276)'),
(3800011, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1936, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Raider - text 1936, the first of the two (loch_modan.cpp:107-108)'),
(3800012, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3800004, 'stands at the point: idle, the path dropped, so no evade walks him on (ScriptedEscortAI.cpp:248)'),
(3800012, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3800004, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(3800012, 1, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 2, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 3, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 4, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 5, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 6, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 7, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 8, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 9, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 10, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 11, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 11 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 12, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 12 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 13, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 13 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 14, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 14 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 15, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 15 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 16, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 16 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 17, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 17 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 18, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 18 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 19, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 19 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 20, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 20 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 21, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 21 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 22, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 22 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 23, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 23 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 24, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 24 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 25, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 25 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 26, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 26 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 27, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 27 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 28, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 28 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 29, 0, 32, 3800004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 29 of 30, counted only while he has no victim (over with the escort)'),
(3800012, 30, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(3800012, 30, 1, 60, 2, 23, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 3800004, 'walks on from point 23 to 24 (key 23 = template point 24)'),
(3800013, 0, 0, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3800004, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(3800013, 0, 1, 62, 3800020, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3800004, 'the escort ends in success'),
(3800013, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3800013, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(3800021, 0, 0, 70, 309, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(3800021, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:332-349)'),
(3800021, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(3800021, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-349)');

DELETE FROM `creature_movement_template` WHERE `entry` = 1379;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(1379, 1, -5751.12, -3441.01, 301.743, 100, 0, 0, 0),
(1379, 2, -5738.58, -3485.14, 302.41, 100, 0, 0, 0),
(1379, 3, -5721.62, -3507.85, 304.011, 100, 0, 0, 0),
(1379, 4, -5710.21, -3527.97, 304.708, 100, 0, 0, 0),
(1379, 5, -5706.92, -3542.89, 304.871, 100, 0, 0, 0),
(1379, 6, -5701.53, -3551.24, 305.962, 100, 0, 0, 0),
(1379, 7, -5699.53, -3555.69, 306.505, 100, 0, 0, 0),
(1379, 8, -5690.56, -3571.98, 309.035, 100, 0, 0, 0),
(1379, 9, -5678.61, -3587.17, 310.607, 100, 0, 0, 0),
(1379, 10, -5677.05, -3594.35, 311.527, 100, 0, 0, 0),
(1379, 11, -5674.39, -3605.19, 312.239, 100, 0, 0, 0),
(1379, 12, -5674.45, -3614.39, 312.337, 100, 0, 0, 0),
(1379, 13, -5673.05, -3630.56, 311.105, 100, 0, 0, 0),
(1379, 14, -5680.34, -3645.44, 315.185, 100, 0, 0, 0),
(1379, 15, -5684.46, -3650.05, 314.687, 100, 0, 0, 0),
(1379, 16, -5693.9, -3674.14, 313.03, 100, 0, 0, 0),
(1379, 17, -5701.43, -3712.54, 313.959, 100, 0, 0, 0),
(1379, 18, -5698.79, -3720.88, 316.943, 100, 0, 0, 0),
(1379, 19, -5699.95, -3733.63, 318.597, 100, 0, 0, 0),
(1379, 20, -5698.61, -3754.74, 322.047, 100, 0, 0, 0),
(1379, 21, -5688.68, -3769, 323.957, 100, 0, 0, 0),
(1379, 22, -5688.14, -3782.65, 322.667, 100, 0, 0, 0),
(1379, 23, -5699.23, -3792.65, 322.448, 100, 30000, 0, 0),
(1379, 24, -5700.8, -3792.78, 322.588, 100, 0, 0, 0);
