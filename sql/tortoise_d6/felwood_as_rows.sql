-- Felwood (map 1): the scripts of mod-zone-felwood as rows -- the druids' pages and the Cenarion Beacon (4101, 4102),
-- Niby's show (7603), the oozes' self casts, the escorts of Arko'narin (5203) and Arei (4261), the 29 corrupted plants and
-- the Irontree Woods trigger 3587 (7632). From the module at 92dca612b (its parent on fork/1181dev).
--
-- The C++ keeps its script names (npcs_riverbreeze_and_silversky, npc_niby_the_almighty, npc_cursed_ooze,
-- npc_tainted_ooze, npc_captured_arkonarin, npc_arei, go_corrupted_plant, at_irontree_wood): mod-zone-felwood is the
-- switch. Loaded, a script found by name comes first, so the ai_name, the gossip menu and the creature_ai_* rows of the
-- units are never read. The quest start scripts run after the module's accept hook and the plants' end scripts after
-- their reward hook (it answers not handled), so each of those begins with the script-loaded test (230121) and steps out
-- on a module world. Niby's hook answers handled, so his end script never runs there. The trigger's C++ answers handled
-- when it acts, and its row's condition is false otherwise. Not loaded, the units run EventAI and the rows run. Nothing
-- here touches script_name or script_waypoint.
--
-- The C++ (felwood.cpp): the druids show 2848 / 2849 after the reward of 4101 / 4102 with the option that casts the
-- Cenarion Beacon on the player, else 2845 / 2843 to the other team, else 2844 / 2842. Niby, at the reward of 7603, walks
-- to his spot, faces 1.2, says two lines, summons Pollo Grande, and Impsy (within 20 yd) mocks him, then he goes home and
-- is a quest giver again (54 s, without Impsy 51.7 s). The oozes cast on themselves 3 s into a fight, then every 60 s.
-- Arko'narin, at the accept of 5203, stands, leaves her cage and walks her 112 points with her lines, the chest and her
-- strength at 38-39, her equipment at 40 (11018, faction 250, IMMUNE_TO_NPC off, the fight on), three Legionnaires at
-- 41, Trey's spirit at 105 that she attacks at 107, the credit at 109, and she despawns at the end. Arei, at the accept
-- of 4261, faction 113, walks 37 points, at 36 the Irontree Stomper and two Wanderers attack her, once all three are dead
-- or gone she speaks, transforms and gives the credit, and she despawns 19 s (out of a fight) after reaching 36. Each
-- escort fails its quest at its death, or when its player and his group are dead or beyond 100 yd (checked every 5 s out
-- of a fight). A corrupted plant's reward puts its cleansed twin at its place for 25 min and despawns it. The trigger
-- summons Vartrus, Stoma and Hastat for 10 min for a Hunter with 7632 complete when no Hastat is within 100 yd.
-- Known differences from the C++ are in the README.
-- A cleansed twin goes when its corrupted plant respawns: a respawn row of each plant (gameobject_use_generic_script
-- flag 0x8) starts its generic script. They need core 3369fbb13 or later.
--
-- Ids: 5500401-5500499 (map events 5500427 and 5500428, menus 5500429 and 5500430, texts 5500474-5500498): free in the line's sql/, modules/
-- and src/. The quest scripts under the quests' own numbers (5203, 4261, 7603 and the 29 plant quests), the paths under
-- 11016 and 9598. The plants' respawn scripts: generic_scripts 3610001-3610029, free in the line's sql/, modules/
-- and src/.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at
-- start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. felwood_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11016 AND `ai_name` = '' AND `script_name` = 'npc_captured_arkonarin';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 9598 AND `ai_name` = '' AND `script_name` = 'npc_arei';
UPDATE `creature_template` SET `gossip_menu_id` = 5500429 WHERE `entry` = 9528 AND `gossip_menu_id` IN (0, 5500429) AND `script_name` = 'npcs_riverbreeze_and_silversky';
UPDATE `creature_template` SET `gossip_menu_id` = 5500430 WHERE `entry` = 9529 AND `gossip_menu_id` IN (0, 5500430) AND `script_name` = 'npcs_riverbreeze_and_silversky';

UPDATE `quest_template` SET `StartScript` = 5203 WHERE `entry` = 5203 AND `StartScript` IN (0, 5203);
UPDATE `quest_template` SET `StartScript` = 4261 WHERE `entry` = 4261 AND `StartScript` IN (0, 4261);
UPDATE `quest_template` SET `CompleteScript` = 7603 WHERE `entry` = 7603 AND `CompleteScript` IN (0, 7603);
UPDATE `quest_template` SET `CompleteScript` = 996 WHERE `entry` = 996 AND `CompleteScript` IN (0, 996);
UPDATE `quest_template` SET `CompleteScript` = 998 WHERE `entry` = 998 AND `CompleteScript` IN (0, 998);
UPDATE `quest_template` SET `CompleteScript` = 1514 WHERE `entry` = 1514 AND `CompleteScript` IN (0, 1514);
UPDATE `quest_template` SET `CompleteScript` = 2523 WHERE `entry` = 2523 AND `CompleteScript` IN (0, 2523);
UPDATE `quest_template` SET `CompleteScript` = 2878 WHERE `entry` = 2878 AND `CompleteScript` IN (0, 2878);
UPDATE `quest_template` SET `CompleteScript` = 3363 WHERE `entry` = 3363 AND `CompleteScript` IN (0, 3363);
UPDATE `quest_template` SET `CompleteScript` = 4113 WHERE `entry` = 4113 AND `CompleteScript` IN (0, 4113);
UPDATE `quest_template` SET `CompleteScript` = 4114 WHERE `entry` = 4114 AND `CompleteScript` IN (0, 4114);
UPDATE `quest_template` SET `CompleteScript` = 4115 WHERE `entry` = 4115 AND `CompleteScript` IN (0, 4115);
UPDATE `quest_template` SET `CompleteScript` = 4117 WHERE `entry` = 4117 AND `CompleteScript` IN (0, 4117);
UPDATE `quest_template` SET `CompleteScript` = 4118 WHERE `entry` = 4118 AND `CompleteScript` IN (0, 4118);
UPDATE `quest_template` SET `CompleteScript` = 4119 WHERE `entry` = 4119 AND `CompleteScript` IN (0, 4119);
UPDATE `quest_template` SET `CompleteScript` = 4221 WHERE `entry` = 4221 AND `CompleteScript` IN (0, 4221);
UPDATE `quest_template` SET `CompleteScript` = 4222 WHERE `entry` = 4222 AND `CompleteScript` IN (0, 4222);
UPDATE `quest_template` SET `CompleteScript` = 4343 WHERE `entry` = 4343 AND `CompleteScript` IN (0, 4343);
UPDATE `quest_template` SET `CompleteScript` = 4401 WHERE `entry` = 4401 AND `CompleteScript` IN (0, 4401);
UPDATE `quest_template` SET `CompleteScript` = 4403 WHERE `entry` = 4403 AND `CompleteScript` IN (0, 4403);
UPDATE `quest_template` SET `CompleteScript` = 4444 WHERE `entry` = 4444 AND `CompleteScript` IN (0, 4444);
UPDATE `quest_template` SET `CompleteScript` = 4445 WHERE `entry` = 4445 AND `CompleteScript` IN (0, 4445);
UPDATE `quest_template` SET `CompleteScript` = 4446 WHERE `entry` = 4446 AND `CompleteScript` IN (0, 4446);
UPDATE `quest_template` SET `CompleteScript` = 4447 WHERE `entry` = 4447 AND `CompleteScript` IN (0, 4447);
UPDATE `quest_template` SET `CompleteScript` = 4448 WHERE `entry` = 4448 AND `CompleteScript` IN (0, 4448);
UPDATE `quest_template` SET `CompleteScript` = 4461 WHERE `entry` = 4461 AND `CompleteScript` IN (0, 4461);
UPDATE `quest_template` SET `CompleteScript` = 4462 WHERE `entry` = 4462 AND `CompleteScript` IN (0, 4462);
UPDATE `quest_template` SET `CompleteScript` = 4464 WHERE `entry` = 4464 AND `CompleteScript` IN (0, 4464);
UPDATE `quest_template` SET `CompleteScript` = 4465 WHERE `entry` = 4465 AND `CompleteScript` IN (0, 4465);
UPDATE `quest_template` SET `CompleteScript` = 4466 WHERE `entry` = 4466 AND `CompleteScript` IN (0, 4466);
UPDATE `quest_template` SET `CompleteScript` = 4467 WHERE `entry` = 4467 AND `CompleteScript` IN (0, 4467);

