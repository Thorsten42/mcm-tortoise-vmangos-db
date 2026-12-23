-- Ironforge: the scripts of mod-zone-ironforge as rows -- King Magni Bronzebeard's 2784 fight, his line at the turn-in
-- of 40489, and the texts of Myolor Sunderfury 11145 (Ironforge) and Krathok Moltenfist 11176 (Orgrimmar). From
-- fork/1181dev fb1d9ca3f.
--
-- The C++ keeps its script names (boss_magni_bronzebeard, npc_blacksmithing_specialisations): mod-zone-ironforge is the
-- switch, read once as the world starts (mod_zone_ironforge_loader.cpp:15). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45) and the blacksmiths' hello returns true (ironforge.cpp:262), so neither Magni's rules nor the
-- two menus are ever read. Magni's reward hook returns false (ironforge.cpp:109), so the core runs the quest's end script
-- after it (Player.cpp:15320): its first step ends it while a script holds his name. Nothing here touches script_name.
--
-- The C++ (ironforge.cpp:99-262):
--   Magni: Storm Bolt at 10 s on a random attacker but his victim, then at once on his victim, the pair again 10 s after
--   the second. Knock Away at 20 s (then 20 s), Avatar at 25 s (then 25 s), Thunder Clap at 15 s (then 15 s), Charge at his
--   victim at 10 s (then 5 s), each timer kept expired until its cast succeeds. The first killing blow leaves him at 1 health
--   and he casts Lay on Hands on himself.
--   the turn-in of 40489: Magni says broadcast text 66155 and talks.
--   the blacksmiths: their quests and text 3937 (Myolor) or 3953 (Krathok), and the Blacksmithing specialisation switch.
-- As rows:
--   events 5200001-5200007 on 2784 (ai_name EventAI, which the line already gives him with his Knock Away rule 9026001):
--   precise in-combat timers in the C++ order, each retried at once while its cast fails (check result, abort steps).
--   5200002, one-shot at 10 s, casts on a random attacker but the victim. 5200001, a one-shot timer chained after 5200002, casts
--   on the victim and then sets 5200002 to 10 s. 5200001 has the lower id, so it is tried first on every update, as the C++.
--   5200007: DAMAGE_TAKEN 37 at the killing blow, clamp (1 health), his own hits counted, once per fight: Lay on Hands.
--   quest_end_scripts 40489: TERMINATE_CONDITION 32 on 230121 (over when false), TALK 66155, EMOTE 1. 40489 gets
--   CompleteScript 40489.
--   gossip menus 5200020 (text 3937) and 5200021 (text 3953), the two blacksmiths' gossip_menu_id, each with the C++
--   hello's two options: to armorsmith under condition 5200037, to weaponsmith under 5200038 (a quest of the old
--   specialisation rewarded, Blacksmithing 225 with the temporary bonus, the old specialisation known, the new one not;
--   the spell tests are the base dump's conditions 1352-1355). They run gossip_scripts 5200050 or 5200051: RESET_SKILL
--   184 (the skill dropped, back in 1 s with its four ranks and the item recipes), RESET_QUEST 185 of the old
--   specialisation's two quests, CLOSE_GOSSIP 187.
-- Known differences from the C++ are in the README.
--
-- Ids: 5200001-5200099: free in the line's sql/, modules/ and src/. The end script's id is the quest's own entry 40489, as the
-- core's boot check of quest_end_scripts ids wants (ScriptMgr.cpp:3550-3551): no row of the line holds it.
-- Load: run into the world database, then restart the world server (the templates, the quests, the menus and the rule
-- tables are read at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted
-- before it is inserted, so it is safe to run twice. ironforge_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2784 AND `ai_name` = '' AND `script_name` = 'boss_magni_bronzebeard';
UPDATE `creature_template` SET `gossip_menu_id` = 5200020 WHERE `entry` = 11145 AND `gossip_menu_id` IN (0, 5200020) AND `script_name` = 'npc_blacksmithing_specialisations';
UPDATE `creature_template` SET `gossip_menu_id` = 5200021 WHERE `entry` = 11176 AND `gossip_menu_id` IN (0, 5200021) AND `script_name` = 'npc_blacksmithing_specialisations';

INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3);

