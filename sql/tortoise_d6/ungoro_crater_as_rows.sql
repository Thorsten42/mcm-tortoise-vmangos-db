-- Un'Goro Crater (map 1): the scripts of mod-zone-ungoro-crater as rows -- A-Me 01's escort (4245), Ringo's follow
-- (4491), the 16 Lar'korwi triggers (4291), the Captured Felwood Ooze (4642), Simone the Inconspicuous and her demon forms
-- (7636). From the module at 164f11012 (its parent on fork/1181dev).
--
-- The C++ keeps its script names (npc_ame01, npc_ringo, mob_captured_felwood_ooze, npc_simone_the_inconspicuous,
-- npc_simone_seductress, npc_precious_the_devourer, at_scent_larkorwi): mod-zone-ungoro-crater is the switch. Loaded, a
-- script found by name comes first, so the ai_name, the gossip menu and the creature_ai_* rows of the units are never read,
-- and the quest start scripts, run after the module's accept hook, begin with the script-loaded test (230121) and step out.
-- The trigger rows run on both: the C++ answers not handled, and its own mate stops the rows' test (no living mate within
-- 25 yd). Not loaded, the units run EventAI and the rows run. Nothing here touches script_name or script_waypoint.
--
-- The C++ (ungoro_crater.cpp): A-Me 01, at the accept of 4245, walks her 40 points with her lines at 0, 19 and 37, the
-- credit at 37, and despawns 5 s after the last. Her escort fails at her death or when her player and his group are dead,
-- beyond 100 yd or without 4245 (checked every 5 s out of a fight). Ringo, at the accept of 4491, says his start line and
-- follows the player. Every 30-60 s (then 60-120 s after a canteen) out of a fight he faints until Ringo's Canteen 15591
-- wakes him. Within 5 yd of Spraggle he gives the credit and plays a 38 s show, then despawns. With his player and group
-- beyond 100 yd or the quest gone he vanishes without a fail. A trigger summons Lar'korwi's Mate for 2 min at its centre for
-- a player with 4291 incomplete and no mate within 25 yd, once per 60 s. The Captured Felwood Ooze follows a Primal Ooze and
-- casts Merging Oozes within 5 yd. Simone keeps Precious beside her. For 7636 (or a level 60 Hunter with the stave) her
-- option turns her, after 10 s, into the Seductress and the Devourer, who fight together, call The Cleaner on anyone but a
-- Hunter with 7636 or on a second attacker, part when one leaves the fight and vanish after 20 min out of a fight.
-- Known differences from the C++ are in the README.
--
-- Ids: 5500801-5500899 (map events and conditions 5500835 and 5500836, menu 5500860, texts 5500891-5500899): free in the line's sql/, modules/ and src/.
-- The quest scripts under the quests' own numbers (4245, 4491), the path under 9623.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at
-- start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. ungoro_crater_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9623 AND `ai_name` = '' AND `script_name` = 'npc_ame01';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9999 AND `ai_name` = '' AND `script_name` = 'npc_ringo';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10290 AND `ai_name` = '' AND `script_name` = 'mob_captured_felwood_ooze';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14527 AND `ai_name` = '' AND `script_name` = 'npc_simone_the_inconspicuous';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14538 AND `ai_name` = '' AND `script_name` = 'npc_precious_the_devourer';
UPDATE `creature_template` SET `gossip_menu_id` = 5500860 WHERE `entry` = 14527 AND `gossip_menu_id` IN (0, 5500860) AND `script_name` = 'npc_simone_the_inconspicuous';

UPDATE `quest_template` SET `StartScript` = 4245 WHERE `entry` = 4245 AND `StartScript` IN (0, 4245);
UPDATE `quest_template` SET `StartScript` = 4491 WHERE `entry` = 4491 AND `StartScript` IN (0, 4491);

