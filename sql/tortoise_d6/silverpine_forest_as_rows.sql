-- Silverpine Forest (map 0, zone 130): the scripts of mod-zone-silverpine-forest as rows -- Deathstalker Erland 1978 (the
-- escort of quest 435 "Escorting Erland") and Astor Hadren 6497 (his gossip with quest 1886 "The Deathstalkers" and his
-- turn). From fork/1181dev 32c6046b7.
--
-- The C++ keeps its script names (npc_deathstalker_erland, npc_astor_hadren): mod-zone-silverpine-forest is the switch, read
-- once as the world starts (mod_zone_silverpine_forest_loader.cpp:15). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so Erland's ai_name and the creature_ai_* rows are never read, the quest's start script ends at
-- its first step (TERMINATE_CONDITION on condition 230121, SCRIPT_LOADED reversed on Erland: true only while no script holds
-- the name), and Astor's gossip hooks answer the hello and the select themselves (NPCHandler.cpp:401, :446), so his menus are
-- never read. Not loaded, Erland runs EventAI and the start script runs on, and Astor answers from his menus.
--
-- The C++ (silverpine_forest.cpp:38-223): accepting 435 says 481, sets faction 232 and starts the base escort over the 27
-- points of script_waypoint 1978 (walk, the first move 2.5 s after the accept, no quest giver flag). At point 0 he says 482
-- to the player, at point 13 484 to the player and the group gets the credit, at 14 Rane Yorick says 534 to him, at 15 and
-- 16 he says 535 and 536, at 24 537, at 25 Quinn Yorick says 539 to him, at 26 he says 538, and after its 30 s wait the
-- path ends and he disappears. The waits (2 s at 13, 5 s at 14-16, 24, 25) count only out of combat. A fight's start makes
-- him say 543, 544 or 541, while he escorts he joins a player's fight within 40 yd, and the escort fails (435 failed, he
-- goes) when he dies or his player is dead or beyond 100 yd while he is out of combat. Astor's hello: text 623, and
-- "You're Astor Hadren, right?" while 1886 is incomplete. It answers text 624 and "You've got something I need, Astor. And
-- I'll be taking it now.", which closes the dialog, sets faction 21 and attacks the player. His evade and his death put
-- faction 68 back.
-- As rows, one map event 6497020 that runs from the accept to the end:
--   quest start script 435: no quest giver flag, faction 232, text 481, the map event (an hour, fails by 6497031), walk, the
--   path of entry 1978.
--   events 6497001-6497008 (MOVEMENT_INFORM, waypoint, inform keys 0, 13, 14, 15, 16, 24, 25 and 26 = template points 1, 14,
--   15, 16, 17, 25, 26 and 27, only while the map event runs, condition 6497032). Event 6497009: the fight line. Event 6497050: each
--   second out of combat, the starter's foe is his.
--   generic scripts 6497011-6497017: the waits of points 13-26 as clocks, one step a second that waits while he has a victim
--   (data_flags 0x80), parked there with his home on the spot, 6497017 ending the escort. 6497010: the failure script.
--   conditions 6497030 (he is alive, the starter dead or away, and he is out of combat), 6497031 (he is dead, or 6497030), 6497032 (the
--   event runs).
--   creature_movement_template 1978: the 27 points of script_waypoint 1978 (0-26) as points 1-27, waits as the dump has them.
--   gossip_menu 6497040 on 6497: text 623, one option under 6497033 (1886 incomplete) to menu 6497041 (text 624), whose option closes
--   the dialog and runs gossip script 6497042: faction 21 until his evade, death or respawn, and the attack on the player.
-- Known differences from the C++ are in the README.
--
-- Ids: 6497001-6497099 (events, scripts, conditions, menus), map event 6497020: free in the line's sql/, modules/ and src/. Quest
-- start script 435 is the quest's number.
--
-- Load: run into the world database, then restart the world server (the templates, the quest and the rule tables are
-- read at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is
-- inserted, so it is safe to run twice. silverpine_forest_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 1978 AND `ai_name` IN ('', 'EventAI') AND `script_name` = 'npc_deathstalker_erland';
UPDATE `creature_template` SET `gossip_menu_id` = 6497040 WHERE `entry` = 6497 AND `gossip_menu_id` IN (0, 6497040) AND `script_name` = 'npc_astor_hadren';

UPDATE `quest_template` SET `StartScript` = 435 WHERE `entry` = 435 AND `StartScript` IN (0, 435) AND `SpecialFlags` = 2;

DELETE FROM `conditions` WHERE `condition_entry` IN (6497030, 6497031, 6497032, 6497033);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(6497030, -1, 1000, 230126, 999, 0, 0),
(6497031, -2, 230130, 6497030, 0, 0, 0),
(6497032, 36, 6497020, 0, 0, 0, 0),
(6497033, 9, 1886, 1, 0, 0, 0);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0);

