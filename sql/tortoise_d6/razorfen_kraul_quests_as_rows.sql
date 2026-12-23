-- Razorfen Kraul (map 47): Willix the Importer's escort and the Snufflenose gopher as rows -- rfk-rows (
-- wave 1; the C++ is the reference, the per-D reading is Claude outputs/d6-wip/rfk-rows/README.md: D8-D13).
-- Written by the trt repo's scripts/d6_razorfen_kraul_rows.py from d6_world; razorfen_kraul_quests_restore.sql puts back what this
-- replaces. R8: a person applies it, the server stopped (instance_hook_script, instance_data_slot and
-- gameobject_spawn_state load at boot). Safe to run twice; it also replaces the earlier version of these rows.
--
-- The C++ keeps its script names: mod-razorfen-kraul is the switch (AM1, the port notes). Loaded, the C++
-- runs (a script found by name comes first; the map runs instance_razorfen_kraul). Unloaded
-- (`module unload mod-razorfen-kraul`), the names find nothing and these rows run, the map on GenericInstanceData.

-- The conditions, first: each one's variable names the entry the world holds it under (its own if it has none like it; 230121, 230126, 230130 are shared with other packages), every row below names it through that
DELETE FROM `conditions` WHERE `condition_entry` IN (47003, 47007, 47014, 47015, 47017, 10047111, 10047112, 10047113, 10047114, 10047115, 10047116, 10047121, 10047122, 10047131, 10047132, 10047133, 10047134, 10047135, 10047136, 10047137, 10047138);
SET @rfk_c10047111 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047111, 71, 1, 0, 0, 0, 2 FROM DUAL WHERE @rfk_c10047111 IS NULL;
SET @rfk_c10047111 = IFNULL(@rfk_c10047111, 10047111);
SET @rfk_c10047112 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047112, 71, 1, 1, 0, 0, 2 FROM DUAL WHERE @rfk_c10047112 IS NULL;
SET @rfk_c10047112 = IFNULL(@rfk_c10047112, 10047112);
SET @rfk_c10047113 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047113, 71, 1, 2, 0, 0, 2 FROM DUAL WHERE @rfk_c10047113 IS NULL;
SET @rfk_c10047113 = IFNULL(@rfk_c10047113, 10047113);
SET @rfk_c10047114 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047114, 71, 1, 3, 0, 0, 2 FROM DUAL WHERE @rfk_c10047114 IS NULL;
SET @rfk_c10047114 = IFNULL(@rfk_c10047114, 10047114);
SET @rfk_c10047115 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 67 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047115, 67, 0, 0, 0, 0, 2 FROM DUAL WHERE @rfk_c10047115 IS NULL;
SET @rfk_c10047115 = IFNULL(@rfk_c10047115, 10047115);
SET @rfk_c10047116 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 45 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047116, 45, 0, 0, 0, 0, 0 FROM DUAL WHERE @rfk_c10047116 IS NULL;
SET @rfk_c10047116 = IFNULL(@rfk_c10047116, 10047116);
SET @rfk_c10047121 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 48 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047121, 48, 0, 0, 0, 0, 1 FROM DUAL WHERE @rfk_c10047121 IS NULL;
SET @rfk_c10047121 = IFNULL(@rfk_c10047121, 10047121);
SET @rfk_c10047122 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047122, 43, 0, 0, 0, 0, 3 FROM DUAL WHERE @rfk_c10047122 IS NULL;
SET @rfk_c10047122 = IFNULL(@rfk_c10047122, 10047122);
SET @rfk_c47003 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 36 AND `value1` = 450801 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 47003, 36, 450801, 0, 0, 0, 0 FROM DUAL WHERE @rfk_c47003 IS NULL;
SET @rfk_c47003 = IFNULL(@rfk_c47003, 47003);
SET @rfk_c47007 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 1144 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 47007, 9, 1144, 1, 0, 0, 1 FROM DUAL WHERE @rfk_c47007 IS NULL;
SET @rfk_c47007 = IFNULL(@rfk_c47007, 47007);
SET @rfk_c47014 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 31 AND `value1` = 9 AND `value2` = 4 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 47014, 31, 9, 4, 0, 0, 2 FROM DUAL WHERE @rfk_c47014 IS NULL;
SET @rfk_c47014 = IFNULL(@rfk_c47014, 47014);
SET @rfk_c47015 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 4 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 47015, 37, 0, 0, 0, 0, 4 FROM DUAL WHERE @rfk_c47015 IS NULL;
SET @rfk_c47015 = IFNULL(@rfk_c47015, 47015);
SET @rfk_c47017 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 15 AND `value2` = 3 AND `flags` = 4 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 47017, 38, 15, 3, 0, 0, 4 FROM DUAL WHERE @rfk_c47017 IS NULL;
SET @rfk_c47017 = IFNULL(@rfk_c47017, 47017);
SET @rfk_c230121 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 230121, 62, 0, 0, 0, 0, 3 FROM DUAL WHERE @rfk_c230121 IS NULL;
SET @rfk_c230121 = IFNULL(@rfk_c230121, 230121);
SET @rfk_c230130 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 25 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 230130, 25, 1, 0, 0, 0, 0 FROM DUAL WHERE @rfk_c230130 IS NULL;
SET @rfk_c230130 = IFNULL(@rfk_c230130, 230130);
SET @rfk_c230126 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 25 AND `value1` = 2 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 230126, 25, 2, 100, 0, 0, 0 FROM DUAL WHERE @rfk_c230126 IS NULL;
SET @rfk_c230126 = IFNULL(@rfk_c230126, 230126);
SET @rfk_c10047131 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @rfk_c230121 AND `value2` = @rfk_c10047115 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047131 IS NULL AND (@rfk_c230121 >= 10047131 OR @rfk_c10047115 >= 10047131));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047131, -1, @rfk_c230121, @rfk_c10047115, 0, 0, 0 FROM DUAL WHERE @rfk_c10047131 IS NULL;
SET @rfk_c10047131 = IFNULL(@rfk_c10047131, 10047131);
SET @rfk_c10047132 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @rfk_c10047116 AND `value2` = @rfk_c47007 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047132 IS NULL AND (@rfk_c10047116 >= 10047132 OR @rfk_c47007 >= 10047132));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047132, -1, @rfk_c10047116, @rfk_c47007, 0, 0, 0 FROM DUAL WHERE @rfk_c10047132 IS NULL;
SET @rfk_c10047132 = IFNULL(@rfk_c10047132, 10047132);
SET @rfk_c10047133 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = @rfk_c230126 AND `value2` = @rfk_c10047132 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047133 IS NULL AND (@rfk_c230126 >= 10047133 OR @rfk_c10047132 >= 10047133));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047133, -2, @rfk_c230126, @rfk_c10047132, 0, 0, 0 FROM DUAL WHERE @rfk_c10047133 IS NULL;
SET @rfk_c10047133 = IFNULL(@rfk_c10047133, 10047133);
SET @rfk_c10047134 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 47 AND `value1` = 450801 AND `value2` = @rfk_c10047133 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047134, 47, 450801, @rfk_c10047133, 0, 0, 0 FROM DUAL WHERE @rfk_c10047134 IS NULL;
SET @rfk_c10047134 = IFNULL(@rfk_c10047134, 10047134);
SET @rfk_c10047135 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @rfk_c10047122 AND `value2` = @rfk_c10047134 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047135 IS NULL AND (@rfk_c10047122 >= 10047135 OR @rfk_c10047134 >= 10047135));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047135, -1, @rfk_c10047122, @rfk_c10047134, 0, 0, 0 FROM DUAL WHERE @rfk_c10047135 IS NULL;
SET @rfk_c10047135 = IFNULL(@rfk_c10047135, 10047135);
SET @rfk_c10047136 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = @rfk_c230130 AND `value2` = @rfk_c10047135 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047136 IS NULL AND (@rfk_c230130 >= 10047136 OR @rfk_c10047135 >= 10047136));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047136, -2, @rfk_c230130, @rfk_c10047135, 0, 0, 0 FROM DUAL WHERE @rfk_c10047136 IS NULL;
SET @rfk_c10047136 = IFNULL(@rfk_c10047136, 10047136);
SET @rfk_c10047137 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @rfk_c10047121 AND `value2` = @rfk_c47014 AND `flags` = 0 AND `value3` = @rfk_c47015 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047137 IS NULL AND (@rfk_c10047121 >= 10047137 OR @rfk_c47014 >= 10047137 OR @rfk_c47015 >= 10047137));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047137, -1, @rfk_c10047121, @rfk_c47014, @rfk_c47015, 0, 0 FROM DUAL WHERE @rfk_c10047137 IS NULL;
SET @rfk_c10047137 = IFNULL(@rfk_c10047137, 10047137);
SET @rfk_c10047138 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @rfk_c10047137 AND `value2` = @rfk_c47017 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047138 IS NULL AND (@rfk_c10047137 >= 10047138 OR @rfk_c47017 >= 10047138));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047138, -1, @rfk_c10047137, @rfk_c47017, 0, 0, 0 FROM DUAL WHERE @rfk_c10047138 IS NULL;
SET @rfk_c10047138 = IFNULL(@rfk_c10047138, 10047138);