DELETE FROM `broadcast_text` WHERE `entry` IN (5500474, 5500475, 5500476, 5500477, 5500478, 5500479, 5500480, 5500481, 5500482, 5500483, 5500484, 5500485, 5500486, 5500487, 5500488, 5500489, 5500490, 5500491, 5500492, 5500493, 5500494, 5500495, 5500496, 5500497, 5500498);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(5500474, 'Stand back! Stand clear! The infernal will need to be given a wide berth!', 'Stand back! Stand clear! The infernal will need to be given a wide berth!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500475, 'BOW DOWN TO THE ALMIGHTY! BOW DOWN BEFORE MY INFERNAL DESTRO... chicken?', 'BOW DOWN TO THE ALMIGHTY! BOW DOWN BEFORE MY INFERNAL DESTRO... chicken?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500476, '%s rolls on the floor laughing.', '%s rolls on the floor laughing.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(5500477, 'Niby, you'' re an idiot.', 'Niby, you'' re an idiot.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500478, 'Silence, servant! Vengeance will be mine! Death to Stormwind! Death by chicken!', 'Silence, servant! Vengeance will be mine! Death to Stormwind! Death by chicken!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500479, 'I am ready, $N. Let''s find my equipment and get out of here. I think I know where it is.', 'I am ready, $N. Let''s find my equipment and get out of here. I think I know where it is.', 0, 0, 0, 1, 0, 0, 0, 0, 0),
(5500480, 'Oh my! Look at this... all these candles. I''m sure they''re used for some terrible ritual or dark summoning. We best make haste.', 'Oh my! Look at this... all these candles. I''m sure they''re used for some terrible ritual or dark summoning. We best make haste.', 0, 0, 0, 18, 0, 0, 0, 0, 0),
(5500481, 'There! Over there!', 'There! Over there!', 0, 0, 0, 25, 0, 0, 0, 0, 0),
(5500482, 'You will not stop me from escaping here, $N!', 'You will not stop me from escaping here, $N!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500483, 'All I need now is a golden lasso.', 'All I need now is a golden lasso.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500484, 'DIE DEMON DOGS!', 'DIE DEMON DOGS!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500485, 'Ah! Fresh air at last! I never thought I''d see the day.', 'Ah! Fresh air at last! I never thought I''d see the day.', 0, 0, 0, 4, 0, 0, 0, 0, 0),
(5500486, 'BETRAYER!', 'BETRAYER!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(5500487, 'What was that?! Trey? TREY?', 'What was that?! Trey? TREY?', 0, 0, 0, 22, 0, 0, 0, 0, 0),
(5500488, 'You kept me in the cell for too long, monster!', 'You kept me in the cell for too long, monster!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500489, 'No! My friend... what''s happened? This is all my fault...', 'No! My friend... what''s happened? This is all my fault...', 0, 0, 0, 18, 0, 0, 0, 0, 0),
(5500490, 'Please, help me to get through this cursed forest, $r.', 'Please, help me to get through this cursed forest, $r.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500491, 'This creature suffers from the effect of the fel... We must end its misery.', 'This creature suffers from the effect of the fel... We must end its misery.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500492, 'The corruption of the fel has not left any of the creatures of Felwood untouched, $N. Please, be on your guard.', 'The corruption of the fel has not left any of the creatures of Felwood untouched, $N. Please, be on your guard.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500493, 'I sense the taint of corruption upon this $N. Help me detroy it.', 'I sense the taint of corruption upon this $N. Help me detroy it.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500494, 'That I must fight against my own kind deeply saddens me.', 'That I must fight against my own kind deeply saddens me.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500495, 'I can sense it now, $N. Ashenvale lies down this path.', 'I can sense it now, $N. Ashenvale lies down this path.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500496, 'I feel... something strange...', 'I feel... something strange...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500497, '$N my form has now changed! The true strength of my spirit is returing to me now... The cursed grasp of the forest is leaving me.', '$N my form has now changed! The true strength of my spirit is returing to me now... The cursed grasp of the forest is leaving me.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500498, 'Thank you, $N. Now my spirit will finally be at peace.', 'Thank you, $N. Now my spirit will finally be at peace.', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `locales_broadcast_text` WHERE `entry` IN (5500474, 5500475, 5500476, 5500477, 5500478, 5500479, 5500480, 5500481, 5500482, 5500483, 5500484, 5500485, 5500486, 5500487, 5500488, 5500489, 5500490, 5500491, 5500492, 5500493, 5500494, 5500495, 5500496, 5500497, 5500498);
INSERT INTO `locales_broadcast_text`
(`entry`, `male_text_loc4`, `female_text_loc4`)
VALUES
(5500474, '退后！表态！地狱需要敬而远之！', '退后！表态！地狱需要敬而远之！'),
(5500475, '向全能者跪拜！在我的地狱毁灭……鸡面前鞠躬？', '向全能者跪拜！在我的地狱毁灭……鸡面前鞠躬？'),
(5500476, '%s笑得在地板上打滚。', '%s笑得在地板上打滚。'),
(5500477, '尼比，你是个白痴。', '尼比，你是个白痴。'),
(5500478, '安静，仆人！复仇将是我的！暴风城之死！被鸡害死！', '安静，仆人！复仇将是我的！暴风城之死！被鸡害死！'),
(5500479, '我准备好了，$N。我们找到我的装备然后离开这里吧。我想我知道它在哪里。', '我准备好了，$N。我们找到我的装备然后离开这里吧。我想我知道它在哪里。'),
(5500480, '天啊！看看这个...所有这些蜡烛。我确信它们被用于一些可怕的仪式或黑暗召唤。我们最好抓紧时间。', '天啊！看看这个...所有这些蜡烛。我确信它们被用于一些可怕的仪式或黑暗召唤。我们最好抓紧时间。'),
(5500481, '那里！在那边！', '那里！在那边！'),
(5500482, '你不会阻止我逃离这里，$N！', '你不会阻止我逃离这里，$N！'),
(5500483, '我现在需要的只是一根金色套索。', '我现在需要的只是一根金色套索。'),
(5500484, '恶魔狗去死吧！', '恶魔狗去死吧！'),
(5500485, '啊!终于有新鲜空气了！我从没想过我会看到这一天。', '啊!终于有新鲜空气了！我从没想过我会看到这一天。'),
(5500486, '背叛者！', '背叛者！'),
(5500487, '那是什么？！特雷？特雷？', '那是什么？！特雷？特雷？'),
(5500488, '你把我关在牢房里太久了，怪物！', '你把我关在牢房里太久了，怪物！'),
(5500489, '不！我的朋友……发生了什么事？这都是我的错...', '不！我的朋友……发生了什么事？这都是我的错...'),
(5500490, '请帮助我穿过这片被诅咒的森林，$r。', '请帮助我穿过这片被诅咒的森林，$r。'),
(5500491, '这种生物受到邪能的影响……我们必须结束它的痛苦。', '这种生物受到邪能的影响……我们必须结束它的痛苦。'),
(5500492, '邪能的腐化并没有让费伍德森林的任何生物都受到影响，$N。请大家保持警惕。', '邪能的腐化并没有让费伍德森林的任何生物都受到影响，$N。请大家保持警惕。'),
(5500493, '我感觉到这个$N身上有腐败的污点。帮我摧毁它。', '我感觉到这个$N身上有腐败的污点。帮我摧毁它。'),
(5500494, '我必须与自己的同类作战，这让我深感悲伤。', '我必须与自己的同类作战，这让我深感悲伤。'),
(5500495, '我现在能感觉到了，$N。灰谷就位于这条小路上。', '我现在能感觉到了，$N。灰谷就位于这条小路上。'),
(5500496, '我感觉……有什么奇怪的……', '我感觉……有什么奇怪的……'),
(5500497, '$N 我的表格现在已经改变了！我的灵魂的真正力量现在又回到了我身边……那片被诅咒的森林之力正在离我而去。', '$N 我的表格现在已经改变了！我的灵魂的真正力量现在又回到了我身边……那片被诅咒的森林之力正在离我而去。'),
(5500498, '谢谢你，$N。现在我的精神终于可以得到安宁了。', '谢谢你，$N。现在我的精神终于可以得到安宁了。');

DELETE FROM `conditions` WHERE `condition_entry` IN (5500401, 5500402, 5500403, 5500404, 5500405, 5500406, 5500407, 5500408, 5500409, 5500410, 5500411, 5500412, 5500413, 5500414, 5500415, 5500416, 5500417, 5500418, 5500419, 5500420, 5500421, 5500422, 5500423, 5500424, 5500425, 5500426);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5500401, 36, 5500427, 0, 0, 0, 0),
(5500402, 36, 5500428, 0, 0, 0, 0),
(5500403, 25, 4, 100, 5203, 0, 0),
(5500404, 25, 4, 100, 4261, 0, 0),
(5500405, -1, 5500403, 999, 5500401, 0, 0),
(5500406, -1, 5500404, 999, 5500402, 0, 0),
(5500407, 8, 4101, 0, 0, 0, 0),
(5500408, 8, 4102, 0, 0, 0, 0),
(5500409, 20, 14470, 20, 0, 0, 2),
(5500410, 8, 7632, 0, 0, 0, 0),
(5500411, 71, 0, 550401, 0, 0, 2),
(5500412, -1, 5500411, 5500401, 0, 0, 0),
(5500413, 16, 11141, 0, 0, 0, 2),
(5500424, -2, 5500414, 5500410, 0, 0, 0),
(5500415, 16, 7138, 0, 0, 0, 2),
(5500416, 16, 7139, 0, 0, 0, 2),
(5500417, -2, 5500415, 5500416, 0, 0, 0),
(5500418, 71, 1, 550402, 0, 0, 3),
(5500419, -1, 5500417, 5500418, 0, 0, 0),
(5500420, 16, 7132, 0, 0, 0, 2),
(5500421, 71, 2, 550402, 0, 0, 3),
(5500422, -1, 5500420, 5500421, 0, 0, 0),
(5500423, 71, 0, 550403, 0, 0, 2),
(5500414, 9, 7632, 2, 0, 0, 0),
(5500425, 20, 14526, 100, 0, 0, 1),
(5500426, -1, 96, 5500424, 5500425, 0, 0);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(999, 43, 0, 0, 0, 0, 3),
(1000, 46, 0, 0, 0, 0, 2),
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0);

DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 3587 AND `script_id` = 5500440;
INSERT INTO `areatrigger_generic_script`
(`trigger_id`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(3587, 5500440, 5500426, 0, 'Irontree Woods - a Hunter with 7632 complete and no Hastat near: the ancients (at_irontree_wood)');

DELETE FROM `gameobject_use_generic_script` WHERE `entry` IN (164885, 173324, 174608, 174684, 164886, 171939, 171942, 174594, 174595, 174596, 174598, 174712, 174713, 164888, 173284, 174605, 174606, 174607, 174686, 164887, 173327, 174599, 174600, 174601, 174602, 174603, 174604, 174708, 174709) AND `script_id` BETWEEN 3610001 AND 3610029;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(164885, 3610001, 230121, 8, 'Corrupted plant 164885 - its respawn: the cleansed 164881 goes (go_corrupted_plant UpdateAI)'),
(173324, 3610002, 230121, 8, 'Corrupted plant 173324 - its respawn: the cleansed 173325 goes (go_corrupted_plant UpdateAI)'),
(174608, 3610003, 230121, 8, 'Corrupted plant 174608 - its respawn: the cleansed 174609 goes (go_corrupted_plant UpdateAI)'),
(174684, 3610004, 230121, 8, 'Corrupted plant 174684 - its respawn: the cleansed 174685 goes (go_corrupted_plant UpdateAI)'),
(164886, 3610005, 230121, 8, 'Corrupted plant 164886 - its respawn: the cleansed 164882 goes (go_corrupted_plant UpdateAI)'),
(171939, 3610006, 230121, 8, 'Corrupted plant 171939 - its respawn: the cleansed 171940 goes (go_corrupted_plant UpdateAI)'),
(171942, 3610007, 230121, 8, 'Corrupted plant 171942 - its respawn: the cleansed 171943 goes (go_corrupted_plant UpdateAI)'),
(174594, 3610008, 230121, 8, 'Corrupted plant 174594 - its respawn: the cleansed 174612 goes (go_corrupted_plant UpdateAI)'),
(174595, 3610009, 230121, 8, 'Corrupted plant 174595 - its respawn: the cleansed 174613 goes (go_corrupted_plant UpdateAI)'),
(174596, 3610010, 230121, 8, 'Corrupted plant 174596 - its respawn: the cleansed 174614 goes (go_corrupted_plant UpdateAI)'),
(174598, 3610011, 230121, 8, 'Corrupted plant 174598 - its respawn: the cleansed 174615 goes (go_corrupted_plant UpdateAI)'),
(174712, 3610012, 230121, 8, 'Corrupted plant 174712 - its respawn: the cleansed 174714 goes (go_corrupted_plant UpdateAI)'),
(174713, 3610013, 230121, 8, 'Corrupted plant 174713 - its respawn: the cleansed 174715 goes (go_corrupted_plant UpdateAI)'),
(164888, 3610014, 230121, 8, 'Corrupted plant 164888 - its respawn: the cleansed 164883 goes (go_corrupted_plant UpdateAI)'),
(173284, 3610015, 230121, 8, 'Corrupted plant 173284 - its respawn: the cleansed 174622 goes (go_corrupted_plant UpdateAI)'),
(174605, 3610016, 230121, 8, 'Corrupted plant 174605 - its respawn: the cleansed 174623 goes (go_corrupted_plant UpdateAI)'),
(174606, 3610017, 230121, 8, 'Corrupted plant 174606 - its respawn: the cleansed 174624 goes (go_corrupted_plant UpdateAI)'),
(174607, 3610018, 230121, 8, 'Corrupted plant 174607 - its respawn: the cleansed 174625 goes (go_corrupted_plant UpdateAI)'),
(174686, 3610019, 230121, 8, 'Corrupted plant 174686 - its respawn: the cleansed 174687 goes (go_corrupted_plant UpdateAI)'),
(164887, 3610020, 230121, 8, 'Corrupted plant 164887 - its respawn: the cleansed 164884 goes (go_corrupted_plant UpdateAI)'),
(173327, 3610021, 230121, 8, 'Corrupted plant 173327 - its respawn: the cleansed 173326 goes (go_corrupted_plant UpdateAI)'),
(174599, 3610022, 230121, 8, 'Corrupted plant 174599 - its respawn: the cleansed 174616 goes (go_corrupted_plant UpdateAI)'),
(174600, 3610023, 230121, 8, 'Corrupted plant 174600 - its respawn: the cleansed 174617 goes (go_corrupted_plant UpdateAI)'),
(174601, 3610024, 230121, 8, 'Corrupted plant 174601 - its respawn: the cleansed 174618 goes (go_corrupted_plant UpdateAI)'),
(174602, 3610025, 230121, 8, 'Corrupted plant 174602 - its respawn: the cleansed 174619 goes (go_corrupted_plant UpdateAI)'),
(174603, 3610026, 230121, 8, 'Corrupted plant 174603 - its respawn: the cleansed 174620 goes (go_corrupted_plant UpdateAI)'),
(174604, 3610027, 230121, 8, 'Corrupted plant 174604 - its respawn: the cleansed 174621 goes (go_corrupted_plant UpdateAI)'),
(174708, 3610028, 230121, 8, 'Corrupted plant 174708 - its respawn: the cleansed 174710 goes (go_corrupted_plant UpdateAI)'),
(174709, 3610029, 230121, 8, 'Corrupted plant 174709 - its respawn: the cleansed 174711 goes (go_corrupted_plant UpdateAI)');

DELETE FROM `gossip_menu` WHERE `entry` IN (5500429, 5500430);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(5500429, 2848, 0, 5500407),
(5500429, 2845, 0, 2),
(5500429, 2844, 0, 0),
(5500430, 2849, 0, 5500408),
(5500430, 2843, 0, 3),
(5500430, 2842, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5500429, 5500430);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(5500429, 0, 0, 'Please make me a Cenarion Beacon', 0, 1, 1, 0, 0, 5500431, 0, 0, NULL, 0, 5500407),
(5500430, 0, 0, 'Please make me a Cenarion Beacon', 0, 1, 1, 0, 0, 5500431, 0, 0, NULL, 0, 5500408);

DELETE FROM `gossip_scripts` WHERE `id` IN (5500431);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500431, 0, 0, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the window closed (felwood.cpp:90)'),
(5500431, 0, 1, 15, 15120, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cenarion Beacon on the player (felwood.cpp:91)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (4261, 5203);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5203, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - the module loaded: its accept hook did it'),
(5203, 0, 1, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - in a fight: no start (ScriptedEscortAI Start)'),
(5203, 0, 2, 32, 5500401, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - an escort on: no second'),
(5203, 0, 3, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - no npc flags while escorting (ScriptedEscortAI Start)'),
(5203, 0, 4, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - may not attack yet (felwood.cpp:350-351)'),
(5203, 0, 5, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - stand (felwood.cpp:492)'),
(5203, 0, 6, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - IMMUNE_TO_NPC off (felwood.cpp:493)'),
(5203, 0, 7, 13, 0, 0, 0, 0, 176306, 5, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - the cage within 5 yd used (felwood.cpp:495-496)'),
(5203, 0, 10, 61, 5500427, 4294967295, 0, 7, 0, 0, 0, 0, 0, 0, 230130, 5500434, 0, 0, 0, 0, 0, 'Arko''narin - the escort, failed at the death or the loss of the escort'),
(5203, 0, 11, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - walk (Start(false))'),
(5203, 0, 12, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 11016, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - the 112 points of her path, read as 11016 after point 40 too (felwood.cpp:490)'),
(5203, 0, 20, 115, 5500441, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - the player check, first at 1 s (ScriptedEscortAI.cpp:523)'),
(4261, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the module loaded: its accept hook did it'),
(4261, 0, 1, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - in a fight: no start (ScriptedEscortAI Start)'),
(4261, 0, 2, 32, 5500402, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - an escort on: no second'),
(4261, 0, 3, 2, 147, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - no npc flags while escorting (ScriptedEscortAI Start)'),
(4261, 0, 10, 61, 5500428, 4294967295, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 5500436, 0, 0, 0, 0, 0, 'Arei - the escort, failed at the death or the loss of the escort'),
(4261, 0, 11, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - walk (Start(false))'),
(4261, 0, 12, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the 37 points of her path (felwood.cpp:704)'),
(4261, 0, 13, 22, 113, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - faction 113 until her respawn (felwood.cpp:705)'),
(4261, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500490, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the start line to the player (felwood.cpp:706)'),
(4261, 0, 20, 115, 5500462, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the player check, first at 1 s (ScriptedEscortAI.cpp:523)');

DELETE FROM `quest_end_scripts` WHERE `id` IN (996, 998, 1514, 2523, 2878, 3363, 4113, 4114, 4115, 4117, 4118, 4119, 4221, 4222, 4343, 4401, 4403, 4443, 4444, 4445, 4446, 4447, 4448, 4461, 4462, 4464, 4465, 4466, 4467, 7603);
-- 4443: its base row, a step on a game object of another map, is replaced by the plant script
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(7603, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - the module loaded: its hook did it'),
(7603, 0, 1, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - no quest giver during the show (felwood.cpp:148)'),
(7603, 500, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(7603, 500, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(7603, 500, 2, 3, 0, 0, 0, 2, 0, 0, 0, 512, 0, 0, 0, 0, 5407.19, -753, 350.82, 0, 0, 'Niby - to his spot, the tick after 0.5 s (felwood.cpp:134, 159-162)'),
(7603, 6700, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(7603, 6700, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(7603, 6700, 2, 35, 1, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 1.2, 0, 'Niby - face 1.2 (felwood.cpp:165)'),
(7603, 6700, 3, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5500474, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - stand back (felwood.cpp:166)'),
(7603, 9700, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(7603, 9700, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(7603, 9700, 2, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5500475, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - bow down (felwood.cpp:170)'),
(7603, 9700, 3, 15, 23056, 16384, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - Summon Pollo Grande (felwood.cpp:171)'),
(7603, 11700, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(7603, 11700, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(7603, 11700, 2, 39, 5500432, 0, 0, 0, 0, 0, 0, 516, 100, 0, 0, 0, 0, 0, 0, 0, 5500409, 'Niby - Impsy within 20 yd: his lines (felwood.cpp:175-180)'),
(7603, 11700, 3, 32, 5500409, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - with Impsy the rest is his script'),
(7603, 11700, 4, 39, 5500433, 0, 0, 0, 0, 0, 0, 516, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - no Impsy: home in 40 s (felwood.cpp:181-186)'),
(4119, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164885 - the module loaded: its hook did it'),
(4119, 0, 1, 76, 164881, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 164885 - the cleansed 164881 at its place for 25 min (felwood.cpp:777)'),
(4119, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164885 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4447, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173324 - the module loaded: its hook did it'),
(4447, 0, 1, 76, 173325, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 173324 - the cleansed 173325 at its place for 25 min (felwood.cpp:777)'),
(4447, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173324 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4448, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174608 - the module loaded: its hook did it'),
(4448, 0, 1, 76, 174609, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174608 - the cleansed 174609 at its place for 25 min (felwood.cpp:777)'),
(4448, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174608 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4462, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174684 - the module loaded: its hook did it'),
(4462, 0, 1, 76, 174685, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174684 - the cleansed 174685 at its place for 25 min (felwood.cpp:777)'),
(4462, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174684 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4113, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164886 - the module loaded: its hook did it'),
(4113, 0, 1, 76, 164882, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 164886 - the cleansed 164882 at its place for 25 min (felwood.cpp:777)'),
(4113, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164886 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4401, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 171939 - the module loaded: its hook did it'),
(4401, 0, 1, 76, 171940, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 171939 - the cleansed 171940 at its place for 25 min (felwood.cpp:777)'),
(4401, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 171939 - gone until its spawn respawns (felwood.cpp:783-786)'),
(2523, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 171942 - the module loaded: its hook did it'),
(2523, 0, 1, 76, 171943, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 171942 - the cleansed 171943 at its place for 25 min (felwood.cpp:777)'),
(2523, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 171942 - gone until its spawn respawns (felwood.cpp:783-786)'),
(2878, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174594 - the module loaded: its hook did it'),
(2878, 0, 1, 76, 174612, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174594 - the cleansed 174612 at its place for 25 min (felwood.cpp:777)'),
(2878, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174594 - gone until its spawn respawns (felwood.cpp:783-786)'),
(3363, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174595 - the module loaded: its hook did it'),
(3363, 0, 1, 76, 174613, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174595 - the cleansed 174613 at its place for 25 min (felwood.cpp:777)'),
(3363, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174595 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4114, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174596 - the module loaded: its hook did it'),
(4114, 0, 1, 76, 174614, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174596 - the cleansed 174614 at its place for 25 min (felwood.cpp:777)'),
(4114, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174596 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4118, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174598 - the module loaded: its hook did it'),
(4118, 0, 1, 76, 174615, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174598 - the cleansed 174615 at its place for 25 min (felwood.cpp:777)'),
(4118, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174598 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4464, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174712 - the module loaded: its hook did it'),
(4464, 0, 1, 76, 174714, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174712 - the cleansed 174714 at its place for 25 min (felwood.cpp:777)'),
(4464, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174712 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4465, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174713 - the module loaded: its hook did it'),
(4465, 0, 1, 76, 174715, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174713 - the cleansed 174715 at its place for 25 min (felwood.cpp:777)'),
(4465, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174713 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4117, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164888 - the module loaded: its hook did it'),
(4117, 0, 1, 76, 164883, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 164888 - the cleansed 164883 at its place for 25 min (felwood.cpp:777)'),
(4117, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164888 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4443, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173284 - the module loaded: its hook did it'),
(4443, 0, 1, 76, 174622, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 173284 - the cleansed 174622 at its place for 25 min (felwood.cpp:777)'),
(4443, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173284 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4444, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174605 - the module loaded: its hook did it'),
(4444, 0, 1, 76, 174623, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174605 - the cleansed 174623 at its place for 25 min (felwood.cpp:777)'),
(4444, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174605 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4445, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174606 - the module loaded: its hook did it'),
(4445, 0, 1, 76, 174624, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174606 - the cleansed 174624 at its place for 25 min (felwood.cpp:777)'),
(4445, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174606 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4446, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174607 - the module loaded: its hook did it'),
(4446, 0, 1, 76, 174625, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174607 - the cleansed 174625 at its place for 25 min (felwood.cpp:777)'),
(4446, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174607 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4461, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174686 - the module loaded: its hook did it'),
(4461, 0, 1, 76, 174687, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174686 - the cleansed 174687 at its place for 25 min (felwood.cpp:777)'),
(4461, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174686 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4115, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164887 - the module loaded: its hook did it'),
(4115, 0, 1, 76, 164884, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 164887 - the cleansed 164884 at its place for 25 min (felwood.cpp:777)'),
(4115, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164887 - gone until its spawn respawns (felwood.cpp:783-786)'),
(1514, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173327 - the module loaded: its hook did it'),
(1514, 0, 1, 76, 173326, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 173327 - the cleansed 173326 at its place for 25 min (felwood.cpp:777)'),
(1514, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173327 - gone until its spawn respawns (felwood.cpp:783-786)'),
(998, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174599 - the module loaded: its hook did it'),
(998, 0, 1, 76, 174616, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174599 - the cleansed 174616 at its place for 25 min (felwood.cpp:777)'),
(998, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174599 - gone until its spawn respawns (felwood.cpp:783-786)'),
(996, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174600 - the module loaded: its hook did it'),
(996, 0, 1, 76, 174617, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174600 - the cleansed 174617 at its place for 25 min (felwood.cpp:777)'),
(996, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174600 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4403, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174601 - the module loaded: its hook did it'),
(4403, 0, 1, 76, 174618, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174601 - the cleansed 174618 at its place for 25 min (felwood.cpp:777)'),
(4403, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174601 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4343, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174602 - the module loaded: its hook did it'),
(4343, 0, 1, 76, 174619, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174602 - the cleansed 174619 at its place for 25 min (felwood.cpp:777)'),
(4343, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174602 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4222, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174603 - the module loaded: its hook did it'),
(4222, 0, 1, 76, 174620, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174603 - the cleansed 174620 at its place for 25 min (felwood.cpp:777)'),
(4222, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174603 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4221, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174604 - the module loaded: its hook did it'),
(4221, 0, 1, 76, 174621, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174604 - the cleansed 174621 at its place for 25 min (felwood.cpp:777)'),
(4221, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174604 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4466, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174708 - the module loaded: its hook did it'),
(4466, 0, 1, 76, 174710, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174708 - the cleansed 174710 at its place for 25 min (felwood.cpp:777)'),
(4466, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174708 - gone until its spawn respawns (felwood.cpp:783-786)'),
(4467, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174709 - the module loaded: its hook did it'),
(4467, 0, 1, 76, 174711, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.2831853, 0, 'Corrupted plant 174709 - the cleansed 174711 at its place for 25 min (felwood.cpp:777)'),
(4467, 0, 2, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174709 - gone until its spawn respawns (felwood.cpp:783-786)');

DELETE FROM `creature_ai_events` WHERE `id` IN (5500441, 5500442, 5500443, 5500444, 5500445, 5500446, 5500447, 5500448, 5500449, 5500450, 5500451, 5500452, 5500453, 5500454, 5500455, 5500456, 5500457, 5500458, 5500459, 5500460, 5500461, 5500462, 5500463, 5500464, 5500465, 5500466, 5500467, 5500468, 5500469, 5500470, 5500471, 5500472, 5500473);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5500441, 11016, 5500401, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 5500441, 0, 0, 'Arko''narin - the escort''s player check, out of a fight'),
(5500442, 11016, 5500401, 6, 0, 100, 0, 0, 0, 0, 0, 5500442, 0, 0, 'Arko''narin - death during the escort'),
(5500443, 11016, 5500401, 29, 0, 100, 1, 2, 0, 0, 0, 5500443, 0, 0, 'Arko''narin - point 0 of her path'),
(5500444, 11016, 5500401, 29, 0, 100, 1, 2, 14, 0, 0, 5500444, 0, 0, 'Arko''narin - point 14 of her path'),
(5500445, 11016, 5500401, 29, 0, 100, 1, 2, 34, 0, 0, 5500445, 0, 0, 'Arko''narin - point 34 of her path'),
(5500446, 11016, 5500401, 29, 0, 100, 1, 2, 38, 0, 0, 5500446, 0, 0, 'Arko''narin - point 38 of her path'),
(5500447, 11016, 5500401, 29, 0, 100, 1, 2, 39, 0, 0, 5500447, 0, 0, 'Arko''narin - point 39 of her path'),
(5500448, 11016, 5500401, 29, 0, 100, 1, 2, 40, 0, 0, 5500448, 0, 0, 'Arko''narin - point 40 of her path'),
(5500449, 11016, 5500401, 29, 0, 100, 1, 2, 41, 0, 0, 5500449, 0, 0, 'Arko''narin - point 41 of her path'),
(5500450, 11016, 5500401, 29, 0, 100, 1, 2, 43, 0, 0, 5500450, 0, 0, 'Arko''narin - point 43 of her path'),
(5500451, 11016, 5500401, 29, 0, 100, 1, 2, 104, 0, 0, 5500451, 0, 0, 'Arko''narin - point 104 of her path'),
(5500452, 11016, 5500401, 29, 0, 100, 1, 2, 105, 0, 0, 5500452, 0, 0, 'Arko''narin - point 105 of her path'),
(5500453, 11016, 5500401, 29, 0, 100, 1, 2, 106, 0, 0, 5500453, 0, 0, 'Arko''narin - point 106 of her path'),
(5500454, 11016, 5500401, 29, 0, 100, 1, 2, 107, 0, 0, 5500454, 0, 0, 'Arko''narin - point 107 of her path'),
(5500455, 11016, 5500401, 29, 0, 100, 1, 2, 108, 0, 0, 5500455, 0, 0, 'Arko''narin - point 108 of her path'),
(5500456, 11016, 5500401, 29, 0, 100, 1, 2, 109, 0, 0, 5500456, 0, 0, 'Arko''narin - point 109 of her path'),
(5500457, 11016, 5500401, 29, 0, 100, 1, 2, 111, 0, 0, 5500457, 0, 0, 'Arko''narin - point 111 of her path'),
(5500458, 11016, 5500413, 4, 0, 100, 0, 0, 0, 0, 0, 5500458, 0, 0, 'Arko''narin - aggro on Trey'),
(5500459, 11016, 0, 4, 0, 25, 0, 0, 0, 0, 0, 5500459, 0, 0, 'Arko''narin - aggro, one in four'),
(5500460, 11016, 5500412, 0, 0, 100, 137, 5000, 7000, 7000, 10000, 5500460, 0, 0, 'Arko''narin - Mortal Strike'),
(5500461, 11016, 5500412, 0, 0, 100, 137, 1000, 4000, 3000, 6000, 5500461, 0, 0, 'Arko''narin - Cleave'),
(5500462, 9598, 5500402, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 5500462, 0, 0, 'Arei - the escort''s player check, out of a fight'),
(5500463, 9598, 5500402, 6, 0, 100, 0, 0, 0, 0, 0, 5500463, 0, 0, 'Arei - death during the escort'),
(5500464, 9598, 5500402, 29, 0, 100, 1, 2, 36, 0, 0, 5500464, 0, 0, 'Arei - point 36 of her path, her last'),
(5500465, 9598, 5500419, 4, 0, 100, 0, 0, 0, 0, 0, 5500465, 0, 0, 'Arei - aggro on an Irontree, once'),
(5500466, 9598, 5500422, 4, 0, 100, 0, 0, 0, 0, 0, 5500466, 0, 0, 'Arei - aggro on a Toxic Horror, once'),
(5500467, 9598, 0, 0, 0, 100, 137, 1000, 4000, 3000, 6000, 5500467, 0, 0, 'Arei - Wither Strike'),
(5500468, 9598, 0, 25, 0, 100, 1, 7138, 0, 0, 0, 5500468, 0, 0, 'Arei - an Irontree Wanderer died'),
(5500469, 9598, 0, 25, 0, 100, 1, 7139, 0, 0, 0, 5500468, 0, 0, 'Arei - the Irontree Stomper died'),
(5500470, 9598, 116, 26, 0, 100, 1, 7138, 0, 0, 0, 5500468, 0, 0, 'Arei - an Irontree Wanderer gone alive'),
(5500471, 9598, 116, 26, 0, 100, 1, 7139, 0, 0, 0, 5500468, 0, 0, 'Arei - the Irontree Stomper gone alive'),
(5500472, 7086, 0, 0, 0, 100, 137, 3000, 3000, 60000, 60000, 5500472, 0, 0, 'Cursed Ooze - its cast, 3 s in, then 60 s'),
(5500473, 7092, 0, 0, 0, 100, 137, 3000, 3000, 60000, 60000, 5500473, 0, 0, 'Tainted Ooze - its cast, 3 s in, then 60 s');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5500441, 5500442, 5500443, 5500444, 5500445, 5500446, 5500447, 5500448, 5500449, 5500450, 5500451, 5500452, 5500453, 5500454, 5500455, 5500456, 5500457, 5500458, 5500459, 5500460, 5500461, 5500462, 5500463, 5500464, 5500465, 5500466, 5500467, 5500468, 5500472, 5500473);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500441, 0, 0, 62, 5500427, 0, 0, 0, 5500427, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500405, 'Arko''narin - the player and his group lost: the escort fails (ScriptedEscortAI.cpp:312-323)'),
(5500441, 0, 1, 115, 5500441, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500401, 'Arko''narin - the next check in 5 s (ScriptedEscortAI.cpp:327)'),
(5500442, 0, 0, 70, 5203, 0, 0, 0, 5500427, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - her death fails 5203 for the group (ScriptedEscortAI.cpp:178)'),
(5500442, 0, 1, 62, 5500427, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - the escort over (its failure script not run twice)'),
(5500443, 0, 0, 0, 0, 0, 0, 0, 5500427, 0, 21, 16, 5500479, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 0, the line (felwood.cpp:389)'),
(5500444, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500480, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 14, the line (felwood.cpp:393)'),
(5500445, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500481, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 34, the line (felwood.cpp:396)'),
(5500445, 0, 1, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 34, run (felwood.cpp:397)'),
(5500446, 0, 0, 13, 0, 0, 0, 0, 176225, 5, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 38, the chest within 5 yd used (felwood.cpp:400-401)'),
(5500446, 0, 1, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 38, kneel (felwood.cpp:402)'),
(5500447, 0, 0, 15, 18163, 16384, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 39, Strength of Arko''narin (felwood.cpp:405)'),
(5500448, 0, 0, 35, 0, 0, 0, 0, 5500427, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 40, face the player (felwood.cpp:408-409)'),
(5500448, 0, 1, 114, 0, 550401, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - may attack (felwood.cpp:410)'),
(5500448, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500483, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 40, the line (felwood.cpp:411)'),
(5500448, 0, 3, 27, 11018, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - 11018, her AI and rows kept (felwood.cpp:412)'),
(5500448, 0, 4, 22, 250, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - faction 250 (felwood.cpp:413)'),
(5500448, 0, 5, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - IMMUNE_TO_NPC off (felwood.cpp:414)'),
(5500448, 0, 6, 115, 5500441, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'Arko''narin - her quest giver flag of 11018 stops the player check (ScriptedEscortAI.cpp:312)'),
(5500449, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500484, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 41, the line (felwood.cpp:417)'),
(5500449, 0, 1, 10, 9862, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 5082.068, -490.084, 296.856, 5.15, 0, 'Jaedenar Legionnaire - at her, 2 min (felwood.cpp:418, 374)'),
(5500449, 0, 2, 10, 9862, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 5084.135, -489.187, 296.832, 5.15, 0, 'Jaedenar Legionnaire - at her, 2 min (felwood.cpp:419, 374)'),
(5500449, 0, 3, 10, 9862, 120000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 1, 5085.676, -488.518, 296.824, 5.15, 0, 'Jaedenar Legionnaire - at her, 2 min (felwood.cpp:420, 374)'),
(5500450, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 43, walk (felwood.cpp:423)'),
(5500451, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500485, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 104, the line (felwood.cpp:426)'),
(5500452, 0, 0, 10, 11141, 120000, 0, 0, 0, 0, 0, 0, 0, 5500435, -1, 1, 4844.839, -395.763, 350.603, 6.25, 0, 'Spirit of Trey Lightforge - 2 min (felwood.cpp:429)'),
(5500453, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500487, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 106, the line (felwood.cpp:432)'),
(5500454, 0, 0, 26, 0, 0, 0, 0, 11141, 250, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 107, at Trey, the only 11141 there is (felwood.cpp:435-436)'),
(5500455, 0, 0, 35, 0, 0, 0, 0, 5500427, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 108, face the player (felwood.cpp:439-440)'),
(5500455, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500489, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 108, the line (felwood.cpp:441)'),
(5500456, 0, 0, 7, 5203, 0, 2, 0, 5500427, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 109, 5203 to the group (felwood.cpp:444-445)'),
(5500456, 0, 1, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - point 109, run (felwood.cpp:446)'),
(5500457, 0, 0, 62, 5500427, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - the end of her path (ScriptedEscortAI.cpp:278-279)'),
(5500457, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - quest giver again'),
(5500457, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - gone until her respawn'),
(5500458, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500488, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - aggro on Trey (felwood.cpp:365-366)'),
(5500459, 0, 0, 32, 5500413, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - Trey has his own line (felwood.cpp:365)'),
(5500459, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500482, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - one aggro in four, to the attacker (felwood.cpp:367-368)'),
(5500460, 0, 0, 15, 16856, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - Mortal Strike (felwood.cpp:460-461)'),
(5500461, 0, 0, 15, 15496, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - Cleave (felwood.cpp:468-469)'),
(5500462, 0, 0, 62, 5500428, 0, 0, 0, 5500428, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500406, 'Arei - the player and his group lost: the escort fails (ScriptedEscortAI.cpp:312-323)'),
(5500462, 0, 1, 115, 5500462, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500402, 'Arei - the next check in 5 s (ScriptedEscortAI.cpp:327)'),
(5500463, 0, 0, 70, 4261, 0, 0, 0, 5500428, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - her death fails 4261 for the group (ScriptedEscortAI.cpp:178)'),
(5500463, 0, 1, 62, 5500428, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the escort over (its failure script not run twice)'),
(5500464, 0, 0, 114, 0, 550406, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - point 36, three summons out (felwood.cpp:625)'),
(5500464, 0, 1, 10, 7139, 60000, 0, 0, 0, 0, 0, 0, 0, 5500437, 6, 4, 6573.321, -1195.213, 442.489, 0, 0, 'Irontree Stomper - at her, 60 s out of a fight (felwood.cpp:659, 624)'),
(5500464, 0, 2, 10, 7138, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 4, 6573.24, -1213.475, 443.643, 0, 0, 'Irontree Wanderer - at her (felwood.cpp:660, 624)'),
(5500464, 0, 3, 10, 7138, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 4, 6583.354, -1209.811, 444.769, 0, 0, 'Irontree Wanderer - at her (felwood.cpp:661, 624)'),
(5500464, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500494, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - point 36, the line (felwood.cpp:662)'),
(5500464, 0, 5, 39, 5500439, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - her last point: the end after its 19 s wait (ScriptedEscortAI.cpp:252-279)'),
(5500465, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500491, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the first aggro on an Irontree (felwood.cpp:561-564)'),
(5500465, 0, 1, 114, 1, 550402, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - said once (felwood.cpp:564)'),
(5500466, 0, 0, 0, 0, 0, 0, 0, 5500428, 0, 21, 16, 5500492, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the first aggro on a Toxic Horror, to the player (felwood.cpp:566-570)'),
(5500466, 0, 1, 114, 2, 550402, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - said once (felwood.cpp:570)'),
(5500467, 0, 0, 15, 5337, 16384, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - Wither Strike (felwood.cpp:681-684)'),
(5500468, 0, 0, 114, 0, 4294967295, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - one summon gone (felwood.cpp:632-640)'),
(5500468, 0, 1, 39, 5500438, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 5500423, 'Arei - the last one gone: the dialogue (felwood.cpp:639-640)'),
(5500472, 0, 0, 15, 13483, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cursed Ooze - its cast on itself (felwood.cpp:245-248)'),
(5500473, 0, 0, 15, 3335, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tainted Ooze - its cast on itself (felwood.cpp:282-285)');

DELETE FROM `generic_scripts` WHERE `id` IN (5500432, 5500433, 5500434, 5500435, 5500436, 5500437, 5500438, 5500439, 5500440, 5500499, 3610001, 3610002, 3610003, 3610004, 3610005, 3610006, 3610007, 3610008, 3610009, 3610010, 3610011, 3610012, 3610013, 3610014, 3610015, 3610016, 3610017, 3610018, 3610019, 3610020, 3610021, 3610022, 3610023, 3610024, 3610025, 3610026, 3610027, 3610028, 3610029);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500432, 0, 0, 0, 0, 0, 0, 0, 14470, 20, 8, 18, 5500476, 0, 0, 0, 0, 0, 0, 0, 0, 'Impsy - the emote (felwood.cpp:177)'),
(5500432, 0, 1, 0, 0, 0, 0, 0, 14470, 20, 8, 18, 5500477, 0, 0, 0, 0, 0, 0, 0, 0, 'Impsy - the line (felwood.cpp:178)'),
(5500432, 2500, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(5500432, 2500, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(5500432, 2500, 2, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5500478, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - death by chicken (felwood.cpp:189)'),
(5500432, 42500, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(5500432, 42500, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(5500432, 42500, 2, 20, 6, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - home (felwood.cpp:193)'),
(5500432, 42500, 3, 4, 147, 2, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - quest giver again (felwood.cpp:194)'),
(5500433, 40000, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - dead: the show is over (felwood.cpp:138-142)'),
(5500433, 40000, 1, 32, 14871, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - a quest giver again: respawned, the show is over (felwood.cpp:138-142)'),
(5500433, 40000, 2, 20, 6, 0, 0, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - home (felwood.cpp:193)'),
(5500433, 40000, 3, 4, 147, 2, 1, 0, 0, 0, 0, 512, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Niby - quest giver again (felwood.cpp:194)'),
(5500434, 0, 0, 70, 5203, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arko''narin - lost or dead: 5203 failed (ScriptedEscortAI.cpp:178, 321)'),
(5500434, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Arko''narin - gone, back at her spawn (ScriptedEscortAI.cpp:340-349)'),
(5500436, 0, 0, 70, 4261, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - lost or dead: 4261 failed (ScriptedEscortAI.cpp:178, 321)'),
(5500436, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Arei - gone (ScriptedEscortAI.cpp:340-349)'),
(5500435, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500486, 0, 0, 0, 0, 0, 0, 0, 0, 'Spirit of Trey Lightforge - betrayer (felwood.cpp:377)'),
(5500437, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32, 2, 5500493, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the line to the Stomper (felwood.cpp:620-621)'),
(5500438, 4000, 0, 15, 5337, 16384, 0, 0, 0, 0, 1, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - Wither Strike on a victim, if any (felwood.cpp:585-586)'),
(5500438, 4000, 1, 0, 0, 0, 0, 0, 5500428, 0, 21, 528, 5500495, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - Ashenvale, without waiting on the cast (felwood.cpp:587-588)'),
(5500438, 4000, 2, 0, 0, 0, 0, 0, 0, 0, 0, 512, 5500496, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - something strange (felwood.cpp:591)'),
(5500438, 11000, 0, 39, 5500499, 0, 0, 0, 0, 0, 0, 516, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - 7 s on, the transform (felwood.cpp:592-600)'),
(5500438, 16000, 0, 0, 0, 0, 0, 0, 5500428, 0, 21, 528, 5500498, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - thanks, to the player (felwood.cpp:603-605)'),
(5500438, 16000, 1, 7, 4261, 0, 2, 0, 5500428, 0, 21, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - 4261 to the group (felwood.cpp:606)'),
(5500499, 0, 0, 15, 14888, 16384, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the transform, the line only if it is cast (felwood.cpp:595)'),
(5500499, 0, 1, 0, 0, 0, 0, 0, 5500428, 0, 21, 16, 5500497, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the curse lifted, to the player (felwood.cpp:597-598)'),
(5500439, 19001, 0, 32, 5500402, 0, 1, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the escort over already: nothing'),
(5500439, 19001, 1, 62, 5500428, 1, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - the end of her path (ScriptedEscortAI.cpp:256-261)'),
(5500439, 19001, 2, 4, 147, 2, 1, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - quest giver again (ScriptedEscortAI.cpp:278)'),
(5500439, 19001, 3, 18, 0, 0, 0, 0, 0, 0, 0, 2560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arei - gone (ScriptedEscortAI.cpp:279)'),
(5500440, 0, 0, 10, 14524, 600000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 3, 6194.55, -1176.35, 369.056, 1.1098, 0, 'the ancient 14524 - 10 min (felwood.cpp:829)'),
(5500440, 0, 1, 10, 14525, 600000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 3, 6197.12, -1135.42, 366.31, 5.28025, 0, 'the ancient 14525 - 10 min (felwood.cpp:830)'),
(5500440, 0, 2, 10, 14526, 600000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 3, 6245.91, -1165.98, 366.325, 2.60598, 0, 'the ancient 14526 - 10 min (felwood.cpp:831)'),
(3610001, 0, 0, 81, 0, 0, 1, 0, 164881, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164885 - respawned: the cleansed 164881 at its place goes (felwood.cpp:767-772)'),
(3610002, 0, 0, 81, 0, 0, 1, 0, 173325, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173324 - respawned: the cleansed 173325 at its place goes (felwood.cpp:767-772)'),
(3610003, 0, 0, 81, 0, 0, 1, 0, 174609, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174608 - respawned: the cleansed 174609 at its place goes (felwood.cpp:767-772)'),
(3610004, 0, 0, 81, 0, 0, 1, 0, 174685, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174684 - respawned: the cleansed 174685 at its place goes (felwood.cpp:767-772)'),
(3610005, 0, 0, 81, 0, 0, 1, 0, 164882, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164886 - respawned: the cleansed 164882 at its place goes (felwood.cpp:767-772)'),
(3610006, 0, 0, 81, 0, 0, 1, 0, 171940, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 171939 - respawned: the cleansed 171940 at its place goes (felwood.cpp:767-772)'),
(3610007, 0, 0, 81, 0, 0, 1, 0, 171943, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 171942 - respawned: the cleansed 171943 at its place goes (felwood.cpp:767-772)'),
(3610008, 0, 0, 81, 0, 0, 1, 0, 174612, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174594 - respawned: the cleansed 174612 at its place goes (felwood.cpp:767-772)'),
(3610009, 0, 0, 81, 0, 0, 1, 0, 174613, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174595 - respawned: the cleansed 174613 at its place goes (felwood.cpp:767-772)'),
(3610010, 0, 0, 81, 0, 0, 1, 0, 174614, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174596 - respawned: the cleansed 174614 at its place goes (felwood.cpp:767-772)'),
(3610011, 0, 0, 81, 0, 0, 1, 0, 174615, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174598 - respawned: the cleansed 174615 at its place goes (felwood.cpp:767-772)'),
(3610012, 0, 0, 81, 0, 0, 1, 0, 174714, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174712 - respawned: the cleansed 174714 at its place goes (felwood.cpp:767-772)'),
(3610013, 0, 0, 81, 0, 0, 1, 0, 174715, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174713 - respawned: the cleansed 174715 at its place goes (felwood.cpp:767-772)'),
(3610014, 0, 0, 81, 0, 0, 1, 0, 164883, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164888 - respawned: the cleansed 164883 at its place goes (felwood.cpp:767-772)'),
(3610015, 0, 0, 81, 0, 0, 1, 0, 174622, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173284 - respawned: the cleansed 174622 at its place goes (felwood.cpp:767-772)'),
(3610016, 0, 0, 81, 0, 0, 1, 0, 174623, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174605 - respawned: the cleansed 174623 at its place goes (felwood.cpp:767-772)'),
(3610017, 0, 0, 81, 0, 0, 1, 0, 174624, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174606 - respawned: the cleansed 174624 at its place goes (felwood.cpp:767-772)'),
(3610018, 0, 0, 81, 0, 0, 1, 0, 174625, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174607 - respawned: the cleansed 174625 at its place goes (felwood.cpp:767-772)'),
(3610019, 0, 0, 81, 0, 0, 1, 0, 174687, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174686 - respawned: the cleansed 174687 at its place goes (felwood.cpp:767-772)'),
(3610020, 0, 0, 81, 0, 0, 1, 0, 164884, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 164887 - respawned: the cleansed 164884 at its place goes (felwood.cpp:767-772)'),
(3610021, 0, 0, 81, 0, 0, 1, 0, 173326, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 173327 - respawned: the cleansed 173326 at its place goes (felwood.cpp:767-772)'),
(3610022, 0, 0, 81, 0, 0, 1, 0, 174616, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174599 - respawned: the cleansed 174616 at its place goes (felwood.cpp:767-772)'),
(3610023, 0, 0, 81, 0, 0, 1, 0, 174617, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174600 - respawned: the cleansed 174617 at its place goes (felwood.cpp:767-772)'),
(3610024, 0, 0, 81, 0, 0, 1, 0, 174618, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174601 - respawned: the cleansed 174618 at its place goes (felwood.cpp:767-772)'),
(3610025, 0, 0, 81, 0, 0, 1, 0, 174619, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174602 - respawned: the cleansed 174619 at its place goes (felwood.cpp:767-772)'),
(3610026, 0, 0, 81, 0, 0, 1, 0, 174620, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174603 - respawned: the cleansed 174620 at its place goes (felwood.cpp:767-772)'),
(3610027, 0, 0, 81, 0, 0, 1, 0, 174621, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174604 - respawned: the cleansed 174621 at its place goes (felwood.cpp:767-772)'),
(3610028, 0, 0, 81, 0, 0, 1, 0, 174710, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174708 - respawned: the cleansed 174710 at its place goes (felwood.cpp:767-772)'),
(3610029, 0, 0, 81, 0, 0, 1, 0, 174711, 1, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Corrupted plant 174709 - respawned: the cleansed 174711 at its place goes (felwood.cpp:767-772)');

DELETE FROM `creature_movement_template` WHERE `entry` IN (11016, 9598);
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(11016, 1, 5004.98, -440.237, 319.059, 100, 4000, 0, 0),
(11016, 2, 4992.22, -449.964, 317.057, 100, 0, 0, 0),
(11016, 3, 4988.55, -457.438, 316.289, 100, 0, 0, 0),
(11016, 4, 4989.98, -464.297, 316.846, 100, 0, 0, 0),
(11016, 5, 4994.04, -467.754, 318.055, 100, 0, 0, 0),
(11016, 6, 5002.31, -466.318, 319.965, 100, 0, 0, 0),
(11016, 7, 5011.8, -462.889, 321.501, 100, 0, 0, 0),
(11016, 8, 5020.53, -460.797, 321.97, 100, 0, 0, 0),
(11016, 9, 5026.84, -463.171, 321.345, 100, 0, 0, 0),
(11016, 10, 5028.66, -476.805, 318.726, 100, 0, 0, 0),
(11016, 11, 5029.5, -487.131, 318.179, 100, 0, 0, 0),
(11016, 12, 5031.18, -497.678, 316.533, 100, 0, 0, 0),
(11016, 13, 5032.72, -504.748, 314.744, 100, 0, 0, 0),
(11016, 14, 5035, -513.138, 314.372, 100, 0, 0, 0),
(11016, 15, 5037.49, -521.733, 313.221, 100, 6000, 0, 0),
(11016, 16, 5049.06, -519.546, 313.221, 100, 0, 0, 0),
(11016, 17, 5059.17, -522.93, 313.221, 100, 0, 0, 0),
(11016, 18, 5062.75, -529.933, 313.221, 100, 0, 0, 0),
(11016, 19, 5063.9, -538.827, 313.221, 100, 0, 0, 0),
(11016, 20, 5062.22, -545.635, 313.221, 100, 0, 0, 0),
(11016, 21, 5061.69, -552.333, 313.101, 100, 0, 0, 0),
(11016, 22, 5060.33, -560.349, 310.873, 100, 0, 0, 0),
(11016, 23, 5055.62, -565.541, 308.737, 100, 0, 0, 0),
(11016, 24, 5049.8, -567.604, 306.537, 100, 0, 0, 0),
(11016, 25, 5043.01, -564.946, 303.682, 100, 0, 0, 0),
(11016, 26, 5038.22, -559.823, 301.463, 100, 0, 0, 0),
(11016, 27, 5039.46, -548.675, 297.824, 100, 0, 0, 0),
(11016, 28, 5043.44, -538.807, 297.801, 100, 0, 0, 0),
(11016, 29, 5056.4, -528.954, 297.801, 100, 0, 0, 0),
(11016, 30, 5064.4, -521.904, 297.801, 100, 0, 0, 0),
(11016, 31, 5067.62, -512.999, 297.196, 100, 0, 0, 0),
(11016, 32, 5065.99, -505.329, 297.214, 100, 0, 0, 0),
(11016, 33, 5062.24, -499.086, 297.448, 100, 0, 0, 0),
(11016, 34, 5065.09, -492.069, 298.054, 100, 0, 0, 0),
(11016, 35, 5071.19, -491.173, 297.666, 100, 5000, 0, 0),
(11016, 36, 5087.47, -496.478, 296.677, 100, 0, 0, 0),
(11016, 37, 5095.55, -508.639, 296.677, 100, 0, 0, 0),
(11016, 38, 5104.3, -521.014, 296.677, 100, 0, 0, 0),
(11016, 39, 5110.13, -532.123, 296.677, 100, 4000, 0, 0),
(11016, 40, 5110.13, -532.123, 296.677, 100, 4000, 0, 0),
(11016, 41, 5110.13, -532.123, 296.677, 100, 4000, 0, 0),
(11016, 42, 5110.13, -532.123, 296.677, 100, 0, 0, 0),
(11016, 43, 5099.75, -510.823, 296.677, 100, 0, 0, 0),
(11016, 44, 5091.94, -497.516, 296.677, 100, 0, 0, 0),
(11016, 45, 5079.38, -486.811, 297.638, 100, 0, 0, 0),
(11016, 46, 5069.21, -488.77, 298.082, 100, 0, 0, 0),
(11016, 47, 5064.24, -496.051, 297.275, 100, 0, 0, 0),
(11016, 48, 5065.08, -505.239, 297.361, 100, 0, 0, 0),
(11016, 49, 5067.82, -515.245, 297.125, 100, 0, 0, 0),
(11016, 50, 5064.62, -521.17, 297.801, 100, 0, 0, 0),
(11016, 51, 5053.22, -530.739, 297.801, 100, 0, 0, 0),
(11016, 52, 5045.73, -538.311, 297.801, 100, 0, 0, 0),
(11016, 53, 5039.69, -548.112, 297.801, 100, 0, 0, 0),
(11016, 54, 5038.78, -557.588, 300.787, 100, 0, 0, 0),
(11016, 55, 5042.01, -566.749, 303.838, 100, 0, 0, 0),
(11016, 56, 5050.56, -568.149, 306.782, 100, 0, 0, 0),
(11016, 57, 5056.98, -564.674, 309.342, 100, 0, 0, 0),
(11016, 58, 5060.79, -556.801, 311.936, 100, 0, 0, 0),
(11016, 59, 5059.58, -551.626, 313.221, 100, 0, 0, 0),
(11016, 60, 5062.83, -541.994, 313.221, 100, 0, 0, 0),
(11016, 61, 5063.55, -531.288, 313.221, 100, 0, 0, 0),
(11016, 62, 5057.93, -523.088, 313.221, 100, 0, 0, 0),
(11016, 63, 5049.47, -519.36, 313.221, 100, 0, 0, 0),
(11016, 64, 5040.79, -519.809, 313.221, 100, 0, 0, 0),
(11016, 65, 5034.3, -515.361, 313.948, 100, 0, 0, 0),
(11016, 66, 5032, -505.532, 314.663, 100, 0, 0, 0),
(11016, 67, 5029.92, -495.645, 316.821, 100, 0, 0, 0),
(11016, 68, 5028.87, -487, 318.179, 100, 0, 0, 0),
(11016, 69, 5028.11, -475.531, 318.839, 100, 0, 0, 0),
(11016, 70, 5027.76, -465.442, 320.643, 100, 0, 0, 0),
(11016, 71, 5019.96, -460.892, 321.969, 100, 0, 0, 0),
(11016, 72, 5009.43, -464.793, 321.248, 100, 0, 0, 0),
(11016, 73, 4999.57, -468.062, 319.426, 100, 0, 0, 0),
(11016, 74, 4992.03, -468.128, 317.894, 100, 0, 0, 0),
(11016, 75, 4988.17, -461.293, 316.369, 100, 0, 0, 0),
(11016, 76, 4990.62, -447.459, 317.104, 100, 0, 0, 0),
(11016, 77, 4993.48, -438.643, 318.272, 100, 0, 0, 0),
(11016, 78, 4995.45, -430.178, 318.462, 100, 0, 0, 0),
(11016, 79, 4993.56, -422.876, 318.864, 100, 0, 0, 0),
(11016, 80, 4985.4, -420.864, 320.205, 100, 0, 0, 0),
(11016, 81, 4976.52, -426.168, 323.112, 100, 0, 0, 0),
(11016, 82, 4969.83, -429.755, 325.029, 100, 0, 0, 0),
(11016, 83, 4960.7, -425.44, 325.834, 100, 0, 0, 0),
(11016, 84, 4955.45, -418.765, 327.433, 100, 0, 0, 0),
(11016, 85, 4949.7, -408.796, 328.004, 100, 0, 0, 0),
(11016, 86, 4940.02, -403.222, 329.956, 100, 0, 0, 0),
(11016, 87, 4934.98, -401.475, 330.898, 100, 0, 0, 0),
(11016, 88, 4928.69, -399.302, 331.744, 100, 0, 0, 0),
(11016, 89, 4926.94, -398.436, 333.079, 100, 0, 0, 0),
(11016, 90, 4916.16, -393.822, 333.729, 100, 0, 0, 0),
(11016, 91, 4908.39, -396.217, 333.217, 100, 0, 0, 0),
(11016, 92, 4905.61, -396.535, 335.05, 100, 0, 0, 0),
(11016, 93, 4897.88, -395.245, 337.346, 100, 0, 0, 0),
(11016, 94, 4895.21, -388.203, 339.295, 100, 0, 0, 0),
(11016, 95, 4896.94, -382.429, 341.04, 100, 0, 0, 0),
(11016, 96, 4901.88, -378.799, 342.771, 100, 0, 0, 0),
(11016, 97, 4908.09, -380.635, 344.597, 100, 0, 0, 0),
(11016, 98, 4911.91, -385.818, 346.491, 100, 0, 0, 0),
(11016, 99, 4910.1, -393.444, 348.798, 100, 0, 0, 0),
(11016, 100, 4903.5, -396.947, 350.812, 100, 0, 0, 0),
(11016, 101, 4898.08, -394.226, 351.821, 100, 0, 0, 0),
(11016, 102, 4891.33, -393.436, 351.801, 100, 0, 0, 0),
(11016, 103, 4881.2, -395.211, 351.59, 100, 0, 0, 0),
(11016, 104, 4877.84, -395.536, 349.713, 100, 0, 0, 0),
(11016, 105, 4873.97, -394.919, 349.844, 100, 5000, 0, 0),
(11016, 106, 4873.97, -394.919, 349.844, 100, 3000, 0, 0),
(11016, 107, 4873.97, -394.919, 349.844, 100, 2000, 0, 0),
(11016, 108, 4873.97, -394.919, 349.844, 100, 0, 0, 0),
(11016, 109, 4873.97, -394.919, 349.844, 100, 5000, 0, 0),
(11016, 110, 4873.97, -394.919, 349.844, 100, 1000, 0, 0),
(11016, 111, 4863.02, -394.521, 350.65, 100, 0, 0, 0),
(11016, 112, 4848.7, -397.612, 351.215, 100, 0, 0, 0),
(9598, 1, 6004.27, -1180.49, 376.377, 100, 0, 0, 0),
(9598, 2, 6002.51, -1157.29, 381.407, 100, 0, 0, 0),
(9598, 3, 6029.23, -1139.72, 383.127, 100, 0, 0, 0),
(9598, 4, 6042.48, -1128.96, 386.582, 100, 0, 0, 0),
(9598, 5, 6062.82, -1115.52, 386.85, 100, 0, 0, 0),
(9598, 6, 6089.19, -1111.91, 383.105, 100, 0, 0, 0),
(9598, 7, 6104.39, -1114.56, 380.49, 100, 0, 0, 0),
(9598, 8, 6115.08, -1128.57, 375.779, 100, 0, 0, 0),
(9598, 9, 6119.35, -1147.31, 372.518, 100, 0, 0, 0),
(9598, 10, 6119, -1176.08, 371.072, 100, 0, 0, 0),
(9598, 11, 6120.98, -1198.41, 373.432, 100, 0, 0, 0),
(9598, 12, 6123.52, -1226.64, 374.119, 100, 0, 0, 0),
(9598, 13, 6127.74, -1246.04, 373.574, 100, 0, 0, 0),
(9598, 14, 6133.43, -1253.64, 369.1, 100, 0, 0, 0),
(9598, 15, 6150.79, -1269.15, 369.24, 100, 0, 0, 0),
(9598, 16, 6155.81, -1275.03, 373.627, 100, 0, 0, 0),
(9598, 17, 6163.54, -1307.13, 376.234, 100, 0, 0, 0),
(9598, 18, 6174.8, -1340.89, 379.039, 100, 0, 0, 0),
(9598, 19, 6191.14, -1371.26, 378.453, 100, 0, 0, 0),
(9598, 20, 6215.65, -1397.52, 376.012, 100, 0, 0, 0),
(9598, 21, 6243.78, -1407.68, 371.594, 100, 0, 0, 0),
(9598, 22, 6280.77, -1408.26, 370.554, 100, 0, 0, 0),
(9598, 23, 6325.36, -1406.69, 370.082, 100, 0, 0, 0),
(9598, 24, 6355, -1404.34, 370.646, 100, 0, 0, 0),
(9598, 25, 6374.68, -1399.18, 372.105, 100, 0, 0, 0),
(9598, 26, 6395.8, -1367.06, 374.91, 100, 0, 0, 0),
(9598, 27, 6408.57, -1333.49, 376.616, 100, 0, 0, 0),
(9598, 28, 6409.08, -1312.17, 379.598, 100, 0, 0, 0),
(9598, 29, 6418.69, -1277.7, 381.638, 100, 0, 0, 0),
(9598, 30, 6441.69, -1247.32, 387.246, 100, 0, 0, 0),
(9598, 31, 6462.14, -1226.32, 397.61, 100, 0, 0, 0),
(9598, 32, 6478.02, -1216.26, 408.284, 100, 0, 0, 0),
(9598, 33, 6499.63, -1217.09, 419.461, 100, 0, 0, 0),
(9598, 34, 6523.17, -1220.78, 430.549, 100, 0, 0, 0),
(9598, 35, 6542.72, -1217, 437.788, 100, 0, 0, 0),
(9598, 36, 6557.28, -1211.12, 441.452, 100, 0, 0, 0),
(9598, 37, 6574.57, -1204.59, 443.216, 100, 19000, 0, 0);
