-- Thousand Needles (map 1): the scripts of mod-zone-thousand-needles as rows -- Lakota Windsong's 10646 escort of quest
-- 4904 "Free at Last", Pao'ka Swiftmountain's 10427 escort of quest 4770 "Homeward Bound", "Plucky" Johnson 6626 of quest
-- 1950 "Get the Scoop", the Panther Cage 176195 of quest 5151 and Grenka Bloodscreech 4490 of event 747 (quest 1150 "Test of
-- Endurance"). From fork/1181dev 0ec848d92.
--
-- The C++ keeps its script names (npc_lakota_windsong, npc_paoka_swiftmountain, npc_plucky_johnson, npc_grenka_bloodscreech,
-- go_panther_cage, event_test_of_endurance): mod-zone-thousand-needles is the switch, read once as the world starts
-- (mod_zone_thousand_needles_loader.cpp, mod-zone-thousand-needles.Enable). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so the ai_name, the gossip menu and the creature_ai_* rows of the four are never read, the
-- two quest start scripts end at their first step (condition 230121, SCRIPT_LOADED reversed on the source: true only while
-- no script holds the name), the cage's use script waits for the same condition on the cage, and event 747 never reaches
-- event_scripts (the C++ handles it and returns true). Not loaded, the four run EventAI and the rows run. Nothing here
-- touches script_name or script_waypoint.
--
-- The C++ (thousand_needles.cpp): accepting 4904 makes Lakota speak, take faction 33 and start the base escort over the 46
-- points of script_waypoint 10646 (walk, 2.5 s first wait): at points 8, 14 and 21 a line and two Grimtotem Bandits 10758
-- (timed or dead, 20 s), at 45 the group's credit, then her 5 s wait and she disappears. Accepting 4770 makes Pao'ka speak,
-- take faction 232 and walk the 28 points of 10427: at 15 a line and three Highperch Wyverns 4107, at 26 his thanks and a
-- 10 s wait, at 27 the credit and he disappears. Each escort counts its waits only out of combat, joins a player's fight
-- within 40 yd, and fails (the group's quest failed, back at its spawn) when it dies, or out of combat when the player (or
-- every online member of his group) is dead, beyond 100 yd or without the quest, checked every 5 s. Plucky: a beckon with
-- 1950 incomplete, or a chicken emote while he has no gossip, makes him friendly (35) and human (9192) with gossip, 120 s
-- from the first such gossip he evades back to his faction and the chicken (9220), or, with a victim, only loses the gossip
-- (and any later gossip ends at once until he evades). His gossip offers the phrase to a player with 1950 incomplete: npc
-- text 738 and the quest explored. The cage opened with 5151 incomplete makes the living panther within 5 yd attackable
-- and attack the opener. The foodstuffs (event 747) summon Grenka unless a living one is within 100 yd: unseen and not
-- attackable, a harpy at 5 s, two at 20 s, one at 35 s (60 s each, each attacking the player if he lives), then she shows
-- and attacks him.
-- As rows: the quest start scripts 4904 and 4770, a map event per escort (4000010, 4000020: the player marked and the
-- escort's state, so a fight's start is its way home and it assists and pulls as the escort AI, failure condition 230130,
-- failure scripts 4000011, 4000021), a wait clock per escort (TIMER_OOC, precise, held in a fight, armed by
-- SET_EVENT_TIMER to the C++'s wait, the walk on by a marker in object data 2), a lost check per escort on the same kind of
-- timer (4000013, 4000023: CONDITION_ESCORT 0x4, after 1 s, then every 5 s), a death event per escort (4000043, 4000044),
-- the point events on the path's inform keys, Plucky's emotes, timer (TIMER_ALIVE), evade and gossip menus 4000032 and 4000033,
-- the cage's use script 4000040, event 747's summon with Grenka's script 4000045, and the paths as creature_movement_template.
-- Known differences from the C++ are in the README.
--
-- Ids: 4000001-4000099: the line holds numbers of it only as gameobject guids of a realm tool, a summoned gameobject entry and
-- warden scans. Quest start scripts 4904 and 4770 are the quests' numbers, event_scripts 747 the event's.
-- Load: run into the world database, then restart the world server (the templates, the quests and the rule tables are read
-- at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is
-- inserted, so it is safe to run twice. thousand_needles_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 4490 AND `ai_name` = '' AND `script_name` = 'npc_grenka_bloodscreech';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10427 AND `ai_name` = '' AND `script_name` = 'npc_paoka_swiftmountain';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10646 AND `ai_name` = '' AND `script_name` = 'npc_lakota_windsong';
UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 4000032 WHERE `entry` = 6626 AND `ai_name` = '' AND `gossip_menu_id` IN (0, 4000032) AND `script_name` = 'npc_plucky_johnson';

UPDATE `quest_template` SET `StartScript` = 4770 WHERE `entry` = 4770 AND `StartScript` IN (0, 4770);
UPDATE `quest_template` SET `StartScript` = 4904 WHERE `entry` = 4904 AND `StartScript` IN (0, 4904);

DELETE FROM `broadcast_text` WHERE `entry` IN (4000034, 4000035, 4000036, 4000037, 4000038, 4000039, 4000042);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(4000034, 'Let''s go $N. I am ready to reach Whitereach Post.', '', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(4000035, 'Now this looks familiar. If we keep heading east, I think we can... Ahh, Wyvern on the attack!', '', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(4000036, 'Be on guard... Arnak has some strange power over the Grimtotem... they will not be happy to see me escape.', '', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(4000037, 'Look out, the Grimtotem are upon us!', '', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(4000038, 'Here they come.', '', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(4000039, 'More Grimtotems are coming this way!', '', 0, 0, 1, 0, 0, 0, 0, 0, 0),
(4000042, CONCAT('Thanks a bunch... I can find my way back to Whitereach Post from here. Be sure to talk with Motega Firemane', CHAR(59), ' perhaps you can keep him from sending me home.'), '', 0, 0, 1, 0, 0, 0, 0, 0, 0);

DELETE FROM `locales_broadcast_text` WHERE `entry` IN (4000034, 4000035, 4000036, 4000037, 4000038, 4000039, 4000042);
INSERT INTO `locales_broadcast_text`
(`entry`, `male_text_loc1`, `male_text_loc2`, `male_text_loc3`, `male_text_loc4`, `male_text_loc5`, `male_text_loc6`, `male_text_loc7`, `male_text_loc8`)
VALUES
(4000034, NULL, 'Allons-y $N. Je suis prÃªt Ã  rejoindre Blanc-relais.', NULL, '我们去$N吧。我已经准备好到达怀特里奇波斯特了。', NULL, NULL, NULL, NULL),
(4000035, NULL, 'Tout Ã§a me paraÃ®t familier maintenant. Si nous continuons en direction de l''est, je pense que nous pouvons...  Ahh, des Wyvernes nous attaquent !', NULL, '现在这看起来很熟悉。如果我们继续向东前进，我想我们可以……啊，双足飞龙进攻了！', NULL, NULL, NULL, NULL),
(4000036, NULL, NULL, NULL, '保持警惕……阿纳克对恐怖图腾有某种奇怪的力量……他们不会高兴看到我逃跑。', NULL, NULL, NULL, NULL),
(4000037, NULL, NULL, NULL, '小心，恐怖图腾正在向我们袭来！', NULL, NULL, NULL, NULL),
(4000038, NULL, NULL, NULL, '他们来了。', NULL, NULL, NULL, NULL),
(4000039, NULL, NULL, NULL, '更多恐怖图腾正朝这边过来！', NULL, NULL, NULL, NULL),
(4000042, NULL, 'Merci beaucoup... Je peux retrouver le chemin du retour vers Blanc-relais Ã  partir d''ici. Assurez-vous de parler avec Motega Crin-de-feu. Peut-Ãªtre pourrez-vous le persuader de me renvoyer Ã  la maison.', NULL, '非常感谢...我可以从这里找到返回Whitereach Post的路。请务必与 Motega Firemane 交谈；也许你可以阻止他送我回家。', NULL, NULL, NULL, NULL);

DELETE FROM `conditions` WHERE `condition_entry` IN (4000001, 4000002, 4000003, 4000004, 4000005, 4000006, 4000007, 4000008, 4000009, 4000017, 4000018, 4000019, 4000027, 4000028, 4000029, 4000047, 4000048, 4000049, 4000050, 4000051, 4000052, 4000053, 4000054, 4000055, 4000056, 4000057, 4000058, 4000059, 4000077, 4000078, 4000079, 4000080, 4000081, 4000082, 4000083, 4000084, 4000085, 4000086, 4000087, 4000088, 4000089, 4000090, 4000091, 4000092, 4000093, 4000094, 4000095, 4000096, 4000097, 4000098, 4000099);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(4000001, 36, 4000010, 0, 0, 0, 0),
(4000002, 36, 4000020, 0, 0, 0, 0),
(4000003, 25, 0, 100000, 0, 0, 1),
(4000004, 25, 0, 100, 0, 0, 3),
(4000005, 9, 1950, 1, 0, 0, 0),
(4000006, 71, 3, 6626, 0, 0, 3),
(4000007, 9, 5151, 1, 0, 0, 0),
(4000008, 25, 2, 100000, 0, 0, 1),
(4000009, 71, 3, 6626, 0, 0, 2),
(4000017, 25, 4, 100, 4904, 0, 0),
(4000018, 71, 0, 4904, 0, 0, 3),
(4000019, 71, 0, 4770, 0, 0, 3),
(4000027, 71, 2, 1950, 0, 0, 3),
(4000028, 25, 4, 100, 4770, 0, 0),
(4000029, 71, 2, 490400, 0, 0, 2),
(4000047, 9, 4904, 1, 0, 0, 2),
(4000048, 9, 4770, 1, 0, 0, 2),
(4000049, 35, 4000010, 0, 0, 0, 0),
(4000050, 35, 4000020, 0, 0, 0, 0),
(4000051, 71, 3, 4904, 2, 0, 2),
(4000052, 71, 3, 4770, 2, 0, 2),
(4000053, 71, 2, 490401, 1, 0, 2),
(4000054, 71, 2, 477001, 1, 0, 2),
(4000055, 71, 0, 1950, 0, 0, 2),
(4000056, 71, 0, 1950, 0, 0, 3),
(4000057, 71, 1, 6626, 0, 0, 2),
(4000058, 71, 1, 6626, 0, 0, 3),
(4000059, 71, 2, 1950, 0, 0, 2),
(4000077, 71, 2, 490408, 0, 0, 2),
(4000078, 71, 2, 490414, 0, 0, 2),
(4000079, 71, 2, 490421, 0, 0, 2),
(4000080, 71, 2, 490445, 0, 0, 2),
(4000081, 71, 2, 477005, 0, 0, 2),
(4000082, 71, 2, 477015, 0, 0, 2),
(4000083, 71, 2, 477026, 0, 0, 2),
(4000084, -1, 4000007, 230121, 0, 0, 0),
(4000085, -1, 4000006, 4000056, 0, 0, 0),
(4000086, -1, 4000009, 4000058, 0, 0, 0),
(4000087, -1, 1000, 4000004, 4000047, 0, 0),
(4000088, -1, 1000, 4000004, 4000048, 0, 0),
(4000089, -1, 3312, 4000049, 4000001, 0, 0),
(4000090, -1, 3312, 4000050, 4000002, 0, 0),
(4000091, -1, 3314, 230126, 4000001, 0, 0),
(4000092, -1, 3314, 230126, 4000002, 0, 0),
(4000093, -2, 4000089, 4000091, 0, 0, 0),
(4000094, -2, 4000090, 4000092, 0, 0, 0),
(4000095, -1, 4000093, 999, 4000003, 4000018, 0),
(4000096, -1, 4000094, 999, 4000003, 4000019, 0),
(4000097, -1, 4000051, 4000003, 0, 0, 0),
(4000098, -1, 4000052, 4000003, 0, 0, 0),
(4000099, 71, 2, 477000, 0, 0, 2);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230126, 25, 2, 100, 0, 0, 0),
(230130, 25, 1, 0, 0, 0, 0);

DELETE FROM `quest_start_scripts` WHERE `id` IN (4770, 4904);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4904, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the module is loaded: its script runs, these end'),
(4904, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000036, 0, 0, 0, 0, 0, 0, 0, 0, 'the start line to the player (the C++ talks before Start refuses)'),
(4904, 0, 2, 22, 33, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort faction, back at the respawn'),
(4904, 0, 3, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to creatures'),
(4904, 0, 4, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Start refuses in combat'),
(4904, 0, 5, 32, 4000001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Start refuses while it escorts'),
(4904, 0, 6, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait clock cleared'),
(4904, 0, 7, 115, 4000013, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check after 1 s out of a fight (ScriptedEscortAI.cpp:28, :311)'),
(4904, 0, 8, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ended marker cleared'),
(4904, 0, 9, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quests while it walks (Start clears the npc flags)'),
(4904, 0, 10, 61, 4000010, 31536000, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 4000011, 0, 0, 0, 0, 0, 'the escort runs, the player marked, the escort state: fails when the escort dies'),
(4904, 0, 11, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walk'),
(4904, 0, 12, 114, 2, 490400, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first wait: the walk starts at 490400'),
(4904, 0, 13, 115, 4000060, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first wait, 2.5 s out of a fight (ScriptedEscortAI.cpp:30, :248)'),
(4770, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the module is loaded: its script runs, these end'),
(4770, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000034, 0, 0, 0, 0, 0, 0, 0, 0, 'the start line to the player (the C++ talks before Start refuses)'),
(4770, 0, 2, 22, 232, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort faction, back at the respawn'),
(4770, 0, 3, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to creatures'),
(4770, 0, 4, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Start refuses in combat'),
(4770, 0, 5, 32, 4000002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Start refuses while it escorts'),
(4770, 0, 6, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait clock cleared'),
(4770, 0, 7, 115, 4000023, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check after 1 s out of a fight (ScriptedEscortAI.cpp:28, :311)'),
(4770, 0, 8, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ended marker cleared'),
(4770, 0, 9, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quests while it walks (Start clears the npc flags)'),
(4770, 0, 10, 61, 4000020, 31536000, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 4000021, 0, 0, 0, 0, 0, 'the escort runs, the player marked, the escort state: fails when the escort dies'),
(4770, 0, 11, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walk'),
(4770, 0, 12, 114, 2, 477000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first wait: the walk starts at 477000'),
(4770, 0, 13, 115, 4000066, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first wait, 2.5 s out of a fight (ScriptedEscortAI.cpp:30, :248)');

DELETE FROM `creature_ai_events` WHERE `id` IN (4000013, 4000023, 4000041, 4000043, 4000044, 4000060, 4000061, 4000062, 4000063, 4000064, 4000065, 4000066, 4000067, 4000068, 4000069, 4000070, 4000071, 4000072, 4000073, 4000074, 4000075, 4000076);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(4000013, 10646, 4000001, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 4000013, 0, 0, 'Lakota - the lost check, held in a fight and on the way back'),
(4000023, 10427, 4000002, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 4000023, 0, 0, 'Pao''ka - the lost check, held in a fight and on the way back'),
(4000041, 10427, 4000002, 29, 0, 100, 1, 2, 27, 0, 0, 4000041, 0, 0, 'Pao''ka - point 27 reached'),
(4000043, 10646, 4000001, 6, 0, 100, 0, 0, 0, 0, 0, 4000043, 0, 0, 'Lakota - dies while the escort runs'),
(4000044, 10427, 4000002, 6, 0, 100, 0, 0, 0, 0, 0, 4000044, 0, 0, 'Pao''ka - dies while the escort runs'),
(4000060, 10646, 4000001, 1, 0, 100, 2176, 1000, 1000, 1000, 1000, 4000060, 0, 0, 'Lakota - a wait over, held in a fight and on the way back'),
(4000061, 10646, 4000001, 29, 0, 100, 1, 2, 8, 0, 0, 4000061, 0, 0, 'Lakota - point 8 reached'),
(4000062, 10646, 4000001, 29, 0, 100, 1, 2, 14, 0, 0, 4000062, 0, 0, 'Lakota - point 14 reached'),
(4000063, 10646, 4000001, 29, 0, 100, 1, 2, 21, 0, 0, 4000063, 0, 0, 'Lakota - point 21 reached'),
(4000064, 10646, 4000001, 29, 0, 100, 1, 2, 45, 0, 0, 4000064, 0, 0, 'Lakota - point 45 reached'),
(4000065, 10646, 0, 11, 0, 100, 1, 2, 0, 0, 0, 4000065, 0, 0, 'Lakota - respawned'),
(4000066, 10427, 4000002, 1, 0, 100, 2176, 1000, 1000, 1000, 1000, 4000066, 0, 0, 'Pao''ka - a wait over, held in a fight and on the way back'),
(4000067, 10427, 4000002, 29, 0, 100, 1, 2, 5, 0, 0, 4000067, 0, 0, 'Pao''ka - point 5 reached'),
(4000068, 10427, 4000002, 29, 0, 100, 1, 2, 15, 0, 0, 4000068, 0, 0, 'Pao''ka - point 15 reached'),
(4000069, 10427, 4000002, 29, 0, 100, 1, 2, 26, 0, 0, 4000069, 0, 0, 'Pao''ka - point 26 reached'),
(4000070, 10427, 0, 11, 0, 100, 1, 2, 0, 0, 0, 4000070, 0, 0, 'Pao''ka - respawned'),
(4000071, 6626, 4000005, 22, 0, 100, 1, 7, 0, 0, 0, 4000071, 0, 0, 'Plucky - beckoned, 1950 incomplete'),
(4000072, 6626, 4000006, 22, 0, 100, 1, 22, 0, 0, 0, 4000072, 0, 0, 'Plucky - a chicken emote, no gossip'),
(4000073, 6626, 0, 38, 0, 100, 128, 0, 0, 0, 0, 4000073, 0, 0, 'Plucky - 120 s of gossip'),
(4000074, 6626, 4000027, 7, 0, 100, 0, 0, 0, 0, 0, 4000074, 0, 0, 'Plucky - evades'),
(4000075, 6626, 0, 11, 0, 100, 1, 0, 0, 0, 0, 4000075, 0, 0, 'Plucky - spawned'),
(4000076, 4490, 0, 11, 0, 100, 1, 0, 0, 0, 0, 4000076, 0, 0, 'Grenka - spawned');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (4000013, 4000023, 4000041, 4000043, 4000044, 4000060, 4000061, 4000062, 4000063, 4000064, 4000065, 4000066, 4000067, 4000068, 4000069, 4000070, 4000071, 4000072, 4000073, 4000074, 4000075, 4000076);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4000013, 0, 0, 32, 4000018, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort is over (the ended marker): no check'),
(4000013, 0, 1, 62, 4000010, 0, 0, 0, 4000010, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000017, 'the player or every online member of his group lost: fails (ScriptedEscortAI.cpp:313)'),
(4000013, 0, 2, 115, 4000013, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000001, 'the next check in 5 s (ScriptedEscortAI.cpp:323)'),
(4000023, 0, 0, 32, 4000019, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort is over (the ended marker): no check'),
(4000023, 0, 1, 62, 4000020, 0, 0, 0, 4000020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000028, 'the player or every online member of his group lost: fails (ScriptedEscortAI.cpp:313)'),
(4000023, 0, 2, 115, 4000023, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000002, 'the next check in 5 s (ScriptedEscortAI.cpp:323)'),
(4000041, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pao''ka stops at the path end'),
(4000041, 0, 1, 39, 4000022, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the end'),
(4000043, 0, 0, 62, 4000010, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000018, 'its death fails the escort at once (ScriptedEscortAI.cpp:168-176)'),
(4000044, 0, 0, 62, 4000020, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000019, 'its death fails the escort at once (ScriptedEscortAI.cpp:168-176)'),
(4000060, 0, 1, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000077, 'home back at the spawn point'),
(4000060, 0, 2, 60, 2, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000077, 'the wait at point 8 over: walks on to point 9'),
(4000060, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000077, 'the wait clock stopped'),
(4000060, 0, 4, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000078, 'home back at the spawn point'),
(4000060, 0, 5, 60, 2, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000078, 'the wait at point 14 over: walks on to point 15'),
(4000060, 0, 6, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000078, 'the wait clock stopped'),
(4000060, 0, 7, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000079, 'home back at the spawn point'),
(4000060, 0, 8, 60, 2, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000079, 'the wait at point 21 over: walks on to point 22'),
(4000060, 0, 9, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000079, 'the wait clock stopped'),
(4000060, 0, 10, 39, 4000012, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4000080, 'the last wait over: the end'),
(4000060, 0, 11, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000080, 'the wait clock stopped'),
(4000060, 0, 12, 60, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000029, 'the first wait over: the walk from the first point (ScriptedEscortAI.cpp:250)'),
(4000060, 0, 13, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000029, 'the wait marker cleared'),
(4000061, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lakota stops at point 8: idle, the path dropped'),
(4000061, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends back at the point'),
(4000061, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000037, 0, 0, 0, 0, 0, 0, 0, 0, 'the ambush line'),
(4000061, 0, 3, 10, 10758, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4905.479492, -2062.732666, 84.352, 0, 0, 'a Grimtotem Bandit (timed or dead, 20 s)'),
(4000061, 0, 4, 10, 10758, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4915.201172, -2073.52832, 84.733, 0, 0, 'a Grimtotem Bandit (timed or dead, 20 s)'),
(4000061, 0, 5, 114, 2, 490408, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk on at 490408, when the clock runs out'),
(4000061, 0, 6, 115, 4000060, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait, 5001 ms out of a fight (ScriptedEscortAI.cpp:250, :429)'),
(4000062, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lakota stops at point 14: idle, the path dropped'),
(4000062, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends back at the point'),
(4000062, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000038, 0, 0, 0, 0, 0, 0, 0, 0, 'the ambush line'),
(4000062, 0, 3, 10, 10758, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4878.883301, -1986.947876, 91.966, 0, 0, 'a Grimtotem Bandit (timed or dead, 20 s)'),
(4000062, 0, 4, 10, 10758, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4877.503906, -1966.113403, 91.859, 0, 0, 'a Grimtotem Bandit (timed or dead, 20 s)'),
(4000062, 0, 5, 114, 2, 490414, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk on at 490414, when the clock runs out'),
(4000062, 0, 6, 115, 4000060, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait, 5001 ms out of a fight (ScriptedEscortAI.cpp:250, :429)'),
(4000063, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lakota stops at point 21: idle, the path dropped'),
(4000063, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends back at the point'),
(4000063, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000039, 0, 0, 0, 0, 0, 0, 0, 0, 'the ambush line'),
(4000063, 0, 3, 10, 10758, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4767.985352, -1873.169189, 90.192, 0, 0, 'a Grimtotem Bandit (timed or dead, 20 s)'),
(4000063, 0, 4, 10, 10758, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4788.861328, -1888.007813, 89.888, 0, 0, 'a Grimtotem Bandit (timed or dead, 20 s)'),
(4000063, 0, 5, 114, 2, 490421, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk on at 490421, when the clock runs out'),
(4000063, 0, 6, 115, 4000060, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait, 5001 ms out of a fight (ScriptedEscortAI.cpp:250, :429)'),
(4000064, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lakota stops at point 45: idle, the path dropped'),
(4000064, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends back at the point'),
(4000064, 0, 2, 7, 4904, 0, 2, 0, 4000010, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000003, 'the credit to the group (GroupEventHappens)'),
(4000064, 0, 3, 114, 2, 490445, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk on at 490445, when the clock runs out'),
(4000064, 0, 4, 115, 4000060, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait, 5001 ms out of a fight (ScriptedEscortAI.cpp:250, :429)'),
(4000065, 0, 0, 4, 46, 512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'immune to creatures again'),
(4000066, 0, 1, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000081, 'home back at the spawn point'),
(4000066, 0, 2, 60, 2, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000081, 'the wait at point 5 over: walks on to point 6'),
(4000066, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000081, 'the wait clock stopped'),
(4000066, 0, 4, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000082, 'home back at the spawn point'),
(4000066, 0, 5, 60, 2, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000082, 'the wait at point 15 over: walks on to point 16'),
(4000066, 0, 6, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000082, 'the wait clock stopped'),
(4000066, 0, 7, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000083, 'home back at the spawn point'),
(4000066, 0, 8, 60, 2, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000083, 'the wait at point 26 over: walks on to point 27'),
(4000066, 0, 9, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000083, 'the wait clock stopped'),
(4000066, 0, 10, 60, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000099, 'the first wait over: the walk from the first point (ScriptedEscortAI.cpp:250)'),
(4000066, 0, 11, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000099, 'the wait marker cleared'),
(4000067, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pao''ka stops at point 5: idle, the path dropped'),
(4000067, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends back at the point'),
(4000067, 0, 2, 114, 2, 477005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk on at 477005, when the clock runs out'),
(4000067, 0, 3, 115, 4000066, 2501, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait, 2501 ms out of a fight (ScriptedEscortAI.cpp:250, :429)'),
(4000068, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pao''ka stops at point 15: idle, the path dropped'),
(4000068, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends back at the point'),
(4000068, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000035, 0, 0, 0, 0, 0, 0, 0, 0, 'the wyvern line'),
(4000068, 0, 3, 10, 4107, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4990.606, -906.057, -5.343, 0, 0, 'a Highperch Wyvern (timed or dead, 20 s)'),
(4000068, 0, 4, 10, 4107, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4970.241, -927.378, -4.951, 0, 0, 'a Highperch Wyvern (timed or dead, 20 s)'),
(4000068, 0, 5, 10, 4107, 20000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -4985.364, -952.528, -5.199, 0, 0, 'a Highperch Wyvern (timed or dead, 20 s)'),
(4000068, 0, 6, 114, 2, 477015, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk on at 477015, when the clock runs out'),
(4000068, 0, 7, 115, 4000066, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait, 5001 ms out of a fight (ScriptedEscortAI.cpp:250, :429)'),
(4000069, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Pao''ka stops at point 26: idle, the path dropped'),
(4000069, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot: a fight here ends back at the point'),
(4000069, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000042, 0, 0, 0, 0, 0, 0, 0, 0, 'the thanks'),
(4000069, 0, 3, 114, 2, 477026, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the walk on at 477026, when the clock runs out'),
(4000069, 0, 4, 115, 4000066, 10001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait, 10001 ms out of a fight (ScriptedEscortAI.cpp:250, :429)'),
(4000070, 0, 0, 4, 46, 512, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'immune to creatures again'),
(4000071, 0, 0, 115, 4000073, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000085, 'the first gossip since the reset: 120 s'),
(4000071, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'friendly'),
(4000071, 0, 2, 4, 147, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gossip'),
(4000071, 0, 3, 114, 3, 6626, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gossip mirror on'),
(4000071, 0, 4, 15, 9192, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the human form'),
(4000071, 0, 5, 39, 4000030, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4000055, 'the clock ran out before: at once'),
(4000072, 0, 0, 115, 4000073, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000085, 'the first gossip since the reset: 120 s'),
(4000072, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'friendly'),
(4000072, 0, 2, 4, 147, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gossip'),
(4000072, 0, 3, 114, 3, 6626, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gossip mirror on'),
(4000072, 0, 4, 15, 9192, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the human form'),
(4000072, 0, 5, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'waves'),
(4000072, 0, 6, 39, 4000030, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4000055, 'the clock ran out before: at once'),
(4000073, 0, 0, 39, 4000030, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the clock ran out'),
(4000074, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his own faction'),
(4000074, 0, 1, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no gossip'),
(4000074, 0, 2, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gossip mirror off'),
(4000074, 0, 3, 15, 9220, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the chicken form'),
(4000074, 0, 4, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the 120 s clock fresh'),
(4000074, 0, 5, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the evading marker cleared'),
(4000075, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his own faction'),
(4000075, 0, 1, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no gossip'),
(4000075, 0, 2, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the gossip mirror off'),
(4000075, 0, 3, 15, 9220, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the chicken form'),
(4000075, 0, 4, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the 120 s clock fresh'),
(4000075, 0, 5, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the evading marker cleared'),
(4000076, 0, 0, 4, 46, 131586, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'not attackable, pacified, immune to creatures'),
(4000076, 0, 1, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'unseen');

DELETE FROM `generic_scripts` WHERE `id` IN (4000011, 4000012, 4000014, 4000015, 4000016, 4000021, 4000022, 4000024, 4000025, 4000026, 4000030, 4000040, 4000045, 4000046);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4000011, 0, 0, 114, 0, 4904, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ended marker'),
(4000011, 0, 1, 70, 4904, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000003, 'the quest failed for the group'),
(4000011, 0, 2, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait clock cleared'),
(4000011, 0, 3, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'quests again'),
(4000011, 0, 4, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4742.52, -2103, 83.7146, 2.55, 1000, 'if alive, to its spawn spot first, as ResetEscort'),
(4000011, 0, 5, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point'),
(4000011, 0, 6, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'gone if alive, back at the spawn after its respawn time'),
(4000012, 0, 0, 114, 0, 4904, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ended marker: no lost check after it'),
(4000012, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quests again'),
(4000012, 0, 2, 62, 4000010, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000001, 'the escort over'),
(4000012, 0, 3, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait clock cleared'),
(4000012, 0, 4, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point'),
(4000012, 0, 5, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone, back at the spawn after its respawn time'),
(4000021, 0, 0, 114, 0, 4770, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ended marker'),
(4000021, 0, 1, 70, 4770, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000003, 'the quest failed for the group'),
(4000021, 0, 2, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait clock cleared'),
(4000021, 0, 3, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'quests again'),
(4000021, 0, 4, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -5156.69, -1220.49, 48.7887, 2.33874, 1000, 'if alive, to its spawn spot first, as ResetEscort'),
(4000021, 0, 5, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point'),
(4000021, 0, 6, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'gone if alive, back at the spawn after its respawn time'),
(4000022, 0, 0, 114, 0, 4770, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ended marker: no lost check after it'),
(4000022, 0, 1, 7, 4770, 0, 2, 0, 4000020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000003, 'the credit to the group (GroupEventHappens)'),
(4000022, 0, 2, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quests again'),
(4000022, 0, 3, 62, 4000020, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000002, 'the escort over'),
(4000022, 0, 4, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait clock cleared'),
(4000022, 0, 5, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point'),
(4000022, 0, 6, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone, back at the spawn after its respawn time'),
(4000030, 0, 0, 114, 1, 6626, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000009, 'the gossip on and a victim'),
(4000030, 0, 1, 114, 0, 1950, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000057, 'a victim: the clock stays run out'),
(4000030, 0, 2, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000057, 'a victim: no gossip'),
(4000030, 0, 3, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000057, 'the gossip mirror off'),
(4000030, 0, 4, 114, 2, 1950, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000086, 'no victim: he evades'),
(4000030, 0, 5, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000059, 'evades (his evade event stays out)'),
(4000030, 0, 6, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000059, 'his own faction'),
(4000030, 0, 7, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000059, 'no gossip'),
(4000030, 0, 8, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000059, 'the gossip mirror off'),
(4000030, 0, 9, 15, 9220, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 4000059, 'the chicken form'),
(4000030, 0, 10, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000059, 'the 120 s clock fresh'),
(4000030, 0, 11, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the evading marker cleared'),
(4000030, 0, 12, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the victim marker cleared'),
(4000040, 0, 0, 4, 46, 258, 2, 0, 10992, 5, 8, 275, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the living panther within 5 yd of the cage: attackable'),
(4000040, 0, 1, 26, 0, 0, 0, 0, 10992, 5, 8, 275, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the panther attacks the opener'),
(4000045, 5, 0, 10, 4100, 60000, 0, 0, 0, 0, 0, 0, 0, 4000046, -1, 1, -5587.69, -1571.45, 11.21, 6.14, 0, 'a Screeching Harpy (timed or dead, 60 s)'),
(4000045, 20, 0, 10, 4100, 60000, 0, 0, 0, 0, 0, 0, 0, 4000046, -1, 1, -5587.69, -1571.45, 11.21, 6.14, 0, 'a Screeching Harpy (timed or dead, 60 s)'),
(4000045, 20, 1, 10, 4100, 60000, 0, 0, 0, 0, 0, 0, 0, 4000046, -1, 1, -5589.63, -1575.89, 11.75, 6.02, 0, 'a Screeching Harpy (timed or dead, 60 s)'),
(4000045, 35, 0, 10, 4100, 60000, 0, 0, 0, 0, 0, 0, 0, 4000046, -1, 1, -5587.69, -1571.45, 11.21, 6.14, 0, 'a Screeching Harpy (timed or dead, 60 s)'),
(4000045, 35, 1, 4, 46, 131586, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Grenka attackable'),
(4000045, 35, 2, 103, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'seen'),
(4000045, 35, 3, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4000008, 'attacks the player if he lives'),
(4000046, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4000008, 'attacks the player if he lives');

DELETE FROM `gossip_menu` WHERE `entry` IN (4000032, 4000033);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(4000032, 720, 0, 0),
(4000033, 738, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (4000032, 4000033);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(4000032, 0, 0, 'Please tell me the Phrase..', 0, 1, 1, 4000033, 0, 4000031, 0, 0, NULL, 0, 4000005);

DELETE FROM `gossip_scripts` WHERE `id` IN (4000031);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4000031, 0, 0, 7, 1950, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the phrase heard: 1950 explored');

DELETE FROM `event_scripts` WHERE `id` IN (747);
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(747, 0, 0, 10, 4490, 60000, 1, 100, 0, 0, 0, 1, 4, 4000045, -1, 1, -5589.63, -1575.89, 11.75, 6.02, 0, 'Grenka by the foodstuffs, unless a living one is within 100 yd');

DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 176195 AND `script_id` = 4000040;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(176195, 4000040, 4000084, 0, 'Panther Cage - the panther attacks the opener (5151 incomplete)');

DELETE FROM `creature_movement_template` WHERE `entry` IN (10427, 10646);
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(10427, 1, -5185.46, -1185.93, 45.951, 100, 0, 0, 0),
(10427, 2, -5184.88, -1154.21, 45.035, 100, 0, 0, 0),
(10427, 3, -5175.88, -1126.53, 43.701, 100, 0, 0, 0),
(10427, 4, -5138.65, -1111.87, 44.024, 100, 0, 0, 0),
(10427, 5, -5134.73, -1104.8, 47.365, 100, 0, 0, 0),
(10427, 6, -5129.68, -1097.88, 49.449, 100, 2500, 0, 0),
(10427, 7, -5125.3, -1080.57, 47.033, 100, 0, 0, 0),
(10427, 8, -5146.67, -1053.69, 28.415, 100, 0, 0, 0),
(10427, 9, -5147.46, -1027.54, 13.818, 100, 0, 0, 0),
(10427, 10, -5139.24, -1018.89, 8.22, 100, 0, 0, 0),
(10427, 11, -5121.17, -1013.13, -0.619, 100, 0, 0, 0),
(10427, 12, -5091.92, -1014.21, -4.902, 100, 0, 0, 0),
(10427, 13, -5069.24, -994.299, -4.631, 100, 0, 0, 0),
(10427, 14, -5059.98, -944.112, -5.377, 100, 0, 0, 0),
(10427, 15, -5013.55, -906.184, -5.49, 100, 0, 0, 0),
(10427, 16, -4992.46, -920.983, -4.98, 100, 5000, 0, 0),
(10427, 17, -4976.35, -1003, -5.38, 100, 0, 0, 0),
(10427, 18, -4958.48, -1033.19, -5.433, 100, 0, 0, 0),
(10427, 19, -4953.35, -1052.21, -10.836, 100, 0, 0, 0),
(10427, 20, -4937.45, -1056.35, -22.139, 100, 0, 0, 0),
(10427, 21, -4908.46, -1050.43, -33.458, 100, 0, 0, 0),
(10427, 22, -4905.53, -1056.89, -33.722, 100, 0, 0, 0),
(10427, 23, -4920.83, -1073.28, -45.515, 100, 0, 0, 0),
(10427, 24, -4933.37, -1082.7, -50.186, 100, 0, 0, 0),
(10427, 25, -4935.31, -1092.35, -52.785, 100, 0, 0, 0),
(10427, 26, -4929.55, -1101.27, -50.637, 100, 0, 0, 0),
(10427, 27, -4920.68, -1100.03, -51.944, 100, 10000, 0, 0),
(10427, 28, -4920.68, -1100.03, -51.944, 100, 0, 0, 0),
(10646, 1, -4792.4, -2137.78, 82.423, 100, 0, 0, 0),
(10646, 2, -4813.51, -2141.54, 80.774, 100, 0, 0, 0),
(10646, 3, -4828.63, -2154.31, 82.074, 100, 0, 0, 0),
(10646, 4, -4833.77, -2149.18, 81.676, 100, 0, 0, 0),
(10646, 5, -4846.42, -2136.05, 77.871, 100, 0, 0, 0),
(10646, 6, -4865.08, -2116.55, 76.483, 100, 0, 0, 0),
(10646, 7, -4888.43, -2090.73, 80.907, 100, 0, 0, 0),
(10646, 8, -4893.07, -2085.47, 82.094, 100, 0, 0, 0),
(10646, 9, -4907.26, -2074.93, 84.437, 100, 5000, 0, 0),
(10646, 10, -4899.9, -2062.14, 83.78, 100, 0, 0, 0),
(10646, 11, -4897.76, -2056.52, 84.184, 100, 0, 0, 0),
(10646, 12, -4888.33, -2033.18, 83.654, 100, 0, 0, 0),
(10646, 13, -4876.34, -2003.92, 90.887, 100, 0, 0, 0),
(10646, 14, -4872.23, -1994.17, 91.513, 100, 0, 0, 0),
(10646, 15, -4879.57, -1976.99, 92.185, 100, 5000, 0, 0),
(10646, 16, -4879.05, -1964.35, 92.001, 100, 0, 0, 0),
(10646, 17, -4874.72, -1956.94, 90.737, 100, 0, 0, 0),
(10646, 18, -4869.47, -1952.61, 89.206, 100, 0, 0, 0),
(10646, 19, -4842.47, -1929, 84.147, 100, 0, 0, 0),
(10646, 20, -4804.44, -1897.3, 89.362, 100, 0, 0, 0),
(10646, 21, -4798.07, -1892.38, 89.368, 100, 0, 0, 0),
(10646, 22, -4779.45, -1882.76, 90.169, 100, 5000, 0, 0),
(10646, 23, -4762.08, -1866.53, 89.481, 100, 0, 0, 0),
(10646, 24, -4766.27, -1861.87, 87.847, 100, 0, 0, 0),
(10646, 25, -4782.93, -1852.17, 78.354, 100, 0, 0, 0),
(10646, 26, -4793.61, -1850.96, 77.658, 100, 0, 0, 0),
(10646, 27, -4803.32, -1855.1, 78.958, 100, 0, 0, 0),
(10646, 28, -4807.97, -1854.5, 77.743, 100, 0, 0, 0),
(10646, 29, -4837.21, -1848.49, 64.488, 100, 0, 0, 0),
(10646, 30, -4884.62, -1840.4, 56.219, 100, 0, 0, 0),
(10646, 31, -4889.71, -1839.62, 54.417, 100, 0, 0, 0),
(10646, 32, -4893.9, -1843.69, 53.012, 100, 0, 0, 0),
(10646, 33, -4903.14, -1872.38, 32.266, 100, 0, 0, 0),
(10646, 34, -4910.94, -1879.86, 29.94, 100, 0, 0, 0),
(10646, 35, -4920.05, -1880.94, 30.597, 100, 0, 0, 0),
(10646, 36, -4924.46, -1881.45, 29.292, 100, 0, 0, 0),
(10646, 37, -4966.12, -1886.03, 10.977, 100, 0, 0, 0),
(10646, 38, -4999.37, -1890.85, 4.43, 100, 0, 0, 0),
(10646, 39, -5007.27, -1891.67, 2.771, 100, 0, 0, 0),
(10646, 40, -5013.33, -1879.59, -1.947, 100, 0, 0, 0),
(10646, 41, -5023.33, -1855.96, -17.103, 100, 0, 0, 0),
(10646, 42, -5038.51, -1825.99, -35.821, 100, 0, 0, 0),
(10646, 43, -5048.73, -1809.8, -46.457, 100, 0, 0, 0),
(10646, 44, -5053.19, -1791.68, -57.186, 100, 0, 0, 0),
(10646, 45, -5062.09, -1794.4, -56.515, 100, 0, 0, 0),
(10646, 46, -5052.66, -1797.04, -54.734, 100, 5000, 0, 0);
