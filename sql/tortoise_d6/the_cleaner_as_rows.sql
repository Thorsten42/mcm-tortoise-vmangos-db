-- The Cleaner 14503: the script npc_the_cleaner of mod-miscellaneous as rows, for a world where that module is not
-- loaded. From fork/1181dev eca16cddb. Five zone scripts and their rows summon it (Winterspring, Burning Steppes, Eastern
-- Plaguelands, Silithus, Un'Goro).
--
-- The C++ keeps its script name: mod-miscellaneous is the switch (mod_miscellaneous_loader.cpp:27). Loaded, a script found
-- by name comes first (CreatureAISelector.cpp:44-46) and no row here is read. Not loaded, 14503 runs EventAI and the rows
-- run. Nothing here touches script_name.
--
-- The C++ (random_scripts_0.cpp:1288-1353): at its reset Immune All 29230 on itself, triggered, and a 3 s clock. At its
-- aggro it says -1289010. At an evade it is gone. From 3 s on, each update, an empty threat list and it is gone. A
-- hardcore player as its victim loses its threat and is sent to his homebind. Else it hits.
-- As rows: SPAWNED 11 casts 29230 on itself and arms the clock (SET_EVENT_TIMER 115, 3001 ms: the C++ checks with less
-- than, the timer fires at or below). AGGRO 4 says broadcast text 1450301 (the script text, its Chinese as locale 4).
-- EVADE 7 despawns. TIMER_ALIVE 38, precise, repeatable each 1 ms (each update once armed): a unit on its threat list
-- ends the script (target 36 on the threat list, condition 1000: the source alive), else the despawn. The hardcore
-- branch has no row: the core has no condition for a hardcore player and no teleport to the homebind.
--
-- Ids: 1450301-1450399: free in the line's sql/, modules/ and src/.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at start,
-- and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted, so it
-- is safe to run twice. the_cleaner_restore.sql puts back what it changes.

DELETE FROM `broadcast_text` WHERE `entry` IN (1450301);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(1450301, 'You dare interfere with this being''s testing? The battle must be fought alone! You shall all pay for this interference!', 'You dare interfere with this being''s testing? The battle must be fought alone! You shall all pay for this interference!', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (1450301, 1450302, 1450303, 1450304);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1450301, 14503, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1450301, 0, 0, 'The Cleaner - Immune All on itself and the 3 s clock at the spawn'),
(1450302, 14503, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1450302, 0, 0, 'The Cleaner - Say on aggro'),
(1450303, 14503, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1450303, 0, 0, 'The Cleaner - Despawn at the evade'),
(1450304, 14503, 0, 38, 0, 100, 129, 0, 0, 1, 1, 1450304, 0, 0, 'The Cleaner - Despawn on an empty threat list, each update from 3 s on');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1450301, 1450302, 1450303, 1450304);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1450301, 0, 0, 15, 29230, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Immune All 29230 on itself, triggered (random_scripts_0.cpp:1304)'),
(1450301, 0, 1, 115, 1450304, 3001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the despawn clock: 3000 ms checked with less than, as 3001 at most (random_scripts_0.cpp:1305, :1322)'),
(1450302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1450301, 0, 0, 0, 0, 0, 0, 0, 0, 'says -1289010 (random_scripts_0.cpp:1310)'),
(1450303, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone after the evade (random_scripts_0.cpp:1315-1317)'),
(1450304, 0, 0, 31, 0, 0, 0, 0, 0, 4, 36, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'a unit on its threat list: no despawn (random_scripts_0.cpp:1324)'),
(1450304, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'its threat list empty: gone (random_scripts_0.cpp:1326)');

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14503 AND `ai_name` IN ('', 'EventAI') AND `script_name` = 'npc_the_cleaner';

DELETE FROM `locales_broadcast_text` WHERE `entry` IN (1450301);
INSERT INTO `locales_broadcast_text`
(`entry`, `male_text_loc4`, `female_text_loc4`)
VALUES
(1450301, '你竟然敢干涉这个生命的测试？战斗必须是孤军奋战！你们都要为这种干扰付出代价！', '你竟然敢干涉这个生命的测试？战斗必须是孤军奋战！你们都要为这种干扰付出代价！');
