-- Searing Gorge (map 0): the scripts of mod-zone-searing-gorge as rows -- Dorius Stonetender's 8284 escort of quest 3367
-- "Suntara Stones", and the event of quest 3566 "Rise, Obsidion" at the Dying Archaeologist 8417. From fork/1181dev 0a0cddf88.
--
-- The C++ keeps its script names (npc_dorius_stonetender, npc_obsidion, npc_dying_archaeologist): mod-zone-searing-gorge is
-- the switch, read once as the world starts (mod_zone_searing_gorge_loader.cpp:15, mod-zone-searing-gorge.Enable). Loaded, a
-- script found by name comes first (CreatureAISelector.cpp:45), so the ai_name and the creature_ai_* rows of Dorius and
-- Obsidion are never read, and both quest start scripts end at their first step (condition 230121, SCRIPT_LOADED reversed
-- on the quest giver: true only while no script holds the name). Not loaded, Dorius and Obsidion run EventAI and the rows
-- run. Nothing here touches script_name or script_waypoint.
--
-- The C++ (searing_gorge.cpp:48-329): accepting 3367 stands Dorius up, gives him faction 10 until his respawn and starts the
-- base escort over the 34 points of script_waypoint 8284 (walk, the first move 2.5 s after the accept). At point 20 four
-- Dark Iron Steelshifters 8337 (timed or dead, 60 s) appear 15 yd around him and attack him. At point 33 the group gets the
-- credit, he lies as dead, unselectable, and the Signed Letter 175704 appears for 120 s (not attached). He
-- waits 30 s out of combat, then the path ends and he disappears. He joins a player's fight within 40 yd. The escort fails
-- when he dies, or the player is dead or 100 yd away while Dorius is out of combat. Accepting 3566 from the archaeologist
-- with a living Obsidion 8400 within 166 yd and no event running summons Dorius 8421 by Obsidion (timed or dead, 180 s). He
-- says 4393-4398 at 5 s and every 6 s, becomes Lathoric the Black 8391, says 4391 at 41 s, and Obsidion (standing, no longer
-- immune) and Lathoric attack the starter, or the first of his group on the map. Obsidion casts Ground Smash every 8 s and
-- Knock Away every 12 s. An evade or a respawn resets Obsidion: he lies, immune, and the summon goes.
-- As rows:
--   quest start script 3367: the C++ accept, no quest giver flag, the map event 5100020 (an hour, fails by 5100007), walk, the path.
--   events 5100030 and 5100031 (MOVEMENT_INFORM, waypoint, inform keys 20 and 33 = C++ points 20 and 33, only while the map event
--   runs, condition 5100004). Event 5100032: each second out of combat, the starter's foe is his.
--   generic scripts 5100013 (the letter, then the 30 s of point 33 as a clock, one step a second that waits while he has a
--   victim, data_flags 0x80, then the end) and 5100021 (the failure script).
--   quest start script 3566: the checks, the map event 5100040 on Obsidion (an hour, fails by 5100010, failure script 5100042), and
--   Dorius 8421 summoned by Obsidion with generic script 5100041 (the lines, Lathoric, the attack).
--   events 5100043 (Obsidion's evade while 5100040 runs: it fails) and 5100044 (his respawn: he lies, immune).
--   gameobject 5100090: the letter, despawned until the escort's end respawns it.
--   conditions 5100002 (Obsidion within 166 yd of the player: 3566's requirement), 5100004 and 5100005 (each map event runs), 5100006,
--   5100007, 5100008, 5100009, 5100010, 5100011, 5100012 and 5100014.
--   creature_movement_template 8284: the 34 points of script_waypoint 8284 as points 1-34, waits as the dump has them.
--   Obsidion's event 840001 and spell list 84000 retimed to the C++ timers.
-- Known differences from the C++ are in the README.
--
-- Ids: 5100001-5100099 (map events 5100020 and 5100040, gameobject guid 5100090): free in the line's sql/, modules/ and src/. Quest start
-- scripts 3367 and 3566 are the quests' numbers.
-- Load: run into the world database, then restart the world server (the templates, the quests, the objects and the rule
-- tables are read at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted
-- before it is inserted, so it is safe to run twice. searing_gorge_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 8284 AND `ai_name` = '' AND `script_name` = 'npc_dorius_stonetender';

UPDATE `quest_template` SET `StartScript` = 3367 WHERE `entry` = 3367 AND `StartScript` IN (0, 3367);
UPDATE `quest_template` SET `StartScript` = 3566, `RequiredCondition` = 5100002 WHERE `entry` = 3566 AND `StartScript` IN (0, 3566) AND `RequiredCondition` IN (0, 5100002);

DELETE FROM `conditions` WHERE `condition_entry` IN (5100002, 5100004, 5100005, 5100006, 5100007, 5100008, 5100009, 5100010, 5100011, 5100012, 5100014);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5100002, 20, 8400, 166, 0, 0, 0),
(5100004, 36, 5100020, 0, 0, 0, 0),
(5100005, 36, 5100040, 0, 0, 0, 0),
(5100006, -1, 230126, 1000, 999, 0, 0),
(5100007, -2, 230130, 5100006, 0, 0, 0),
(5100008, 20, 8391, 100, 0, 0, 3),
(5100009, 20, 8421, 100, 0, 0, 3),
(5100010, -1, 5100008, 5100009, 999, 0, 0),
(5100011, 25, 2, 0, 0, 0, 3),
(5100012, 90, 0, 0, 0, 0, 3),
(5100014, -1, 5100011, 5100012, 0, 0, 3);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0);

DELETE FROM `gameobject` WHERE `guid` = 5100090 AND `id` = 175704;
-- only where the guid is free: a world that holds it for another object takes no letter and no respawn step
INSERT INTO `gameobject` (`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecsmin`, `spawntimesecsmax`, `animprogress`, `state`, `spawn_flags`, `visibility_mod`)
SELECT 5100090, 175704, 0, -6386.89, -1984.05, 246.73, 0, 0, 0, 0, 0, -120, -120, 100, 1, 0, 0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 5100090);

