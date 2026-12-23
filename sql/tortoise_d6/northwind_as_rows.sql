-- Northwind (map 0): the scripts of mod-zone-northwind as rows -- the Dark Iron Gunpowder Keg 2020173 of quest 41677
-- "Darker than Iron" and Duke Sherwood 62162's jousting show. From fork/1181dev 1f98bcc5f.
--
-- The module is the switch, read once as the world starts (mod_zone_northwind_loader.cpp, mod-zone-northwind.Enable). Loaded,
-- the duke's script name finds its script, which comes first, so his ai_name and the creature_ai_* rows are never read, and
-- the keg's hook gives every keg an AI whose use returns true for every player (northwind.cpp:455-471), which the core asks
-- before the use rows and the menu (GameObject.cpp:1549). Not loaded, the duke runs EventAI and the keg is a plain quest giver
-- whose data3 names the menu.
--
-- The C++, the keg: a player on 41677 (incomplete) gets the text 30589 and one option, "Blow up the keg". The pick, unless the
-- keg is pending: the gossip closes, credit 60070, a flame 2000838 0.6 yd above for 6 s, the keg not usable. 5 s later a
-- helper 8662 0.6 yd above for 2 s casts 27745 on himself at scale 0.5 and drifts 1.5 yd away, and the keg goes, back in
-- 300 s. Every other click shows nothing.
-- The C++, the show: every 90 minutes (from the spawn, an evade or the last show's end) one of five pairings, the first at
-- 20 pct, the others at 20 pct each. Two jousters summoned at their spawns (manual despawn), passive and immune, 30 s again
-- if one fails. The duke yells the intro, at 4.5 s both run to their ready spots and the spectator 2589385 says the dust line,
-- at 16 s he yells determine, at 24.5 s onward, the spectator the charge, both charge, at 28.251 s the winner casts Jousting
-- Slam 42035 on the defeated, at 28.751 s kills him, at 31.751 s the victory yell and the winner to the victory spot, at 34 s
-- the spectator's praise, at 36.5 s the glory yell and the winner to the exit, at 43 s both despawn. He never fights back.
-- As rows: the keg is a QUESTGIVER with menu 4800040 (condition 4800030: 41677 taken, incomplete), its 25 spawns active
-- (spawn_flags 1). A use row (4800052, flags 2, condition 4800034) ends a use with nothing to show (41677 not incomplete, or
-- the keg pending: object data 0 at 48). The option keeps the gossip open and starts gossip script 4800050, which closes it
-- only for a winning pick and makes the flame active. The duke's EventAI: a timer while alive 4800001 (precise, armed at the
-- spawn and at every evade for 90 minutes), the cleanup 4800009 at the spawn and the evade, the hold at aggro. The timer
-- starts the pick 4800010, each pairing (4800011-4800015) sets the mark, summons the two (their own scripts 4800017 and
-- 4800018 remember them in the duke's slots 0 and 1 and count them in his object data 1) and starts 4800090-4800094 after
-- those scripts: a count below 2 retries in 30 s, else the steps start by MAP_TIMER at the C++ times. Each step script
-- ends at once when the duke holds no running show.
-- Known differences from the C++ are in the README.
--
-- Ids: 4800001-4800099: free in the line's sql/, modules/ and src/. npc_text 30589 is the module's own text id.
-- Load: run into the world database, then restart the world server (the templates and the rule tables are read at start,
-- and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted, so it
-- is safe to run twice. northwind_restore.sql puts back what it changes.

DELETE FROM `broadcast_text` WHERE `entry` IN (4800041, 4800042);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(4800041, '<A single spark could obliterate everything around.>', '<A single spark could obliterate everything around.>', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4800042, 'Blow up the keg', 'Blow up the keg', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `conditions` WHERE `condition_entry` IN (4800030, 4800031, 4800032, 4800033, 4800034, 4800035, 4800036, 4800061, 4800062, 4800063, 4800064, 4800065, 4800066, 4800067, 4800068, 4800069, 4800070, 4800071, 4800072, 4800073, 4800074, 4800075);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(4800030, 9, 41677, 1, 0, 0, 0),
(4800031, 9, 41677, 1, 0, 0, 1),
(4800032, 71, 0, 48, 0, 0, 2),
(4800033, 71, 0, 48, 0, 0, 3),
(4800034, -2, 4800031, 4800032, 0, 0, 0),
(4800035, -1, 4800030, 4800033, 0, 0, 0),
(4800036, 71, 1, 2, 1, 0, 3);

DELETE FROM `creature_ai_events` WHERE `id` IN (4800001, 4800002, 4800003, 4800004, 4800005);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(4800001, 62162, 0, 38, 0, 100, 128, 0, 0, 0, 0, 4800001, 0, 0, 'Duke Sherwood - the show timer'),
(4800002, 62162, 0, 11, 0, 100, 1, 0, 0, 0, 0, 4800002, 0, 0, 'Duke Sherwood - spawned'),
(4800003, 62162, 0, 7, 0, 100, 1024, 0, 0, 0, 0, 4800003, 0, 0, 'Duke Sherwood - evade'),
(4800004, 62162, 0, 6, 0, 100, 0, 0, 0, 0, 0, 4800004, 0, 0, 'Duke Sherwood - death'),
(4800005, 62162, 0, 4, 0, 100, 0, 0, 0, 0, 0, 4800005, 0, 0, 'Duke Sherwood - aggro');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (4800001, 4800002, 4800003, 4800004, 4800005);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4800001, 0, 0, 39, 4800010, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the show is due'),
(4800002, 0, 0, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - an active object'),
(4800002, 0, 1, 115, 4800001, 5400000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the first show in 90 minutes'),
(4800002, 0, 2, 39, 4800009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - clean up'),
(4800003, 0, 0, 115, 4800001, 5400000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the next show in 90 minutes'),
(4800003, 0, 1, 39, 4800009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - clean up'),
(4800004, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - dead: no show runs'),
(4800005, 0, 0, 106, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - attacks nobody');

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 62162 AND `ai_name` = '' AND `script_name` = 'npc_duke_sherwood';

UPDATE `gameobject_template` SET `type` = 2, `data3` = 4800040 WHERE `entry` = 2020173 AND `type` IN (1, 2) AND `data3` IN (0, 4800040) AND `displayId` = 33 AND `data0` = 0;

UPDATE `gameobject` SET `spawn_flags` = 1 WHERE `id` = 2020173 AND `map` = 0 AND `guid` IN (5022595, 5022604, 5022605, 5022606, 5022607, 5022608, 5025716, 5025717, 5025718, 5025719, 5025720, 5025721, 5025722, 5025723, 5025724, 5025725, 5025726, 5025727, 5025728, 5025729, 5025730, 5025731, 5025732, 5025733, 5025734) AND `spawn_flags` = 0;

DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 2020173 AND `script_id` = 4800052;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(2020173, 4800052, 4800034, 2, 'Dark Iron Gunpowder Keg - no gossip without the quest or while pending');

DELETE FROM `generic_scripts` WHERE `id` IN (4800009, 4800010, 4800011, 4800012, 4800013, 4800014, 4800015, 4800016, 4800017, 4800018, 4800019, 4800021, 4800022, 4800023, 4800024, 4800025, 4800026, 4800027, 4800028, 4800029, 4800051, 4800052, 4800053, 4800080, 4800081, 4800082, 4800083, 4800084, 4800085, 4800086, 4800087, 4800088, 4800089, 4800090, 4800091, 4800092, 4800093, 4800094);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4800009, 0, 0, 68, 4800019, 2, 62691, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62691 of the map'),
(4800009, 0, 1, 68, 4800019, 2, 62692, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62692 of the map'),
(4800009, 0, 2, 68, 4800019, 2, 62693, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62693 of the map'),
(4800009, 0, 3, 68, 4800019, 2, 62694, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62694 of the map'),
(4800009, 0, 4, 68, 4800019, 2, 62695, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62695 of the map'),
(4800009, 0, 5, 68, 4800019, 2, 62696, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62696 of the map'),
(4800009, 0, 6, 68, 4800019, 2, 62702, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62702 of the map'),
(4800009, 0, 7, 68, 4800019, 2, 62703, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62703 of the map'),
(4800009, 0, 8, 68, 4800019, 2, 62704, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62704 of the map'),
(4800009, 0, 9, 68, 4800019, 2, 62705, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: despawn every 62705 of the map'),
(4800009, 0, 10, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: forget the winner'),
(4800009, 0, 11, 107, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: forget the defeated'),
(4800009, 0, 12, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: no show runs'),
(4800009, 0, 13, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - cleanup: the jouster count back to 0'),
(4800019, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jouster - despawn'),
(4800010, 0, 0, 39, 4800011, 4800016, 0, 0, 0, 0, 0, 0, 20, 80, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - pick a pairing'),
(4800016, 0, 0, 39, 4800012, 4800013, 4800014, 4800015, 0, 0, 0, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - pick one of pairings 1-4'),
(4800011, 0, 0, 114, 0, 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a show runs'),
(4800011, 0, 1, 10, 62705, 60000, 0, 0, 0, 0, 0, 4, 2, 4800017, -1, 8, -7554.149902, 1074.199951, 50.003101, 5.45228, 0, 'Duke Sherwood - summon the winner 62705'),
(4800011, 0, 2, 10, 62704, 60000, 0, 0, 0, 0, 0, 4, 2, 4800018, -1, 8, -7519.589844, 985.340027, 47.424301, 2.24236, 0, 'Duke Sherwood - summon the defeated 62704'),
(4800011, 0, 3, 39, 4800090, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the rest, after both summons ran their scripts'),
(4800090, 0, 0, 115, 4800001, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: try again in 30 s'),
(4800090, 0, 1, 39, 4800009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: clean up'),
(4800090, 0, 2, 32, 4800036, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a jouster missing: end'),
(4800090, 0, 3, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - both jousters counted: the count back to 0'),
(4800090, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216210, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the intro of pairing 0'),
(4800090, 0, 5, 113, 4800021, 4500, 4500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 0 at 4500 ms'),
(4800090, 0, 6, 113, 4800022, 16000, 16000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 1 at 16000 ms'),
(4800090, 0, 7, 113, 4800023, 24500, 24500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 2 at 24500 ms'),
(4800090, 0, 8, 113, 4800024, 28251, 28251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 3 at 28251 ms'),
(4800090, 0, 9, 113, 4800025, 28751, 28751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 4 at 28751 ms'),
(4800090, 0, 10, 113, 4800080, 31751, 31751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 5 at 31751 ms'),
(4800090, 0, 11, 113, 4800026, 34000, 34000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 6 at 34000 ms'),
(4800090, 0, 12, 113, 4800085, 36500, 36500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 7 at 36500 ms'),
(4800090, 0, 13, 113, 4800027, 43000, 43000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 8 at 43000 ms'),
(4800080, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800080, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216217, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the victory of pairing 0'),
(4800080, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the victory spot, runs'),
(4800080, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7534.549805, 996.187012, 48.697422, 4.72972, 0, 'Winner - to the victory spot, moves'),
(4800085, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800085, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216222, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the glory of pairing 0'),
(4800085, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the exit, runs'),
(4800085, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7519.589844, 985.340027, 48.402988, 5.52927, 0, 'Winner - to the exit, moves'),
(4800012, 0, 0, 114, 0, 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a show runs'),
(4800012, 0, 1, 10, 62703, 60000, 0, 0, 0, 0, 0, 4, 2, 4800017, -1, 8, -7554.149902, 1074.199951, 50.003101, 5.45228, 0, 'Duke Sherwood - summon the winner 62703'),
(4800012, 0, 2, 10, 62702, 60000, 0, 0, 0, 0, 0, 4, 2, 4800018, -1, 8, -7519.589844, 985.340027, 47.424301, 2.24236, 0, 'Duke Sherwood - summon the defeated 62702'),
(4800012, 0, 3, 39, 4800091, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the rest, after both summons ran their scripts'),
(4800091, 0, 0, 115, 4800001, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: try again in 30 s'),
(4800091, 0, 1, 39, 4800009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: clean up'),
(4800091, 0, 2, 32, 4800036, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a jouster missing: end'),
(4800091, 0, 3, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - both jousters counted: the count back to 0'),
(4800091, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216211, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the intro of pairing 1'),
(4800091, 0, 5, 113, 4800021, 4500, 4500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 0 at 4500 ms'),
(4800091, 0, 6, 113, 4800022, 16000, 16000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 1 at 16000 ms'),
(4800091, 0, 7, 113, 4800023, 24500, 24500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 2 at 24500 ms'),
(4800091, 0, 8, 113, 4800024, 28251, 28251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 3 at 28251 ms'),
(4800091, 0, 9, 113, 4800025, 28751, 28751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 4 at 28751 ms'),
(4800091, 0, 10, 113, 4800081, 31751, 31751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 5 at 31751 ms'),
(4800091, 0, 11, 113, 4800026, 34000, 34000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 6 at 34000 ms'),
(4800091, 0, 12, 113, 4800086, 36500, 36500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 7 at 36500 ms'),
(4800091, 0, 13, 113, 4800027, 43000, 43000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 8 at 43000 ms'),
(4800081, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800081, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216218, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the victory of pairing 1'),
(4800081, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the victory spot, runs'),
(4800081, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7534.549805, 996.187012, 48.697422, 4.72972, 0, 'Winner - to the victory spot, moves'),
(4800086, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800086, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216223, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the glory of pairing 1'),
(4800086, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the exit, runs'),
(4800086, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7519.589844, 985.340027, 48.402988, 5.52927, 0, 'Winner - to the exit, moves'),
(4800013, 0, 0, 114, 0, 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a show runs'),
(4800013, 0, 1, 10, 62691, 60000, 0, 0, 0, 0, 0, 4, 2, 4800017, -1, 8, -7554.149902, 1074.199951, 50.003101, 5.45228, 0, 'Duke Sherwood - summon the winner 62691'),
(4800013, 0, 2, 10, 62692, 60000, 0, 0, 0, 0, 0, 4, 2, 4800018, -1, 8, -7519.589844, 985.340027, 47.424301, 2.24236, 0, 'Duke Sherwood - summon the defeated 62692'),
(4800013, 0, 3, 39, 4800092, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the rest, after both summons ran their scripts'),
(4800092, 0, 0, 115, 4800001, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: try again in 30 s'),
(4800092, 0, 1, 39, 4800009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: clean up'),
(4800092, 0, 2, 32, 4800036, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a jouster missing: end'),
(4800092, 0, 3, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - both jousters counted: the count back to 0'),
(4800092, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216212, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the intro of pairing 2'),
(4800092, 0, 5, 113, 4800021, 4500, 4500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 0 at 4500 ms'),
(4800092, 0, 6, 113, 4800022, 16000, 16000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 1 at 16000 ms'),
(4800092, 0, 7, 113, 4800023, 24500, 24500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 2 at 24500 ms'),
(4800092, 0, 8, 113, 4800024, 28251, 28251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 3 at 28251 ms'),
(4800092, 0, 9, 113, 4800025, 28751, 28751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 4 at 28751 ms'),
(4800092, 0, 10, 113, 4800082, 31751, 31751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 5 at 31751 ms'),
(4800092, 0, 11, 113, 4800026, 34000, 34000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 6 at 34000 ms'),
(4800092, 0, 12, 113, 4800087, 36500, 36500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 7 at 36500 ms'),
(4800092, 0, 13, 113, 4800027, 43000, 43000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 8 at 43000 ms'),
(4800082, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800082, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216219, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the victory of pairing 2'),
(4800082, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the victory spot, runs'),
(4800082, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7534.549805, 996.187012, 48.697422, 4.72972, 0, 'Winner - to the victory spot, moves'),
(4800087, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800087, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216224, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the glory of pairing 2'),
(4800087, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the exit, runs'),
(4800087, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7519.589844, 985.340027, 48.402988, 5.52927, 0, 'Winner - to the exit, moves'),
(4800014, 0, 0, 114, 0, 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a show runs'),
(4800014, 0, 1, 10, 62694, 60000, 0, 0, 0, 0, 0, 4, 2, 4800017, -1, 8, -7554.149902, 1074.199951, 50.003101, 5.45228, 0, 'Duke Sherwood - summon the winner 62694'),
(4800014, 0, 2, 10, 62695, 60000, 0, 0, 0, 0, 0, 4, 2, 4800018, -1, 8, -7519.589844, 985.340027, 47.424301, 2.24236, 0, 'Duke Sherwood - summon the defeated 62695'),
(4800014, 0, 3, 39, 4800093, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the rest, after both summons ran their scripts'),
(4800093, 0, 0, 115, 4800001, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: try again in 30 s'),
(4800093, 0, 1, 39, 4800009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: clean up'),
(4800093, 0, 2, 32, 4800036, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a jouster missing: end'),
(4800093, 0, 3, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - both jousters counted: the count back to 0'),
(4800093, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216213, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the intro of pairing 3'),
(4800093, 0, 5, 113, 4800021, 4500, 4500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 0 at 4500 ms'),
(4800093, 0, 6, 113, 4800022, 16000, 16000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 1 at 16000 ms'),
(4800093, 0, 7, 113, 4800023, 24500, 24500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 2 at 24500 ms'),
(4800093, 0, 8, 113, 4800024, 28251, 28251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 3 at 28251 ms'),
(4800093, 0, 9, 113, 4800025, 28751, 28751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 4 at 28751 ms'),
(4800093, 0, 10, 113, 4800083, 31751, 31751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 5 at 31751 ms'),
(4800093, 0, 11, 113, 4800026, 34000, 34000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 6 at 34000 ms'),
(4800093, 0, 12, 113, 4800088, 36500, 36500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 7 at 36500 ms'),
(4800093, 0, 13, 113, 4800027, 43000, 43000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 8 at 43000 ms'),
(4800083, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800083, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216220, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the victory of pairing 3'),
(4800083, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the victory spot, runs'),
(4800083, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7534.549805, 996.187012, 48.697422, 4.72972, 0, 'Winner - to the victory spot, moves'),
(4800088, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800088, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216225, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the glory of pairing 3'),
(4800088, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the exit, runs'),
(4800088, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7519.589844, 985.340027, 48.402988, 5.52927, 0, 'Winner - to the exit, moves'),
(4800015, 0, 0, 114, 0, 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a show runs'),
(4800015, 0, 1, 10, 62696, 60000, 0, 0, 0, 0, 0, 4, 2, 4800017, -1, 8, -7554.149902, 1074.199951, 50.003101, 5.45228, 0, 'Duke Sherwood - summon the winner 62696'),
(4800015, 0, 2, 10, 62693, 60000, 0, 0, 0, 0, 0, 4, 2, 4800018, -1, 8, -7519.589844, 985.340027, 47.424301, 2.24236, 0, 'Duke Sherwood - summon the defeated 62693'),
(4800015, 0, 3, 39, 4800094, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the rest, after both summons ran their scripts'),
(4800094, 0, 0, 115, 4800001, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: try again in 30 s'),
(4800094, 0, 1, 39, 4800009, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4800036, 'Duke Sherwood - a jouster missing: clean up'),
(4800094, 0, 2, 32, 4800036, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - a jouster missing: end'),
(4800094, 0, 3, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - both jousters counted: the count back to 0'),
(4800094, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216214, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the intro of pairing 4'),
(4800094, 0, 5, 113, 4800021, 4500, 4500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 0 at 4500 ms'),
(4800094, 0, 6, 113, 4800022, 16000, 16000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 1 at 16000 ms'),
(4800094, 0, 7, 113, 4800023, 24500, 24500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 2 at 24500 ms'),
(4800094, 0, 8, 113, 4800024, 28251, 28251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 3 at 28251 ms'),
(4800094, 0, 9, 113, 4800025, 28751, 28751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 4 at 28751 ms'),
(4800094, 0, 10, 113, 4800084, 31751, 31751, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 5 at 31751 ms'),
(4800094, 0, 11, 113, 4800026, 34000, 34000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 6 at 34000 ms'),
(4800094, 0, 12, 113, 4800089, 36500, 36500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 7 at 36500 ms'),
(4800094, 0, 13, 113, 4800027, 43000, 43000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - step 8 at 43000 ms'),
(4800084, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800084, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216221, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the victory of pairing 4'),
(4800084, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the victory spot, runs'),
(4800084, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7534.549805, 996.187012, 48.697422, 4.72972, 0, 'Winner - to the victory spot, moves'),
(4800089, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800089, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216226, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: the glory of pairing 4'),
(4800089, 0, 2, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the exit, runs'),
(4800089, 0, 3, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7519.589844, 985.340027, 48.402988, 5.52927, 0, 'Winner - to the exit, moves'),
(4800017, 0, 0, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jouster - passive'),
(4800017, 0, 1, 4, 46, 197376, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jouster - immune to players and creatures, not attackable, pacified'),
(4800017, 0, 2, 107, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - remember the winner'),
(4800017, 0, 3, 114, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - count the winner'),
(4800018, 0, 0, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jouster - passive'),
(4800018, 0, 1, 4, 46, 197376, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jouster - immune to players and creatures, not attackable, pacified'),
(4800018, 0, 2, 107, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - remember the defeated'),
(4800018, 0, 3, 114, 1, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - count the defeated'),
(4800021, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800021, 0, 1, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - to the ready spot, runs'),
(4800021, 0, 2, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7534.890137, 1064.02002, 49.945896, 4.72972, 0, 'Winner - to the ready spot, moves'),
(4800021, 0, 3, 25, 1, 0, 0, 0, 1, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defeated - to the ready spot, runs'),
(4800021, 0, 4, 3, 0, 0, 324, 3, 1, 0, 31, 18, 0, 0, 0, 0, -7540.109863, 996.85199, 48.82019, 1.55829, 0, 'Defeated - to the ready spot, moves'),
(4800021, 0, 5, 0, 0, 0, 0, 0, 2589385, 0, 9, 18, 6269001, 0, 0, 0, 0, 0, 0, 0, 0, 'Jousting Spectator - say: the dust'),
(4800022, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800022, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216215, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: determine'),
(4800023, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800023, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6216216, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - yell: onward'),
(4800023, 0, 2, 0, 0, 0, 0, 0, 2589385, 0, 9, 18, 6269002, 0, 0, 0, 0, 0, 0, 0, 0, 'Jousting Spectator - say: the charge'),
(4800023, 0, 3, 25, 1, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - charge, runs'),
(4800023, 0, 4, 3, 0, 0, 324, 3, 0, 0, 31, 18, 0, 0, 0, 0, -7534.830078, 1030.02002, 49.185257, 4.72972, 0, 'Winner - charge, moves'),
(4800023, 0, 5, 25, 1, 0, 0, 0, 1, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defeated - charge, runs'),
(4800023, 0, 6, 3, 0, 0, 324, 3, 1, 0, 31, 18, 0, 0, 0, 0, -7540.22998, 1029.890015, 49.327801, 1.55829, 0, 'Defeated - charge, moves'),
(4800024, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800024, 0, 1, 39, 4800028, 0, 0, 0, 0, 0, 31, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - the slam'),
(4800028, 0, 0, 15, 42035, 6, 0, 0, 1, 0, 31, 272, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - cast Jousting Slam on the defeated'),
(4800025, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800025, 0, 1, 39, 4800029, 0, 0, 0, 0, 0, 31, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - the kill'),
(4800029, 0, 0, 48, 0, 0, 0, 2, 1, 0, 31, 272, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - kill the defeated (no damage line, no combat)'),
(4800026, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800026, 0, 1, 0, 0, 0, 0, 0, 2589385, 0, 9, 18, 6269003, 0, 0, 0, 0, 0, 0, 0, 0, 'Jousting Spectator - say: the praise'),
(4800027, 0, 0, 32, 4800032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - no show runs: end'),
(4800027, 0, 1, 18, 0, 0, 0, 0, 0, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Winner - despawn'),
(4800027, 0, 2, 18, 0, 0, 0, 0, 1, 0, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defeated - despawn'),
(4800027, 0, 3, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - forget the winner'),
(4800027, 0, 4, 107, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - forget the defeated'),
(4800027, 0, 5, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the show is over'),
(4800027, 0, 6, 115, 4800001, 5400000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Duke Sherwood - the next show in 90 minutes'),
(4800052, 0, 0, 32, 4800034, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Gunpowder Keg - a use with nothing to show: end'),
(4800053, 0, 0, 10, 8662, 2000, 0, 0, 0, 0, 0, 0, 262144, 4800051, -1, 3, 0, 0, 0.6, 6.2831853, 0, 'Dark Iron Gunpowder Keg - summon the helper 0.6 yd above, 2 s'),
(4800053, 0, 1, 81, 0, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Gunpowder Keg - despawn, back in 300 s'),
(4800053, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Gunpowder Keg - nothing pending'),
(4800051, 0, 0, 15, 27745, 4, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Keg helper - cast the explosion on himself'),
(4800051, 0, 1, 125, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.5, 0, 0, 0, 0, 'Keg helper - scale 0.5'),
(4800051, 0, 2, 3, 2, 200, 256, 5, 0, 0, 0, 0, 0, 0, 0, 0, 1.5, 0, 0, 6.2831853, 0, 'Keg helper - 1.5 yd off the keg at a random angle, straight, at speed 2');

DELETE FROM `gossip_menu` WHERE `entry` = 4800040 AND `text_id` = 30589;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(4800040, 30589, 0, 4800030);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 4800040 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(4800040, 0, 7, 'Blow up the keg', 4800042, 1, 1, 0, 0, 4800050, 0, 0, '', 0, 4800030);

DELETE FROM `gossip_scripts` WHERE `id` = 4800050;
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4800050, 0, 0, 32, 4800035, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Gunpowder Keg - the quest done or the keg pending: end'),
(4800050, 0, 1, 114, 0, 48, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Gunpowder Keg - pending'),
(4800050, 0, 2, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Player - close the gossip'),
(4800050, 0, 3, 8, 60070, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Player - kill credit 60070'),
(4800050, 0, 4, 76, 2000838, 6, 4, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0.6, 6.2831853, 0, 'Dark Iron Gunpowder Keg - the flame 0.6 yd above, 6 s'),
(4800050, 0, 5, 4, 9, 5, 1, 0, 2000838, 1, 28, 3, 0, 0, 0, 0, 0, 0, 0, 0, 122, 'Keg flame - in use, interact by condition'),
(4800050, 0, 6, 21, 1, 0, 0, 0, 2000838, 1, 28, 3, 0, 0, 0, 0, 0, 0, 0, 0, 122, 'Keg flame - an active object'),
(4800050, 0, 7, 4, 9, 16, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Gunpowder Keg - no interaction'),
(4800050, 0, 8, 113, 4800053, 5000, 5000, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dark Iron Gunpowder Keg - the explosion in 5 s');

DELETE FROM `npc_text` WHERE `ID` = 30589 AND `BroadcastTextID0` = 4800041;
INSERT INTO `npc_text`
(`ID`, `BroadcastTextID0`, `Probability0`, `BroadcastTextID1`, `Probability1`, `BroadcastTextID2`, `Probability2`, `BroadcastTextID3`, `Probability3`, `BroadcastTextID4`, `Probability4`, `BroadcastTextID5`, `Probability5`, `BroadcastTextID6`, `Probability6`, `BroadcastTextID7`, `Probability7`)
VALUES
(30589, 4800041, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
