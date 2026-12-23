-- Undercity (map 0, zone 1497): the script of mod-zone-undercity as rows -- Lady Sylvanas Windrunner 10181, her combat
-- and the Revantusk branch of her gossip. From fork/1181dev 32c6046b7.
--
-- The C++ keeps its script name (npc_lady_sylvanas_windrunner): mod-zone-undercity is the switch, read once as the world
-- starts. Loaded, the script's AI comes first (CreatureAISelector.cpp:45), so ai_name EventAI and the events are never read,
-- and both gossip hooks answer the hello and the select themselves (NPCHandler.cpp:401, :446, QuestHandler.cpp:109), so the
-- menu, the option and the scene are never read. Not loaded, she runs CreatureEventAI and answers from the menu.
--
-- The C++ (undercity.cpp:51-207): Summon Skeleton 20464 at 25 s and every 25 s at herself, Fade 20672 at 50 s and every 50 s
-- at herself, then a 5 s pause (no swing, no timer, a chase after the fear) after which she stands and Black Arrow, Multi-Shot
-- and Shoot are
-- due at once. Black Arrow 20733 at 15 s and every 15 s and Multi-Shot 20735 at 10 s and every 10 s at a random attacker,
-- Shoot 20463 at 10 s and every 10 s at her victim. Every timer resets only on a cast. Her hello: her quests and the default
-- text, with the option while quest 80800 is incomplete and the player holds the parchment 83020 and not the reply 83024.
-- The option: she cannot be selected for 14 s, five lines to the player (at 0, 3, 7, 11 and 14 s), the parchment taken,
-- the reply 83024 at 14 s.
-- As rows:
--   creature_ai_events 1018101-1018105 on 10181 (ai_name EventAI), in-combat timers that wait in phase 1, each running its
--   creature_ai_scripts row: the four casts, and for the Fade the cast, a 5000 ms map timer into generic script 1018110,
--   phase 1 and melee off. 1018110: no chase, phase 0, melee on, the three timers due now. creature_ai_events 1018106
--   (leave combat): phase 0.
--   gossip_menu 1018130 on 10181: text 384 under a never-met condition 1018124 (so the default text, as the C++), one option under
--   1018123 (a stand-in for 80800 incomplete that is never met, 83020, not 83024) to gossip script 1018140 (the scene, the five
--   broadcast texts 1018150-1018154 as whispers). Its first beat comes at once, the four later ones by map timers in ms
--   (3000, 7000, 11000 and 14000) into generic scripts 1018141-1018144.
-- Known differences from the C++ are in the README.
--
-- Ids: 1018101-1018199, free in the line's sql/, modules/ and src/.
--
-- Load: run into the world database, then restart the world server (the templates, the events, the menus and the rule
-- tables are read at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted
-- before it is inserted, so it is safe to run twice. undercity_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 1018130 WHERE `entry` = 10181 AND `script_name` = 'npc_lady_sylvanas_windrunner' AND `ai_name` IN ('', 'EventAI') AND `gossip_menu_id` IN (0, 1018130);

DELETE FROM `broadcast_text` WHERE `entry` IN (1018150, 1018151, 1018152, 1018153, 1018154);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(1018150, 'What manner of buffoonery is this?', 'What manner of buffoonery is this?', 4, 0, 0, 0, 0, 0, 0, 0, 0),
(1018151, 'The Forest Trolls were my greatest enemy in life and although I''ve long left that life behind I am still bitter.', 'The Forest Trolls were my greatest enemy in life and although I''ve long left that life behind I am still bitter.', 4, 0, 0, 0, 0, 0, 0, 0, 0),
(1018152, 'You do not understand how brutish, savage and stupid these mongrels are.', 'You do not understand how brutish, savage and stupid these mongrels are.', 4, 0, 0, 0, 0, 0, 0, 0, 0),
(1018153, 'I will not stand for this, no Forest Troll filth shall step in my home.', 'I will not stand for this, no Forest Troll filth shall step in my home.', 4, 0, 0, 0, 0, 0, 0, 0, 0),
(1018154, 'Now leave.', 'Now leave.', 4, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `conditions` WHERE `condition_entry` IN (1018120, 1018121, 1018122, 1018123, 1018124);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(1018120, 0, 1018120, 0, 0, 0, 1),
(1018121, 2, 83020, 1, 0, 0, 0),
(1018122, 2, 83024, 1, 0, 0, 1),
(1018123, -1, 1018120, 1018121, 1018122, 0, 0),
(1018124, 0, 1018124, 0, 0, 0, 1);

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1018101, 1018102, 1018103, 1018104, 1018105, 1018106);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1018101, 0, 0, 15, 20464, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - Summon Skeleton 20464 at herself (undercity.cpp:87)'),
(1018102, 0, 0, 15, 20672, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - Fade 20672 at herself, first: a failed cast ends the script (undercity.cpp:95)'),
(1018102, 0, 1, 113, 1018110, 5000, 5000, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - the pause ends in 5000 ms (undercity.cpp:102)'),
(1018102, 0, 2, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - the pause: phase 1, every timer event waits (undercity.cpp:71-77)'),
(1018102, 0, 3, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - the pause: no swing, the chase after the fear goes on (undercity.cpp:76)'),
(1018103, 0, 0, 15, 20733, 0, 0, 0, 0, 0, 4, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - Black Arrow 20733 at a random attacker (undercity.cpp:110-112)'),
(1018104, 0, 0, 15, 20735, 0, 0, 0, 0, 0, 4, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - Multi-Shot 20735 at a random attacker (undercity.cpp:121-123)'),
(1018105, 0, 0, 15, 20463, 0, 0, 0, 0, 0, 1, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - Shoot 20463 at her victim (undercity.cpp:132)'),
(1018106, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - out of combat: phase 0 again');

DELETE FROM `creature_ai_events` WHERE `id` IN (1018101, 1018102, 1018103, 1018104, 1018105, 1018106);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1018101, 10181, 0, 0, 2, 100, 137, 25000, 25000, 25000, 25000, 1018101, 0, 0, 'Lady Sylvanas Windrunner - Summon Skeleton (undercity.cpp:85-91)'),
(1018102, 10181, 0, 0, 2, 100, 137, 50000, 50000, 50000, 50000, 1018102, 0, 0, 'Lady Sylvanas Windrunner - Fade and the pause (undercity.cpp:93-106)'),
(1018103, 10181, 0, 0, 2, 100, 137, 15000, 15000, 15000, 15000, 1018103, 0, 0, 'Lady Sylvanas Windrunner - Black Arrow (undercity.cpp:108-117)'),
(1018104, 10181, 0, 0, 2, 100, 137, 10000, 10000, 10000, 10000, 1018104, 0, 0, 'Lady Sylvanas Windrunner - Multi-Shot (undercity.cpp:119-128)'),
(1018105, 10181, 0, 0, 2, 100, 137, 10000, 10000, 10000, 10000, 1018105, 0, 0, 'Lady Sylvanas Windrunner - Shoot (undercity.cpp:130-136)'),
(1018106, 10181, 0, 30, 0, 100, 0, 0, 0, 0, 0, 1018106, 0, 0, 'Lady Sylvanas Windrunner - out of combat: a pause cut short ends (phase 0)');

DELETE FROM `generic_scripts` WHERE `id` = 1018110;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1018110, 0, 0, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Lady Sylvanas Windrunner - combat movement on, so the next step stops the chase of every pause (undercity.cpp:79)'),
(1018110, 0, 1, 43, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Lady Sylvanas Windrunner - no chase after the pause (undercity.cpp:79)'),
(1018110, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Lady Sylvanas Windrunner - the pause ends: phase 0, the timer events count again (undercity.cpp:78)'),
(1018110, 0, 3, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Lady Sylvanas Windrunner - the swing again (undercity.cpp:138)'),
(1018110, 0, 4, 115, 1018103, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Lady Sylvanas Windrunner - Black Arrow due now (undercity.cpp:99)'),
(1018110, 0, 5, 115, 1018104, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Lady Sylvanas Windrunner - Multi-Shot due now (undercity.cpp:100)'),
(1018110, 0, 6, 115, 1018105, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Lady Sylvanas Windrunner - Shoot due now (undercity.cpp:101)');

DELETE FROM `gossip_scripts` WHERE `id` = 1018140;
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1018140, 0, 0, 4, 46, 33554946, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - not selectable, spawning, immune to creatures (undercity.cpp:178)'),
(1018140, 0, 1, 0, 4, 0, 0, 0, 0, 0, 0, 16, 1018150, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 1 to the player (undercity.cpp:179)'),
(1018140, 0, 2, 40, 83020, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the player - the parchment 83020 taken (undercity.cpp:180-184)'),
(1018140, 0, 3, 113, 1018141, 3000, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 2 and the talk 3000 ms on, a map timer in ms (undercity.cpp:185)'),
(1018140, 0, 4, 113, 1018142, 7000, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 3 and the no 7000 ms on, a map timer in ms (undercity.cpp:189)'),
(1018140, 0, 5, 113, 1018143, 11000, 11000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 4 and the no 11000 ms on, a map timer in ms (undercity.cpp:193)'),
(1018140, 0, 6, 113, 1018144, 14000, 14000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 5, the talk, the flags off and the reply 14000 ms on, a map timer in ms (undercity.cpp:197)');

DELETE FROM `gossip_menu` WHERE `entry` = 1018130;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(1018130, 384, 0, 1018124);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1018130;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1018130, 0, 7, 'Lady Sylvanas, the Revantusk Tribe have sent me with this message.', 0, 1, 1, -1, 0, 1018140, 0, 0, '', 0, 1018123);

-- 1018141-1018144: the Revantusk scene's beats at 3, 7, 11 and 14 s, started by map timers of the gossip script
-- 1018140, source her and target the player.
DELETE FROM `generic_scripts` WHERE `id` IN (1018141, 1018142, 1018143, 1018144);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1018141, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 16, 1018151, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 2 to the player (undercity.cpp:186)'),
(1018141, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - emote 1 (undercity.cpp:187)'),
(1018142, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 16, 1018152, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 3 to the player (undercity.cpp:190)'),
(1018142, 0, 1, 1, 274, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - emote 274 (undercity.cpp:191)'),
(1018143, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 16, 1018153, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 4 to the player (undercity.cpp:194)'),
(1018143, 0, 1, 1, 274, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - emote 274 (undercity.cpp:195)'),
(1018144, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 16, 1018154, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - line 5 to the player (undercity.cpp:198)'),
(1018144, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - emote 1 (undercity.cpp:199)'),
(1018144, 0, 2, 4, 46, 33554946, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lady Sylvanas Windrunner - the three flags removed (undercity.cpp:201-202, all three)'),
(1018144, 0, 3, 17, 83024, 1, 4, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the player - the reply 83024 (undercity.cpp:200), last: a failed store ends the script');
