-- Westfall (map 0): the script of mod-zone-westfall as rows -- Daphne Stilwell's 6182 escort of quest 1651 "The Tome
-- of Valor" and the blink at the accept of 1652. From fork/1181dev 5f8866352.
--
-- The C++ keeps its script name (npc_daphne_stilwell): mod-zone-westfall is the switch, read once as the world starts
-- (mod_zone_westfall_loader.cpp:15, mod-zone-westfall.Enable). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so her ai_name and her creature_ai_* rows are never read, and each quest start script ends at
-- its first step (condition 230121, SCRIPT_LOADED reversed on her: true only while no script holds the name). The raider
-- 6180 is EventAI on every world: its new rows wait for the escort's map event, which only the rows start. Not loaded, she
-- runs EventAI and the rows run. Nothing here touches script_name or script_waypoint.
--
-- The C++ (westfall.cpp:70-403): accepting 1651 from her, when no escort of hers runs, starts the base escort over the 19
-- points of script_waypoint 6182 (run, the first move 2.5 s after the accept) and she says 2360. At point 4 she takes her
-- rifle (ranged display 20728, ranged sheath) and waits 5 s. At points 7, 8 and 9 she sends 3, 4 and 5 Defias Raiders 6180
-- (out of combat 30 s), each walking from its spawn to its first and second spot, and waits 15, 15 and 10 s, out of combat.
-- Each time no raider of hers is left alive she says the next of 5269, 2369 and 2358. At point 10 she walks, at 11 she says
-- 3090, at 13 she puts the rifle away (her own equipment, unarmed sheath, emote 69) and waits 5 s. At point 17 the group
-- gets the credit, she vanishes and is back at her spawn, her living raiders despawn in 2 s. In a fight she stands, shoots
-- 6660 beyond 5 yd and hits within. She joins a player's fight within 40 yd. The escort fails when she dies, or the player
-- is dead or 100 yd away while she is out of combat. Accepting 1652 from her makes her vanish and come back at her spawn.
-- As rows:
--   quest start script 1651: the checks, 2360, no quest giver flag, the map event 5400020 (an hour, fails by 5400004), run, the
--   path of entry 6182. Quest start script 1652: she vanishes and is back.
--   events 5400030 to 5400037 (MOVEMENT_INFORM, waypoint, inform keys 4, 7, 8, 9, 10, 11, 13 and 17 = the C++ points, only while
--   the map event runs, condition 5400002), 5400038 (AGGRO: no chase), 5400039 (RANGE 5-100 yd: Shoot every 2 s), 5400040 (each
--   second out of combat, the starter's foe is hers), 5400041 (a raider she summoned died: the next line when no living raider
--   is within 200 yd, by the counter of the map event), 5400045 to 5400049 on 6180 (the first leg's end: on to the second).
--   generic scripts 5400022 to 5400026 (the waits as clocks, one step a second that waits while she has a victim, data_flags
--   0x80), 5400015 to 5400019 (a raider's home and first leg), 5400014 (the end), 5400027 (a living raider despawns), 5400021 (the
--   failure script).
--   conditions 5400002 (the map event runs), 5400003 (she is out of combat and alive, the starter dead or away), 5400004 (she is dead,
--   or 5400003), 5400005, 5400006 and 5400007 (the line counter is 0, 1 or 2).
--   creature_movement_template 6182: points 0-17 of script_waypoint 6182 as points 1-18, waits as the dump has them.
-- Known differences from the C++ are in the README.
--
-- Ids: 5400001-5400099 (map event 5400020): free in the line's sql/, modules/ and src/. Quest start scripts 1651 and 1652 are the
-- quests' numbers.
-- Load: run into the world database, then restart the world server (the templates, the quests and the rule tables are read
-- at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is inserted,
-- so it is safe to run twice. westfall_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 6182 AND `ai_name` = '' AND `script_name` = 'npc_daphne_stilwell';

UPDATE `quest_template` SET `StartScript` = 1651 WHERE `entry` = 1651 AND `StartScript` IN (0, 1651);
UPDATE `quest_template` SET `StartScript` = 1652 WHERE `entry` = 1652 AND `StartScript` IN (0, 1652);

DELETE FROM `conditions` WHERE `condition_entry` IN (5400002, 5400003, 5400004, 5400005, 5400006, 5400007);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5400002, 36, 5400020, 0, 0, 0, 0),
(5400003, -1, 999, 1000, 230126, 0, 0),
(5400004, -2, 230130, 5400003, 0, 0, 0),
(5400005, 35, 5400020, 0, 0, 0, 0),
(5400006, 35, 5400020, 0, 1, 0, 0),
(5400007, 35, 5400020, 0, 2, 0, 0);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0);

