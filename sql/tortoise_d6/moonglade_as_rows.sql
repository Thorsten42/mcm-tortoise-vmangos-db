-- Moonglade (map 1): the scripts of mod-zone-moonglade as rows -- the Great Bear Spirit (5929, 5930), Keeper Remulos
-- (the 41342 reward yell, Waking Legends 8447, The Nightmare Manifests 8736) and Eranikus. From the module at 8382bc693 (its
-- parent on fork/1181dev).
--
-- The C++ keeps its script names (npc_great_bear_spirit, npc_keeper_remulos, boss_eranikus): mod-zone-moonglade is the
-- switch. Loaded, a script found by name comes first, so the ai_name, the gossip menu and the creature_ai_* rows of the
-- three are never read, and the quest scripts, run after the module's hooks, begin with the script-loaded test (230121)
-- and step out. Tyrande 15633 and the priestesses 15634 walk their paths only when the rows summon them. Not loaded, the
-- units run EventAI and the rows run. Nothing here touches script_name or script_waypoint.
--
-- The C++ (moonglade.cpp): the bear's four pages give 5929 or 5930. At the reward of 41342 Remulos yells to the player.
-- At the accept of 8447 he walks to the lake, Malfurion comes, the dialog runs in its order and he walks home, the quest
-- to the group, failed when the player and his group are lost out of a fight. At the accept of 8736 he walks his 33
-- points with his lines, conjures Eranikus, ten shade waves come with the defenders, Eranikus lands and fights, Tyrande
-- and seven priestesses come at his health steps, and below 20 % he is redeemed and the quest goes to every living player
-- within 200 yd, then the outro. Eranikus evading above 20 % fails 8736, his death gives the credit as the 20 % step.
-- Remulos dead fails the quest for the group. Known differences from the C++ are in the README.
--
-- Ids: 5501201-5501299 (map events 5501227 and 5501247, menus 5501222-5501226): free in the line's sql/, modules/ and src/. The quest
-- scripts under the quests' own numbers (8447, 8736, 41342), the paths under 11832, 15633 and 15634.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at
-- start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. moonglade_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11832 AND `ai_name` = '' AND `script_name` = 'npc_keeper_remulos';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15491 AND `ai_name` = '' AND `script_name` = 'boss_eranikus';
UPDATE `creature_template` SET `gossip_menu_id` = 5501222 WHERE `entry` = 11956 AND `gossip_menu_id` IN (0, 5501222) AND `script_name` = 'npc_great_bear_spirit';

UPDATE `quest_template` SET `StartScript` = 8736 WHERE `entry` = 8736 AND `StartScript` IN (0, 8736);
UPDATE `quest_template` SET `CompleteScript` = 41342 WHERE `entry` = 41342 AND `CompleteScript` IN (0, 41342);

DELETE FROM `conditions` WHERE `condition_entry` IN (5501201, 5501202, 5501203, 5501204, 5501205, 5501206, 5501207, 5501208, 5501209, 5501210, 5501211, 5501212, 5501213, 5501215, 5501217, 5501218, 5501219, 5501220, 5501221, 5501298);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5501201, 36, 5501227, 0, 0, 0, 0),
(5501202, 36, 5501247, 0, 0, 0, 0),
(5501203, 9, 5929, 1, 0, 0, 0),
(5501204, 9, 5930, 1, 0, 0, 0),
(5501205, -2, 5501203, 5501204, 0, 0, 0),
(5501206, -2, 5501203, 5501204, 0, 0, 1),
(5501207, 9, 8447, 1, 0, 0, 0),
(5501208, 25, 4, 100, 8447, 0, 0),
(5501209, 41, 20, 1, 3, 0, 0),
(5501210, 41, 20, 1, 1, 0, 2),
(5501211, 41, 20, 2, 3, 0, 2),
(5501212, 71, 0, 551201, 0, 0, 0),
(5501213, 71, 0, 551202, 0, 0, 0),
(5501215, 71, 1, 10, 0, 0, 3),
(5501217, -2, 5501201, 5501202, 0, 0, 0),
(5501218, 9, 8736, 1, 0, 0, 0),
(5501219, 25, 0, 200, 0, 0, 1),
(5501220, 71, 1, 1, 1, 0, 6),
(5501221, -1, 5501218, 5501219, 5501220, 0, 0),
(5501298, 71, 0, 551203, 0, 0, 3);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(999, 43, 0, 0, 0, 0, 3),
(1000, 46, 0, 0, 0, 0, 2),
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(533397, 71, 1, 10, 0, 0, 0),
(4276001, 71, 1, 1, 1, 0, 2);