DELETE FROM `conditions` WHERE `condition_entry` IN (5200030, 5200031, 5200032, 5200033, 5200034, 5200035, 5200036, 5200037, 5200038);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5200030, 8, 5284, 0, 0, 0, 0),
(5200031, 8, 5302, 0, 0, 0, 0),
(5200032, 8, 5283, 0, 0, 0, 0),
(5200033, 8, 5301, 0, 0, 0, 0),
(5200034, 7, 164, 225, 1, 0, 0),
(5200035, -2, 5200030, 5200031, 0, 0, 0),
(5200036, -2, 5200032, 5200033, 0, 0, 0),
(5200037, -1, 5200035, 5200034, 1352, 1355, 0),
(5200038, -1, 5200036, 5200034, 1354, 1353, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (5200001, 5200002, 5200003, 5200004, 5200005, 5200006, 5200007);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5200001, 2784, 0, 0, 0, 100, 136, 0, 0, 5200002, 0, 5200001, 0, 0, 'King Magni Bronzebeard - the second Storm Bolt, right after the first, until it is cast'),
(5200002, 2784, 0, 0, 0, 100, 136, 10000, 10000, 0, 0, 5200002, 0, 0, 'King Magni Bronzebeard - the first Storm Bolt at 10 s, until it is cast'),
(5200003, 2784, 0, 0, 0, 100, 137, 20000, 20000, 20000, 20000, 5200003, 0, 0, 'King Magni Bronzebeard - Knock Away at 20 s, then 20 s after each cast'),
(5200004, 2784, 0, 0, 0, 100, 137, 25000, 25000, 25000, 25000, 5200004, 0, 0, 'King Magni Bronzebeard - Avatar at 25 s, then 25 s after each cast'),
(5200005, 2784, 0, 0, 0, 100, 137, 15000, 15000, 15000, 15000, 5200005, 0, 0, 'King Magni Bronzebeard - Thunder Clap at 15 s, then 15 s after each cast'),
(5200006, 2784, 0, 0, 0, 100, 137, 10000, 10000, 5000, 5000, 5200006, 0, 0, 'King Magni Bronzebeard - Charge at 10 s, then 5 s after each cast'),
(5200007, 2784, 0, 37, 0, 100, 0, 0, 257, 0, 0, 5200007, 0, 0, 'King Magni Bronzebeard - the first killing blow left at 1 health, Lay on Hands');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5200001, 5200002, 5200003, 5200004, 5200005, 5200006, 5200007);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5200001, 0, 0, 15, 20685, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - Storm Bolt on his victim (ironforge.cpp:157)'),
(5200001, 0, 1, 115, 5200002, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - the next Storm Bolt pair in 10 s (ironforge.cpp:160)'),
(5200002, 0, 0, 15, 20685, 0, 0, 0, 0, 0, 5, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - Storm Bolt on a random attacker but his victim (ironforge.cpp:163-168)'),
(5200003, 0, 0, 15, 20686, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - Knock Away (ironforge.cpp:177)'),
(5200004, 0, 0, 15, 19135, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - Avatar on himself (ironforge.cpp:185)'),
(5200005, 0, 0, 15, 23931, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - Thunder Clap (ironforge.cpp:193)'),
(5200006, 0, 0, 15, 22911, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - Charge at his victim (ironforge.cpp:201)'),
(5200007, 0, 0, 15, 17233, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - Lay on Hands on himself at the killing blow (ironforge.cpp:135)');

DELETE FROM `quest_end_scripts` WHERE `id` = 40489;
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(40489, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - over at once while a script holds his name (the module loaded: its reward hook says it)'),
(40489, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66155, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - says his thanks for Assaulting Hateforge (ironforge.cpp:105)'),
(40489, 0, 2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'King Magni Bronzebeard - talks (ironforge.cpp:106)');

UPDATE `quest_template` SET `CompleteScript` = 40489 WHERE `entry` = 40489 AND `CompleteScript` IN (0, 40489);

DELETE FROM `gossip_menu` WHERE `entry` IN (5200020, 5200021);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(5200020, 3937, 0, 0),
(5200021, 3953, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5200020, 5200021);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(5200020, 0, 7, 'I wish to become an armorsmith.', 0, 1, 1, 0, 0, 5200050, 0, 0, '', 0, 5200037),
(5200020, 1, 7, 'I wish to become an weaponsmith.', 0, 1, 1, 0, 0, 5200051, 0, 0, '', 0, 5200038),
(5200021, 0, 7, 'I wish to become an armorsmith.', 0, 1, 1, 0, 0, 5200050, 0, 0, '', 0, 5200037),
(5200021, 1, 7, 'I wish to become an weaponsmith.', 0, 1, 1, 0, 0, 5200051, 0, 0, '', 0, 5200038);

DELETE FROM `gossip_scripts` WHERE `id` IN (5200050, 5200051);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5200050, 0, 0, 184, 164, 3, 1000, 0, 0, 0, 0, 0, 2018, 3100, 3538, 9785, 0, 0, 0, 0, 0, 'Blacksmithing dropped, back in 1 s with its four ranks and the item recipes (ironforge.cpp:307-321)'),
(5200050, 0, 1, 185, 5284, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quest 5284 undone (ironforge.cpp:310)'),
(5200050, 0, 2, 185, 5302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quest 5302 undone (ironforge.cpp:311)'),
(5200050, 0, 3, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the window closed (ironforge.cpp:345)'),
(5200051, 0, 0, 184, 164, 3, 1000, 0, 0, 0, 0, 0, 2018, 3100, 3538, 9785, 0, 0, 0, 0, 0, 'Blacksmithing dropped, back in 1 s with its four ranks and the item recipes (ironforge.cpp:328-342)'),
(5200051, 0, 1, 185, 5283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quest 5283 undone (ironforge.cpp:331)'),
(5200051, 0, 2, 185, 5301, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quest 5301 undone (ironforge.cpp:332)'),
(5200051, 0, 3, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the window closed (ironforge.cpp:345)');