DELETE FROM `quest_start_scripts` WHERE `id` IN (3367, 3566);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3367, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_dorius_stonetender: its C++ runs the escort (searing_gorge.cpp:120-135)'),
(3367, 0, 1, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he stands up (searing_gorge.cpp:127)'),
(3367, 0, 2, 22, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 10 until he respawns (searing_gorge.cpp:128)'),
(3367, 0, 3, 32, 5100004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ Start is refused while it escorts, ScriptedEscortAI.cpp:476)'),
(3367, 0, 4, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while Dorius is in combat (the C++ Start is refused then, ScriptedEscortAI.cpp:470)'),
(3367, 0, 5, 4, 46, 770, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'spawning, immune to players and to NPCs off (searing_gorge.cpp:67-72)'),
(3367, 0, 6, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while he walks (ScriptedEscortAI.cpp:513)'),
(3367, 0, 7, 61, 5100020, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 5100007, 5100021, 0, 0, 0, 0, 0, 'the escort: one hour, ends at the last point, fails with him or the player (ScriptedEscortAI.cpp:168-178 and :307-327)'),
(3367, 0, 8, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (searing_gorge.cpp:129 Start(false))'),
(3367, 0, 9, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of his entry from point 1, the first wait 2.5 s (ScriptedEscortAI.cpp:30)'),
(3566, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_dying_archaeologist: its C++ starts the event (searing_gorge.cpp:306-329)'),
(3566, 0, 1, 31, 8400, 166, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over with no living Obsidion 8400 within 166 yd of the archaeologist (searing_gorge.cpp:310, :314, :325-326)'),
(3566, 0, 2, 32, 5100005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while the event runs (searing_gorge.cpp:314)'),
(3566, 0, 3, 61, 5100040, 3600, 0, 0, 8400, 166, 8, 287, 0, 0, 5100010, 5100042, 0, 0, 0, 0, 0, 'the event on Obsidion, source and target: ends with his reset (searing_gorge.cpp:201, :208-217)'),
(3566, 0, 4, 10, 8421, 180000, 0, 0, 8400, 166, 8, 283, 0, 5100041, -1, 1, -6460.25, -1244.86, 180.36, 3.04, 0, 'Obsidion summons Dorius 8421, timed or dead 180 s, his script the talk (searing_gorge.cpp:203)');

DELETE FROM `creature_ai_events` WHERE `id` IN (5100030, 5100031, 5100032, 5100043, 5100044);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5100030, 8284, 5100004, 29, 0, 100, 1, 2, 20, 0, 0, 5100030, 0, 0, 'Dorius - point 20 reached: the four steelshifters'),
(5100031, 8284, 5100004, 29, 0, 100, 1, 2, 33, 0, 0, 5100031, 0, 0, 'Dorius - point 33 reached: the group credit, he lies, the letter, the 30 s wait'),
(5100032, 8284, 5100004, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 5100032, 0, 0, 'Dorius - every second out of combat while he escorts: help the player'),
(5100043, 8400, 5100005, 7, 0, 100, 0, 0, 0, 0, 0, 5100043, 0, 0, 'Obsidion - evades while the event runs: it fails, he resets'),
(5100044, 8400, 0, 11, 0, 100, 1, 2, 0, 0, 0, 5100044, 0, 0, 'Obsidion - respawned: lies again, immune');
-- Obsidion's Knock Away on the C++ timer: 12 s from the fight's start, 12 s again
UPDATE `creature_ai_events` SET `event_type` = 0, `event_param1` = 12000, `event_param2` = 12000, `event_param3` = 12000, `event_param4` = 12000 WHERE `id` = 840001 AND `creature_id` = 8400 AND `event_flags` = 13 AND `event_type` = 9 AND `event_param1` = 0 AND `event_param2` = 5 AND `event_param3` = 15000 AND `event_param4` = 21000;

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5100030, 5100031, 5100032, 5100043, 5100044);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5100030, 0, 0, 10, 8337, 60000, 0, 0, 0, 0, 0, 0, 262144, 0, 6, 1, 15, 0, 0, 0, 0, 'Dorius summons Dark Iron Steelshifter 1 15 yd off, timed or dead 60 s, it attacks him (searing_gorge.cpp:81-84, :100-104)'),
(5100030, 0, 1, 10, 8337, 60000, 0, 0, 0, 0, 0, 0, 262144, 0, 6, 1, 0, 15, 0, 0, 0, 'Dorius summons Dark Iron Steelshifter 2 15 yd off, timed or dead 60 s, it attacks him (searing_gorge.cpp:81-84, :100-104)'),
(5100030, 0, 2, 10, 8337, 60000, 0, 0, 0, 0, 0, 0, 262144, 0, 6, 1, -15, 0, 0, 0, 0, 'Dorius summons Dark Iron Steelshifter 3 15 yd off, timed or dead 60 s, it attacks him (searing_gorge.cpp:81-84, :100-104)'),
(5100030, 0, 3, 10, 8337, 60000, 0, 0, 0, 0, 0, 0, 262144, 0, 6, 1, 0, -15, 0, 0, 0, 'Dorius summons Dark Iron Steelshifter 4 15 yd off, timed or dead 60 s, it attacks him (searing_gorge.cpp:81-84, :100-104)'),
(5100031, 0, 0, 7, 3367, 0, 2, 0, 5100020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of him (searing_gorge.cpp:89-90)'),
(5100031, 0, 1, 4, 143, 36, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he looks dead and tapped (searing_gorge.cpp:91)'),
(5100031, 0, 2, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'not selectable (searing_gorge.cpp:92)'),
(5100031, 0, 3, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he lies down (searing_gorge.cpp:93)'),
(5100031, 0, 4, 39, 5100013, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the letter and the 30 s wait of point 33, out of combat (searing_gorge.cpp:95, ScriptedEscortAI.cpp:248)'),
(5100032, 0, 0, 72, 0, 0, 0, 0, 5100020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the player foe within 40 yd (ScriptedEscortAI.cpp:95-134, the player of the escort only)'),
(5100043, 0, 0, 62, 5100040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the event fails: its failure script resets him (ScriptedAI.cpp:105, searing_gorge.cpp:176-188)'),
(5100044, 0, 0, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he lies again (searing_gorge.cpp:182, :214-217)'),
(5100044, 0, 1, 4, 46, 768, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'immune to players and to NPCs again (searing_gorge.cpp:183, :214-217)');

DELETE FROM `generic_scripts` WHERE `id` IN (5100013, 5100021, 5100041, 5100042);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5100013, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5100004, 'lies at the point: idle, the path dropped, so no evade walks him on (ScriptedEscortAI.cpp:248)'),
(5100013, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5100004, 'home on the spot: a fight here ends with him back at the point (ScriptedEscortAI.cpp:210)'),
(5100013, 1, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 2, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 3, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 4, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 5, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 6, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 7, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 8, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 9, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 10, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 11, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 11 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 12, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 12 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 13, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 13 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 14, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 14 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 15, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 15 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 16, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 16 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 17, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 17 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 18, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 18 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 19, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 19 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 20, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 20 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 21, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 21 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 22, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 22 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 23, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 23 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 24, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 24 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 25, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 25 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 26, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 26 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 27, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 27 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 28, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 28 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 29, 0, 32, 5100004, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 29 of 30, counted only while he has no victim (over with the escort)'),
(5100013, 30, 0, 4, 46, 770, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'spawning, immune to players and to NPCs again (searing_gorge.cpp:59-61)'),
(5100013, 30, 1, 4, 46, 33554432, 2, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'selectable again (searing_gorge.cpp:64)'),
(5100013, 30, 2, 4, 143, 36, 2, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the dead and tapped look off (searing_gorge.cpp:63)'),
(5100013, 30, 3, 4, 147, 2, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(5100013, 30, 4, 62, 5100020, 1, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 5100004, 'the escort ends in success'),
(5100013, 30, 5, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(5100013, 30, 6, 18, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he disappears and comes back at his respawn (ScriptedEscortAI.cpp:275)'),
(5100021, 0, 0, 70, 3367, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(5100021, 0, 1, 4, 46, 770, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'spawning, immune to players and to NPCs again (searing_gorge.cpp:59-61)'),
(5100021, 0, 2, 4, 46, 33554432, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'selectable again (searing_gorge.cpp:64)'),
(5100021, 0, 3, 4, 143, 36, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the dead and tapped look off (searing_gorge.cpp:63)'),
(5100021, 0, 4, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the quest giver flag back (ScriptedEscortAI.cpp:274)'),
(5100021, 0, 5, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at his spawn point before he goes (the core keeps it into the respawn)'),
(5100021, 0, 6, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he disappears if alive and comes back at his respawn (ScriptedEscortAI.cpp:332-349)'),
(5100041, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4393, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius - text 4393 (searing_gorge.cpp:234-245)'),
(5100041, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4394, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius - text 4394 (searing_gorge.cpp:234-245)'),
(5100041, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4395, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius - text 4395 (searing_gorge.cpp:234-245)'),
(5100041, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4396, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius - text 4396 (searing_gorge.cpp:234-245)'),
(5100041, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4397, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius - text 4397 (searing_gorge.cpp:234-245)'),
(5100041, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4398, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius - text 4398 (searing_gorge.cpp:234-245)'),
(5100041, 35, 1, 27, 8391, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius becomes Lathoric the Black 8391 after his last line (searing_gorge.cpp:227-232)'),
(5100041, 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4391, 0, 0, 0, 0, 0, 0, 0, 0, 'Lathoric - text 4391 (searing_gorge.cpp:234-242)'),
(5100041, 41, 1, 62, 5100040, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5100014, 'the starter dead, gone or a game master: no fight, the event fails and Obsidion resets'),
(5100041, 41, 2, 32, 5100014, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over then'),
(5100041, 41, 3, 28, 0, 0, 0, 0, 8400, 166, 8, 283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Obsidion stands up (searing_gorge.cpp:257)'),
(5100041, 41, 4, 4, 46, 768, 2, 0, 8400, 166, 8, 283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Obsidion no longer immune (searing_gorge.cpp:258, :192-193)'),
(5100041, 41, 5, 26, 0, 0, 0, 0, 8400, 166, 8, 283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Obsidion attacks the starter (searing_gorge.cpp:260)'),
(5100041, 41, 6, 4, 46, 256, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lathoric no longer immune to players (searing_gorge.cpp:263)'),
(5100041, 41, 7, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lathoric attacks the starter (searing_gorge.cpp:264)'),
(5100042, 0, 0, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'he lies again if alive (searing_gorge.cpp:182)'),
(5100042, 0, 1, 4, 46, 768, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'immune to players and to NPCs again if alive (searing_gorge.cpp:183)'),
(5100042, 0, 2, 18, 0, 0, 0, 0, 8391, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lathoric 8391 within 100 yd goes (searing_gorge.cpp:185-186)'),
(5100042, 0, 3, 18, 0, 0, 0, 0, 8421, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dorius 8421 within 100 yd goes (searing_gorge.cpp:185-186)');
-- the letter's respawn only where the letter's own row stands
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5100013, 0, 2, 9, 5100090, 120, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Signed Letter 175704 at the module spot for 120 s (searing_gorge.cpp:95)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 5100090 AND `id` = 175704);

DELETE FROM `creature_movement_template` WHERE `entry` = 8284;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8284, 1, -7007.21, -1749.16, 234.182, 100, 3000, 0, 0),
(8284, 2, -7007.32, -1729.85, 234.162, 100, 0, 0, 0),
(8284, 3, -7006.39, -1726.52, 234.099, 100, 0, 0, 0),
(8284, 4, -7003.26, -1726.9, 234.594, 100, 0, 0, 0),
(8284, 5, -6994.78, -1733.57, 238.281, 100, 0, 0, 0),
(8284, 6, -6987.9, -1735.94, 240.727, 100, 0, 0, 0),
(8284, 7, -6978.7, -1736.99, 241.809, 100, 0, 0, 0),
(8284, 8, -6964.26, -1740.25, 241.713, 100, 0, 0, 0),
(8284, 9, -6946.7, -1746.28, 241.667, 100, 0, 0, 0),
(8284, 10, -6938.75, -1749.38, 240.744, 100, 0, 0, 0),
(8284, 11, -6927, -1768.78, 240.744, 100, 0, 0, 0),
(8284, 12, -6909.45, -1791.26, 240.744, 100, 0, 0, 0),
(8284, 13, -6898.23, -1804.87, 240.744, 100, 0, 0, 0),
(8284, 14, -6881.28, -1821.79, 240.744, 100, 0, 0, 0),
(8284, 15, -6867.65, -1832.67, 240.706, 100, 0, 0, 0),
(8284, 16, -6850.18, -1839.25, 243.006, 100, 0, 0, 0),
(8284, 17, -6829.38, -1847.64, 244.19, 100, 0, 0, 0),
(8284, 18, -6804.62, -1857.54, 244.209, 100, 0, 0, 0),
(8284, 19, -6776.42, -1868.88, 244.142, 100, 0, 0, 0),
(8284, 20, -6753.47, -1876.91, 244.17, 100, 10000, 0, 0),
(8284, 21, -6753.47, -1876.91, 244.17, 100, 0, 0, 0),
(8284, 22, -6731.03, -1884.94, 244.144, 100, 0, 0, 0),
(8284, 23, -6705.74, -1896.78, 244.144, 100, 0, 0, 0),
(8284, 24, -6678.96, -1909.61, 244.369, 100, 0, 0, 0),
(8284, 25, -6654.26, -1916.76, 244.145, 100, 0, 0, 0),
(8284, 26, -6620.6, -1917.61, 244.149, 100, 0, 0, 0),
(8284, 27, -6575.96, -1922.41, 244.149, 100, 0, 0, 0),
(8284, 28, -6554.81, -1929.88, 244.162, 100, 0, 0, 0),
(8284, 29, -6521.86, -1947.32, 244.151, 100, 0, 0, 0),
(8284, 30, -6493.32, -1962.65, 244.151, 100, 0, 0, 0),
(8284, 31, -6463.35, -1975.54, 244.213, 100, 0, 0, 0),
(8284, 32, -6435.43, -1983.85, 244.548, 100, 0, 0, 0),
(8284, 33, -6418.38, -1985.78, 246.554, 100, 0, 0, 0),
(8284, 34, -6389.78, -1986.54, 246.771, 100, 30000, 0, 0);

UPDATE `creature_spells` SET `delayInitialMin_1` = 8, `delayInitialMax_1` = 8, `delayRepeatMin_1` = 8, `delayRepeatMax_1` = 8 WHERE `entry` = 84000 AND `spellId_1` = 12734 AND `delayInitialMin_1` = 7 AND `delayInitialMax_1` = 11 AND `delayRepeatMin_1` = 12 AND `delayRepeatMax_1` = 16;
