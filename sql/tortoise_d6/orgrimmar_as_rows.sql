-- Orgrimmar (map 1): the quest 2460 "The Shattered Salute" of mod-zone-orgrimmar as rows -- Shenthul (3401), the Rogue Trainer
-- of the Cleft of Shadow. From fork/1181dev bfc12d0a1.
--
-- The C++ keeps its script name (npc_shenthul): mod-zone-orgrimmar is the switch, read once as the world starts
-- (mod_zone_orgrimmar_loader.cpp:15, mod-zone-orgrimmar.Enable). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so his ai_name and the creature_ai_* rows are never read, and the quest's start script ends at its
-- first step (TERMINATE_CONDITION on condition 230121, SCRIPT_LOADED reversed on Shenthul: true only while no script holds the name).
-- Not loaded, the name finds no script, he runs EventAI (ai_name) and the quest start script runs on. Nothing here touches script_name.
--
-- The C++ (orgrimmar.cpp:44-125): accepting 2460 starts a 6 s count, then he salutes (emote 66) and opens a 60 s window, in which a
-- /salute from a player with 2460 incomplete completes it. With no salute the window closes and 2460 fails for the accepter.
-- As rows, three phases of one EventAI: 0 idle, 1 counting, 2 window open.
--   quest start script 2460: remember the accepting player, phase 1, event 3401001 at 6 s.
--   event 3401001 (a precise timer while alive, phase 1 only): emote 66, phase 2, event 3401002 at 60 s.
--   event 3401002 (a precise timer while alive, phase 2 only): the remembered player fails 2460, phase 0, forgotten.
--   event 3401003 (RECEIVE_EMOTE 78, phase 2 only, condition 3401010: 2460 taken and incomplete): the player completes 2460, phase 0.
--   events 3401004 and 3401005: an evade and a respawn put him back to phase 0, as the C++ Reset (the core Reset keeps the phase).
-- The counts run in a fight too and to the millisecond, as the C++ timers do. Known differences from the C++, open: a
-- second accept restarts the count for the newer player (the C++ keeps its count or window), the failure reaches
-- every group member whose 2460 is incomplete (SCRIPT_COMMAND_FAIL_QUEST is GroupEventFailHappens), and the count
-- starts one map update after the accept (the start script's step runs after the creatures' update).
-- Not changed: his guard call. The sight call (18 yd) is the AI's, ReactorAI today and EventAI after this, the same condition.
--
-- Ids: events and scripts 3401001-3401010, condition 3401010: free in the line's sql/, modules/ and src/. Quest start script 2460 is the quest's number.
-- Load: run into the world database, then restart the world server (the template, the quest and the rule tables are read at start,
-- and a standing Shenthul keeps the AI he was made with until a respawn). Each id is deleted before it is inserted, so it is safe
-- to run twice. orgrimmar_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 3401 AND `script_name` = 'npc_shenthul';

UPDATE `quest_template` SET `StartScript` = 2460 WHERE `entry` = 2460 AND `StartScript` IN (0, 2460);

DELETE FROM `conditions` WHERE `condition_entry` = 3401010;
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(3401010, 9, 2460, 1, 0, 0, 0);
-- the shared condition other rows migrations write under the same entry: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3);

DELETE FROM `quest_start_scripts` WHERE `id` = 2460;
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2460, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_shenthul: its C++ counts the salute (orgrimmar.cpp:117-125)'),
(2460, 0, 1, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shenthul remembers the player who accepted (the C++ playerGUID, orgrimmar.cpp:122)'),
(2460, 0, 2, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 1: the six seconds before his salute (the C++ CanTalk, orgrimmar.cpp:121)'),
(2460, 0, 3, 115, 3401001, 6001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the count starts afresh: 6001 ms, the update the C++ Salute_Timer of 6000 ends in (orgrimmar.cpp:61, :96)');

DELETE FROM `creature_ai_events` WHERE `id` IN (3401001, 3401002, 3401003, 3401004, 3401005);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(3401001, 3401, 0, 38, 5, 100, 128, 0, 0, 0, 0, 3401001, 0, 0, 'Shenthul - phase 1, 6 s after the accept: his salute, the window opens'),
(3401002, 3401, 0, 38, 3, 100, 128, 0, 0, 0, 0, 3401002, 0, 0, 'Shenthul - phase 2, 60 s without a salute: the quest fails'),
(3401003, 3401, 3401010, 22, 3, 100, 1, 78, 0, 0, 0, 3401003, 0, 0, 'Shenthul - phase 2, /salute from a player with the quest incomplete: it completes'),
(3401004, 3401, 0, 7, 0, 100, 0, 0, 0, 0, 0, 3401004, 0, 0, 'Shenthul - evade: phase 0, no count or window left'),
(3401005, 3401, 0, 11, 0, 100, 1, 0, 0, 0, 0, 3401005, 0, 0, 'Shenthul - spawned: phase 0, no count or window left');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (3401001, 3401002, 3401003, 3401004, 3401005);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3401001, 0, 0, 1, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shenthul salutes (EMOTE_ONESHOT_SALUTE, orgrimmar.cpp:98)'),
(3401001, 0, 1, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 2: the window is open, a salute is heard (orgrimmar.cpp:99)'),
(3401001, 0, 2, 115, 3401002, 60001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the window lasts 60001 ms, the update the C++ Reset_Timer of 60000 ends in (orgrimmar.cpp:82, :100)'),
(3401002, 0, 0, 70, 2460, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the remembered player fails the quest if it is still incomplete, none on the map: no step (orgrimmar.cpp:80-89)'),
(3401002, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0 (the C++ Reset, orgrimmar.cpp:90)'),
(3401002, 0, 2, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the remembered player forgotten (orgrimmar.cpp:63)'),
(3401003, 0, 0, 7, 2460, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the saluting player completes the quest, alone (AreaExploredOrEventHappens, orgrimmar.cpp:72)'),
(3401003, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0: the window is closed (orgrimmar.cpp:73)'),
(3401003, 0, 2, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the remembered player forgotten (orgrimmar.cpp:63)'),
(3401004, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'an evade clears a pending count or window, no fail (ScriptedAI::EnterEvadeMode calls Reset)'),
(3401004, 0, 1, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the remembered player forgotten (orgrimmar.cpp:63)'),
(3401005, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a respawn clears a pending count or window (ScriptedAI::JustRespawned calls Reset)');