DELETE FROM `broadcast_text` WHERE `entry` IN (5500891, 5500892, 5500893, 5500894, 5500895, 5500896, 5500897, 5500898, 5500899);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(5500891, '%s collapses onto the ground.', '%s collapses onto the ground.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(5500892, '%s stands up after a short pause.', '%s stands up after a short pause.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(5500893, '%s fades away after a long pause.', '%s fades away after a long pause.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(5500894, 'A-Me home! A-Me good! Good A-Me. Home. Home. Home.', 'A-Me home! A-Me good! Good A-Me. Home. Home. Home.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500895, '$c, no hurt A-Me. A-Me good.', '$c, no hurt A-Me. A-Me good.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500896, 'Danger. Danger! $c try hurt A-Me.', 'Danger. Danger! $c try hurt A-Me.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500897, 'Bad, $c. $c, bad!', 'Bad, $c. $c, bad!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500898, 'Ringo! You''re okay!', 'Ringo! You''re okay!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500899, 'Ringo? Wake up! Don''t worry, I''ll take care of you.', 'Ringo? Wake up! Don''t worry, I''ll take care of you.', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `locales_broadcast_text` WHERE `entry` IN (5500891, 5500892, 5500893, 5500894, 5500895, 5500896, 5500897, 5500898, 5500899);
INSERT INTO `locales_broadcast_text`
(`entry`, `male_text_loc4`, `female_text_loc4`)
VALUES
(5500891, '%s倒在地上。', '%s倒在地上。'),
(5500892, '%s 短暂停顿后站了起来。', '%s 短暂停顿后站了起来。'),
(5500893, '%s 在长时间的停顿后逐渐消失。', '%s 在长时间的停顿后逐渐消失。'),
(5500894, 'A-我回家！ A-我很好！好A-我。家。家。家。', 'A-我回家！ A-我很好！好A-我。家。家。家。'),
(5500895, '$c，没有伤害A-Me。 A-我很好。', '$c，没有伤害A-Me。 A-我很好。'),
(5500896, '危险。危险！ $c 尝试伤害 A-Me。', '危险。危险！ $c 尝试伤害 A-Me。'),
(5500897, '糟糕，$c。 $c，糟糕！', '糟糕，$c。 $c，糟糕！'),
(5500898, '林檎！你还好！', '林檎！你还好！'),
(5500899, '林檎？醒来！别担心，我会照顾你的。', '林檎？醒来！别担心，我会照顾你的。');

DELETE FROM `conditions` WHERE `condition_entry` IN (5500801, 5500802, 5500803, 5500804, 5500805, 5500806, 5500807, 5500808, 5500809, 5500810, 5500811, 5500812, 5500813, 5500814, 5500815, 5500816, 5500817, 5500818, 5500819, 5500820, 5500821, 5500822, 5500823, 5500824, 5500825, 5500826, 5500827, 5500828, 5500829, 5500830, 5500831, 5500832, 5500833, 5500834, 5500835, 5500836);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5500801, 36, 5500835, 0, 0, 0, 0),
(5500802, 25, 4, 100, 4245, 0, 0),
(5500803, 36, 5500836, 0, 0, 0, 0),
(5500804, 25, 4, 100, 0, 0, 3),
(5500834, 71, 0, 550801, 0, 0, 2),
(5500806, 71, 0, 550802, 0, 0, 2),
(5500807, 71, 0, 550803, 0, 0, 2),
(5500808, 71, 0, 550804, 0, 0, 2),
(5500809, 9, 4491, 1, 0, 0, 1),
(5500810, 16, 9997, 0, 0, 0, 2),
(5500811, 9, 4491, 1, 0, 0, 0),
(5500812, 25, 2, 0, 0, 0, 1),
(5500813, -2, 5500805, 5500812, 0, 0, 1),
(5500814, -2, 230130, 5500813, 0, 0, 0),
(5500815, 71, 1, 550805, 0, 0, 2),
(5500816, -1, 5500804, 5500804, 0, 0, 3),
(5500817, -2, 1000, 5500804, 0, 0, 2),
(5500818, 20, 6557, 30, 0, 0, 3),
(5500819, 71, 0, 550806, 0, 0, 3),
(5500820, 9, 7636, 1, 0, 0, 2),
(5500821, 15, 59, 2, 0, 0, 1),
(5500822, 2, 51636, 1, 0, 0, 2),
(5500823, -1, 5500820, 5500820, 0, 0, 2),
(5500824, -1, 5500822, 5500822, 0, 0, 2),
(5500825, 71, 1, 550808, 0, 0, 2),
(5500826, 71, 1, 550808, 0, 0, 0),
(5500827, -1, 85, 96, 5500823, 0, 1),
(5500828, 71, 0, 550807, 0, 0, 3),
(5500829, 9, 4291, 1, 0, 0, 0),
(5500830, 20, 9683, 25, 0, 0, 1),
(5500831, -1, 5500829, 5500830, 0, 0, 0),
(5500832, 20, 14528, 100, 0, 0, 3),
(5500833, 20, 14538, 100, 0, 0, 3),
(5500805, -1, 999, 999, 0, 0, 1),
(5500835, -1, 5500821, 96, 5500824, 0, 0),
(5500836, -2, 5500823, 5500835, 0, 0, 0);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(999, 43, 0, 0, 0, 0, 3),
(1000, 46, 0, 0, 0, 0, 2),
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` IN (1726, 1727, 1728, 1729, 1730, 1731, 1732, 1733, 1734, 1735, 1736, 1737, 1738, 1739, 1740, 1766) AND `script_id` IN (5500844, 5500845, 5500846, 5500847, 5500848, 5500849, 5500850, 5500851, 5500852, 5500853, 5500854, 5500855, 5500856, 5500857, 5500858, 5500859);
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(1726, 5500844, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1727, 5500845, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1728, 5500846, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1729, 5500847, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1730, 5500848, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1731, 5500849, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1732, 5500850, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1733, 5500851, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1734, 5500852, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1735, 5500853, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1736, 5500854, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1737, 5500855, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1738, 5500856, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1739, 5500857, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1740, 5500858, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)'),
(1766, 5500859, 5500831, 3, 'Lar''korwi Mate - a living player, not a GM, with 4291 incomplete and no mate within 25 yd (at_scent_larkorwi)');

DELETE FROM `gossip_menu` WHERE `entry` IN (5500860);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(5500860, 7041, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5500860);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(5500860, 0, 0, 'Show me your real face, demon.', 0, 1, 1, 0, 0, 5500860, 0, 0, NULL, 0, 5500836);

DELETE FROM `gossip_scripts` WHERE `id` IN (5500860);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500860, 0, 0, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the window closed (ungoro_crater.cpp:943)'),
(5500860, 0, 1, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser kept (ungoro_crater.cpp:886)'),
(5500860, 0, 2, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - she stops (ungoro_crater.cpp:887)'),
(5500860, 0, 3, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - no gossip (ungoro_crater.cpp:888)'),
(5500860, 0, 4, 1, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - laughs (ungoro_crater.cpp:950)'),
(5500860, 0, 5, 39, 5500840, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the transform in 10 s');

DELETE FROM `quest_start_scripts` WHERE `id` IN (4245, 4491);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4245, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the module loaded: its accept hook did it'),
(4245, 0, 1, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - stand (ungoro_crater.cpp:122)'),
(4245, 0, 2, 22, 250, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - faction 250 until her respawn (ungoro_crater.cpp:122)'),
(4245, 0, 3, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - IMMUNE_TO_NPC off (ungoro_crater.cpp:124)'),
(4245, 0, 4, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - in a fight: no start (ScriptedEscortAI Start)'),
(4245, 0, 5, 32, 5500801, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - an escort on: no second'),
(4245, 0, 6, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - no npc flags while escorting (ScriptedEscortAI Start)'),
(4245, 0, 7, 61, 5500835, 4294967295, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 5500835, 0, 0, 0, 0, 0, 'A-Me 01 - the escort, failed at her death or the loss of the escort'),
(4245, 0, 8, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - walk (ungoro_crater.cpp:124)'),
(4245, 0, 9, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the 40 points of her path'),
(4245, 0, 10, 115, 5500861, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the player check, first at 1 s'),
(4491, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the module loaded: its accept hook did it'),
(4491, 0, 1, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - stand (ungoro_crater.cpp:371)'),
(4491, 0, 2, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - IMMUNE_TO_NPC off (ungoro_crater.cpp:375)'),
(4491, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5391, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the start line to the player (ungoro_crater.cpp:375)'),
(4491, 0, 4, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - in a fight: no follow (FollowerAI StartFollow)'),
(4491, 0, 5, 32, 5500803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - a follow on: no second (FollowerAI StartFollow)'),
(4491, 0, 6, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - no npc flags while following (FollowerAI StartFollow)'),
(4491, 0, 7, 22, 113, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - faction 113 (ungoro_crater.cpp:376)'),
(4491, 0, 8, 114, 0, 550801, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - following'),
(4491, 0, 9, 61, 5500836, 4294967295, 1, 7, 0, 0, 0, 0, 0, 0, 5500814, 5500836, 0, 0, 0, 0, 0, 'Ringo - the follow, lost at his death or his player gone out of a fight'),
(4491, 0, 10, 20, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1.5707964, 0, 'Ringo - follows the player at 2 yd (FollowerAI StartFollow)'),
(4491, 0, 11, 115, 5500868, 2501, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the follow check, first at 2.5 s'),
(4491, 0, 12, 115, 5500869, 30000, 0, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the first faint in 30-60 s (ungoro_crater.cpp:183)');

DELETE FROM `creature_ai_events` WHERE `id` IN (5500861, 5500862, 5500863, 5500864, 5500865, 5500866, 5500867, 5500868, 5500869, 5500870, 5500871, 5500872, 5500873, 5500874, 5500875, 5500876, 5500877, 5500878, 5500879, 5500880, 5500881, 5500882, 5500883, 5500884, 5500885, 5500886, 5500887, 5500888, 5500889, 5500890);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5500861, 9623, 5500801, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 5500861, 0, 0, 'A-Me 01 - the escort player check, out of a fight'),
(5500862, 9623, 5500801, 6, 0, 100, 0, 0, 0, 0, 0, 5500862, 0, 0, 'A-Me 01 - death during the escort'),
(5500863, 9623, 5500801, 4, 0, 100, 0, 0, 0, 0, 0, 5500863, 0, 0, 'A-Me 01 - aggro during the escort'),
(5500864, 9623, 5500801, 29, 0, 100, 1, 2, 0, 0, 0, 5500864, 0, 0, 'A-Me 01 - point 0 of her path'),
(5500865, 9623, 5500801, 29, 0, 100, 1, 2, 19, 0, 0, 5500865, 0, 0, 'A-Me 01 - point 19 of her path'),
(5500866, 9623, 5500801, 29, 0, 100, 1, 2, 37, 0, 0, 5500866, 0, 0, 'A-Me 01 - point 37 of her path'),
(5500867, 9623, 5500801, 29, 0, 100, 1, 2, 39, 0, 0, 5500867, 0, 0, 'A-Me 01 - point 39 of her path'),
(5500868, 9999, 5500803, 1, 0, 100, 2177, 300, 300, 300, 300, 5500868, 0, 0, 'Ringo - the follow check, out of a fight'),
(5500869, 9999, 5500834, 1, 0, 100, 2176, 30000, 60000, 0, 0, 5500869, 0, 0, 'Ringo - the faint, out of a fight, following'),
(5500870, 9999, 5500803, 8, 0, 100, 1, 15591, -1, 0, 0, 5500870, 0, 0, 'Ringo - hit by Ringo''s Canteen'),
(5500871, 9999, 5500803, 10, 0, 100, 1, 256, 5, 0, 0, 5500871, 0, 0, 'Ringo - a unit within 5 yd, out of a fight'),
(5500872, 9999, 5500803, 7, 0, 100, 1024, 0, 0, 0, 0, 5500872, 0, 0, 'Ringo - an evade during the follow'),
(5500873, 9999, 5500803, 6, 0, 100, 0, 0, 0, 0, 0, 5500873, 0, 0, 'Ringo - death during the follow'),
(5500874, 10290, 0, 1, 0, 100, 129, 1000, 1000, 2000, 2000, 5500874, 0, 0, 'Captured Felwood Ooze - the seek, 1 s then every 2 s'),
(5500875, 10290, 5500819, 1, 0, 100, 129, 1000, 1000, 1, 1, 5500875, 0, 0, 'Captured Felwood Ooze - the merge try, from 1 s on at each update'),
(5500876, 14527, 0, 7, 0, 100, 1024, 0, 0, 0, 0, 5500876, 0, 0, 'Simone - her reset at an evade'),
(5500877, 14527, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5500876, 0, 0, 'Simone - her reset at her spawn'),
(5500878, 14527, 0, 0, 0, 100, 137, 5000, 10000, 5000, 10000, 5500878, 0, 0, 'Simone - Fool''s Plight'),
(5500879, 14533, 0, 11, 0, 100, 1, 0, 0, 0, 0, 5500879, 0, 0, 'the Seductress - her vanish timer at her summon'),
(5500880, 14533, 999, 38, 0, 100, 129, 0, 0, 1, 1, 5500880, 0, 0, 'the Seductress - after 20 min, out of a fight'),
(5500881, 14533, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5500881, 0, 0, 'the Seductress - aggro'),
(5500882, 14533, 0, 0, 0, 100, 129, 0, 0, 1, 1, 5500882, 0, 0, 'the Seductress - her threat list, each update'),
(5500883, 14533, 0, 0, 0, 100, 129, 5000, 5000, 2000, 2000, 5500883, 0, 0, 'the Seductress - the Devourer''s threat list, 5 s then every 2 s'),
(5500884, 14533, 0, 0, 0, 100, 137, 3000, 6000, 45000, 45000, 5500884, 0, 0, 'the Seductress - Temptress'' Kiss'),
(5500885, 14533, 0, 0, 0, 100, 137, 3000, 6000, 8000, 12000, 5500885, 0, 0, 'the Seductress - Chain Lightning'),
(5500886, 14533, 0, 1, 0, 100, 129, 7500, 7500, 2500, 2500, 5500886, 0, 0, 'the Seductress - the split check, out of a fight'),
(5500887, 14533, 0, 21, 0, 100, 0, 0, 0, 0, 0, 5500887, 0, 0, 'the Seductress - home'),
(5500888, 14538, 0, 4, 0, 100, 0, 0, 0, 0, 0, 5500888, 0, 0, 'the Devourer - aggro'),
(5500889, 14538, 0, 7, 0, 100, 1024, 0, 0, 0, 0, 5500889, 0, 0, 'the Devourer - an evade'),
(5500890, 14538, 0, 1, 0, 100, 129, 7500, 7500, 2500, 2500, 5500890, 0, 0, 'the Devourer - the split check, out of a fight');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5500861, 5500862, 5500863, 5500864, 5500865, 5500866, 5500867, 5500868, 5500869, 5500870, 5500871, 5500872, 5500873, 5500874, 5500875, 5500876, 5500878, 5500879, 5500880, 5500881, 5500882, 5500883, 5500884, 5500885, 5500886, 5500887, 5500888, 5500889, 5500890);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500861, 0, 0, 62, 5500835, 0, 0, 0, 5500835, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500802, 'A-Me 01 - the player and his group lost: the escort fails (ScriptedEscortAI)'),
(5500861, 0, 1, 115, 5500861, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500801, 'A-Me 01 - the next check in 5 s'),
(5500862, 0, 0, 70, 4245, 0, 0, 0, 5500835, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - her death fails 4245 for the group (ScriptedEscortAI JustDied)'),
(5500862, 0, 1, 62, 5500835, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the escort over (its failure script not run twice)'),
(5500863, 0, 0, 32, 85, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - no line on a player (ungoro_crater.cpp:91)'),
(5500863, 0, 1, 0, 0, 0, 0, 0, 5500835, 0, 21, 16, 5500895, 5500896, 5500897, 0, 0, 0, 0, 0, 0, 'A-Me 01 - one of three aggro lines with an escort player (ungoro_crater.cpp:99)'),
(5500864, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5062, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - point 0, the start line (ungoro_crater.cpp:76)'),
(5500865, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5063, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - point 19, the progress line (ungoro_crater.cpp:79)'),
(5500866, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500894, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - point 37, the end line (ungoro_crater.cpp:82)'),
(5500866, 0, 1, 7, 4245, 0, 2, 0, 5500835, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - point 37, 4245 to the group (ungoro_crater.cpp:84)'),
(5500867, 0, 0, 39, 5500837, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - her last point: the end after its 5 s wait (ScriptedEscortAI)'),
(5500868, 0, 0, 62, 5500836, 0, 0, 0, 5500836, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500816, 'Ringo - his player and group beyond 100 yd: he vanishes, no fail (ScriptedFollowerAI)'),
(5500868, 0, 1, 32, 5500808, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - in the show his quest is not asked'),
(5500868, 0, 2, 62, 5500836, 0, 0, 0, 5500836, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500809, 'Ringo - his player without 4491 incomplete: he vanishes (ScriptedFollowerAI)'),
(5500869, 0, 0, 114, 0, 550802, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - fainted (ungoro_crater.cpp:226)'),
(5500869, 0, 1, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the follow paused (FollowerAI SetFollowPaused)'),
(5500869, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5396, 5397, 5394, 5395, 0, 0, 0, 0, 0, 'Ringo - one of four faint lines (ungoro_crater.cpp:231)'),
(5500869, 0, 3, 28, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - asleep (ungoro_crater.cpp:245)'),
(5500869, 0, 4, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - faction 35 (ungoro_crater.cpp:247)'),
(5500870, 0, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the canteen: stand (ungoro_crater.cpp:218)'),
(5500870, 0, 1, 22, 113, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - faction 113 first (ungoro_crater.cpp:253)'),
(5500870, 0, 2, 32, 5500808, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - in the show no more (ungoro_crater.cpp:274)'),
(5500870, 0, 3, 115, 5500869, 60000, 0, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500806, 'Ringo - the next faint in 60-120 s, counted from now (ungoro_crater.cpp:348)'),
(5500870, 0, 4, 115, 5500869, 30000, 0, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500807, 'Ringo - fainted at an evade: the reset time 30-60 s'),
(5500870, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5400, 5399, 5398, 5401, 0, 0, 0, 0, 0, 'Ringo - one of four wake lines (ungoro_crater.cpp:261)'),
(5500870, 0, 6, 114, 0, 550801, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - following again'),
(5500870, 0, 7, 20, 14, 0, 0, 0, 5500836, 0, 21, 16, 0, 0, 0, 0, 2, 0, 0, 1.5707964, 0, 'Ringo - follows his player again (FollowerAI SetFollowPaused)'),
(5500871, 0, 0, 32, 5500808, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the show on already (ungoro_crater.cpp:200)'),
(5500871, 0, 1, 32, 5500810, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - Spraggle only'),
(5500871, 0, 2, 7, 4491, 0, 2, 0, 5500836, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500811, 'Ringo - 4491 to the group of a player who holds it incomplete (ungoro_crater.cpp:207)'),
(5500871, 0, 3, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - he stops (FollowerAI SetFollowComplete)'),
(5500871, 0, 4, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - keeps this Spraggle, slot 0, for the show (ungoro_crater.cpp:210)'),
(5500871, 0, 5, 114, 0, 550804, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the show (ungoro_crater.cpp:211)'),
(5500871, 0, 6, 115, 5500869, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Ringo - no faint in the show'),
(5500871, 0, 7, 39, 5500838, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the show, from his arrival'),
(5500872, 0, 0, 39, 5500839, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 5500808, 'Ringo - a fight in the show: his reset forgets Spraggle, he goes (ungoro_crater.cpp:186)'),
(5500872, 0, 1, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5500838, 0, 0, 0, 0, 0, 0, 0, 5500808, 'Ringo - the show over'),
(5500872, 0, 2, 32, 5500808, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500872, 0, 3, 115, 5500869, 30000, 0, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500834, 'Ringo - the reset faint time 30-60 s (ungoro_crater.cpp:183)'),
(5500872, 0, 4, 20, 14, 0, 0, 0, 5500836, 0, 21, 16, 0, 0, 0, 0, 2, 0, 0, 1.5707964, 5500834, 'Ringo - back to his player (FollowerAI EnterEvadeMode)'),
(5500872, 0, 5, 114, 0, 550803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500806, 'Ringo - asleep through the reset: its faint time is 30-60 s'),
(5500873, 0, 0, 70, 4491, 0, 0, 0, 5500836, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500817, 'Ringo - his death fails 4491 for the group (FollowerAI JustDied)'),
(5500873, 0, 1, 62, 5500836, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the follow over (its failure script not run)'),
(5500873, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his state cleared for his respawn'),
(5500874, 0, 0, 20, 14, 0, 0, 0, 6557, 30, 8, 16, 0, 0, 0, 0, 2, 0, 0, 0, 0, 'Captured Felwood Ooze - follows the nearest Primal Ooze within 30 yd (ungoro_crater.cpp:440)'),
(5500874, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500818, 'Captured Felwood Ooze - none: gone (ungoro_crater.cpp:442)'),
(5500875, 0, 0, 32, 268, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Felwood Ooze - tried only standing, as at the end of a follow move (ungoro_crater.cpp:452)'),
(5500875, 0, 1, 15, 16032, 16384, 0, 0, 6557, 5, 8, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Felwood Ooze - Merging Oozes on a Primal Ooze within 5 yd (ungoro_crater.cpp:455)'),
(5500875, 0, 2, 114, 0, 550806, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Felwood Ooze - merged: no more tries (ungoro_crater.cpp:456)'),
(5500876, 0, 0, 2, 147, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - gossip (ungoro_crater.cpp:814)'),
(5500876, 0, 1, 103, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - seen'),
(5500876, 0, 2, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5500840, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - a transform under way ends (ungoro_crater.cpp:817)'),
(5500876, 0, 3, 10, 14528, 0, 0, 0, 0, 0, 0, 0, 262144, 0, -1, 7, 0, 0, 0, 6.2831853, 5500832, 'Precious - at her when none is within 100 yd (ungoro_crater.cpp:823)'),
(5500876, 0, 4, 103, 1, 0, 0, 0, 14528, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Precious - seen (ungoro_crater.cpp:821)'),
(5500876, 0, 5, 20, 14, 0, 0, 0, 14528, 100, 8, 18, 0, 0, 0, 0, 2, 0, 0, 1.5707964, 0, 'Precious - follows her (ungoro_crater.cpp:830)'),
(5500878, 0, 0, 15, 23504, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - Fool''s Plight (ungoro_crater.cpp:921)'),
(5500879, 0, 0, 115, 5500880, 1200000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - her vanish in 20 min (ungoro_crater.cpp:572)'),
(5500880, 0, 0, 103, 0, 0, 0, 0, 14538, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Devourer - her vanish out of a fight (ungoro_crater.cpp:730), the nearest within 100 yd hidden'),
(5500880, 0, 1, 18, 0, 0, 0, 0, 14538, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Devourer - her vanish out of a fight (ungoro_crater.cpp:730), the nearest within 100 yd despawned'),
(5500880, 0, 2, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - her vanish hidden'),
(5500880, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - her vanish despawned'),
(5500881, 0, 0, 26, 0, 0, 0, 0, 14538, 100, 8, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Devourer - attacks her attacker (ungoro_crater.cpp:642)'),
(5500881, 0, 1, 39, 5500841, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 5500827, 'the Seductress - not a Hunter with 7636 incomplete: The Cleaner (ungoro_crater.cpp:647)'),
(5500882, 0, 0, 39, 5500841, 0, 0, 0, 0, 0, 2, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - a second unit on her threat list: The Cleaner (ungoro_crater.cpp:752)'),
(5500883, 0, 0, 39, 5500842, 0, 0, 0, 14538, 100, 8, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - the Devourer''s threat list (ungoro_crater.cpp:761)'),
(5500884, 0, 0, 15, 23205, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - Temptress'' Kiss (ungoro_crater.cpp:770)'),
(5500885, 0, 0, 15, 23206, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - Chain Lightning (ungoro_crater.cpp:778)'),
(5500886, 0, 0, 33, 0, 0, 0, 0, 14538, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 5500805, 'the Devourer - in a fight while she is out of one: it evades (ungoro_crater.cpp:743)'),
(5500887, 0, 0, 18, 0, 0, 0, 0, 14538, 100, 29, 18, 0, 0, 0, 0, 0, 0, 0, 0, 121, 'the Devourer - a dead one''s corpse gone at her reach home (ungoro_crater.cpp:603)'),
(5500887, 0, 1, 10, 14538, 0, 0, 0, 0, 0, 0, 0, 262146, 0, -1, 7, 0, 0, 0, 6.2831853, 5500833, 'the Devourer - a new one at her when none lives within 100 yd (ungoro_crater.cpp:599)'),
(5500888, 0, 0, 26, 0, 0, 0, 0, 14533, 100, 8, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - attacks its attacker (ungoro_crater.cpp:509)'),
(5500889, 0, 0, 18, 0, 0, 0, 0, 14533, 100, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 121, 'the Devourer - her corpse near: it goes (ungoro_crater.cpp:518)'),
(5500890, 0, 0, 33, 0, 0, 0, 0, 14533, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 5500805, 'the Seductress - in a fight while it is out of one: she evades (ungoro_crater.cpp:546)');

DELETE FROM `generic_scripts` WHERE `id` IN (5500835, 5500836, 5500837, 5500838, 5500839, 5500840, 5500841, 5500842, 5500843, 5500844, 5500845, 5500846, 5500847, 5500848, 5500849, 5500850, 5500851, 5500852, 5500853, 5500854, 5500855, 5500856, 5500857, 5500858, 5500859);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500835, 0, 0, 70, 4245, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - lost or dead: 4245 failed (ScriptedEscortAI)'),
(5500835, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'A-Me 01 - gone, back at her spawn (ScriptedEscortAI)'),
(5500836, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his state cleared for his respawn'),
(5500836, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Ringo - lost: gone, no fail (ScriptedFollowerAI)'),
(5500837, 5001, 0, 32, 5500801, 0, 1, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the escort over already: nothing'),
(5500837, 5001, 1, 62, 5500835, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - the end of her path (ScriptedEscortAI)'),
(5500837, 5001, 2, 4, 147, 2, 1, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - quest giver again'),
(5500837, 5001, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A-Me 01 - gone (ScriptedEscortAI)'),
(5500838, 1000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 1000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 1000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 1000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 1000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 1000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 5402, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the first line (ungoro_crater.cpp:298)'),
(5500838, 4000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 4000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 4000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 4000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 4000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 4000, 5, 0, 0, 0, 0, 0, 0, 0, 31, 2578, 5500898, 0, 0, 0, 0, 0, 0, 0, 0, 'Spraggle - his line (ungoro_crater.cpp:302)'),
(5500838, 9000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 9000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 9000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 9000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 9000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 9000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 5403, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his line (ungoro_crater.cpp:306)'),
(5500838, 10000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 10000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 10000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 10000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 10000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 10000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 5500891, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the faint emote (ungoro_crater.cpp:310)'),
(5500838, 10000, 6, 28, 3, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - asleep (SetFaint in the show, no line)'),
(5500838, 10000, 7, 22, 35, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - faction 35'),
(5500838, 19000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 19000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 19000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 19000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 19000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 19000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 5500892, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the wake emote (ungoro_crater.cpp:315)'),
(5500838, 19000, 6, 28, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - stand (ClearFaint in the show)'),
(5500838, 19000, 7, 22, 113, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - faction 113 (ClearFaint, before its return)'),
(5500838, 20000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 20000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 20000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 20000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 20000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 20000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 5404, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his line (ungoro_crater.cpp:320)'),
(5500838, 23000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 23000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 23000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 23000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 23000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 23000, 5, 0, 0, 0, 0, 0, 0, 0, 31, 2578, 5500899, 0, 0, 0, 0, 0, 0, 0, 0, 'Spraggle - his line (ungoro_crater.cpp:324)'),
(5500838, 33000, 0, 114, 1, 550805, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - his Spraggle asked for (ungoro_crater.cpp:288)'),
(5500838, 33000, 1, 114, 1, 0, 0, 0, 0, 0, 31, 2576, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Ringo - his Spraggle there and alive'),
(5500838, 33000, 2, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - no Spraggle: the show over (ungoro_crater.cpp:289)'),
(5500838, 33000, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 5500815, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500838, 33000, 4, 32, 5500815, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - nothing more'),
(5500838, 33000, 5, 0, 0, 0, 0, 0, 0, 0, 0, 2560, 5500893, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the last emote (ungoro_crater.cpp:328)'),
(5500838, 38000, 0, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - the show done (ungoro_crater.cpp:331)'),
(5500838, 38000, 1, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500839, 0, 0, 20, 14, 0, 0, 0, 5500836, 0, 21, 16, 0, 0, 0, 0, 2, 0, 0, 1.5707964, 0, 'Ringo - back to his player (FollowerAI RETURNING)'),
(5500839, 1001, 1, 62, 5500836, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - no Spraggle kept: the show over'),
(5500839, 1001, 2, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ringo - gone (FollowerAI SetFollowComplete)'),
(5500840, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser not found yet'),
(5500840, 5000, 0, 1, 5, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the shout at 5 s (ungoro_crater.cpp:900)'),
(5500840, 10001, 0, 114, 1, 550808, 0, 0, 0, 0, 31, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser still on the map (ungoro_crater.cpp:837)'),
(5500840, 10001, 1, 10, 14533, 0, 0, 0, 0, 0, 0, 512, 262144, 0, -1, 7, 0, 0, 0, 6.2831853, 5500825, 'the Seductress - at her (ungoro_crater.cpp:849)'),
(5500840, 10001, 2, 10, 14538, 0, 0, 0, 14528, 100, 8, 528, 65538, 0, -1, 7, 0, 0, 0, 6.2831853, 5500825, 'the Devourer - at Precious, the nearest within 100 yd (ungoro_crater.cpp:866)'),
(5500840, 10001, 3, 103, 0, 0, 0, 0, 14528, 100, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 5500826, 'Precious - (ungoro_crater.cpp:878) hidden'),
(5500840, 10001, 4, 18, 0, 0, 0, 0, 14528, 100, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 5500826, 'Precious - (ungoro_crater.cpp:878) despawned'),
(5500840, 10001, 5, 103, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 5500825, 'Simone - (ungoro_crater.cpp:860) hidden'),
(5500840, 10001, 6, 18, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 5500825, 'Simone - (ungoro_crater.cpp:860) despawned'),
(5500840, 10001, 7, 32, 5500825, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - transformed: nothing more'),
(5500840, 10001, 8, 2, 147, 1, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser gone: gossip again (ungoro_crater.cpp:839)'),
(5500840, 10001, 9, 20, 2, 1, 0, 1, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - her walk again (ungoro_crater.cpp:843)'),
(5500841, 0, 0, 32, 5500828, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - called once'),
(5500841, 0, 1, 114, 0, 550807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - The Cleaner called'),
(5500841, 0, 2, 10, 14503, 1200000, 0, 0, 0, 0, 0, 4, 262144, 5500843, -1, 1, 0, 0, 0, 6.2831853, 0, 'The Cleaner - at her, 20 min (ungoro_crater.cpp:659)'),
(5500841, 1, 3, 32, 1000, 0, 1, 0, 0, 0, 0, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - still here: no Cleaner came (ungoro_crater.cpp:655)'),
(5500841, 1, 4, 103, 0, 0, 0, 0, 14538, 100, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Devourer - hidden'),
(5500841, 1, 5, 18, 0, 0, 0, 0, 14538, 100, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Devourer - despawned'),
(5500841, 1, 6, 103, 0, 0, 0, 0, 0, 0, 0, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - hidden'),
(5500841, 1, 7, 18, 0, 0, 0, 0, 0, 0, 0, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - despawned'),
(5500842, 0, 0, 39, 5500841, 0, 0, 0, 0, 0, 2, 272, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - a second unit on the Devourer threat list: The Cleaner'),
(5500843, 0, 0, 99, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Cleaner - her threat list (ungoro_crater.cpp:662)'),
(5500843, 0, 1, 99, 1, 0, 0, 0, 14538, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Cleaner - the Devourer''s threat list (ungoro_crater.cpp:679)'),
(5500843, 0, 2, 103, 0, 0, 0, 0, 14538, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Devourer - hidden'),
(5500843, 0, 3, 18, 0, 0, 0, 0, 14538, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Devourer - despawned'),
(5500843, 0, 4, 103, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - hidden'),
(5500843, 0, 5, 18, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Seductress - despawned'),
(5500844, 0, 0, 61, 5500844, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1726 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500844, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7286.01, -2125.06, -272.114, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500845, 0, 0, 61, 5500845, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1727 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500845, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7208.42, -2027.09, -271.74, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500846, 0, 0, 61, 5500846, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1728 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500846, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7170.02, -1852.79, -272.988, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500847, 0, 0, 61, 5500847, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1729 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500847, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7395.19, -1735.68, -279.763, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500848, 0, 0, 61, 5500848, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1730 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500848, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7449.9, -2111.57, -271.766, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500849, 0, 0, 61, 5500849, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1731 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500849, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7463.35, -1957.64, -272.532, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500850, 0, 0, 61, 5500850, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1732 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500850, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7509.58, -1946.56, -270.537, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500851, 0, 0, 61, 5500851, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1733 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500851, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7516.87, -1829.76, -272.647, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500852, 0, 0, 61, 5500852, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1734 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500852, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7594.12, -1771.62, -273.612, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500853, 0, 0, 61, 5500853, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1735 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500853, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7748.9, -1721.14, -271.909, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500854, 0, 0, 61, 5500854, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1736 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500854, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7768.61, -1957.63, -272.126, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500855, 0, 0, 61, 5500855, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1737 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500855, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7612.56, -1930.87, -271.828, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500856, 0, 0, 61, 5500856, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1738 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500856, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7952.2, -1792.01, -272.893, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500857, 0, 0, 61, 5500857, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1739 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500857, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7895.29, -1623.62, -269.707, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500858, 0, 0, 61, 5500858, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1740 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500858, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7874.18, -1806.3, -271.459, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)'),
(5500859, 0, 0, 61, 5500859, 60, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lar''korwi trigger 1766 - its 60 s cooldown, else nothing (ungoro_crater.cpp:400)'),
(5500859, 0, 1, 10, 9683, 120000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -7308.71, -2001.47, -272.451, 3.3, 0, 'Lar''korwi Mate - at the trigger''s centre, 2 min (ungoro_crater.cpp:402)');

DELETE FROM `creature_movement_template` WHERE `entry` = 9623;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(9623, 1, -6383.07, -1964.37, -258.709, 100, 0, 0, 0),
(9623, 2, -6393.65, -1949.57, -261.449, 100, 0, 0, 0),
(9623, 3, -6397.85, -1931.1, -263.366, 100, 0, 0, 0),
(9623, 4, -6397.5, -1921.47, -263.876, 100, 0, 0, 0),
(9623, 5, -6389.63, -1910, -259.601, 100, 0, 0, 0),
(9623, 6, -6380.07, -1905.45, -255.858, 100, 0, 0, 0),
(9623, 7, -6373.44, -1900.28, -254.774, 100, 0, 0, 0),
(9623, 8, -6372.87, -1893.5, -255.678, 100, 0, 0, 0),
(9623, 9, -6379.73, -1877.63, -259.654, 100, 0, 0, 0),
(9623, 10, -6380.26, -1871.14, -260.617, 100, 0, 0, 0),
(9623, 11, -6373.83, -1855.62, -259.566, 100, 0, 0, 0),
(9623, 12, -6368.82, -1847.77, -259.246, 100, 0, 0, 0),
(9623, 13, -6370.9, -1835.04, -260.212, 100, 0, 0, 0),
(9623, 14, -6376.59, -1821.59, -260.856, 100, 0, 0, 0),
(9623, 15, -6381.93, -1810.43, -266.18, 100, 0, 0, 0),
(9623, 16, -6396.71, -1807.12, -269.329, 100, 0, 0, 0),
(9623, 17, -6400.27, -1795.05, -269.744, 100, 0, 0, 0),
(9623, 18, -6402.68, -1747.51, -272.961, 100, 0, 0, 0),
(9623, 19, -6397, -1710.05, -273.719, 100, 0, 0, 0),
(9623, 20, -6388.11, -1676.33, -272.133, 100, 5000, 0, 0),
(9623, 21, -6370.71, -1638.64, -272.031, 100, 0, 0, 0),
(9623, 22, -6366.71, -1592.65, -272.201, 100, 0, 0, 0),
(9623, 23, -6333.87, -1534.6, -270.493, 100, 0, 0, 0),
(9623, 24, -6305.36, -1477.91, -269.518, 100, 0, 0, 0),
(9623, 25, -6311.59, -1419.02, -267.622, 100, 0, 0, 0),
(9623, 26, -6330.01, -1400.06, -266.425, 100, 0, 0, 0),
(9623, 27, -6356.02, -1392.61, -267.123, 100, 0, 0, 0),
(9623, 28, -6370.86, -1386.18, -270.218, 100, 0, 0, 0),
(9623, 29, -6381.53, -1369.78, -272.11, 100, 0, 0, 0),
(9623, 30, -6405.38, -1321.52, -271.699, 100, 0, 0, 0),
(9623, 31, -6406.58, -1307.57, -271.802, 100, 0, 0, 0),
(9623, 32, -6386.33, -1286.85, -272.074, 100, 0, 0, 0),
(9623, 33, -6364.25, -1264.71, -269.075, 100, 0, 0, 0),
(9623, 34, -6343.64, -1239.84, -268.364, 100, 0, 0, 0),
(9623, 35, -6335.57, -1202.45, -271.515, 100, 0, 0, 0),
(9623, 36, -6325.62, -1184.46, -270.461, 100, 0, 0, 0),
(9623, 37, -6317.8, -1177.67, -269.792, 100, 0, 0, 0),
(9623, 38, -6303.02, -1180.25, -269.332, 100, 0, 0, 0),
(9623, 39, -6301.98, -1184.79, -269.371, 100, 1000, 0, 0),
(9623, 40, -6297.58, -1186.41, -268.962, 100, 5000, 0, 0);

-- 2026-11-16 Un'Goro Crater rows, second part: Precious as the C++ holds it. The C++ keeps the Precious it found or
-- summoned at Simone's reset by its guid, makes it follow her (ungoro_crater.cpp:826-830), and at the transform takes
-- that one wherever it is, the nearest living one within 100 yd only when it is gone or dead (ungoro_crater.cpp:851-853).
-- The rows found it by a 100 yd search alone, at the follow and at the transform. Here the summon starts 5500801 on the
-- new Precious: it follows her and she keeps it (remembered slot 1, kept through her reset); the reset clears the slot
-- first and keeps the nearest Precious within 100 yd last; the transform marks object data index 2 when the kept one is
-- alive, summons the Devourer at it and hides and despawns it, and takes the nearest within 100 yd only without the mark
-- (conditions 5500837-5500843). Each id is deleted before it is inserted, under the guard of the Un'Goro Crater rows (the
-- units and the trigger by their script names), so it is safe to run twice. Needs a core whose REMEMBER_UNIT reads
-- datalong3 (keep). Restart the world server after it (read at boot).
DELETE FROM `conditions` WHERE `condition_entry` IN (5500837, 5500838, 5500839, 5500840, 5500841, 5500842, 5500843) AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500837, -1, 5500825, 116, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500838, 71, 2, 550809, 0, 0, 2 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500839, 71, 2, 550809, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500840, 71, 2, 550809, 0, 0, 3 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500841, 71, 2, 550809, 0, 0, 1 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500842, -1, 5500825, 5500840, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5500843, -1, 5500826, 5500841, 0, 0, 0 FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
DELETE FROM `creature_ai_scripts` WHERE `id` = 5500876 AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 0, 2, 147, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - gossip (ungoro_crater.cpp:814)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 1, 103, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - seen' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 2, 31, 0, 0, 0, 0, 0, 0, 0, 0, 5500840, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - a transform under way ends (ungoro_crater.cpp:817)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 3, 107, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - no Precious kept yet (ungoro_crater.cpp:826)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 4, 10, 14528, 0, 0, 0, 0, 0, 0, 4, 262144, 5500801, -1, 7, 0, 0, 0, 6.2831853, 5500832, 'Precious - at her when none is within 100 yd, it follows her and she keeps it (ungoro_crater.cpp:823)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 5, 103, 1, 0, 0, 0, 14528, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Precious - seen (ungoro_crater.cpp:821)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 6, 20, 14, 0, 0, 0, 14528, 100, 8, 18, 0, 0, 0, 0, 2, 0, 0, 1.5707964, 0, 'Precious - follows her (ungoro_crater.cpp:830)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500876, 0, 7, 107, 1, 0, 1, 0, 14528, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - keeps the nearest Precious within 100 yd, slot 1 (ungoro_crater.cpp:829)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
DELETE FROM `generic_scripts` WHERE `id` IN (5500801, 5500840) AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500801, 0, 0, 20, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1.5707964, 0, 'Precious - follows her (ungoro_crater.cpp:830)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500801, 0, 1, 107, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - keeps this Precious, slot 1, through her reset (ungoro_crater.cpp:829)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 0, 0, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser not found yet' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 0, 1, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - no kept Precious found yet' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 5000, 0, 1, 5, 0, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Simone - the shout at 5 s (ungoro_crater.cpp:900, 894, while she is alive)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 0, 114, 1, 550808, 0, 0, 0, 0, 31, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - the chooser still on the map (ungoro_crater.cpp:837)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 1, 114, 2, 550809, 0, 0, 1, 0, 31, 528, 0, 0, 0, 0, 0, 0, 0, 0, 5500837, 'Simone - the kept Precious alive (ungoro_crater.cpp:851)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 2, 10, 14533, 0, 0, 0, 0, 0, 0, 512, 262144, 0, -1, 7, 0, 0, 0, 6.2831853, 5500825, 'the Seductress - at her (ungoro_crater.cpp:849)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 3, 10, 14538, 0, 0, 0, 1, 0, 31, 528, 65538, 0, -1, 7, 0, 0, 0, 6.2831853, 5500838, 'the Devourer - at the kept Precious (ungoro_crater.cpp:866)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 4, 10, 14538, 0, 0, 0, 14528, 100, 8, 528, 65538, 0, -1, 7, 0, 0, 0, 6.2831853, 5500842, 'the Devourer - at the nearest Precious within 100 yd when none kept is alive (ungoro_crater.cpp:852)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 5, 103, 0, 0, 0, 0, 1, 0, 31, 530, 0, 0, 0, 0, 0, 0, 0, 0, 5500839, 'Precious - the kept one hidden (ungoro_crater.cpp:878)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 6, 18, 0, 0, 0, 0, 1, 0, 31, 530, 0, 0, 0, 0, 0, 0, 0, 0, 5500839, 'Precious - the kept one despawned (ungoro_crater.cpp:878)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 7, 103, 0, 0, 0, 0, 14528, 100, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 5500843, 'Precious - the nearest within 100 yd hidden, when none kept is alive (ungoro_crater.cpp:852)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 8, 18, 0, 0, 0, 0, 14528, 100, 8, 530, 0, 0, 0, 0, 0, 0, 0, 0, 5500843, 'Precious - the nearest within 100 yd despawned, when none kept is alive (ungoro_crater.cpp:852)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 9, 103, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 5500825, 'Simone - (ungoro_crater.cpp:860) hidden' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 10, 18, 0, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 5500825, 'Simone - (ungoro_crater.cpp:860) despawned' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 11, 32, 5500825, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - transformed: nothing more' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 12, 2, 147, 1, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Simone - the chooser gone: gossip again (ungoro_crater.cpp:839, 894, while she is alive)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5500840, 10001, 13, 20, 2, 1, 0, 1, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Simone - her walk again (ungoro_crater.cpp:843)' FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9623 AND `script_name` = 'npc_ame01') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 9999 AND `script_name` = 'npc_ringo') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 10290 AND `script_name` = 'mob_captured_felwood_ooze') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14527 AND `script_name` = 'npc_simone_the_inconspicuous') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14533 AND `script_name` = 'npc_simone_seductress') AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 14538 AND `script_name` = 'npc_precious_the_devourer') AND EXISTS (SELECT 1 FROM `scripted_areatrigger` WHERE `entry` = 1726 AND `script_name` = 'at_scent_larkorwi');