DELETE FROM `quest_start_scripts` WHERE `id` IN (1651, 1652);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1651, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_daphne_stilwell: its C++ runs the escort (westfall.cpp:377-392)'),
(1651, 0, 1, 32, 5400002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if the escort already runs (the C++ eventInProgress, westfall.cpp:383-385)'),
(1651, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while she is in combat (Start is refused then, ScriptedEscortAI.cpp:470), before the text'),
(1651, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2360, 0, 0, 0, 0, 0, 0, 0, 0, 'Daphne Stilwell - text 2360 (westfall.cpp:389)'),
(1651, 0, 4, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag while she walks (ScriptedEscortAI.cpp:513)'),
(1651, 0, 5, 61, 5400020, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 5400004, 5400021, 0, 0, 0, 0, 0, 'the escort: one hour, ends at point 17, fails with her or the player (ScriptedEscortAI.cpp:168-178 and :307-327)'),
(1651, 0, 6, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'runs (westfall.cpp:388 Start(true))'),
(1651, 0, 7, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks the path of her entry from point 0, the first wait 2.5 s (ScriptedEscortAI.cpp:30)'),
(1652, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_daphne_stilwell: its C++ blinks her (westfall.cpp:394-400)'),
(1652, 0, 1, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home at her spawn point'),
(1652, 0, 2, 71, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'she disappears and is back at her spawn at once (westfall.cpp:398, :99-103)');

DELETE FROM `creature_ai_events` WHERE `id` IN (5400030, 5400031, 5400032, 5400033, 5400034, 5400035, 5400036, 5400037, 5400038, 5400039, 5400040, 5400041, 5400045, 5400046, 5400047, 5400048, 5400049);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5400030, 6182, 5400002, 29, 0, 100, 1, 2, 4, 0, 0, 5400030, 0, 0, 'Daphne Stilwell - point 4 reached: the rifle, the 5 s wait'),
(5400031, 6182, 5400002, 29, 0, 100, 1, 2, 7, 0, 0, 5400031, 0, 0, 'Daphne Stilwell - point 7 reached: the first wave, the 15 s wait'),
(5400032, 6182, 5400002, 29, 0, 100, 1, 2, 8, 0, 0, 5400032, 0, 0, 'Daphne Stilwell - point 8 reached: the second wave, the 15 s wait'),
(5400033, 6182, 5400002, 29, 0, 100, 1, 2, 9, 0, 0, 5400033, 0, 0, 'Daphne Stilwell - point 9 reached: the third wave, the 10 s wait'),
(5400034, 6182, 5400002, 29, 0, 100, 1, 2, 10, 0, 0, 5400034, 0, 0, 'Daphne Stilwell - point 10 reached: walk'),
(5400035, 6182, 5400002, 29, 0, 100, 1, 2, 11, 0, 0, 5400035, 0, 0, 'Daphne Stilwell - point 11 reached: 3090'),
(5400036, 6182, 5400002, 29, 0, 100, 1, 2, 13, 0, 0, 5400036, 0, 0, 'Daphne Stilwell - point 13 reached: the rifle away, the emote, the 5 s wait'),
(5400037, 6182, 5400002, 29, 0, 100, 1, 2, 17, 0, 0, 5400037, 0, 0, 'Daphne Stilwell - point 17 reached: the credit and the end'),
(5400038, 6182, 5400002, 4, 0, 100, 0, 0, 0, 0, 0, 5400038, 0, 0, 'Daphne Stilwell - a fight starts while she escorts: no chase'),
(5400039, 6182, 5400002, 9, 0, 100, 1, 5, 100, 2000, 2000, 5400039, 0, 0, 'Daphne Stilwell - her victim beyond 5 yd while she escorts: Shoot every 2 s'),
(5400040, 6182, 5400002, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 5400040, 0, 0, 'Daphne Stilwell - every second out of combat while she escorts: help the player'),
(5400041, 6182, 5400002, 25, 0, 100, 1, 6180, 0, 0, 0, 5400041, 0, 0, 'Daphne Stilwell - a raider she summoned died: her next line when none is left'),
(5400045, 6180, 5400002, 29, 0, 100, 1, 8, 0, 0, 0, 5400045, 0, 0, 'Defias Raider - point 0 reached while the escort runs: on to WP1b'),
(5400046, 6180, 5400002, 29, 0, 100, 1, 8, 1, 0, 0, 5400046, 0, 0, 'Defias Raider - point 1 reached while the escort runs: on to WP2b'),
(5400047, 6180, 5400002, 29, 0, 100, 1, 8, 2, 0, 0, 5400047, 0, 0, 'Defias Raider - point 2 reached while the escort runs: on to WP3b'),
(5400048, 6180, 5400002, 29, 0, 100, 1, 8, 3, 0, 0, 5400048, 0, 0, 'Defias Raider - point 3 reached while the escort runs: on to WP4b'),
(5400049, 6180, 5400002, 29, 0, 100, 1, 8, 4, 0, 0, 5400049, 0, 0, 'Defias Raider - point 4 reached while the escort runs: on to WP5b');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5400030, 5400031, 5400032, 5400033, 5400034, 5400035, 5400036, 5400037, 5400038, 5400039, 5400040, 5400041, 5400045, 5400046, 5400047, 5400048, 5400049);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5400030, 0, 0, 2, 39, 20728, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the rifle: display 20728 into the ranged slot, raw (westfall.cpp:138, ScriptedAI.cpp:280-281)'),
(5400030, 0, 1, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ranged sheath (westfall.cpp:139)'),
(5400030, 0, 2, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver flag (westfall.cpp:140)'),
(5400030, 0, 3, 39, 5400022, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 5 s wait of point 4, out of combat (ScriptedEscortAI.cpp:248)'),
(5400031, 0, 0, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400015, -1, 4, -11428.52, 1612.757, 72.241, 0, 0, 'Daphne summons Defias Raider 1 at Spawn1, out of combat 30 s, no attack order (westfall.cpp:221)'),
(5400031, 0, 1, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400016, -1, 4, -11422.998, 1616.106, 74.153, 0, 0, 'Daphne summons Defias Raider 2 at Spawn2, out of combat 30 s, no attack order (westfall.cpp:221)'),
(5400031, 0, 2, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400017, -1, 4, -11430.354, 1618.334, 72.632, 0, 0, 'Daphne summons Defias Raider 3 at Spawn3, out of combat 30 s, no attack order (westfall.cpp:221)'),
(5400031, 0, 3, 39, 5400023, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 15 s wait of point 7, out of combat'),
(5400032, 0, 0, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ranged sheath (westfall.cpp:152)'),
(5400032, 0, 1, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400015, -1, 4, -11428.52, 1612.757, 72.241, 0, 0, 'Daphne summons Defias Raider 1 at Spawn1, out of combat 30 s, no attack order (westfall.cpp:235)'),
(5400032, 0, 2, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400016, -1, 4, -11422.998, 1616.106, 74.153, 0, 0, 'Daphne summons Defias Raider 2 at Spawn2, out of combat 30 s, no attack order (westfall.cpp:235)'),
(5400032, 0, 3, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400017, -1, 4, -11430.354, 1618.334, 72.632, 0, 0, 'Daphne summons Defias Raider 3 at Spawn3, out of combat 30 s, no attack order (westfall.cpp:235)'),
(5400032, 0, 4, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400018, -1, 4, -11423.307, 1621.033, 74.224, 0, 0, 'Daphne summons Defias Raider 4 at Spawn4, out of combat 30 s, no attack order (westfall.cpp:235)'),
(5400032, 0, 5, 39, 5400024, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 15 s wait of point 8, out of combat'),
(5400033, 0, 0, 51, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'ranged sheath (westfall.cpp:160)'),
(5400033, 0, 1, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400015, -1, 4, -11428.52, 1612.757, 72.241, 0, 0, 'Daphne summons Defias Raider 1 at Spawn1, out of combat 30 s, no attack order (westfall.cpp:249)'),
(5400033, 0, 2, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400016, -1, 4, -11422.998, 1616.106, 74.153, 0, 0, 'Daphne summons Defias Raider 2 at Spawn2, out of combat 30 s, no attack order (westfall.cpp:249)'),
(5400033, 0, 3, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400017, -1, 4, -11430.354, 1618.334, 72.632, 0, 0, 'Daphne summons Defias Raider 3 at Spawn3, out of combat 30 s, no attack order (westfall.cpp:249)'),
(5400033, 0, 4, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400018, -1, 4, -11423.307, 1621.033, 74.224, 0, 0, 'Daphne summons Defias Raider 4 at Spawn4, out of combat 30 s, no attack order (westfall.cpp:249)'),
(5400033, 0, 5, 10, 6180, 30000, 0, 0, 0, 0, 0, 0, 0, 5400019, -1, 4, -11427.141, 1623.22, 73.168, 0, 0, 'Daphne summons Defias Raider 5 at Spawn5, out of combat 30 s, no attack order (westfall.cpp:249)'),
(5400033, 0, 6, 39, 5400025, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 10 s wait of point 9, out of combat'),
(5400034, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks from here (westfall.cpp:168)'),
(5400035, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3090, 0, 0, 0, 0, 0, 0, 0, 0, 'Daphne Stilwell - text 3090 (westfall.cpp:174)'),
(5400036, 0, 0, 19, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'her default equipment back (westfall.cpp:180, ScriptedAI.cpp:268-271)'),
(5400036, 0, 1, 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'unarmed sheath (westfall.cpp:181)'),
(5400036, 0, 2, 1, 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the "use standing" emote 69 (westfall.cpp:182)'),
(5400036, 0, 3, 39, 5400026, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the 5 s wait of point 13, out of combat'),
(5400037, 0, 0, 7, 1651, 0, 2, 0, 5400020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'GroupEventHappens for the starter and the group at reward distance of her (westfall.cpp:189-190)'),
(5400037, 0, 1, 39, 5400014, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the end: the clear, her vanish and respawn (westfall.cpp:192-193)'),
(5400038, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no chase: she stands and fights (westfall.cpp:200-207, Attack with no movement)'),
(5400039, 0, 0, 15, 6660, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shoot 6660 on the victim beyond 5 yd (westfall.cpp:355-361)'),
(5400040, 0, 0, 72, 0, 0, 0, 0, 5400020, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the player foe within 40 yd (ScriptedEscortAI.cpp:95-134, the player of the escort only)'),
(5400041, 0, 0, 31, 6180, 200, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over while a living raider is within 200 yd of her (westfall.cpp:272-274, the dying one is dead already)'),
(5400041, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5269, 0, 0, 0, 0, 0, 0, 0, 5400005, 'Daphne Stilwell - text 5269, the first line (westfall.cpp:276-279)'),
(5400041, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2369, 0, 0, 0, 0, 0, 0, 0, 5400006, 'Daphne Stilwell - text 2369, the second line (westfall.cpp:281-284)'),
(5400041, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2358, 0, 0, 0, 0, 0, 0, 0, 5400007, 'Daphne Stilwell - text 2358, the third line (westfall.cpp:286-288)'),
(5400041, 0, 4, 65, 5400020, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next line is the next one (the C++ clears the flag it said)'),
(5400045, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 5, 0, 0, 0, -11475.067, 1534.259, 50.199, 0, 0, 'walks on to WP1b, point id 5 (westfall.cpp:304)'),
(5400046, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 5, 0, 0, 0, -11470.306, 1533.835, 50.267, 0, 0, 'walks on to WP2b, point id 5 (westfall.cpp:309)'),
(5400047, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 5, 0, 0, 0, -11471.954, 1539.599, 50.273, 0, 0, 'walks on to WP3b, point id 5 (westfall.cpp:314)'),
(5400048, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 5, 0, 0, 0, -11465.56, 1534.399, 50.649, 0, 0, 'walks on to WP4b, point id 5 (westfall.cpp:319)'),
(5400049, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 5, 0, 0, 0, -11467.391, 1537.989, 50.726, 0, 0, 'walks on to WP5b, point id 5 (westfall.cpp:324)');

DELETE FROM `generic_scripts` WHERE `id` IN (5400014, 5400015, 5400016, 5400017, 5400018, 5400019, 5400021, 5400022, 5400023, 5400024, 5400025, 5400026, 5400027);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5400022, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'stands at the point: idle, the path dropped, so no evade walks her on (ScriptedEscortAI.cpp:248)'),
(5400022, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'home on the spot: a fight here ends with her back at the point (ScriptedEscortAI.cpp:210)'),
(5400022, 1, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while she has no victim (over with the escort)'),
(5400022, 2, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while she has no victim (over with the escort)'),
(5400022, 3, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while she has no victim (over with the escort)'),
(5400022, 4, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while she has no victim (over with the escort)'),
(5400022, 5, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(5400022, 5, 1, 60, 2, 5, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'walks on from point 4 to 5 (key 5 = template point 6)'),
(5400023, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'stands at the point: idle, the path dropped, so no evade walks her on (ScriptedEscortAI.cpp:248)'),
(5400023, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'home on the spot: a fight here ends with her back at the point (ScriptedEscortAI.cpp:210)'),
(5400023, 1, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 2, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 3, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 4, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 5, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 6, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 7, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 8, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 9, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 10, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 11, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 11 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 12, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 12 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 13, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 13 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 14, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 14 of 15, counted only while she has no victim (over with the escort)'),
(5400023, 15, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(5400023, 15, 1, 60, 2, 8, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'walks on from point 7 to 8 (key 8 = template point 9)'),
(5400024, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'stands at the point: idle, the path dropped, so no evade walks her on (ScriptedEscortAI.cpp:248)'),
(5400024, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'home on the spot: a fight here ends with her back at the point (ScriptedEscortAI.cpp:210)'),
(5400024, 1, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 2, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 3, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 4, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 5, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 6, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 7, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 8, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 9, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 10, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 10 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 11, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 11 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 12, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 12 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 13, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 13 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 14, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 14 of 15, counted only while she has no victim (over with the escort)'),
(5400024, 15, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(5400024, 15, 1, 60, 2, 9, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'walks on from point 8 to 9 (key 9 = template point 10)'),
(5400025, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'stands at the point: idle, the path dropped, so no evade walks her on (ScriptedEscortAI.cpp:248)'),
(5400025, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'home on the spot: a fight here ends with her back at the point (ScriptedEscortAI.cpp:210)'),
(5400025, 1, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 2, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 3, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 4, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 5, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 5 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 6, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 6 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 7, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 7 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 8, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 8 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 9, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 9 of 10, counted only while she has no victim (over with the escort)'),
(5400025, 10, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(5400025, 10, 1, 60, 2, 10, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'walks on from point 9 to 10 (key 10 = template point 11)'),
(5400026, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'stands at the point: idle, the path dropped, so no evade walks her on (ScriptedEscortAI.cpp:248)'),
(5400026, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'home on the spot: a fight here ends with her back at the point (ScriptedEscortAI.cpp:210)'),
(5400026, 1, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 1 of 5, counted only while she has no victim (over with the escort)'),
(5400026, 2, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 2 of 5, counted only while she has no victim (over with the escort)'),
(5400026, 3, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 3 of 5, counted only while she has no victim (over with the escort)'),
(5400026, 4, 0, 32, 5400002, 0, 1, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'second 4 of 5, counted only while she has no victim (over with the escort)'),
(5400026, 5, 0, 34, 2, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point (the C++ walks by points and never sets one, ScriptedEscortAI.cpp:294)'),
(5400026, 5, 1, 60, 2, 14, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'walks on from point 13 to 14 (key 14 = template point 15)'),
(5400015, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11468.4, 1535.08, 50.4009, 0, 0, 'home at the spot where Daphne stands when she sends a wave (westfall.cpp:264)'),
(5400015, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, -11453.118, 1554.38, 53.1, 0, 0, 'walks to WP1a, point id 0 (westfall.cpp:223, :237, :251)'),
(5400016, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11468.4, 1535.08, 50.4009, 0, 0, 'home at the spot where Daphne stands when she sends a wave (westfall.cpp:264)'),
(5400016, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, -11449.692, 1554.672, 53.598, 0, 0, 'walks to WP2a, point id 1 (westfall.cpp:223, :237, :251)'),
(5400017, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11468.4, 1535.08, 50.4009, 0, 0, 'home at the spot where Daphne stands when she sends a wave (westfall.cpp:264)'),
(5400017, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, -11454.533, 1558.679, 52.497, 0, 0, 'walks to WP3a, point id 2 (westfall.cpp:223, :237, :251)'),
(5400018, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11468.4, 1535.08, 50.4009, 0, 0, 'home at the spot where Daphne stands when she sends a wave (westfall.cpp:264)'),
(5400018, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 0, 3, 0, 0, 0, -11449.488, 1557.817, 53.443, 0, 0, 'walks to WP4a, point id 3 (westfall.cpp:223, :237, :251)'),
(5400019, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11468.4, 1535.08, 50.4009, 0, 0, 'home at the spot where Daphne stands when she sends a wave (westfall.cpp:264)'),
(5400019, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 0, 4, 0, 0, 0, -11452.123, 1559.8, 52.89, 0, 0, 'walks to WP5a, point id 4 (westfall.cpp:223, :237, :251)'),
(5400014, 0, 0, 62, 5400020, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5400002, 'the escort ends in success'),
(5400014, 0, 1, 68, 5400027, 2, 6180, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Defias Raider of the map runs the clear (westfall.cpp:193, :113-117)'),
(5400014, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point before she goes (the core keeps it into the respawn)'),
(5400014, 0, 3, 71, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'she disappears and is back at her spawn at once (westfall.cpp:192, :99-103)'),
(5400027, 0, 0, 18, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'a living raider despawns in 2 s, a corpse stays (westfall.cpp:116, the list holds the living)'),
(5400021, 0, 0, 70, 1651, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and his group fail the quest (ScriptedEscortAI.cpp:168-178)'),
(5400021, 0, 1, 68, 5400027, 2, 6180, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Defias Raider of the map runs the clear (westfall.cpp:344-348, :113-117)'),
(5400021, 0, 2, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'the quest giver flag back if alive, a corpse keeps none (ScriptedEscortAI.cpp:332-349, Creature.cpp:2182)'),
(5400021, 0, 3, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at her spawn point before she goes (the core keeps it into the respawn)'),
(5400021, 0, 4, 18, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'she disappears if alive and is back at her spawn a second later (ScriptedEscortAI.cpp:340-348)');

DELETE FROM `creature_movement_template` WHERE `entry` = 6182;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(6182, 1, -11480.7, 1545.09, 49.8986, 100, 0, 0, 0),
(6182, 2, -11466.8, 1530.15, 50.2636, 100, 0, 0, 0),
(6182, 3, -11465.2, 1528.34, 50.9544, 100, 0, 0, 0),
(6182, 4, -11463, 1525.24, 50.9377, 100, 0, 0, 0),
(6182, 5, -11461, 1526.61, 50.9377, 100, 5000, 0, 0),
(6182, 6, -11463, 1525.24, 50.9377, 100, 0, 0, 0),
(6182, 7, -11465.2, 1528.34, 50.9544, 100, 0, 0, 0),
(6182, 8, -11468.4, 1535.08, 50.4009, 100, 15000, 0, 0),
(6182, 9, -11468.4, 1535.08, 50.4009, 100, 15000, 0, 0),
(6182, 10, -11468.4, 1535.08, 50.4009, 100, 10000, 0, 0),
(6182, 11, -11467.9, 1532.46, 50.3489, 100, 0, 0, 0),
(6182, 12, -11466.1, 1529.86, 50.2094, 100, 0, 0, 0),
(6182, 13, -11463, 1525.24, 50.9377, 100, 0, 0, 0),
(6182, 14, -11461, 1526.61, 50.9377, 100, 5000, 0, 0),
(6182, 15, -11463, 1525.24, 50.9377, 100, 0, 0, 0),
(6182, 16, -11465.2, 1528.34, 50.9544, 100, 0, 0, 0),
(6182, 17, -11470.3, 1537.28, 50.3785, 100, 0, 0, 0),
(6182, 18, -11475.6, 1548.68, 50.1844, 100, 0, 0, 0);