DELETE FROM `gossip_menu` WHERE `entry` IN (5501222, 5501223, 5501224, 5501225, 5501226);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(5501222, 4719, 0, 5501205),
(5501222, 4718, 0, 5501206),
(5501223, 4721, 0, 0),
(5501224, 4733, 0, 0),
(5501225, 4734, 0, 0),
(5501226, 4735, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5501222, 5501223, 5501224, 5501225, 5501226);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(5501222, 0, 0, 'What do you represent, spirit?', 7439, 1, 1, 5501223, 0, 0, 0, 0, NULL, 0, 5501205),
(5501222, 1, 0, 'GOSSIP_OPTION_QUESTGIVER', 0, 2, 2, 0, 0, 0, 0, 0, NULL, 0, 5501206),
(5501223, 0, 0, 'I seek to understand the importance of strength of the body.', 7442, 1, 1, 5501224, 0, 0, 0, 0, NULL, 0, 0),
(5501224, 0, 0, 'I seek to understand the importance of strength of the heart.', 7444, 1, 1, 5501225, 0, 0, 0, 0, NULL, 0, 0),
(5501225, 0, 0, 'I have heard your words, Great Bear Spirit, and I understand. I now seek your blessings to fully learn the way of the Claw.', 7446, 1, 1, 5501226, 0, 5501226, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_scripts` WHERE `id` IN (5501226);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5501226, 0, 0, 7, 5929, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501203, 'the Great Bear Spirit - 5929 done (moonglade.cpp:83)'),
(5501226, 0, 1, 7, 5930, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501204, 'the Great Bear Spirit - 5930 done (moonglade.cpp:85)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (8447, 8736);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(8736, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - the module loaded: its accept hook did it'),
(8736, 0, 1, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - quest giver off at the accept, the start taken or not (moonglade.cpp:1050)'),
(8736, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - in a fight: no start (ScriptedEscortAI Start)'),
(8736, 0, 3, 32, 5501217, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - an event on: no second (moonglade.cpp:1054)'),
(8736, 0, 4, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - no npc flags while escorting (ScriptedEscortAI Start)'),
(8736, 0, 5, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - no wave yet (moonglade.cpp:282)'),
(8736, 0, 6, 61, 5501227, 4294967295, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 5501227, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - the escort, failed at his death only (moonglade.cpp:1060)'),
(8736, 0, 7, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - walk (moonglade.cpp:1055)'),
(8736, 0, 8, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8736 - his 33 points after 2.5 s'),
(8447, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - the module loaded: its accept hook did it'),
(8447, 0, 1, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - quest giver off at the accept, the start taken or not (moonglade.cpp:1050)'),
(8447, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - in a fight: no start (ScriptedEscortAI Start)'),
(8447, 0, 3, 32, 5501217, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - an event on: no second (moonglade.cpp:1054)'),
(8447, 0, 4, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - no npc flags while escorting (ScriptedEscortAI Start)'),
(8447, 0, 5, 61, 5501247, 4294967295, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 5501247, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - the walk, failed at his death or the loss of the player'),
(8447, 0, 6, 115, 5501272, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - the player check, first at 1 s (ScriptedEscortAI)'),
(8447, 0, 7, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - walk (moonglade.cpp:1055)'),
(8447, 0, 8, 39, 5501248, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos 8447 - the walk with Malfurion');

DELETE FROM `quest_end_scripts` WHERE `id` IN (41342);
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(41342, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the module loaded: its reward hook did it'),
(41342, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 30226, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the White Stag yell naming the player (moonglade.cpp:1521)'),
(41342, 0, 2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - talk (moonglade.cpp:1522)');

DELETE FROM `creature_ai_events` WHERE `id` IN (5501250, 5501251, 5501252, 5501253, 5501254, 5501255, 5501256, 5501257, 5501258, 5501259, 5501260, 5501261, 5501262, 5501263, 5501264, 5501265, 5501266, 5501267, 5501268, 5501269, 5501270, 5501271, 5501272, 5501299, 5501273, 5501274, 5501275, 5501276, 5501277, 5501278, 5501279, 5501280, 5501281, 5501282, 5501283, 5501284, 5501285, 5501286, 5501287, 5501288, 5501289, 5501290, 5501291);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5501250, 11832, 5501201, 29, 0, 100, 1, 2, 0, 0, 0, 5501250, 0, 0, 'Keeper Remulos - point 0 of the 8736 escort'),
(5501251, 11832, 5501201, 29, 0, 100, 1, 2, 1, 0, 0, 5501251, 0, 0, 'Keeper Remulos - point 1 of the 8736 escort'),
(5501252, 11832, 5501201, 29, 0, 100, 1, 2, 13, 0, 0, 5501252, 0, 0, 'Keeper Remulos - point 13 of the 8736 escort'),
(5501253, 11832, 5501201, 29, 0, 100, 1, 2, 14, 0, 0, 5501253, 0, 0, 'Keeper Remulos - point 14 of the 8736 escort'),
(5501254, 11832, 5501201, 29, 0, 100, 1, 2, 15, 0, 0, 5501254, 0, 0, 'Keeper Remulos - point 15 of the 8736 escort'),
(5501255, 11832, 5501201, 29, 0, 100, 1, 2, 16, 0, 0, 5501255, 0, 0, 'Keeper Remulos - point 16 of the 8736 escort'),
(5501256, 11832, 5501201, 29, 0, 100, 1, 2, 17, 0, 0, 5501256, 0, 0, 'Keeper Remulos - point 17 of the 8736 escort'),
(5501257, 11832, 5501201, 29, 0, 100, 1, 2, 18, 0, 0, 5501257, 0, 0, 'Keeper Remulos - point 18 of the 8736 escort'),
(5501258, 11832, 5501201, 29, 0, 100, 1, 2, 19, 0, 0, 5501258, 0, 0, 'Keeper Remulos - point 19 of the 8736 escort'),
(5501259, 11832, 5501201, 29, 0, 100, 1, 2, 20, 0, 0, 5501259, 0, 0, 'Keeper Remulos - point 20 of the 8736 escort'),
(5501260, 11832, 5501201, 29, 0, 100, 1, 2, 21, 0, 0, 5501260, 0, 0, 'Keeper Remulos - point 21 of the 8736 escort'),
(5501261, 11832, 5501201, 29, 0, 100, 1, 2, 22, 0, 0, 5501261, 0, 0, 'Keeper Remulos - point 22 of the 8736 escort'),
(5501262, 11832, 5501201, 29, 0, 100, 1, 2, 23, 0, 0, 5501262, 0, 0, 'Keeper Remulos - point 23 of the 8736 escort'),
(5501263, 11832, 5501201, 29, 0, 100, 1, 2, 24, 0, 0, 5501263, 0, 0, 'Keeper Remulos - point 24 of the 8736 escort'),
(5501264, 11832, 5501201, 29, 0, 100, 1, 2, 28, 0, 0, 5501264, 0, 0, 'Keeper Remulos - point 28 of the 8736 escort'),
(5501265, 11832, 5501201, 29, 0, 100, 1, 2, 29, 0, 0, 5501265, 0, 0, 'Keeper Remulos - point 29 of the 8736 escort'),
(5501266, 11832, 5501201, 29, 0, 100, 1, 2, 30, 0, 0, 5501266, 0, 0, 'Keeper Remulos - point 30 of the 8736 escort'),
(5501267, 11832, 5501201, 0, 0, 100, 131, 10000, 10000, 10000, 10000, 5501267, 5501292, 5501293, 'Keeper Remulos - a heal every 10 s in a fight of the 8736 escort'),
(5501268, 11832, 5501201, 0, 0, 100, 137, 25000, 25000, 20000, 20000, 5501268, 0, 0, 'Keeper Remulos - Starfire in a fight of the 8736 escort'),
(5501269, 11832, 5501201, 7, 0, 100, 1024, 0, 0, 0, 0, 5501269, 0, 0, 'Keeper Remulos - an evade during the 8736 escort'),
(5501270, 11832, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5501270, 0, 0, 'Keeper Remulos - the zone test armed at his spawn'),
(5501271, 11832, 70, 38, 0, 100, 129, 0, 0, 1000, 1000, 5501271, 0, 0, 'Keeper Remulos - out of Moonglade, every 1 s'),
(5501272, 11832, 5501202, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 5501272, 0, 0, 'Keeper Remulos - the 8447 player check, out of a fight'),
(5501299, 11832, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5501299, 0, 0, 'Keeper Remulos - aggro'),
(5501273, 15491, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5501273, 0, 0, 'Eranikus - at his summon'),
(5501274, 15491, 0, 29, 0, 100, 1, 8, 0, 0, 0, 5501274, 0, 0, 'Eranikus - at his flight spot'),
(5501275, 15491, 0, 29, 0, 100, 1, 8, 1, 0, 0, 5501275, 0, 0, 'Eranikus - landed'),
(5501276, 15491, 0, 29, 0, 100, 1, 8, 2, 0, 0, 5501276, 0, 0, 'Eranikus - before Tyrande'),
(5501277, 15491, 0, 0, 0, 100, 137, 10000, 10000, 15000, 15000, 5501277, 0, 0, 'Eranikus - Acid Breath'),
(5501278, 15491, 0, 0, 0, 100, 137, 3000, 3000, 30000, 30000, 5501278, 0, 0, 'Eranikus - Noxious Breath'),
(5501279, 15491, 0, 0, 0, 100, 137, 5000, 5000, 25000, 25000, 5501279, 0, 0, 'Eranikus - Shadow Bolt Volley'),
(5501280, 15491, 0, 5, 0, 100, 1, 0, 0, 1, 0, 5501280, 0, 0, 'Eranikus - a player killed'),
(5501281, 15491, 0, 2, 0, 100, 0, 84, 0, 0, 0, 5501281, 0, 0, 'Eranikus - below 85 %'),
(5501282, 15491, 0, 2, 0, 100, 0, 82, 0, 0, 0, 5501282, 0, 0, 'Eranikus - below 83 %'),
(5501283, 15491, 0, 2, 0, 100, 0, 74, 0, 0, 0, 5501283, 0, 0, 'Eranikus - below 75 %'),
(5501284, 15491, 0, 2, 0, 100, 0, 34, 0, 0, 0, 5501284, 0, 0, 'Eranikus - below 35 %'),
(5501285, 15491, 0, 2, 0, 100, 0, 30, 0, 0, 0, 5501285, 0, 0, 'Eranikus - below 31 %'),
(5501286, 15491, 0, 2, 0, 100, 0, 26, 0, 0, 0, 5501286, 0, 0, 'Eranikus - below 27 %'),
(5501287, 15491, 0, 2, 0, 100, 0, 24, 0, 0, 0, 5501287, 0, 0, 'Eranikus - below 25 %'),
(5501288, 15491, 0, 2, 0, 100, 0, 19, 0, 0, 0, 5501288, 0, 0, 'Eranikus - below 20 %'),
(5501289, 15491, 5501211, 7, 0, 100, 1024, 0, 0, 0, 0, 5501289, 0, 0, 'Eranikus - an evade below 20 %: the redemption'),
(5501290, 15491, 5501210, 7, 0, 100, 1024, 0, 0, 0, 0, 5501290, 0, 0, 'Eranikus - an evade at 20 % or more: the event lost'),
(5501291, 15491, 5501298, 6, 0, 100, 0, 0, 0, 0, 0, 5501291, 0, 0, 'Eranikus - death before the redemption');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5501250, 5501251, 5501252, 5501253, 5501254, 5501255, 5501256, 5501257, 5501258, 5501259, 5501260, 5501261, 5501262, 5501263, 5501264, 5501265, 5501266, 5501267, 5501268, 5501269, 5501270, 5501271, 5501272, 5501273, 5501274, 5501275, 5501276, 5501277, 5501278, 5501279, 5501280, 5501281, 5501282, 5501283, 5501284, 5501285, 5501286, 5501287, 5501288, 5501289, 5501290, 5501291, 5501292, 5501293, 5501299);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5501250, 0, 0, 0, 0, 0, 0, 0, 5501227, 0, 21, 16, 11282, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 0, 11282 to the player (moonglade.cpp:447)'),
(5501250, 0, 1, 108, 0, 220, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 0, walk speed 2.2 (moonglade.cpp:448)'),
(5501250, 0, 2, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 0, walk (moonglade.cpp:449)'),
(5501251, 0, 0, 22, 1254, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 1, faction 1254 (moonglade.cpp:452)'),
(5501251, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11283, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 1, 11283 (moonglade.cpp:454)'),
(5501252, 0, 0, 0, 0, 0, 0, 0, 5501227, 0, 21, 16, 11290, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 13, 11290 to the player (moonglade.cpp:458)'),
(5501253, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11291, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 14, 11291 (moonglade.cpp:461)'),
(5501254, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11292, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 15, 11292 (moonglade.cpp:464)'),
(5501255, 0, 0, 15, 25813, 16384, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 16, Conjure Rift: Eranikus (moonglade.cpp:468)'),
(5501256, 0, 0, 0, 0, 0, 0, 0, 15491, 300, 8, 18, 11030, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - point 17, 11030 (moonglade.cpp:475)'),
(5501257, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11293, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 18, 11293 (moonglade.cpp:479)'),
(5501258, 0, 0, 0, 0, 0, 0, 0, 15491, 300, 8, 18, 11296, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - point 19, 11296 (moonglade.cpp:483)'),
(5501259, 0, 0, 0, 0, 0, 0, 0, 15491, 300, 8, 18, 11294, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - point 20, 11294 (moonglade.cpp:487)'),
(5501260, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11295, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 21, 11295 (moonglade.cpp:490)'),
(5501261, 0, 0, 0, 0, 0, 0, 0, 15491, 300, 8, 18, 11297, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - point 22, 11297 (moonglade.cpp:494)'),
(5501262, 0, 0, 0, 0, 0, 0, 0, 15491, 300, 8, 18, 11298, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - point 23, 11298 (moonglade.cpp:498)'),
(5501263, 0, 0, 0, 0, 0, 0, 0, 5501227, 0, 21, 16, 11300, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 24, 11300 to the player (moonglade.cpp:502)'),
(5501263, 0, 1, 3, 0, 0, 0, 2, 15491, 300, 8, 18, 0, 0, 0, 0, 7929.86, -2574.88, 505.35, 0, 0, 'Eranikus - point 24, his flight to the second spot (moonglade.cpp:504)'),
(5501264, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11301, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 28, 11301 (moonglade.cpp:507)'),
(5501264, 0, 1, 35, 0, 0, 0, 0, 15491, 300, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 28, he faces Eranikus (moonglade.cpp:511)'),
(5501264, 0, 2, 35, 0, 0, 0, 0, 15491, 300, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - point 28, he faces Remulos'),
(5501265, 0, 0, 0, 0, 0, 0, 0, 15491, 300, 8, 18, 11299, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - point 29, 11299 (moonglade.cpp:516)'),
(5501266, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11302, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 30, 11302 (moonglade.cpp:519)'),
(5501266, 0, 1, 35, 0, 0, 0, 0, 15491, 300, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 30, he faces Eranikus'),
(5501266, 0, 2, 39, 5501228, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - point 30, the first wave in 5 s (moonglade.cpp:521)'),
(5501267, 0, 0, 15, 23381, 16384, 0, 0, 100, 100, 15, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 23381 on the friend missing the most health within 100 yd (moonglade.cpp:706)'),
(5501292, 0, 0, 15, 20664, 16384, 0, 0, 100, 100, 15, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 20664 on the friend missing the most health within 100 yd (moonglade.cpp:709)'),
(5501293, 0, 0, 15, 20665, 16384, 0, 0, 100, 100, 15, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 20665 on the friend missing the most health within 100 yd (moonglade.cpp:712)'),
(5501268, 0, 0, 15, 21668, 16384, 0, 0, 0, 0, 4, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - Starfire on a random attacker (moonglade.cpp:725)'),
(5501269, 0, 0, 20, 14, 0, 0, 0, 5501227, 0, 21, 16, 0, 0, 0, 0, 2, 0, 0, 1.5707963, 5501221, 'Keeper Remulos - after a fight he follows his player within 200 yd with 8736 (moonglade.cpp:317)'),
(5501270, 0, 0, 115, 5501271, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the zone test armed'),
(5501271, 0, 0, 48, 0, 0, 0, 2, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - out of Moonglade he dies (moonglade.cpp:549)'),
(5501272, 0, 0, 62, 5501247, 0, 0, 0, 5501247, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5501208, 'Keeper Remulos - 8447, the player and his group lost: the walk fails (ScriptedEscortAI)'),
(5501272, 0, 1, 115, 5501272, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501202, 'Keeper Remulos - 8447, the next check in 5 s'),
(5501299, 0, 0, 32, 5501201, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - his melee only in the 8736 escort (moonglade.cpp:732)'),
(5501299, 0, 1, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - no melee out of the 8736 escort'),
(5501273, 0, 0, 74, 17131, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - hover (moonglade.cpp:330)'),
(5501273, 0, 1, 77, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - flying (moonglade.cpp:331)'),
(5501273, 0, 2, 4, 46, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - not attackable (moonglade.cpp:333)'),
(5501273, 0, 3, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - no combat movement (moonglade.cpp:1138)'),
(5501274, 0, 0, 35, 0, 0, 0, 0, 11832, 200, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - at his flight spot he faces Remulos (moonglade.cpp:370)'),
(5501275, 0, 0, 77, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - landed (moonglade.cpp:374)'),
(5501275, 0, 1, 1, 293, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the land emote (moonglade.cpp:375)'),
(5501275, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11305, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 11305 (moonglade.cpp:376)'),
(5501275, 0, 3, 39, 5501244, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - his attack in 1 s (moonglade.cpp:377)'),
(5501276, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11323, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - redeemed at his spot, 11323 (moonglade.cpp:1328)'),
(5501276, 0, 1, 39, 5501246, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the rest of the redemption (moonglade.cpp:1325)'),
(5501277, 0, 0, 15, 24839, 16384, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - Acid Breath (moonglade.cpp:1483)'),
(5501278, 0, 0, 15, 24818, 16384, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - Noxious Breath (moonglade.cpp:1491)'),
(5501279, 0, 0, 15, 25586, 16384, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - Shadow Bolt Volley (moonglade.cpp:1499)'),
(5501280, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11027, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - a player killed (moonglade.cpp:1224)'),
(5501281, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11306, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - below 85 % (moonglade.cpp:1436)'),
(5501281, 0, 1, 10, 15633, 0, 0, 0, 0, 0, 0, 0, 0, 5501242, -1, 5, 7955.826172, -2369.380856, 486.537537, 0, 0, 'Tyrande - at her far spot (moonglade.cpp:1438)'),
(5501282, 0, 0, 10, 15634, 0, 0, 0, 0, 0, 0, 0, 196608, 5501243, -1, 5, 7955.826172, -2369.380856, 486.537537, 10, 0, 'a Priestess of Elune - 1 of 7 within 10 yd of her spot (moonglade.cpp:1233)'),
(5501282, 0, 1, 10, 15634, 0, 0, 0, 0, 0, 0, 0, 196608, 5501243, -1, 5, 7955.826172, -2369.380856, 486.537537, 10, 0, 'a Priestess of Elune - 2 of 7 within 10 yd of her spot (moonglade.cpp:1233)'),
(5501282, 0, 2, 10, 15634, 0, 0, 0, 0, 0, 0, 0, 196608, 5501243, -1, 5, 7955.826172, -2369.380856, 486.537537, 10, 0, 'a Priestess of Elune - 3 of 7 within 10 yd of her spot (moonglade.cpp:1233)'),
(5501282, 0, 3, 10, 15634, 0, 0, 0, 0, 0, 0, 0, 196608, 5501243, -1, 5, 7955.826172, -2369.380856, 486.537537, 10, 0, 'a Priestess of Elune - 4 of 7 within 10 yd of her spot (moonglade.cpp:1233)'),
(5501282, 0, 4, 10, 15634, 0, 0, 0, 0, 0, 0, 0, 196608, 5501243, -1, 5, 7955.826172, -2369.380856, 486.537537, 10, 0, 'a Priestess of Elune - 5 of 7 within 10 yd of her spot (moonglade.cpp:1233)'),
(5501282, 0, 5, 10, 15634, 0, 0, 0, 0, 0, 0, 0, 196608, 5501243, -1, 5, 7955.826172, -2369.380856, 486.537537, 10, 0, 'a Priestess of Elune - 6 of 7 within 10 yd of her spot (moonglade.cpp:1233)'),
(5501282, 0, 6, 10, 15634, 0, 0, 0, 0, 0, 0, 0, 196608, 5501243, -1, 5, 7955.826172, -2369.380856, 486.537537, 10, 0, 'a Priestess of Elune - 7 of 7 within 10 yd of her spot (moonglade.cpp:1233)'),
(5501283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11306, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - below 75 % (moonglade.cpp:1448)'),
(5501284, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11314, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - below 35 % (moonglade.cpp:1454)'),
(5501285, 0, 0, 0, 0, 0, 0, 0, 15633, 300, 8, 18, 11311, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - below 31 % (moonglade.cpp:1459)'),
(5501286, 0, 0, 0, 0, 0, 0, 0, 15633, 300, 8, 18, 11312, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - below 27 % (moonglade.cpp:1464)'),
(5501287, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11315, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - below 25 % (moonglade.cpp:1468)'),
(5501288, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11316, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - below 20 % (moonglade.cpp:1473)'),
(5501288, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - home where he stands, the evade walks nowhere'),
(5501288, 0, 2, 33, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the fight stops (moonglade.cpp:1474)'),
(5501289, 0, 0, 73, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - out of the fight (moonglade.cpp:1147)'),
(5501289, 0, 1, 33, 0, 0, 0, 0, 11832, 200, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - his evade (moonglade.cpp:1155)'),
(5501289, 0, 2, 73, 0, 0, 0, 0, 11832, 200, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - out of the fight (moonglade.cpp:1158)'),
(5501289, 0, 3, 68, 5501240, 3, 0, 200, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 8736 for every living player within 200 yd (moonglade.cpp:1161)'),
(5501289, 0, 4, 68, 5501239, 2, 15634, 0, 0, 0, 0, 0, 5501213, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - his priestesses gone (moonglade.cpp:1167)'),
(5501289, 0, 5, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - friendly (moonglade.cpp:1172)'),
(5501289, 0, 6, 4, 46, 131074, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - not attackable, pacified (moonglade.cpp:1173)'),
(5501289, 0, 7, 114, 0, 551203, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - redeemed: no credit at a later death (moonglade.cpp:1195)'),
(5501289, 0, 8, 39, 5501245, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the redemption'),
(5501290, 0, 0, 62, 5501227, 0, 0, 0, 11832, 200, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5501201, 'Eranikus - the escort fails, Remulos goes home (moonglade.cpp:1182)'),
(5501290, 0, 1, 68, 5501239, 2, 15634, 0, 0, 0, 0, 0, 5501213, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - his priestesses gone (moonglade.cpp:1179)'),
(5501290, 0, 2, 18, 0, 0, 0, 0, 15633, 300, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - gone'),
(5501290, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - gone (moonglade.cpp:1178)'),
(5501291, 0, 0, 68, 5501240, 3, 0, 200, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - dead: 8736 for every living player within 200 yd (moonglade.cpp:1192)'),
(5501291, 0, 1, 68, 5501239, 2, 15634, 0, 0, 0, 0, 0, 5501213, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - his priestesses gone'),
(5501291, 0, 2, 18, 0, 0, 0, 0, 15633, 300, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - gone'),
(5501291, 0, 3, 33, 0, 0, 0, 0, 11832, 200, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - his evade (moonglade.cpp:1210)'),
(5501291, 0, 4, 73, 0, 0, 0, 0, 11832, 200, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - out of the fight (moonglade.cpp:1213)'),
(5501291, 0, 5, 39, 5501241, 0, 0, 0, 11832, 200, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the outro (moonglade.cpp:1215)');

DELETE FROM `generic_scripts` WHERE `id` IN (5501227, 5501228, 5501229, 5501230, 5501231, 5501232, 5501233, 5501234, 5501235, 5501236, 5501237, 5501238, 5501239, 5501240, 5501241, 5501242, 5501243, 5501244, 5501245, 5501246, 5501247, 5501248, 5501249);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5501227, 0, 0, 70, 8736, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 8736 failed for the group (ScriptedEscortAI JustDied)'),
(5501227, 0, 1, 33, 0, 0, 0, 0, 15491, 300, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 5501210, 'Eranikus - he leaves unless his redemption runs (moonglade.cpp:419)'),
(5501227, 0, 2, 68, 5501239, 2, 15629, 0, 0, 0, 0, 0, 5501212, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the phantasms gone (moonglade.cpp:403)'),
(5501227, 0, 3, 68, 5501239, 2, 15495, 0, 0, 0, 0, 0, 5501212, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the defenders gone'),
(5501227, 0, 4, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - his own faction (moonglade.cpp:417)'),
(5501227, 0, 5, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - no wave'),
(5501227, 0, 6, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - quest giver again (ScriptedEscortAI ResetEscort)'),
(5501227, 0, 7, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - home at his spawn'),
(5501227, 0, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Keeper Remulos - gone, back at his spawn (ScriptedEscortAI ResetEscort)'),
(5501228, 5000, 0, 32, 5501201, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over: no wave'),
(5501228, 5000, 1, 10, 15629, 0, 0, 0, 0, 0, 0, 512, 0, 5501237, 6, 7, 7832.78, -2604.57, 489.29, 0, 0, 'a Nightmare Phantasm - 1 of 4 at shade spot 0 (moonglade.cpp:591)'),
(5501228, 5000, 2, 10, 15629, 0, 0, 0, 0, 0, 0, 512, 0, 5501237, 6, 7, 7826.68, -2538.46, 489.3, 0, 0, 'a Nightmare Phantasm - 2 of 4 at shade spot 1 (moonglade.cpp:591)'),
(5501228, 5000, 3, 10, 15629, 0, 0, 0, 0, 0, 0, 512, 0, 5501237, 6, 7, 7811.48, -2573.2, 488.49, 0, 0, 'a Nightmare Phantasm - 3 of 4 at shade spot 2 (moonglade.cpp:591)'),
(5501228, 5000, 4, 10, 15629, 0, 0, 0, 0, 0, 0, 512, 0, 5501237, 6, 7, 7888.32, -2566.25, 487.02, 0, 0, 'a Nightmare Phantasm - 4 of 4 at shade spot 3 (moonglade.cpp:591)'),
(5501228, 5000, 5, 0, 0, 0, 0, 0, 15491, 300, 8, 530, 11304, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the first wave (moonglade.cpp:594)'),
(5501228, 5000, 6, 114, 1, 1, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - one wave (moonglade.cpp:598)'),
(5501228, 5000, 7, 113, 5501229, 15000, 15000, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the next wave in 15 s (moonglade.cpp:599)'),
(5501229, 0, 0, 32, 5501201, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over: no wave'),
(5501229, 0, 1, 32, 4276001, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - a new escort: no wave of the old'),
(5501229, 0, 2, 39, 5501231, 5501232, 5501233, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - one outer spot of three (moonglade.cpp:610)'),
(5501229, 0, 3, 114, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - one wave more (moonglade.cpp:608)'),
(5501229, 0, 4, 3, 0, 0, 0, 2, 15491, 300, 8, 18, 1, 0, 0, 0, 7912.98, -2568.99, 488.71, 0, 533397, 'Eranikus - the tenth wave: he lands (moonglade.cpp:666)'),
(5501229, 0, 5, 14, 17131, 0, 0, 0, 15491, 300, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 533397, 'Eranikus - no hover (moonglade.cpp:668)'),
(5501229, 0, 6, 113, 5501230, 25000, 35000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5501215, 'Keeper Remulos - the next wave in 25-35 s (moonglade.cpp:672)'),
(5501230, 0, 0, 32, 5501201, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over: no wave'),
(5501230, 0, 1, 32, 4276001, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - a new escort: no wave of the old'),
(5501230, 0, 2, 10, 15629, 30000, 0, 0, 5501227, 0, 21, 16, 524288, 5501237, 6, 4, 20, 0, 0, 0, 0, 'a Nightmare Phantasm - 1 of 2 within 20 yd of the player, 30 s out of a fight (moonglade.cpp:622)'),
(5501230, 0, 3, 10, 15629, 30000, 0, 0, 5501227, 0, 21, 16, 524288, 5501237, 6, 4, 20, 0, 0, 0, 0, 'a Nightmare Phantasm - 2 of 2 within 20 yd of the player, 30 s out of a fight (moonglade.cpp:622)'),
(5501230, 0, 4, 39, 5501234, 5501235, 5501236, 0, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - one outer spot of three (moonglade.cpp:628)'),
(5501230, 0, 5, 114, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - one wave more'),
(5501230, 0, 6, 113, 5501229, 25000, 35000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the next wave in 25-35 s'),
(5501231, 0, 0, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7888.32, -2566.25, 487.02, 10, 0, 'a Nightmare Phantasm - 1 of 4 within 10 yd of shade spot 3, 50 s out of a fight (moonglade.cpp:641)'),
(5501231, 0, 1, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7888.32, -2566.25, 487.02, 10, 0, 'a Nightmare Phantasm - 2 of 4 within 10 yd of shade spot 3, 50 s out of a fight (moonglade.cpp:641)'),
(5501231, 0, 2, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7888.32, -2566.25, 487.02, 10, 0, 'a Nightmare Phantasm - 3 of 4 within 10 yd of shade spot 3, 50 s out of a fight (moonglade.cpp:641)'),
(5501231, 0, 3, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501238, 6, 4, 7888.32, -2566.25, 487.02, 10, 0, 'a Nightmare Phantasm - 4 of 4 within 10 yd of shade spot 3, 50 s out of a fight (moonglade.cpp:641)'),
(5501232, 0, 0, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7946.12, -2577.1, 489.97, 10, 0, 'a Nightmare Phantasm - 1 of 4 within 10 yd of shade spot 4, 50 s out of a fight (moonglade.cpp:641)'),
(5501232, 0, 1, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7946.12, -2577.1, 489.97, 10, 0, 'a Nightmare Phantasm - 2 of 4 within 10 yd of shade spot 4, 50 s out of a fight (moonglade.cpp:641)'),
(5501232, 0, 2, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7946.12, -2577.1, 489.97, 10, 0, 'a Nightmare Phantasm - 3 of 4 within 10 yd of shade spot 4, 50 s out of a fight (moonglade.cpp:641)'),
(5501232, 0, 3, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501238, 6, 4, 7946.12, -2577.1, 489.97, 10, 0, 'a Nightmare Phantasm - 4 of 4 within 10 yd of shade spot 4, 50 s out of a fight (moonglade.cpp:641)'),
(5501233, 0, 0, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7963, -2492.03, 487.84, 10, 0, 'a Nightmare Phantasm - 1 of 4 within 10 yd of shade spot 5, 50 s out of a fight (moonglade.cpp:641)'),
(5501233, 0, 1, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7963, -2492.03, 487.84, 10, 0, 'a Nightmare Phantasm - 2 of 4 within 10 yd of shade spot 5, 50 s out of a fight (moonglade.cpp:641)'),
(5501233, 0, 2, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7963, -2492.03, 487.84, 10, 0, 'a Nightmare Phantasm - 3 of 4 within 10 yd of shade spot 5, 50 s out of a fight (moonglade.cpp:641)'),
(5501233, 0, 3, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501238, 6, 4, 7963, -2492.03, 487.84, 10, 0, 'a Nightmare Phantasm - 4 of 4 within 10 yd of shade spot 5, 50 s out of a fight (moonglade.cpp:641)'),
(5501234, 0, 0, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7888.32, -2566.25, 487.02, 10, 0, 'a Nightmare Phantasm - 1 of 3 within 10 yd of shade spot 3, 50 s out of a fight (moonglade.cpp:631)'),
(5501234, 0, 1, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7888.32, -2566.25, 487.02, 10, 0, 'a Nightmare Phantasm - 2 of 3 within 10 yd of shade spot 3, 50 s out of a fight (moonglade.cpp:631)'),
(5501234, 0, 2, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501238, 6, 4, 7888.32, -2566.25, 487.02, 10, 0, 'a Nightmare Phantasm - 3 of 3 within 10 yd of shade spot 3, 50 s out of a fight (moonglade.cpp:631)'),
(5501235, 0, 0, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7946.12, -2577.1, 489.97, 10, 0, 'a Nightmare Phantasm - 1 of 3 within 10 yd of shade spot 4, 50 s out of a fight (moonglade.cpp:631)'),
(5501235, 0, 1, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7946.12, -2577.1, 489.97, 10, 0, 'a Nightmare Phantasm - 2 of 3 within 10 yd of shade spot 4, 50 s out of a fight (moonglade.cpp:631)'),
(5501235, 0, 2, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501238, 6, 4, 7946.12, -2577.1, 489.97, 10, 0, 'a Nightmare Phantasm - 3 of 3 within 10 yd of shade spot 4, 50 s out of a fight (moonglade.cpp:631)'),
(5501236, 0, 0, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7963, -2492.03, 487.84, 10, 0, 'a Nightmare Phantasm - 1 of 3 within 10 yd of shade spot 5, 50 s out of a fight (moonglade.cpp:631)'),
(5501236, 0, 1, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501237, 6, 4, 7963, -2492.03, 487.84, 10, 0, 'a Nightmare Phantasm - 2 of 3 within 10 yd of shade spot 5, 50 s out of a fight (moonglade.cpp:631)'),
(5501236, 0, 2, 10, 15629, 50000, 0, 0, 0, 0, 0, 0, 196608, 5501238, 6, 4, 7963, -2492.03, 487.84, 10, 0, 'a Nightmare Phantasm - 3 of 3 within 10 yd of shade spot 5, 50 s out of a fight (moonglade.cpp:631)'),
(5501238, 0, 0, 114, 0, 551201, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Nightmare Phantasm - Remulos''s event'),
(5501238, 0, 1, 10, 15495, 60000, 0, 0, 0, 0, 0, 4, 262144, 5501237, -1, 4, 0, 0, 0, 0, 0, 'a Nighthaven Defender - 1 of 2 at the wave''s last phantasm, 60 s out of a fight (moonglade.cpp:654)'),
(5501238, 0, 2, 10, 15495, 60000, 0, 0, 0, 0, 0, 4, 262144, 5501237, -1, 4, 0, 0, 0, 0, 0, 'a Nighthaven Defender - 2 of 2 at the wave''s last phantasm, 60 s out of a fight (moonglade.cpp:654)'),
(5501237, 0, 0, 114, 0, 551201, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a summon of Remulos''s event - marked (moonglade.cpp:344)'),
(5501239, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a summon of the event - gone'),
(5501240, 0, 0, 7, 8736, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a player - 8736 done (moonglade.cpp:532)'),
(5501241, 0, 0, 68, 5501240, 3, 0, 200, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 8736 for every living player within 200 yd'),
(5501241, 0, 1, 68, 5501239, 2, 15629, 0, 0, 0, 0, 0, 5501212, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the phantasms gone'),
(5501241, 0, 2, 68, 5501239, 2, 15495, 0, 0, 0, 0, 0, 5501212, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the defenders gone'),
(5501241, 0, 3, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - his own faction'),
(5501241, 3000, 4, 32, 5501201, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over: no outro (moonglade.cpp:563)'),
(5501241, 3000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11303, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 11303 (moonglade.cpp:562)'),
(5501241, 6000, 6, 32, 5501201, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over: no outro'),
(5501241, 6000, 7, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11329, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 11329 (moonglade.cpp:567)'),
(5501241, 6000, 8, 62, 5501227, 1, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over (moonglade.cpp:568)'),
(5501241, 6000, 9, 114, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - no wave'),
(5501241, 6000, 10, 34, 2, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - home at his spawn'),
(5501241, 6000, 11, 6, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 7848.3, -2216.35, 470.888, 3.90954, 0, 'Keeper Remulos - at home (moonglade.cpp:566)'),
(5501241, 6000, 12, 18, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - gone, he respawns at home'),
(5501244, 1000, 0, 32, 5501201, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the escort over: no attack'),
(5501244, 1000, 1, 25, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - walk (moonglade.cpp:686)'),
(5501244, 1000, 2, 4, 46, 2, 2, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - attackable (moonglade.cpp:687)'),
(5501244, 1000, 3, 26, 0, 0, 0, 0, 11832, 200, 8, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - he attacks Remulos (moonglade.cpp:688)'),
(5501242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11309, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - her line (moonglade.cpp:1440)'),
(5501242, 0, 1, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - run (moonglade.cpp:1244)'),
(5501242, 0, 2, 60, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - her path to Eranikus'),
(5501243, 0, 0, 114, 0, 551202, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - Eranikus''s (moonglade.cpp:1247)'),
(5501243, 0, 1, 22, 495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - faction 495 (moonglade.cpp:1252)'),
(5501243, 0, 2, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - run'),
(5501243, 0, 3, 60, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - her path to Eranikus'),
(5501245, 5000, 0, 5, 0, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - she stops her cast (moonglade.cpp:1344)'),
(5501245, 5000, 1, 28, 8, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - she kneels (moonglade.cpp:1345)'),
(5501245, 5000, 2, 0, 0, 0, 0, 0, 15633, 300, 8, 530, 11319, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - her emote (moonglade.cpp:1346)'),
(5501245, 5000, 3, 0, 10, 0, 0, 0, 0, 0, 0, 512, 11313, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the Light of Elune to the zone (moonglade.cpp:1349)'),
(5501245, 5000, 4, 28, 7, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - down (moonglade.cpp:1351)'),
(5501245, 10000, 5, 0, 0, 0, 0, 0, 15633, 300, 8, 530, 11320, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - 11320 (moonglade.cpp:1356)'),
(5501245, 16000, 6, 15, 25846, 16384, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - redeemed (moonglade.cpp:1361)'),
(5501245, 21000, 7, 28, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - up (moonglade.cpp:1366)'),
(5501245, 21000, 8, 3, 0, 0, 0, 2, 0, 0, 0, 512, 2, 0, 0, 0, 7906.57, -2565.63, 488.39, 0, 0, 'Eranikus - to Tyrande (moonglade.cpp:1367)'),
(5501246, 11000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11324, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 11324 (moonglade.cpp:1371)'),
(5501246, 22000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11326, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 11326 (moonglade.cpp:1375)'),
(5501246, 35000, 2, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11327, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 11327 (moonglade.cpp:1379)'),
(5501246, 42000, 3, 28, 0, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - up (moonglade.cpp:1386)'),
(5501246, 42000, 4, 18, 9000, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - gone in 9 s (moonglade.cpp:1387)'),
(5501246, 42000, 5, 39, 5501241, 0, 0, 0, 11832, 200, 8, 530, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the outro (moonglade.cpp:1391)'),
(5501246, 42000, 6, 1, 2, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - a bow (moonglade.cpp:1392)'),
(5501246, 42000, 7, 18, 2000, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - gone in 2 s (moonglade.cpp:1393)'),
(5501247, 0, 0, 70, 8447, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 8447 failed for the group (ScriptedEscortAI JustDied)'),
(5501247, 0, 1, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5501248, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the walk stops'),
(5501247, 0, 2, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - quest giver again (ScriptedEscortAI ResetEscort)'),
(5501247, 0, 3, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - home at his spawn'),
(5501247, 0, 4, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Keeper Remulos - gone, back at his spawn (ScriptedEscortAI ResetEscort)'),
(5501249, 0, 0, 74, 10665, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - 10665 (moonglade.cpp:352)'),
(5501249, 0, 1, 74, 24999, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - 24999 (moonglade.cpp:353)'),
(5501249, 0, 2, 4, 147, 3, 2, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - no quest, no gossip (his script on every map, sunken_temple.cpp:67)'),
(5501248, 0, 0, 32, 5501207, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 0 s, 8447 no longer incomplete: the walk stops'),
(5501248, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10866, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 0 s, 10866 (moonglade.cpp:750)'),
(5501248, 3000, 2, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 3 s, 8447 no longer incomplete: the walk stops'),
(5501248, 3000, 3, 3, 0, 0, 1, 2, 0, 0, 0, 8704, 0, 0, 0, 0, 7828.177246, -2246.51001, 463.565979, 0, 0, 'Keeper Remulos - 3 s, to his point 0 by pathfinding (moonglade.cpp:759)'),
(5501248, 10000, 4, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 10 s, 8447 no longer incomplete: the walk stops'),
(5501248, 10000, 5, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 1, 0, 0, 0, 7817.905762, -2303.467529, 456.02832, 0, 0, 'Keeper Remulos - 10 s, to his point 1 (moonglade.cpp:774)'),
(5501248, 19000, 6, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 19 s, 8447 no longer incomplete: the walk stops'),
(5501248, 19000, 7, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 2, 0, 0, 0, 7772.034668, -2325.162354, 454.414551, 0, 0, 'Keeper Remulos - 19 s, to his point 2 (moonglade.cpp:789)'),
(5501248, 27000, 8, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 27 s, 8447 no longer incomplete: the walk stops'),
(5501248, 27000, 9, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 3, 0, 0, 0, 7753.641113, -2305.021973, 456.996155, 0, 0, 'Keeper Remulos - 27 s, to his point 3 (moonglade.cpp:804)'),
(5501248, 32000, 10, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 32 s, 8447 no longer incomplete: the walk stops'),
(5501248, 32000, 11, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 4, 0, 0, 0, 7749.481934, -2304.861328, 455.891174, 0, 0, 'Keeper Remulos - 32 s, to his point 4 (moonglade.cpp:819)'),
(5501248, 36000, 12, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 36 s, 8447 no longer incomplete: the walk stops'),
(5501248, 36000, 13, 0, 0, 0, 0, 0, 0, 0, 0, 8704, 10867, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 36 s, 10867 (moonglade.cpp:831)'),
(5501248, 43000, 14, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 43 s, 8447 no longer incomplete: the walk stops'),
(5501248, 43000, 15, 15, 25004, 0, 0, 0, 0, 0, 0, 8708, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 43 s, Throw Nightmare Object (moonglade.cpp:843)'),
(5501248, 51000, 16, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 51 s, 8447 no longer incomplete: the walk stops'),
(5501248, 51000, 17, 10, 15362, 96000, 0, 0, 0, 0, 0, 8704, 0, 5501249, -1, 3, 7734.575684, -2312.118652, 452.679504, 0.068726, 0, 'Malfurion - 51 s, for 96 s (moonglade.cpp:855)'),
(5501248, 54000, 18, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 54 s, 8447 no longer incomplete: the walk stops'),
(5501248, 54000, 19, 0, 0, 0, 0, 0, 0, 0, 0, 8704, 10868, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 54 s, 10868 (moonglade.cpp:867)'),
(5501248, 57000, 20, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 57 s, 8447 no longer incomplete: the walk stops'),
(5501248, 57000, 21, 0, 0, 0, 0, 0, 15362, 100, 8, 8722, 10869, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - 57 s, 10869 (moonglade.cpp:881)'),
(5501248, 65000, 22, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 65 s, 8447 no longer incomplete: the walk stops'),
(5501248, 65000, 23, 0, 0, 0, 0, 0, 0, 0, 0, 8704, 10870, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 65 s, 10870 (moonglade.cpp:893)'),
(5501248, 78000, 24, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 78 s, 8447 no longer incomplete: the walk stops'),
(5501248, 78000, 25, 0, 0, 0, 0, 0, 15362, 100, 8, 8722, 10871, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - 78 s, 10871 (moonglade.cpp:907)'),
(5501248, 94000, 26, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 94 s, 8447 no longer incomplete: the walk stops'),
(5501248, 94000, 27, 0, 0, 0, 0, 0, 0, 0, 0, 8704, 10872, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 94 s, 10872 (moonglade.cpp:919)'),
(5501248, 104000, 28, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 104 s, 8447 no longer incomplete: the walk stops'),
(5501248, 104000, 29, 0, 0, 0, 0, 0, 15362, 100, 8, 8722, 10873, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - 104 s, 10873 (moonglade.cpp:933)'),
(5501248, 109000, 30, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 109 s, 8447 no longer incomplete: the walk stops'),
(5501248, 109000, 31, 0, 0, 0, 0, 0, 0, 0, 0, 8704, 10874, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 109 s, 10874 (moonglade.cpp:946)'),
(5501248, 120000, 32, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 120 s, 8447 no longer incomplete: the walk stops'),
(5501248, 120000, 33, 0, 0, 0, 0, 0, 15362, 100, 8, 8722, 10876, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - 120 s, 10876 (moonglade.cpp:960)'),
(5501248, 141000, 34, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 141 s, 8447 no longer incomplete: the walk stops'),
(5501248, 141000, 35, 0, 0, 0, 0, 0, 15362, 100, 8, 8722, 10878, 0, 0, 0, 0, 0, 0, 0, 0, 'Malfurion - 141 s, 10878 (moonglade.cpp:974)'),
(5501248, 153000, 36, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 153 s, 8447 no longer incomplete: the walk stops'),
(5501248, 153000, 37, 0, 0, 0, 0, 0, 0, 0, 0, 8704, 10877, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 153 s, 10877 (moonglade.cpp:986)'),
(5501248, 162000, 38, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 162 s, 8447 no longer incomplete: the walk stops'),
(5501248, 162000, 39, 0, 0, 0, 0, 0, 0, 0, 0, 8704, 10879, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 162 s, 10879 (moonglade.cpp:998)'),
(5501248, 169000, 40, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 169 s, 8447 no longer incomplete: the walk stops'),
(5501248, 169000, 41, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 3, 0, 0, 0, 7753.641113, -2305.021973, 456.996155, 0, 0, 'Keeper Remulos - 169 s, to his point 3'),
(5501248, 170000, 42, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 170 s, 8447 no longer incomplete: the walk stops'),
(5501248, 170000, 43, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 2, 0, 0, 0, 7772.034668, -2325.162354, 454.414551, 0, 0, 'Keeper Remulos - 170 s, to his point 2'),
(5501248, 178000, 44, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 178 s, 8447 no longer incomplete: the walk stops'),
(5501248, 178000, 45, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 1, 0, 0, 0, 7817.905762, -2303.467529, 456.02832, 0, 0, 'Keeper Remulos - 178 s, to his point 1'),
(5501248, 185000, 46, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 185 s, 8447 no longer incomplete: the walk stops'),
(5501248, 185000, 47, 3, 0, 0, 1, 2, 0, 0, 0, 8704, 0, 0, 0, 0, 7828.177246, -2246.51001, 463.565979, 0, 0, 'Keeper Remulos - 185 s, to his point 0 by pathfinding'),
(5501248, 191000, 48, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 191 s, 8447 no longer incomplete: the walk stops'),
(5501248, 191000, 49, 3, 0, 0, 0, 2, 0, 0, 0, 8704, 5, 0, 0, 0, 7848.299805, -2216.350098, 470.888, 0, 0, 'Keeper Remulos - 191 s, to his point 5 (moonglade.cpp:1011)'),
(5501248, 202000, 50, 32, 5501207, 0, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 202 s, 8447 no longer incomplete: the walk stops'),
(5501248, 202000, 51, 34, 2, 0, 0, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 202 s, home at his spawn'),
(5501248, 202000, 52, 6, 1, 0, 0, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 7848.3, -2216.35, 470.888, 3.90954, 0, 'Keeper Remulos - 202 s, at home (moonglade.cpp:1024)'),
(5501248, 202000, 53, 7, 8447, 0, 2, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 202 s, 8447 to the group'),
(5501248, 202000, 54, 4, 147, 2, 1, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 202 s, quest giver again (moonglade.cpp:1025)'),
(5501248, 202000, 55, 62, 5501247, 1, 0, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 202 s, the walk over'),
(5501248, 202000, 56, 18, 0, 1, 0, 0, 0, 0, 0, 8704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 202 s, gone and back at once (moonglade.cpp:1027)');

DELETE FROM `creature_movement_template` WHERE `entry` IN (11832, 15633, 15634);
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(11832, 1, 7848.39, -2216.36, 470.888, 100, 15000, 0, 0),
(11832, 2, 7848.39, -2216.36, 470.888, 100, 5000, 0, 0),
(11832, 3, 7829.79, -2244.84, 463.853, 100, 0, 0, 0),
(11832, 4, 7819.01, -2304.34, 455.957, 100, 0, 0, 0),
(11832, 5, 7931.1, -2314.35, 473.054, 100, 0, 0, 0),
(11832, 6, 7943.55, -2324.69, 477.677, 100, 0, 0, 0),
(11832, 7, 7952.02, -2351.14, 485.235, 100, 0, 0, 0),
(11832, 8, 7963.67, -2412.99, 488.953, 100, 0, 0, 0),
(11832, 9, 7975.18, -2551.6, 490.08, 100, 0, 0, 0),
(11832, 10, 7948.05, -2570.83, 489.751, 100, 0, 0, 0),
(11832, 11, 7947.16, -2583.4, 490.066, 100, 0, 0, 0),
(11832, 12, 7951.09, -2596.22, 489.831, 100, 0, 0, 0),
(11832, 13, 7948.27, -2610.06, 492.34, 100, 0, 0, 0),
(11832, 14, 7928.52, -2625.95, 492.448, 100, 14000, 0, 0),
(11832, 15, 7928.52, -2625.95, 492.448, 100, 12000, 0, 0),
(11832, 16, 7928.52, -2625.95, 492.448, 100, 5000, 0, 0),
(11832, 17, 7928.52, -2625.95, 492.448, 100, 13000, 0, 0),
(11832, 18, 7928.52, -2625.95, 492.448, 100, 11000, 0, 0),
(11832, 19, 7928.52, -2625.95, 492.448, 100, 5000, 0, 0),
(11832, 20, 7928.52, -2625.95, 492.448, 100, 3000, 0, 0),
(11832, 21, 7928.52, -2625.95, 492.448, 100, 10000, 0, 0),
(11832, 22, 7928.52, -2625.95, 492.448, 100, 12000, 0, 0),
(11832, 23, 7928.52, -2625.95, 492.448, 100, 6000, 0, 0),
(11832, 24, 7928.52, -2625.95, 492.448, 100, 7000, 0, 0),
(11832, 25, 7928.52, -2625.95, 492.448, 100, 0, 0, 0),
(11832, 26, 7948.27, -2610.06, 492.34, 100, 0, 0, 0),
(11832, 27, 7952.32, -2594.12, 490.07, 100, 0, 0, 0),
(11832, 28, 7913.99, -2567, 488.331, 100, 0, 0, 0),
(11832, 29, 7835.45, -2571.1, 489.289, 100, 6000, 0, 0),
(11832, 30, 7835.45, -2571.1, 489.289, 100, 4000, 0, 0),
(11832, 31, 7835.45, -2571.1, 489.289, 100, 5000, 0, 0),
(11832, 32, 7897.28, -2560.65, 487.461, 100, 0, 0, 0),
(11832, 33, 7897.28, -2560.65, 487.461, 100, 0, 0, 0),
(15633, 1, 7972.298828, -2519.744873, 487.86319, 100, 0, 0, 0),
(15633, 2, 7976.151367, -2549.361084, 490.079834, 100, 0, 0, 0),
(15633, 3, 7939.48352, -2577.439941, 488.615326, 100, 0, 0, 0),
(15633, 4, 7888.32, -2566.25, 487.02, 100, 5000, 0, 5501294),
(15633, 5, 7901.83, -2565.24, 488.04, 100, 0, 0, 5501295),
(15634, 1, 7972.298828, -2519.744873, 487.86319, 100, 0, 0, 0),
(15634, 2, 7976.151367, -2549.361084, 490.079834, 100, 0, 0, 0),
(15634, 3, 7939.48352, -2577.439941, 488.615326, 100, 0, 0, 5501296),
(15634, 4, 7888.32, -2566.25, 487.02, 100, 0, 0, 5501297);

DELETE FROM `creature_movement_scripts` WHERE `id` IN (5501294, 5501295, 5501296, 5501297);
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5501294, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11317, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - at the heal spot, 11317 (moonglade.cpp:1299)'),
(5501294, 0, 1, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - unmounted (moonglade.cpp:1298)'),
(5501294, 0, 2, 15, 25839, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - Mass Healing (moonglade.cpp:1301)'),
(5501294, 0, 3, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - the leg to her channel spot walked (moonglade.cpp:1424)'),
(5501295, 0, 0, 15, 23017, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - Arcane Channeling (moonglade.cpp:1316)'),
(5501295, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11310, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - 11310 (moonglade.cpp:1317)'),
(5501296, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - unmounted (moonglade.cpp:1289)'),
(5501296, 0, 1, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - the last leg walked (moonglade.cpp:1292)'),
(5501297, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - unmounted (moonglade.cpp:1310)'),
(5501297, 0, 1, 26, 0, 0, 0, 0, 15491, 300, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5501209, 'a Priestess of Elune - she attacks Eranikus above 20 % (moonglade.cpp:1308)');

-- The shared conditions above are written by id with INSERT IGNORE. `conditions` is unique on (type, value1-4,
-- flags): where another id already holds the same values the insert was ignored and the id does not exist. Each such id
-- is looked up by its values here, and the rows above that name it (by their keys, the column and the old value) point
-- at the id holding them. Nothing changes where the id holds its values itself or no id holds them.
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3);
UPDATE `quest_start_scripts` SET `datalong` = @shared_cond WHERE ((`id` = 8447 AND `delay` = 0 AND `priority` = 2 AND `command` = 32) OR (`id` = 8736 AND `delay` = 0 AND `priority` = 2 AND `command` = 32)) AND `command` IN (32) AND `datalong` = 999 AND @shared_cond IS NOT NULL AND @shared_cond <> 999;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2);
UPDATE `generic_scripts` SET `condition_id` = @shared_cond WHERE ((`id` = 5501227 AND `delay` = 0 AND `priority` = 8 AND `command` = 18 AND `datalong` = 0) OR (`id` = 5501247 AND `delay` = 0 AND `priority` = 4 AND `command` = 18 AND `datalong` = 0)) AND `condition_id` = 1000 AND @shared_cond IS NOT NULL AND @shared_cond <> 1000;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3);
UPDATE `quest_end_scripts` SET `datalong` = @shared_cond WHERE ((`id` = 41342 AND `delay` = 0 AND `priority` = 0 AND `command` = 32)) AND `command` IN (32) AND `datalong` = 230121 AND @shared_cond IS NOT NULL AND @shared_cond <> 230121;
UPDATE `quest_start_scripts` SET `datalong` = @shared_cond WHERE ((`id` = 8447 AND `delay` = 0 AND `priority` = 0 AND `command` = 32) OR (`id` = 8736 AND `delay` = 0 AND `priority` = 0 AND `command` = 32)) AND `command` IN (32) AND `datalong` = 230121 AND @shared_cond IS NOT NULL AND @shared_cond <> 230121;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 25 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
UPDATE `quest_start_scripts` SET `dataint3` = @shared_cond WHERE ((`id` = 8447 AND `delay` = 0 AND `priority` = 5 AND `command` = 61 AND `datalong` = 5501247) OR (`id` = 8736 AND `delay` = 0 AND `priority` = 6 AND `command` = 61 AND `datalong` = 5501227)) AND `command` IN (61, 63, 69) AND `dataint3` = 230130 AND @shared_cond IS NOT NULL AND @shared_cond <> 230130;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 10 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
UPDATE `generic_scripts` SET `condition_id` = @shared_cond WHERE ((`id` = 5501229 AND `delay` = 0 AND `priority` = 4 AND `command` = 3 AND `datalong` = 0) OR (`id` = 5501229 AND `delay` = 0 AND `priority` = 5 AND `command` = 14 AND `datalong` = 17131)) AND `condition_id` = 533397 AND @shared_cond IS NOT NULL AND @shared_cond <> 533397;
SET @shared_cond = (SELECT MIN(`condition_entry`) FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `value3` = 1 AND `value4` = 0 AND `flags` = 2);
UPDATE `generic_scripts` SET `datalong` = @shared_cond WHERE ((`id` = 5501229 AND `delay` = 0 AND `priority` = 1 AND `command` = 32) OR (`id` = 5501230 AND `delay` = 0 AND `priority` = 1 AND `command` = 32)) AND `command` IN (32) AND `datalong` = 4276001 AND @shared_cond IS NOT NULL AND @shared_cond <> 4276001;

-- 2026-11-16 Moonglade rows, second part. The ms timers as the C++ counts them: the redemption (5501245), its second
-- half (5501246) and the outro (5501241) are chains of one C++ timer per link, each set in the update the last one fired
-- in; each is cut into its links (5501201-5501207), a link's last step starting the next one, keyed from that update.
-- data_flags 0x4000 (the delay counted from the start of the running update's period) on the first wave (5501228), the
-- landing attack (5501244), the second half's and the outro's first links: the C++ sets those timers before its UpdateAI
-- counts them down in the same update. The priestesses' first leg to a random point within 10 yd of Tyrande's first
-- spot, their last leg within 5 yd of her heal spot, both running; at the last one they attack Eranikus (event 5501216,
-- their mark on themselves: condition 5501214); the walk steps of Tyrande's and their last legs gone (the C++ runs
-- them). The legs the C++ moves straight (the first spot to the third; Tyrande's heal spot to her last) on the special
-- paths of 15633 and 15634, the pathfound ones on their template paths, each numbered from 1; Tyrande's first leg a
-- point move. Remulos's heal and Starfire timers count only while he has a victim and the escort runs, through its
-- fights.
-- Every statement is keyed by its rows' exact keys under the guard of the Moonglade rows (the three units by their
-- script names), so it is safe to run twice. Needs the core with data_flags 0x4000 and the EventAI flags 0x1000 and
-- 0x4000. Restart the world server after it (read at boot).
DELETE FROM `conditions` WHERE `condition_entry` = 5501214 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5501214, 71, 0, 551202, 0, 0, 2 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_ai_events` WHERE `id` = 5501216 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 5501216, 15634, 5501214, 29, 0, 100, 1, 8, 5, 0, 0, 5501216, 0, 0, 'a Priestess of Elune - at the heal spot (moonglade.cpp:1304)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `creature_ai_events` SET `event_flags` = 20611 WHERE `id` = 5501267 AND `creature_id` = 11832 AND `event_type` = 0 AND `event_flags` = 131 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `creature_ai_events` SET `event_flags` = 20617 WHERE `id` = 5501268 AND `creature_id` = 11832 AND `event_type` = 0 AND `event_flags` = 137 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_ai_scripts` WHERE `id` = 5501216 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501216, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - unmounted (moonglade.cpp:1307)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501216, 0, 1, 26, 0, 0, 0, 0, 15491, 300, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5501209, 'a Priestess of Elune - she attacks Eranikus above 20 % (moonglade.cpp:1308, 1309)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_movement_scripts` WHERE `id` = 5501294 AND `delay` = 0 AND `priority` = 3 AND `command` = 25 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_movement_scripts` WHERE `id` = 5501294 AND `delay` = 0 AND `priority` = 3 AND `command` = 60 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501294, 0, 3, 60, 3, 1, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - in 5 s straight on to her channel spot (special path, T6) (moonglade.cpp:1302, 1424)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_movement_scripts` WHERE `id` IN (5501296, 5501297) AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501296, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - unmounted (moonglade.cpp:1289)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501296, 0, 1, 3, 3, 0, 1, 2, 0, 0, 0, 0, 5, 0, 0, 0, 7888.32, -2566.25, 487.02, 5, 0, 'a Priestess of Elune - her last leg to a random point within 5 yd of the heal spot, at her pace (a run) (moonglade.cpp:1291, 1292)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_movement_scripts` WHERE `id` = 5501293 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501293, 0, 0, 60, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande or a Priestess of Elune - at T3, on to T4 by her path (pathfinding, run) (moonglade.cpp:1277, 1282)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_movement_special` WHERE `id` IN (15633, 15634) AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_special` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
SELECT 15633, 1, 7976.151367, -2549.361084, 490.079834, 100, 1000, 0, 5501293 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_special` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
SELECT 15633, 2, 7901.83, -2565.24, 488.04, 100, 0, 0, 5501295 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_special` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
SELECT 15634, 1, 7976.151367, -2549.361084, 490.079834, 100, 1000, 0, 5501293 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `creature_movement_template` WHERE `entry` IN (15633, 15634) AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_template` (`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
SELECT 15633, 1, 7939.48352, -2577.439941, 488.615326, 100, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_template` (`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
SELECT 15633, 2, 7888.32, -2566.25, 487.02, 100, 0, 0, 5501294 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `creature_movement_template` (`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
SELECT 15634, 1, 7939.48352, -2577.439941, 488.615326, 100, 0, 0, 5501296 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 0 AND `command` = 32 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 1 AND `command` = 10 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 2 AND `command` = 10 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 3 AND `command` = 10 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 4 AND `command` = 10 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16914 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 5 AND `command` = 0 AND `data_flags` = 530 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 6 AND `command` = 114 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501228 AND `delay` = 5000 AND `priority` = 7 AND `command` = 113 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501244 AND `delay` = 1000 AND `priority` = 0 AND `command` = 32 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501244 AND `delay` = 1000 AND `priority` = 1 AND `command` = 25 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16896 WHERE `id` = 5501244 AND `delay` = 1000 AND `priority` = 2 AND `command` = 4 AND `data_flags` = 512 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
UPDATE `generic_scripts` SET `data_flags` = 16912 WHERE `id` = 5501244 AND `delay` = 1000 AND `priority` = 3 AND `command` = 26 AND `data_flags` = 528 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `generic_scripts` WHERE `id` = 5501242 AND `delay` = 0 AND `priority` = 2 AND `command` = 60 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501242, 0, 2, 60, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - her straight path (special: T3, T6), after her first leg' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `generic_scripts` WHERE `id` = 5501242 AND `delay` = 0 AND `priority` = 3 AND `command` = 3 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501242, 0, 3, 3, 0, 0, 5, 2, 0, 0, 0, 0, 1, 0, 0, 0, 7972.298828, -2519.744873, 487.86319, 0, 0, 'Tyrande - her first leg to her first spot at a run, then her straight path on (moonglade.cpp:1244)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `generic_scripts` WHERE `id` = 5501243 AND `delay` = 0 AND `priority` = 3 AND `command` = 60 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501243, 0, 3, 60, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a Priestess of Elune - her straight path (special: T3), after her first leg' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `generic_scripts` WHERE `id` = 5501243 AND `delay` = 0 AND `priority` = 4 AND `command` = 3 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501243, 0, 4, 3, 3, 0, 5, 2, 0, 0, 0, 0, 1, 0, 0, 0, 7972.298828, -2519.744873, 487.86319, 10, 0, 'a Priestess of Elune - her first leg at a run to a random point within 10 yd of Tyrande''s first spot, then her path on (moonglade.cpp:1249, 1251)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
DELETE FROM `generic_scripts` WHERE `id` IN (5501245, 5501246, 5501241, 5501201, 5501202, 5501203, 5501204, 5501205, 5501206, 5501207) AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501245, 5000, 0, 5, 0, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - she stops her cast (moonglade.cpp:1344)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501245, 5000, 1, 28, 8, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - she kneels (moonglade.cpp:1345)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501245, 5000, 2, 0, 0, 0, 0, 0, 15633, 300, 8, 530, 11319, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - her emote (moonglade.cpp:1346)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501245, 5000, 3, 0, 10, 0, 0, 0, 0, 0, 0, 512, 11313, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the Light of Elune to the zone (moonglade.cpp:1349)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501245, 5000, 4, 28, 7, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - down (moonglade.cpp:1351)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501245, 5000, 5, 39, 5501201, 0, 0, 0, 0, 0, 0, 512, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the redemption''s next step in 5 s, from this update (moonglade.cpp:1352)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501246, 11000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16896, 11324, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 11324 (moonglade.cpp:1371)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501246, 11000, 1, 39, 5501204, 0, 0, 0, 0, 0, 0, 16896, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the next line in 11 s, from this update (moonglade.cpp:1372)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501241, 0, 0, 68, 5501240, 3, 0, 200, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 8736 for every living player within 200 yd' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501241, 0, 1, 68, 5501239, 2, 15629, 0, 0, 0, 0, 0, 5501212, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the phantasms gone' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501241, 0, 2, 68, 5501239, 2, 15495, 0, 0, 0, 0, 0, 5501212, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the defenders gone' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501241, 0, 3, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - his own faction' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501241, 3000, 4, 32, 5501201, 0, 1, 0, 0, 0, 0, 16896, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over: no outro (moonglade.cpp:563)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501241, 3000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 16896, 11303, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 11303 (moonglade.cpp:562)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501241, 3000, 6, 39, 5501207, 0, 0, 0, 0, 0, 0, 16896, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the outro''s end in 3 s, from this update (moonglade.cpp:563)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501201, 5000, 0, 0, 0, 0, 0, 0, 15633, 300, 8, 530, 11320, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - 11320 (moonglade.cpp:1356)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501201, 5000, 1, 39, 5501202, 0, 0, 0, 0, 0, 0, 512, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the redemption''s next step in 6 s, from this update (moonglade.cpp:1357)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501202, 6000, 0, 15, 25846, 16384, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - redeemed (moonglade.cpp:1361)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501202, 6000, 1, 39, 5501203, 0, 0, 0, 0, 0, 0, 512, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the redemption''s next step in 5 s, from this update (moonglade.cpp:1362)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501203, 5000, 0, 28, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - up (moonglade.cpp:1366)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501203, 5000, 1, 3, 0, 0, 0, 2, 0, 0, 0, 512, 2, 0, 0, 0, 7906.57, -2565.63, 488.39, 0, 0, 'Eranikus - to Tyrande (moonglade.cpp:1367)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501204, 11000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11326, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 11326 (moonglade.cpp:1375)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501204, 11000, 1, 39, 5501205, 0, 0, 0, 0, 0, 0, 512, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the next line in 13 s, from this update (moonglade.cpp:1376)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501205, 13000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11327, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - 11327 (moonglade.cpp:1379)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501205, 13000, 1, 39, 5501206, 0, 0, 0, 0, 0, 0, 512, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - the end in 7 s, from this update (moonglade.cpp:1380)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501206, 7000, 0, 28, 0, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - up (moonglade.cpp:1386)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501206, 7000, 1, 18, 9000, 0, 0, 0, 15633, 300, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tyrande - gone in 9 s (moonglade.cpp:1387)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501206, 7000, 2, 39, 5501241, 0, 0, 0, 11832, 200, 8, 530, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the outro (moonglade.cpp:1391)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501206, 7000, 3, 1, 2, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - a bow (moonglade.cpp:1392)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501206, 7000, 4, 18, 2000, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Eranikus - gone in 2 s (moonglade.cpp:1393)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501207, 3000, 0, 32, 5501201, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over: no outro' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501207, 3000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 512, 11329, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - 11329 (moonglade.cpp:567)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501207, 3000, 2, 62, 5501227, 1, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - the escort over (moonglade.cpp:568)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501207, 3000, 3, 114, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - no wave' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501207, 3000, 4, 34, 2, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - home at his spawn' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501207, 3000, 5, 6, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 7848.3, -2216.35, 470.888, 3.90954, 0, 'Keeper Remulos - at home (moonglade.cpp:566)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5501207, 3000, 6, 18, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keeper Remulos - gone, he respawns at home' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11832 AND `script_name` = 'npc_keeper_remulos') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 11956 AND `script_name` = 'npc_great_bear_spirit') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 15491 AND `script_name` = 'boss_eranikus');