-- Willix and the gopher on EventAI; Willix's lines and the gopher's emotes as broadcast_text (script_texts' words)
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` IN (4508, 4781);
DELETE FROM `broadcast_text` WHERE `entry` IN (450870, 450871, 450872, 450873, 450874, 450875, 450876, 450877, 450878, 450879, 450880, 450881, 450882, 478140, 478141, 478142);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(450870, 'Woo hoo! Finally getting out of here. It''s going to be rough though. Keep your eyes peeled for trouble.', 'Woo hoo! Finally getting out of here. It''s going to be rough though. Keep your eyes peeled for trouble.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450871, 'Up there is where Charlga Razorflank resides. Blasted old crone.', 'Up there is where Charlga Razorflank resides. Blasted old crone.', 0, 0, 0, 25, 0, 0, 0, 0, 0),
(450872, 'There''s blueleaf tuber in this trench! It''s like gold waiting to be mined I tell you!', 'There''s blueleaf tuber in this trench! It''s like gold waiting to be mined I tell you!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450873, 'There could be danger around every corner here.', 'There could be danger around every corner here.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450874, 'I don''t see how these foul animals live in this place... sheesh it smells!', 'I don''t see how these foul animals live in this place... sheesh it smells!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450875, 'I think I see a way for us to get out of this big twisted mess of a bramble.', 'I think I see a way for us to get out of this big twisted mess of a bramble.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450876, 'Glad to be out of that wretched trench. Not much nicer up here though!', 'Glad to be out of that wretched trench. Not much nicer up here though!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450877, 'Finally! I''ll be glad to get out of this place.', 'Finally! I''ll be glad to get out of this place.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450878, 'I think I''ll rest a moment and catch my breath before heading back to Ratchet. Thanks for all the help!', 'I think I''ll rest a moment and catch my breath before heading back to Ratchet. Thanks for all the help!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450879, '$N heading this way fast! To arms!', '$N heading this way fast! To arms!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450880, 'Eek! $N coming right at us!', 'Eek! $N coming right at us!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450881, 'Egads! $N on me!', 'Egads! $N on me!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(450882, 'Help! Get this $N off of me!', 'Help! Get this $N off of me!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(478140, '%s nervously crawls from the crate.', '%s nervously crawls from the crate.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(478141, '%s wiggles its whiskers at $N.', '%s wiggles its whiskers at $N.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(478142, '%s sniffs at the ground.', '%s sniffs at the ground.', 2, 0, 0, 0, 0, 0, 0, 0, 0);
DELETE FROM `creature_ai_events` WHERE `id` IN (450801, 450802, 450803, 450804, 450805, 450806, 450807, 450808, 450809, 478101, 478102, 478103, 478104, 478105);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(450801, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 2, 0, 0, 450801, 0, 0, 'Willix - waypoint 2 reached: a line (trt B248)'),
(450802, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 6, 0, 0, 450802, 0, 0, 'Willix - waypoint 6 reached: a line (trt B248)'),
(450803, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 9, 0, 0, 450803, 0, 0, 'Willix - waypoint 9 reached: a line (trt B248)'),
(450804, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 14, 0, 0, 450804, 0, 0, 'Willix - waypoint 14 reached: a line and two boars (trt B248)'),
(450805, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 25, 0, 0, 450805, 0, 0, 'Willix - waypoint 25 reached: a line (trt B248)'),
(450806, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 33, 0, 0, 450806, 0, 0, 'Willix - waypoint 33 reached: a line (trt B248)'),
(450807, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 44, 0, 0, 450807, 0, 0, 'Willix - waypoint 44 reached: a line and two boars (trt B248)'),
(450808, 4508, @rfk_c47003, 29, 0, 100, 1, 2, 45, 0, 0, 450808, 0, 0, 'Willix - waypoint 45 reached: the end: the line, the questgiver flag, the group credited, he stands (trt B248)'),
(450809, 4508, @rfk_c230121, 4, 0, 100, 0, 0, 0, 0, 0, 450809, 0, 0, 'Willix - aggro: urand(0, 6), cases 0-3 a line to the attacker (rfk-rows D11)'),
(478101, 4781, @rfk_c230121, 11, 0, 100, 1, 0, 0, 0, 0, 478101, 0, 0, 'Snufflenose gopher - summoned: the crate emote, faction 35, stays, follows in 3 s (rfk-rows D8, D13)'),
(478102, 4781, @rfk_c10047131, 8, 6, 100, 1, 8283, 127, 0, 0, 478102, 0, 0, 'Snufflenose gopher - Snufflenose Command while following, its caster selecting it: the emote, a search for a tuber (rfk-rows D8-D10)'),
(478103, 4781, @rfk_c10047131, 8, 1, 100, 1, 8283, 127, 0, 0, 478103, 0, 0, 'Snufflenose gopher - Snufflenose Command while walking or holding, its caster selecting it: the emote, follow again (rfk-rows D8, D9)'),
(478104, 4781, @rfk_c230121, 29, 5, 100, 1, 8, 1, 0, 0, 478104, 0, 0, 'Snufflenose gopher - at the tuber: it is uncovered, a 5 s hold (rfk-rows D8, D10)'),
(478105, 4781, @rfk_c230121, 38, 3, 100, 128, 0, 0, 0, 0, 478105, 0, 0, 'Snufflenose gopher - the hold over: follow again (the C++ follow-paused timer; rfk-rows D8)');
DELETE FROM `creature_ai_scripts` WHERE `id` IN (450801, 450802, 450803, 450804, 450805, 450806, 450807, 450808, 450809, 478101, 478102, 478103, 478104, 478105);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(450801, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450871, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - line at WP2 (trt B248)'),
(450802, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450872, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - line at WP6 (trt B248)'),
(450803, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450873, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - line at WP9 (trt B248)'),
(450804, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450874, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - line at WP14 (trt B248)'),
(450805, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450875, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - line at WP25 (trt B248)'),
(450806, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450876, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - line at WP33 (trt B248)'),
(450807, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450877, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - line at WP44 (trt B248)'),
(450804, 0, 1, 10, 4514, 25000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 4, 2151.42, 1733.18, 52.1, 0, 0, 'a Raging Agam''ar, sent at him (trt B248)'),
(450804, 0, 2, 10, 4514, 25000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 4, 2144.463, 1726.89, 51.93, 0, 0, 'a Raging Agam''ar, sent at him (trt B248)'),
(450807, 0, 1, 10, 4514, 25000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 4, 1956.433, 1597.97, 81.75, 0, 0, 'a Raging Agam''ar, sent at him (trt B248)'),
(450807, 0, 2, 10, 4514, 25000, 0, 0, 0, 0, 0, 0, 0, 0, 6, 4, 1958.971, 1599.01, 81.44, 0, 0, 'a Raging Agam''ar, sent at him (trt B248)'),
(450808, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450878, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - the end line (trt B248)'),
(450808, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'questgiver again, and no more (the C++ sets only that) (trt B248)'),
(450808, 0, 2, 7, 1144, 100, 1, 0, 450801, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix the Importer - credit for the group (trt B248)'),
(450808, 0, 3, 62, 450801, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends in success (trt B248)'),
(450808, 0, 4, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops (SetEscortPaused) (trt B248)'),
(450808, 0, 5, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot (an evade comes back here) (trt B248)'),
(450809, 0, 0, 114, 0, 127, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - aggro: a pool of 7 (rfk-rows D11)'),
(450809, 0, 1, 134, 0, 7, 1, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - aggro: one of the 7 drawn, into object data 1: urand(0, 6) (rfk-rows D11)'),
(450809, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 16, 450879, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047111, 'Willix - aggro: case 0, the line to the attacker (rfk-rows D11)'),
(450809, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 16, 450880, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047112, 'Willix - aggro: case 1, the line to the attacker (rfk-rows D11)'),
(450809, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 16, 450881, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047113, 'Willix - aggro: case 2, the line to the attacker (rfk-rows D11)'),
(450809, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 16, 450882, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047114, 'Willix - aggro: case 3, the line to the attacker (rfk-rows D11)'),
(478101, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 478140, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - nervously crawls from the crate (trt B248)'),
(478101, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - faction 35, as its Reset (rfk-rows D13)'),
(478101, 0, 2, 88, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - stays: the follow paused (rfk-rows D8)'),
(478101, 0, 3, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - phase 2: holding (rfk-rows D8)'),
(478101, 0, 4, 115, 478105, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - follows in 3 s (rfk-rows D8)'),
(478102, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 478141, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - wiggles its whiskers at the caster (trt B248)'),
(478102, 0, 1, 39, 478120, 0, 0, 0, 20920, 60, 28, 16, 100, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047138, 'Snufflenose gopher - the nearest valid tuber within 60 yd (type 28; rfk-rows D10)'),
(478103, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 478141, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - wiggles its whiskers at the caster (trt B248)'),
(478103, 0, 1, 88, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - follows its owner again (the follow unpaused; rfk-rows D8)'),
(478103, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - phase 0: following (rfk-rows D8)'),
(478104, 0, 0, 39, 478121, 0, 0, 0, 20920, 10, 11, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - the tuber it walked to: the one within 10 yd (tubers stand 31.9 yd apart or more; rfk-rows D10)'),
(478104, 0, 1, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - phase 2: holding (rfk-rows D8)'),
(478104, 0, 2, 115, 478105, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - follows in 5 s (rfk-rows D8)'),
(478105, 0, 0, 88, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - follows its owner again (rfk-rows D8)'),
(478105, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - phase 0: following (rfk-rows D8)');
DELETE FROM `generic_scripts` WHERE `id` IN (450820, 450821, 478120, 478121, 450822, 450823, 450824, 450825);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(450820, 0, 0, 63, 450801, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a group member joins the escort (trt B248)'),
(450821, 0, 0, 70, 1144, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix the Importer - failed for the group (trt B248)'),
(450821, 0, 1, 4, 147, 3, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his npc flags back (trt B248)'),
(450821, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'disappears if alive (back at his respawn) (trt B248)'),
(478120, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 16, 478142, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - sniffs at the ground (trt B248)'),
(478120, 0, 1, 88, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - stays: the follow paused (rfk-rows D8, D10)'),
(478120, 0, 2, 3, 2, 0, 0, 3, 0, 0, 0, 16, 1, 0, 0, 0, 1.0, 0, 0, -1.0, 0, 'walks to the tuber (point 1) (trt B248)'),
(478120, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Snufflenose gopher - phase 1: walking to a tuber (rfk-rows D8)'),
(478121, 0, 0, 4, 9, 4, 2, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer covered (GO_FLAG_INTERACT_COND off) -- on the tuber (swapped) (trt B248)'),
(478121, 0, 1, 9, 0, 180, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the tuber stands for 3 minutes (trt B248)');

-- Willix's escort: the quest's start script, his path (D11, D12)
DELETE FROM `quest_start_scripts` WHERE `id` = 1144;
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1144, 0, 0, 32, @rfk_c230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if his C++ runs (trt B248)'),
(1144, 0, 1, 32, @rfk_c47003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if he walks already (trt B248)'),
(1144, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 450870, 0, 0, 0, 0, 0, 0, 0, 0, 'Willix - "Woo hoo! Finally getting out of here..." to the player (trt B248)'),
(1144, 0, 3, 22, 113, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 113 (escort, neutral, passive), back at his respawn (trt B248)'),
(1144, 0, 4, 4, 46, 512, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no longer immune to NPCs (the template has it; a respawn puts it back) (trt B248)'),
(1144, 0, 5, 4, 147, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no npc flags while he walks (trt B248)'),
(1144, 0, 6, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (trt B248)'),
(1144, 0, 7, 61, 450801, 3600, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047136, 450821, 0, 0, 0, 0, 0, 'the escort: an hour, no end by itself, fails with him or his group (the quest asked in a group only: rfk-rows D12)'),
(1144, 0, 8, 90, 450820, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and the group joined to the escort (trt B248)'),
(1144, 0, 9, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (the template of his entry, from the start, 2.5 s on) (trt B248)');
UPDATE `quest_template` SET `StartScript` = 1144 WHERE `entry` = 1144;
DELETE FROM `creature_movement_template` WHERE `entry` = 4508 AND `point` BETWEEN 1 AND 46;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(4508, 1, 2194.38, 1791.65, 65.48, 100, 5000, 0, 0),
(4508, 2, 2188.56, 1805.87, 64.45, 100, 0, 0, 0),
(4508, 3, 2186.2, 1836.28, 59.859, 100, 5000, 0, 0),
(4508, 4, 2163.27, 1851.67, 56.73, 100, 0, 0, 0),
(4508, 5, 2140.22, 1845.02, 48.32, 100, 0, 0, 0),
(4508, 6, 2131.5, 1804.29, 46.85, 100, 0, 0, 0),
(4508, 7, 2096.18, 1789.03, 51.13, 100, 3000, 0, 0),
(4508, 8, 2074.46, 1780.09, 55.64, 100, 0, 0, 0),
(4508, 9, 2055.12, 1768.67, 58.46, 100, 0, 0, 0),
(4508, 10, 2037.83, 1748.62, 60.27, 100, 5000, 0, 0),
(4508, 11, 2037.51, 1728.94, 60.85, 100, 0, 0, 0),
(4508, 12, 2044.7, 1711.71, 59.71, 100, 0, 0, 0),
(4508, 13, 2067.66, 1701.84, 57.77, 100, 0, 0, 0),
(4508, 14, 2078.91, 1704.54, 56.77, 100, 0, 0, 0),
(4508, 15, 2097.65, 1715.24, 54.74, 100, 3000, 0, 0),
(4508, 16, 2106.44, 1720.98, 54.41, 100, 0, 0, 0),
(4508, 17, 2123.96, 1732.56, 52.27, 100, 0, 0, 0),
(4508, 18, 2153.82, 1728.73, 51.92, 100, 0, 0, 0),
(4508, 19, 2163.49, 1706.33, 54.42, 100, 0, 0, 0),
(4508, 20, 2158.75, 1695.98, 55.7, 100, 0, 0, 0),
(4508, 21, 2142.6, 1680.72, 58.24, 100, 0, 0, 0),
(4508, 22, 2118.31, 1671.54, 59.21, 100, 0, 0, 0),
(4508, 23, 2086.02, 1672.04, 61.24, 100, 0, 0, 0),
(4508, 24, 2068.81, 1658.93, 61.24, 100, 0, 0, 0),
(4508, 25, 2062.82, 1633.31, 64.35, 100, 0, 0, 0),
(4508, 26, 2060.92, 1600.11, 62.41, 100, 3000, 0, 0),
(4508, 27, 2063.05, 1589.16, 63.26, 100, 0, 0, 0),
(4508, 28, 2063.67, 1577.22, 65.89, 100, 0, 0, 0),
(4508, 29, 2057.94, 1560.68, 68.4, 100, 0, 0, 0),
(4508, 30, 2052.56, 1548.05, 73.35, 100, 0, 0, 0),
(4508, 31, 2045.22, 1543.4, 76.65, 100, 0, 0, 0),
(4508, 32, 2034.35, 1543.01, 79.7, 100, 0, 0, 0),
(4508, 33, 2029.95, 1542.94, 80.79, 100, 0, 0, 0),
(4508, 34, 2021.34, 1538.67, 80.8, 100, 0, 0, 0),
(4508, 35, 2012.45, 1549.48, 79.93, 100, 0, 0, 0),
(4508, 36, 2008.05, 1554.92, 80.44, 100, 0, 0, 0),
(4508, 37, 2006.54, 1562.72, 81.11, 100, 0, 0, 0),
(4508, 38, 2003.8, 1576.43, 81.57, 100, 0, 0, 0),
(4508, 39, 2000.57, 1590.06, 80.62, 100, 0, 0, 0),
(4508, 40, 1998.96, 1596.87, 80.22, 100, 0, 0, 0),
(4508, 41, 1991.19, 1600.82, 79.39, 100, 0, 0, 0),
(4508, 42, 1980.71, 1601.44, 79.77, 100, 0, 0, 0),
(4508, 43, 1967.22, 1600.18, 80.62, 100, 0, 0, 0),
(4508, 44, 1956.43, 1596.97, 81.75, 100, 0, 0, 0),
(4508, 45, 1954.87, 1592.02, 82.18, 100, 3000, 0, 0),
(4508, 46, 1948.35, 1571.35, 80.96, 100, 30000, 0, 0);

-- Snufflenose Command reaches the gopher selected or not (D9)
-- D9: no condition on the target: the cast finishes and the rules decide (the earlier rows refused it in CheckCast).
UPDATE `spell_script_target` SET `conditionId` = 0 WHERE `entry` = 8283 AND `type` = 1 AND `targetEntry` = 4781;

-- The earlier rows' conditions no row names any more: deleted only while nothing names them
DELETE FROM `conditions` WHERE `condition_entry` = 10478151
  AND 10478151 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 10478151 OR (`command` = 32 AND `datalong` = 10478151) OR (`command` IN (61, 63, 69) AND 10478151 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10478151) OR (`command` = 64 AND `datalong2` = 10478151))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 10478151)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 10478151 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 10478151) OR (c.`type` = 80 AND c.`value1` = 10478151));
DELETE FROM `conditions` WHERE `condition_entry` = 478150
  AND 478150 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 478150 OR (`command` = 32 AND `datalong` = 478150) OR (`command` IN (61, 63, 69) AND 478150 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478150) OR (`command` = 64 AND `datalong2` = 478150))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 478150)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 478150)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 478150 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 478150) OR (c.`type` = 80 AND c.`value1` = 478150));
DELETE FROM `conditions` WHERE `condition_entry` = 478152
  AND 478152 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 478152 OR (`command` = 32 AND `datalong` = 478152) OR (`command` IN (61, 63, 69) AND 478152 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 478152) OR (`command` = 64 AND `datalong2` = 478152))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 478152)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 478152)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 478152 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 478152) OR (c.`type` = 80 AND c.`value1` = 478152));
DELETE FROM `conditions` WHERE `condition_entry` = 10047011
  AND 10047011 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 10047011 OR (`command` = 32 AND `datalong` = 10047011) OR (`command` IN (61, 63, 69) AND 10047011 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047011) OR (`command` = 64 AND `datalong2` = 10047011))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 10047011)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 10047011 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 10047011) OR (c.`type` = 80 AND c.`value1` = 10047011));
DELETE FROM `conditions` WHERE `condition_entry` = 47010
  AND 47010 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 47010 OR (`command` = 32 AND `datalong` = 47010) OR (`command` IN (61, 63, 69) AND 47010 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47010) OR (`command` = 64 AND `datalong2` = 47010))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 47010)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 47010)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 47010 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 47010) OR (c.`type` = 80 AND c.`value1` = 47010));
DELETE FROM `conditions` WHERE `condition_entry` = 47009
  AND 47009 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 47009 OR (`command` = 32 AND `datalong` = 47009) OR (`command` IN (61, 63, 69) AND 47009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47009) OR (`command` = 64 AND `datalong2` = 47009))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 47009)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 47009)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 47009 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 47009) OR (c.`type` = 80 AND c.`value1` = 47009));
DELETE FROM `conditions` WHERE `condition_entry` = 10047008
  AND 10047008 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 10047008 OR (`command` = 32 AND `datalong` = 10047008) OR (`command` IN (61, 63, 69) AND 10047008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 10047008) OR (`command` = 64 AND `datalong2` = 10047008))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 10047008)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 10047008 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 10047008) OR (c.`type` = 80 AND c.`value1` = 10047008));
DELETE FROM `conditions` WHERE `condition_entry` = 47018
  AND 47018 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 47018 OR (`command` = 32 AND `datalong` = 47018) OR (`command` IN (61, 63, 69) AND 47018 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47018) OR (`command` = 64 AND `datalong2` = 47018))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 47018)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 47018)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 47018 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 47018) OR (c.`type` = 80 AND c.`value1` = 47018));
DELETE FROM `conditions` WHERE `condition_entry` = 47016
  AND 47016 NOT IN (@rfk_c10047111, @rfk_c10047112, @rfk_c10047113, @rfk_c10047114, @rfk_c10047115, @rfk_c10047116, @rfk_c10047121, @rfk_c10047122, @rfk_c47003, @rfk_c47007, @rfk_c47014, @rfk_c47015, @rfk_c47017, @rfk_c230121, @rfk_c230130, @rfk_c230126, @rfk_c10047131, @rfk_c10047132, @rfk_c10047133, @rfk_c10047134, @rfk_c10047135, @rfk_c10047136, @rfk_c10047137, @rfk_c10047138)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 47016 OR (`command` = 32 AND `datalong` = 47016) OR (`command` IN (61, 63, 69) AND 47016 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47016) OR (`command` = 64 AND `datalong2` = 47016))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 47016)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 47016)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 47016 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 47016) OR (c.`type` = 80 AND c.`value1` = 47016));
