-- Western Plaguelands (map 0): the scripts of mod-zone-western-plaguelands as rows -- the Scourge Cauldron trigger 11152,
-- the four Andorhal towers 10902-10905, the gossip of Alchemist Arbington 11056 and Apothecary Dithers 11057, and High
-- Protector Lorik's 1846 fight. From fork/1181dev cd020242e.
--
-- The C++ keeps its script names (npc_the_scourge_cauldron, npc_andorhal_tower, npcs_dithers_and_arbington,
-- npc_highprotectorlorik): mod-zone-western-plaguelands is the switch, read once as the world starts
-- (mod_zone_western_plaguelands_loader.cpp:15). Loaded, a script found by name comes first (CreatureAISelector.cpp:45) and
-- the two NPCs' hello and select return true (western_plaguelands.cpp:43, :74), so neither the ai_name, the creature_ai_* rows
-- nor the gossip menus are ever read. Not loaded, the six units run EventAI and the two NPCs show the menus. Nothing here
-- touches script_name.
--
-- The C++ (western_plaguelands.cpp:24-304):
--   the cauldron trigger: a player in sight with one of its area's two "Target:" quests incomplete brings the area's
--   Cauldron Lord beside it (timed or dead, 600 s) and the trigger dies, back in 600 s.
--   a tower: a player in sight while a Beacon Torch 176093 stands within 20 yd of it gets the tower's kill credit.
--   Dithers and Arbington: with 5237 or 5238 rewarded, text 3985 and four questions (texts 3980-3983), each with the
--   focuser option, which closes the window and casts 17529 on the player. Else their own text. The vendor option first.
--   Lorik: Retribution Aura 8990 recast whenever it is missing. In combat Arcane Blast at 7 s, then 10-12 s, Divine Shield at
--   15 % health or less (then 45 s), Holy Light at 60 % or less with more than 700 mana (then 2-6 s), Shield Slam on a victim
--   that casts (then 9 s), the last three first at 2 s, each cast followed by a shared 1 s pause.
-- As rows:
--   events 2800050-2800053 on 11152 (OOC_LOS, players only, no line of sight, 100 yd, under 2800008-2800023): SET_RESPAWN_DELAY 600, the
--   Lord beside it, then it dies. Each condition is the area (AREAID, the trigger's own) and either quest incomplete.
--   events 2800054-2800057 on the towers (OOC_LOS, the same reach, no repeat delay, under 2800024: a torch within 20 yd of the
--   tower): KILL_CREDIT of the tower's own entry.
--   events 2800060-2800065 on 1846: four precise in-combat timers (Arcane Blast, Divine Shield under 2800026, Holy Light under 2800028,
--   Shield Slam under IS_CASTING 104 of the victim), each retried at once while its condition is false or the cast fails,
--   and the aura in combat (MISSING_AURA) and out of combat (TIMER_OOC under 2800036). The IS_CASTING row with all values 0
--   is 2800037 only where no row holds that tuple (the key is unique, and 533199 of 20261031125013 holds it where that update
--   ran). Shield Slam names whichever entry holds it, read in the SQL itself.
--   gossip menus 2800030 (Arbington) and 2800031 (Dithers): their own text, 3985 under 2800003 (5237 or 5238 rewarded), the vendor
--   option, the four questions under 2800003. Menus 2800032-2800035: texts 3980-3983 with the focuser option (close, gossip script
--   2800040: CAST_SPELL 17529 on the player).
-- Known differences from the C++ are in the README.
--
-- Ids: 2800001-2800099: free in the line's sql/, modules/ and src/.
-- Load: run into the world database, then restart the world server (the templates, the menus and the rule tables are read
-- at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. western_plaguelands_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 1846 AND `ai_name` = '' AND `script_name` = 'npc_highprotectorlorik';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10902 AND `ai_name` = '' AND `script_name` = 'npc_andorhal_tower';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10903 AND `ai_name` = '' AND `script_name` = 'npc_andorhal_tower';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10904 AND `ai_name` = '' AND `script_name` = 'npc_andorhal_tower';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10905 AND `ai_name` = '' AND `script_name` = 'npc_andorhal_tower';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11152 AND `ai_name` = '' AND `script_name` = 'npc_the_scourge_cauldron';
UPDATE `creature_template` SET `gossip_menu_id` = 2800030 WHERE `entry` = 11056 AND `gossip_menu_id` IN (0, 2800030) AND `script_name` = 'npcs_dithers_and_arbington';
UPDATE `creature_template` SET `gossip_menu_id` = 2800031 WHERE `entry` = 11057 AND `gossip_menu_id` IN (0, 2800031) AND `script_name` = 'npcs_dithers_and_arbington';

DELETE FROM `conditions` WHERE `condition_entry` IN (2800001, 2800002, 2800003, 2800004, 2800005, 2800006, 2800007, 2800008, 2800009, 2800010, 2800011, 2800012, 2800013, 2800014, 2800015, 2800016, 2800017, 2800018, 2800019, 2800020, 2800021, 2800022, 2800023, 2800024, 2800025, 2800026, 2800027, 2800028, 2800036, 2800037);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(2800001, 8, 5237, 0, 0, 0, 0),
(2800002, 8, 5238, 0, 0, 0, 0),
(2800003, -2, 2800001, 2800002, 0, 0, 0),
(2800004, 9, 5216, 1, 0, 0, 0),
(2800005, 9, 5229, 1, 0, 0, 0),
(2800006, -2, 2800004, 2800005, 0, 0, 0),
(2800007, 4, 199, 0, 0, 0, 0),
(2800008, -1, 2800006, 2800007, 0, 0, 0),
(2800009, 9, 5219, 1, 0, 0, 0),
(2800010, 9, 5231, 1, 0, 0, 0),
(2800011, -2, 2800009, 2800010, 0, 0, 0),
(2800012, 4, 200, 0, 0, 0, 0),
(2800013, -1, 2800011, 2800012, 0, 0, 0),
(2800014, 9, 5222, 1, 0, 0, 0),
(2800015, 9, 5233, 1, 0, 0, 0),
(2800016, -2, 2800014, 2800015, 0, 0, 0),
(2800017, 4, 202, 0, 0, 0, 0),
(2800018, -1, 2800016, 2800017, 0, 0, 0),
(2800019, 9, 5225, 1, 0, 0, 0),
(2800020, 9, 5235, 1, 0, 0, 0),
(2800021, -2, 2800019, 2800020, 0, 0, 0),
(2800022, 4, 201, 0, 0, 0, 0),
(2800023, -1, 2800021, 2800022, 0, 0, 0),
(2800024, 21, 176093, 20, 0, 0, 2),
(2800025, 42, 28, 1, 0, 0, 2),
(2800026, 41, 14, 2, 0, 0, 2),
(2800027, 41, 60, 1, 0, 0, 3),
(2800028, -1, 2800027, 2800025, 0, 0, 0),
(2800036, 1, 8990, 0, 0, 0, 3);
SET @victim_casts = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 104 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 2800037, 104, 0, 0, 0, 0, 0 FROM DUAL WHERE @victim_casts IS NULL;
SET @victim_casts = IFNULL(@victim_casts, 2800037);

DELETE FROM `creature_ai_events` WHERE `id` IN (2800050, 2800051, 2800052, 2800053, 2800054, 2800055, 2800056, 2800057, 2800060, 2800061, 2800062, 2800063, 2800064, 2800065);
SET @victim_casts = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 104 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
SET @victim_casts = IFNULL(@victim_casts, 2800037);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(2800050, 11152, 2800008, 10, 0, 100, 1, 1280, 100, 1000, 1000, 2800050, 0, 0, 'The Scourge Cauldron - Felstone Field: a quester in sight, the Lord 11075'),
(2800051, 11152, 2800013, 10, 0, 100, 1, 1280, 100, 1000, 1000, 2800051, 0, 0, 'The Scourge Cauldron - Dalson''s Tears: a quester in sight, the Lord 11077'),
(2800052, 11152, 2800018, 10, 0, 100, 1, 1280, 100, 1000, 1000, 2800052, 0, 0, 'The Scourge Cauldron - the Writhing Haunt: a quester in sight, the Lord 11076'),
(2800053, 11152, 2800023, 10, 0, 100, 1, 1280, 100, 1000, 1000, 2800053, 0, 0, 'The Scourge Cauldron - Gahrron''s Withering: a quester in sight, the Lord 11078'),
(2800054, 10902, 2800024, 10, 0, 100, 1, 1280, 100, 0, 0, 2800054, 0, 0, 'Andorhal tower 10902 - a player in sight with a torch within 20 yd: the credit'),
(2800055, 10903, 2800024, 10, 0, 100, 1, 1280, 100, 0, 0, 2800055, 0, 0, 'Andorhal tower 10903 - a player in sight with a torch within 20 yd: the credit'),
(2800056, 10904, 2800024, 10, 0, 100, 1, 1280, 100, 0, 0, 2800056, 0, 0, 'Andorhal tower 10904 - a player in sight with a torch within 20 yd: the credit'),
(2800057, 10905, 2800024, 10, 0, 100, 1, 1280, 100, 0, 0, 2800057, 0, 0, 'Andorhal tower 10905 - a player in sight with a torch within 20 yd: the credit'),
(2800060, 1846, 0, 0, 0, 100, 137, 7000, 7000, 10000, 12000, 2800060, 0, 0, 'High Protector Lorik - Arcane Blast at 7 s, then every 10-12 s'),
(2800061, 1846, 2800026, 0, 0, 100, 137, 2000, 2000, 45000, 45000, 2800061, 0, 0, 'High Protector Lorik - Divine Shield below 15 % health, then 45 s'),
(2800062, 1846, 2800028, 0, 0, 100, 137, 2000, 2000, 2000, 6000, 2800062, 0, 0, 'High Protector Lorik - Holy Light below 60 % health with mana, then 2-6 s'),
(2800063, 1846, @victim_casts, 0, 0, 100, 137, 2000, 2000, 9000, 9000, 2800063, 0, 0, 'High Protector Lorik - Shield Slam on a casting victim, then 9 s'),
(2800064, 1846, 0, 27, 0, 100, 129, 8990, 1, 0, 0, 2800064, 0, 0, 'High Protector Lorik - Retribution Aura missing in combat'),
(2800065, 1846, 2800036, 1, 0, 100, 129, 0, 0, 0, 0, 2800065, 0, 0, 'High Protector Lorik - Retribution Aura missing out of combat');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (2800050, 2800051, 2800052, 2800053, 2800054, 2800055, 2800056, 2800057, 2800060, 2800061, 2800062, 2800063, 2800064, 2800065);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2800050, 0, 0, 100, 600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Felstone Field - back in 600 s, set before the death (western_plaguelands.cpp:98-100)'),
(2800050, 0, 1, 10, 11075, 600000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 'Felstone Field - summons 11075 beside itself, timed or dead 600 s, no attack order (western_plaguelands.cpp:116)'),
(2800050, 0, 2, 48, 100, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Felstone Field - dies (western_plaguelands.cpp:96)'),
(2800051, 0, 0, 100, 600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dalson''s Tears - back in 600 s, set before the death (western_plaguelands.cpp:98-100)'),
(2800051, 0, 1, 10, 11077, 600000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 'Dalson''s Tears - summons 11077 beside itself, timed or dead 600 s, no attack order (western_plaguelands.cpp:124)'),
(2800051, 0, 2, 48, 100, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dalson''s Tears - dies (western_plaguelands.cpp:96)'),
(2800052, 0, 0, 100, 600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Writhing Haunt - back in 600 s, set before the death (western_plaguelands.cpp:98-100)'),
(2800052, 0, 1, 10, 11076, 600000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 'the Writhing Haunt - summons 11076 beside itself, timed or dead 600 s, no attack order (western_plaguelands.cpp:140)'),
(2800052, 0, 2, 48, 100, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Writhing Haunt - dies (western_plaguelands.cpp:96)'),
(2800053, 0, 0, 100, 600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahrron''s Withering - back in 600 s, set before the death (western_plaguelands.cpp:98-100)'),
(2800053, 0, 1, 10, 11078, 600000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 'Gahrron''s Withering - summons 11078 beside itself, timed or dead 600 s, no attack order (western_plaguelands.cpp:132)'),
(2800053, 0, 2, 48, 100, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahrron''s Withering - dies (western_plaguelands.cpp:96)'),
(2800054, 0, 0, 8, 10902, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Andorhal tower 10902 - its kill credit to the player in sight (western_plaguelands.cpp:176)'),
(2800055, 0, 0, 8, 10903, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Andorhal tower 10903 - its kill credit to the player in sight (western_plaguelands.cpp:176)'),
(2800056, 0, 0, 8, 10904, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Andorhal tower 10904 - its kill credit to the player in sight (western_plaguelands.cpp:176)'),
(2800057, 0, 0, 8, 10905, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Andorhal tower 10905 - its kill credit to the player in sight (western_plaguelands.cpp:176)'),
(2800060, 0, 0, 15, 10833, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Protector Lorik - Arcane Blast on his victim (western_plaguelands.cpp:263)'),
(2800061, 0, 0, 15, 13874, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Protector Lorik - Divine Shield on himself (western_plaguelands.cpp:248)'),
(2800062, 0, 0, 15, 15493, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Protector Lorik - Holy Light on himself (western_plaguelands.cpp:278)'),
(2800063, 0, 0, 15, 15655, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Protector Lorik - Shield Slam on his victim (western_plaguelands.cpp:293)'),
(2800064, 0, 0, 15, 8990, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Protector Lorik - Retribution Aura back, triggered (western_plaguelands.cpp:225-226)'),
(2800065, 0, 0, 15, 8990, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Protector Lorik - Retribution Aura back out of combat, triggered (western_plaguelands.cpp:225-226)');

DELETE FROM `gossip_menu` WHERE `entry` IN (2800030, 2800031, 2800032, 2800033, 2800034, 2800035);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(2800030, 3984, 0, 0),
(2800030, 3985, 0, 2800003),
(2800031, 3979, 0, 0),
(2800031, 3985, 0, 2800003),
(2800032, 3980, 0, 0),
(2800033, 3981, 0, 0),
(2800034, 3982, 0, 0),
(2800035, 3983, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (2800030, 2800031, 2800032, 2800033, 2800034, 2800035);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(2800030, 0, 1, 'I want to browse your goods.', 3370, 3, 4, 0, 0, 0, 0, 0, NULL, 0, 0),
(2800030, 1, 0, 'What does the Felstone Field Cauldron need?', 0, 1, 1, 2800032, 0, 0, 0, 0, NULL, 0, 2800003),
(2800030, 2, 0, 'What does the Dalson''s Tears Cauldron need?', 0, 1, 1, 2800033, 0, 0, 0, 0, NULL, 0, 2800003),
(2800030, 3, 0, 'What does the Writhing Haunt Cauldron need?', 0, 1, 1, 2800034, 0, 0, 0, 0, NULL, 0, 2800003),
(2800030, 4, 0, 'What does the Gahrron''s Withering Cauldron need?', 0, 1, 1, 2800035, 0, 0, 0, 0, NULL, 0, 2800003),
(2800031, 0, 1, 'I want to browse your goods.', 3370, 3, 4, 0, 0, 0, 0, 0, NULL, 0, 0),
(2800031, 1, 0, 'What does the Felstone Field Cauldron need?', 0, 1, 1, 2800032, 0, 0, 0, 0, NULL, 0, 2800003),
(2800031, 2, 0, 'What does the Dalson''s Tears Cauldron need?', 0, 1, 1, 2800033, 0, 0, 0, 0, NULL, 0, 2800003),
(2800031, 3, 0, 'What does the Writhing Haunt Cauldron need?', 0, 1, 1, 2800034, 0, 0, 0, 0, NULL, 0, 2800003),
(2800031, 4, 0, 'What does the Gahrron''s Withering Cauldron need?', 0, 1, 1, 2800035, 0, 0, 0, 0, NULL, 0, 2800003),
(2800032, 0, 0, 'Thanks, i need a Vitreous Focuser', 0, 1, 1, -1, 0, 2800040, 0, 0, NULL, 0, 0),
(2800033, 0, 0, 'Thanks, i need a Vitreous Focuser', 0, 1, 1, -1, 0, 2800040, 0, 0, NULL, 0, 0),
(2800034, 0, 0, 'Thanks, i need a Vitreous Focuser', 0, 1, 1, -1, 0, 2800040, 0, 0, NULL, 0, 0),
(2800035, 0, 0, 'Thanks, i need a Vitreous Focuser', 0, 1, 1, -1, 0, 2800040, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_scripts` WHERE `id` = 2800040;
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2800040, 0, 0, 15, 17529, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dithers or Arbington - casts Vitreous Focuser on the player (western_plaguelands.cpp:71)');