DELETE FROM `quest_start_scripts` WHERE `id` = 435;
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(435, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_deathstalker_erland: its C++ runs the escort (silverpine_forest.cpp:212-223)'),
(435, 0, 1, 32, 6497032, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(435, 0, 2, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(435, 0, 3, 22, 232, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 232 until he respawns (silverpine_forest.cpp:217)'),
(435, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 481, 0, 0, 0, 0, 0, 0, 0, 0, 'Deathstalker Erland - the accept text 481, no target (silverpine_forest.cpp:216)'),
(435, 0, 5, 61, 6497020, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 6497031, 6497010, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails with him or the player (ScriptedEscortAI.cpp:168-178 and :307-327)'),
(435, 0, 6, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (silverpine_forest.cpp:220 Start(false))'),
(435, 0, 7, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)');

DELETE FROM `creature_ai_events` WHERE `id` IN (6497001, 6497002, 6497003, 6497004, 6497005, 6497006, 6497007, 6497008, 6497009, 6497050);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(6497001, 1978, 6497032, 29, 0, 100, 1, 2, 0, 0, 0, 6497001, 0, 0, 'Deathstalker Erland - point 0 reached while he escorts'),
(6497002, 1978, 6497032, 29, 0, 100, 1, 2, 13, 0, 0, 6497002, 0, 0, 'Deathstalker Erland - point 13 reached while he escorts'),
(6497003, 1978, 6497032, 29, 0, 100, 1, 2, 14, 0, 0, 6497003, 0, 0, 'Deathstalker Erland - point 14 reached while he escorts'),
(6497004, 1978, 6497032, 29, 0, 100, 1, 2, 15, 0, 0, 6497004, 0, 0, 'Deathstalker Erland - point 15 reached while he escorts'),
(6497005, 1978, 6497032, 29, 0, 100, 1, 2, 16, 0, 0, 6497005, 0, 0, 'Deathstalker Erland - point 16 reached while he escorts'),
(6497006, 1978, 6497032, 29, 0, 100, 1, 2, 24, 0, 0, 6497006, 0, 0, 'Deathstalker Erland - point 24 reached while he escorts'),
(6497007, 1978, 6497032, 29, 0, 100, 1, 2, 25, 0, 0, 6497007, 0, 0, 'Deathstalker Erland - point 25 reached while he escorts'),
(6497008, 1978, 6497032, 29, 0, 100, 1, 2, 26, 0, 0, 6497008, 0, 0, 'Deathstalker Erland - point 26 reached while he escorts'),
(6497009, 1978, 0, 4, 0, 100, 0, 0, 0, 0, 0, 6497009, 0, 0, 'Deathstalker Erland - a fight starts: 543, 544 or 541'),
(6497050, 1978, 6497032, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 6497050, 0, 0, 'Deathstalker Erland - every second out of combat while he escorts: help the player');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (6497001, 6497002, 6497003, 6497004, 6497005, 6497006, 6497007, 6497008, 6497009, 6497050);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6497001, 0, 0, 0, 0, 0, 0, 0, 6497020, 0, 21, 16, 482, 0, 0, 0, 0, 0, 0, 0, 0, 'Deathstalker Erland - point 0: 482 to the player (silverpine_forest.cpp:156-158)'),
(6497002, 0, 0, 0, 0, 0, 0, 0, 6497020, 0, 21, 16, 484, 0, 0, 0, 0, 0, 0, 0, 0, 'point 13: 484 to the player (silverpine_forest.cpp:160)'),
(6497002, 0, 1, 7, 435, 0, 2, 0, 6497020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (silverpine_forest.cpp:161)'),
(6497002, 0, 2, 39, 6497011, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 2 s wait of point 13, out of combat (ScriptedEscortAI.cpp:248)'),
(6497003, 0, 0, 0, 0, 0, 0, 0, 1950, 30, 8, 18, 534, 0, 0, 0, 0, 0, 0, 0, 0, 'point 14: Rane Yorick says 534 to him (silverpine_forest.cpp:163-166)'),
(6497003, 0, 1, 39, 6497012, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 5 s wait of point 14, out of combat (ScriptedEscortAI.cpp:248)'),
(6497004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 535, 0, 0, 0, 0, 0, 0, 0, 0, 'point 15: 535, no target (silverpine_forest.cpp:167-169)'),
(6497004, 0, 1, 39, 6497013, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 5 s wait of point 15, out of combat (ScriptedEscortAI.cpp:248)'),
(6497005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 536, 0, 0, 0, 0, 0, 0, 0, 0, 'point 16: 536, no target (silverpine_forest.cpp:170-172)'),
(6497005, 0, 1, 39, 6497014, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 5 s wait of point 16, out of combat (ScriptedEscortAI.cpp:248)'),
(6497006, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 537, 0, 0, 0, 0, 0, 0, 0, 0, 'point 24: 537, no target (silverpine_forest.cpp:173-175)'),
(6497006, 0, 1, 39, 6497015, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 5 s wait of point 24, out of combat (ScriptedEscortAI.cpp:248)'),
(6497007, 0, 0, 0, 0, 0, 0, 0, 1951, 30, 8, 18, 539, 0, 0, 0, 0, 0, 0, 0, 0, 'point 25: Quinn Yorick says 539 to him (silverpine_forest.cpp:176-179)'),
(6497007, 0, 1, 39, 6497016, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 5 s wait of point 25, out of combat (ScriptedEscortAI.cpp:248)'),
(6497008, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 538, 0, 0, 0, 0, 0, 0, 0, 0, 'point 26: 538, no target (silverpine_forest.cpp:180-182)'),
(6497008, 0, 1, 39, 6497017, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 30 s wait of point 26, out of combat, then the end of the path (ScriptedEscortAI.cpp:248, :252-283)'),
(6497009, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 543, 544, 541, 0, 0, 0, 0, 0, 0, 'Deathstalker Erland - a fight starts: 543, 544 or 541 to the attacker (silverpine_forest.cpp:195-209)'),
(6497050, 0, 0, 72, 0, 0, 0, 0, 6497020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the player foe within 40 yd (ScriptedEscortAI.cpp:95-134, the player of the escort only)');

DELETE FROM `generic_scripts` WHERE `id` IN (6497010, 6497011, 6497012, 6497013, 6497014, 6497015, 6497016, 6497017);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6497011, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'stands at the point: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(6497011, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(6497011, 1, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 2, counted only while he has no victim (over with the escort)'),
(6497011, 2, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(6497011, 2, 1, 60, 2, 14, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'walks on from point 13 to 14 (key 14 = template point 15)'),
(6497012, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'stands at the point: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(6497012, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(6497012, 1, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while he has no victim (over with the escort)'),
(6497012, 2, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while he has no victim (over with the escort)'),
(6497012, 3, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while he has no victim (over with the escort)'),
(6497012, 4, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while he has no victim (over with the escort)'),
(6497012, 5, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(6497012, 5, 1, 60, 2, 15, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'walks on from point 14 to 15 (key 15 = template point 16)'),
(6497013, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'stands at the point: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(6497013, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(6497013, 1, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while he has no victim (over with the escort)'),
(6497013, 2, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while he has no victim (over with the escort)'),
(6497013, 3, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while he has no victim (over with the escort)'),
(6497013, 4, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while he has no victim (over with the escort)'),
(6497013, 5, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(6497013, 5, 1, 60, 2, 16, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'walks on from point 15 to 16 (key 16 = template point 17)'),
(6497014, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'stands at the point: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(6497014, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(6497014, 1, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while he has no victim (over with the escort)'),
(6497014, 2, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while he has no victim (over with the escort)'),
(6497014, 3, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while he has no victim (over with the escort)'),
(6497014, 4, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while he has no victim (over with the escort)'),
(6497014, 5, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(6497014, 5, 1, 60, 2, 17, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'walks on from point 16 to 17 (key 17 = template point 18)'),
(6497015, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'stands at the point: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(6497015, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(6497015, 1, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while he has no victim (over with the escort)'),
(6497015, 2, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while he has no victim (over with the escort)'),
(6497015, 3, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while he has no victim (over with the escort)'),
(6497015, 4, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while he has no victim (over with the escort)'),
(6497015, 5, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(6497015, 5, 1, 60, 2, 25, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'walks on from point 24 to 25 (key 25 = template point 26)'),
(6497016, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'stands at the point: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(6497016, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(6497016, 1, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while he has no victim (over with the escort)'),
(6497016, 2, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while he has no victim (over with the escort)'),
(6497016, 3, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while he has no victim (over with the escort)'),
(6497016, 4, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while he has no victim (over with the escort)'),
(6497016, 5, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(6497016, 5, 1, 60, 2, 26, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'walks on from point 25 to 26 (key 26 = template point 27)'),
(6497017, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'stands at the point: idle, the path dropped, so no evade can walk him on (ScriptedEscortAI.cpp:248)'),
(6497017, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(6497017, 1, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 2, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 3, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 4, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 5, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 6, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 7, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 8, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 9, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 10, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 11, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 11 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 12, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 12 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 13, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 13 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 14, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 14 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 15, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 15 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 16, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 16 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 17, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 17 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 18, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 18 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 19, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 19 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 20, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 20 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 21, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 21 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 22, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 22 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 23, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 23 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 24, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 24 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 25, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 25 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 26, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 26 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 27, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 27 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 28, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 28 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 29, 0, 32, 6497032, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 29 of 30, counted only while he has no victim (over with the escort)'),
(6497017, 30, 0, 4, 147, 2, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'the quest giver flag back (ScriptedEscortAI.cpp:252-283)'),
(6497017, 30, 1, 62, 6497020, 1, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 6497032, 'the escort ends in success'),
(6497017, 30, 2, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn, Creature.cpp:483)'),
(6497017, 30, 3, 18, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(6497010, 0, 0, 70, 435, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(6497010, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:332-349)'),
(6497010, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn, Creature.cpp:483)'),
(6497010, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-349)');

DELETE FROM `creature_movement_template` WHERE `entry` = 1978;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(1978, 1, 1406.32, 1083.1, 52.55, 100, 0, 0, 0),
(1978, 2, 1400.49, 1080.42, 52.5, 100, 0, 0, 0),
(1978, 3, 1388.48, 1083.1, 52.52, 100, 0, 0, 0),
(1978, 4, 1370.16, 1084.02, 52.3, 100, 0, 0, 0),
(1978, 5, 1359.02, 1080.85, 52.46, 100, 0, 0, 0),
(1978, 6, 1341.43, 1087.39, 52.69, 100, 0, 0, 0),
(1978, 7, 1321.93, 1090.51, 50.66, 100, 0, 0, 0),
(1978, 8, 1312.98, 1095.91, 47.49, 100, 0, 0, 0),
(1978, 9, 1301.09, 1102.94, 47.76, 100, 0, 0, 0),
(1978, 10, 1297.73, 1106.35, 50.18, 100, 0, 0, 0),
(1978, 11, 1295.49, 1124.32, 50.49, 100, 0, 0, 0),
(1978, 12, 1294.84, 1137.25, 51.75, 100, 0, 0, 0),
(1978, 13, 1292.89, 1158.99, 52.65, 100, 0, 0, 0),
(1978, 14, 1290.75, 1168.67, 52.56, 100, 2000, 0, 0),
(1978, 15, 1287.12, 1203.49, 52.66, 100, 5000, 0, 0),
(1978, 16, 1288.3, 1203.89, 52.68, 100, 5000, 0, 0),
(1978, 17, 1288.3, 1203.89, 52.68, 100, 5000, 0, 0),
(1978, 18, 1290.72, 1207.44, 52.69, 100, 0, 0, 0),
(1978, 19, 1297.5, 1207.18, 53.74, 100, 0, 0, 0),
(1978, 20, 1301.32, 1220.9, 53.74, 100, 0, 0, 0),
(1978, 21, 1298.55, 1220.43, 53.74, 100, 0, 0, 0),
(1978, 22, 1297.38, 1212.87, 58.51, 100, 0, 0, 0),
(1978, 23, 1297.8, 1210.04, 58.51, 100, 0, 0, 0),
(1978, 24, 1305.01, 1206.1, 58.51, 100, 0, 0, 0),
(1978, 25, 1310.51, 1207.36, 58.51, 100, 5000, 0, 0),
(1978, 26, 1312.59, 1207.21, 58.51, 100, 5000, 0, 0),
(1978, 27, 1312.59, 1207.21, 58.51, 100, 30000, 0, 0);

DELETE FROM `gossip_scripts` WHERE `id` = 6497042;
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6497042, 0, 0, 22, 21, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Astor Hadren - faction 21, back to 68 at his evade, death or respawn (silverpine_forest.cpp:83, :47-55)'),
(6497042, 0, 1, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Astor Hadren - attacks the player (silverpine_forest.cpp:84)');

DELETE FROM `gossip_menu` WHERE `entry` IN (6497040, 6497041);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(6497040, 623, 0, 0),
(6497041, 624, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (6497040, 6497041);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(6497040, 0, 0, 'You''re Astor Hadren, right?', 0, 1, 1, 6497041, 0, 0, 0, 0, '', 0, 6497033),
(6497041, 0, 0, 'You''ve got something I need, Astor. And I''ll be taking it now.', 0, 1, 1, -1, 0, 6497042, 0, 0, '', 0, 0);
