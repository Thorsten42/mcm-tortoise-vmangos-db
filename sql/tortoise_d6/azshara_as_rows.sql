-- Azshara (map 1), Loramus Thalipedes and Maws: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's Claude outputs/d6-wip/az-rows/gen.py from d6_world; azshara_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-zone-azshara is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-zone-azshara`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- AZ1 box 3 (SHEET D7, D8): Loramus 7783 and Maws 15571; the Spitelash tail is the core update 20261020210000 (not here).
-- Loramus: gossip menu 778300 (text 1796) with his two quest options, five pages 778301-778305 (texts 1813-1817), the
-- page-4 option with AZ2 item 3's fixed text; the closing options complete 2744 / 3141 (gossip scripts 778301 / 778302).
-- Maws: EventAI in place of the base's dormant rules 1557101-1557107 (taken away here, put back by the restore): the
-- 14-point ring (object data 0 = his last point), the two phases' timers, the 30 s anti-kite reset (no evade, no heal),
-- the world text 11160 at death. Kept: the phase-two clamp is a set (K1), the anti-kite keeps the tap (K2), 500 ms
-- timer steps (K3), Rampage drawn in ms, not whole seconds (K4).

UPDATE `creature_template` SET `gossip_menu_id` = 778300 WHERE `entry` = 7783;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15571;

DELETE FROM `conditions` WHERE `condition_entry` IN (778306, 778307, 1557176, 1557177, 1557178, 1557179, 1557180, 1557181, 1557182, 1557183, 1557184, 1557185, 1557186);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(778306, 9, 2744, 1, 0, 0, 0),
(778307, 9, 3141, 1, 0, 0, 0),
(1557176, 71, 0, 4, 0, 0, 2),
(1557177, 71, 0, 5, 0, 0, 2),
(1557178, 71, 0, 6, 0, 0, 2),
(1557179, 71, 0, 7, 0, 0, 2),
(1557180, 71, 0, 8, 0, 0, 2),
(1557181, 71, 0, 9, 0, 0, 2),
(1557182, 71, 0, 10, 0, 0, 2),
(1557183, 71, 0, 11, 0, 0, 2),
(1557184, 71, 0, 12, 0, 0, 2),
(1557185, 71, 0, 13, 0, 0, 2),
(1557186, 71, 0, 14, 0, 0, 2);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(329152, 71, 0, 0, 0, 0, 2),
(531332, 71, 0, 2, 0, 0, 2),
(531333, 71, 0, 3, 0, 0, 2);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_events` WHERE `id` = 1557101;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1557101;
DELETE FROM `creature_ai_events` WHERE `id` = 1557102;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1557102;
DELETE FROM `creature_ai_events` WHERE `id` = 1557103;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1557103;
DELETE FROM `creature_ai_events` WHERE `id` = 1557104;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1557104;
DELETE FROM `creature_ai_events` WHERE `id` = 1557105;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1557105;
DELETE FROM `creature_ai_events` WHERE `id` = 1557106;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1557106;
DELETE FROM `creature_ai_events` WHERE `id` = 1557107;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1557107;
DELETE FROM `creature_ai_events` WHERE `id` IN (1557111, 1557112, 1557113, 1557114, 1557115, 1557116, 1557117, 1557118, 1557119, 1557120, 1557121, 1557122, 1557131, 1557132, 1557133, 1557134, 1557135, 1557136, 1557137, 1557138, 1557139, 1557140, 1557141, 1557142, 1557143, 1557144, 1557151, 1557152, 1557153, 1557154, 1557155, 1557156, 1557157, 1557158, 1557159, 1557160, 1557161, 1557162, 1557163, 1557164);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1557120, 15571, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1557120, 0, 0, 'Maws - summoned: the patrol starts (point 2) (trt AZ1)'),
(1557131, 15571, 0, 29, 0, 100, 1, 8, 1, 0, 0, 1557131, 0, 0, 'Maws - point 1: the last point (trt AZ1)'),
(1557151, 15571, 999, 29, 0, 100, 1, 8, 1, 0, 0, 1557151, 0, 0, 'Maws - point 1 out of combat: on to point 2 (trt AZ1)'),
(1557132, 15571, 0, 29, 0, 100, 1, 8, 2, 0, 0, 1557132, 0, 0, 'Maws - point 2: the last point (trt AZ1)'),
(1557152, 15571, 999, 29, 0, 100, 1, 8, 2, 0, 0, 1557152, 0, 0, 'Maws - point 2 out of combat: on to point 3 (trt AZ1)'),
(1557133, 15571, 0, 29, 0, 100, 1, 8, 3, 0, 0, 1557133, 0, 0, 'Maws - point 3: the last point (trt AZ1)'),
(1557153, 15571, 999, 29, 0, 100, 1, 8, 3, 0, 0, 1557153, 0, 0, 'Maws - point 3 out of combat: on to point 4 (trt AZ1)'),
(1557134, 15571, 0, 29, 0, 100, 1, 8, 4, 0, 0, 1557134, 0, 0, 'Maws - point 4: the last point (trt AZ1)'),
(1557154, 15571, 999, 29, 0, 100, 1, 8, 4, 0, 0, 1557154, 0, 0, 'Maws - point 4 out of combat: on to point 5 (trt AZ1)'),
(1557135, 15571, 0, 29, 0, 100, 1, 8, 5, 0, 0, 1557135, 0, 0, 'Maws - point 5: the last point (trt AZ1)'),
(1557155, 15571, 999, 29, 0, 100, 1, 8, 5, 0, 0, 1557155, 0, 0, 'Maws - point 5 out of combat: on to point 6 (trt AZ1)'),
(1557136, 15571, 0, 29, 0, 100, 1, 8, 6, 0, 0, 1557136, 0, 0, 'Maws - point 6: the last point (trt AZ1)'),
(1557156, 15571, 999, 29, 0, 100, 1, 8, 6, 0, 0, 1557156, 0, 0, 'Maws - point 6 out of combat: on to point 7 (trt AZ1)'),
(1557137, 15571, 0, 29, 0, 100, 1, 8, 7, 0, 0, 1557137, 0, 0, 'Maws - point 7: the last point (trt AZ1)'),
(1557157, 15571, 999, 29, 0, 100, 1, 8, 7, 0, 0, 1557157, 0, 0, 'Maws - point 7 out of combat: on to point 8 (trt AZ1)'),
(1557138, 15571, 0, 29, 0, 100, 1, 8, 8, 0, 0, 1557138, 0, 0, 'Maws - point 8: the last point (trt AZ1)'),
(1557158, 15571, 999, 29, 0, 100, 1, 8, 8, 0, 0, 1557158, 0, 0, 'Maws - point 8 out of combat: on to point 9 (trt AZ1)'),
(1557139, 15571, 0, 29, 0, 100, 1, 8, 9, 0, 0, 1557139, 0, 0, 'Maws - point 9: the last point (trt AZ1)'),
(1557159, 15571, 999, 29, 0, 100, 1, 8, 9, 0, 0, 1557159, 0, 0, 'Maws - point 9 out of combat: on to point 10 (trt AZ1)'),
(1557140, 15571, 0, 29, 0, 100, 1, 8, 10, 0, 0, 1557140, 0, 0, 'Maws - point 10: the last point (trt AZ1)'),
(1557160, 15571, 999, 29, 0, 100, 1, 8, 10, 0, 0, 1557160, 0, 0, 'Maws - point 10 out of combat: on to point 11 (trt AZ1)'),
(1557141, 15571, 0, 29, 0, 100, 1, 8, 11, 0, 0, 1557141, 0, 0, 'Maws - point 11: the last point (trt AZ1)'),
(1557161, 15571, 999, 29, 0, 100, 1, 8, 11, 0, 0, 1557161, 0, 0, 'Maws - point 11 out of combat: on to point 12 (trt AZ1)'),
(1557142, 15571, 0, 29, 0, 100, 1, 8, 12, 0, 0, 1557142, 0, 0, 'Maws - point 12: the last point (trt AZ1)'),
(1557162, 15571, 999, 29, 0, 100, 1, 8, 12, 0, 0, 1557162, 0, 0, 'Maws - point 12 out of combat: on to point 13 (trt AZ1)'),
(1557143, 15571, 0, 29, 0, 100, 1, 8, 13, 0, 0, 1557143, 0, 0, 'Maws - point 13: the last point (trt AZ1)'),
(1557163, 15571, 999, 29, 0, 100, 1, 8, 13, 0, 0, 1557163, 0, 0, 'Maws - point 13 out of combat: on to point 14 (trt AZ1)'),
(1557144, 15571, 0, 29, 0, 100, 1, 8, 14, 0, 0, 1557144, 0, 0, 'Maws - point 14: the last point (trt AZ1)'),
(1557164, 15571, 999, 29, 0, 100, 1, 8, 14, 0, 0, 1557164, 0, 0, 'Maws - point 14 out of combat: on to point 1 (trt AZ1)'),
(1557111, 15571, 0, 2, 2, 100, 0, 19, 0, 0, 0, 1557111, 0, 0, 'Maws - below 20 %: phase two (trt AZ1)'),
(1557112, 15571, 0, 0, 2, 100, 1, 20000, 120000, 20000, 120000, 1557112, 0, 0, 'Maws - phase one: Rampage at 20-120 s (trt AZ1)'),
(1557113, 15571, 0, 0, 1, 100, 1, 12000, 12000, 12000, 12000, 1557113, 0, 0, 'Maws - phase two: Rampage every 12 s (trt AZ1)'),
(1557114, 15571, 0, 0, 2, 100, 1, 25000, 25000, 25000, 25000, 1557114, 0, 0, 'Maws - phase one: Frenzy every 25 s (trt AZ1)'),
(1557115, 15571, 0, 0, 1, 100, 1, 15000, 15000, 15000, 15000, 1557115, 0, 0, 'Maws - phase two: Frenzy every 15 s (trt AZ1)'),
(1557116, 15571, 0, 0, 1, 100, 1, 15000, 15000, 15000, 15000, 1557116, 0, 0, 'Maws - phase two: Dark Water every 15 s (trt AZ1)'),
(1557117, 15571, 0, 0, 0, 100, 1, 30000, 30000, 30000, 30000, 1557117, 0, 0, 'Maws - 30 s without damage taken: his reset (trt AZ1)'),
(1557118, 15571, 0, 37, 0, 100, 1, 100, 0, 0, 0, 1557118, 0, 0, 'Maws - a hit taken: the anti-kite timer back to 30 s (trt AZ1)'),
(1557122, 15571, 0, 30, 0, 100, 0, 0, 0, 0, 0, 1557122, 0, 0, 'Maws - out of combat: phase one again (trt AZ1)'),
(1557121, 15571, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1557121, 0, 0, 'Maws - evade: to the last point, not home (trt AZ1)'),
(1557119, 15571, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1557119, 0, 0, 'Maws - death: the world text (trt AZ1)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1557111, 1557112, 1557113, 1557114, 1557115, 1557116, 1557117, 1557118, 1557119, 1557120, 1557121, 1557122, 1557131, 1557132, 1557133, 1557134, 1557135, 1557136, 1557137, 1557138, 1557139, 1557140, 1557141, 1557142, 1557143, 1557144, 1557151, 1557152, 1557153, 1557154, 1557155, 1557156, 1557157, 1557158, 1557159, 1557160, 1557161, 1557162, 1557163, 1557164);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1557120, 0, 0, 39, 1557170, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - to the last point (trt AZ1)'),
(1557131, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 1 (object data 0) (trt AZ1)'),
(1557151, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, 3569.491211, -6601.534668, -7.5, 0, 0, 'Maws - on to point 2 (trt AZ1)'),
(1557132, 0, 0, 114, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 2 (object data 0) (trt AZ1)'),
(1557152, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 3, 0, 0, 0, 3567.581787, -6601.534668, -7.5, 0, 0, 'Maws - on to point 3 (trt AZ1)'),
(1557133, 0, 0, 114, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 3 (object data 0) (trt AZ1)'),
(1557153, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 4, 0, 0, 0, 3556.089844, -6580.337402, -7.5, 0, 0, 'Maws - on to point 4 (trt AZ1)'),
(1557134, 0, 0, 114, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 4 (object data 0) (trt AZ1)'),
(1557154, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 5, 0, 0, 0, 3535.929199, -6566.029785, -7.5, 0, 0, 'Maws - on to point 5 (trt AZ1)'),
(1557135, 0, 0, 114, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 5 (object data 0) (trt AZ1)'),
(1557155, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 6, 0, 0, 0, 3512.707275, -6560.118164, -7.5, 0, 0, 'Maws - on to point 6 (trt AZ1)'),
(1557136, 0, 0, 114, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 6 (object data 0) (trt AZ1)'),
(1557156, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 7, 0, 0, 0, 3481.141113, -6564.093262, -7.5, 0, 0, 'Maws - on to point 7 (trt AZ1)'),
(1557137, 0, 0, 114, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 7 (object data 0) (trt AZ1)'),
(1557157, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 8, 0, 0, 0, 3471.087158, -6577.640137, -7.5, 0, 0, 'Maws - on to point 8 (trt AZ1)'),
(1557138, 0, 0, 114, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 8 (object data 0) (trt AZ1)'),
(1557158, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 9, 0, 0, 0, 3457.589844, -6601.105957, -7.5, 0, 0, 'Maws - on to point 9 (trt AZ1)'),
(1557139, 0, 0, 114, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 9 (object data 0) (trt AZ1)'),
(1557159, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 10, 0, 0, 0, 3455.857666, -6626.84082, -7.5, 0, 0, 'Maws - on to point 10 (trt AZ1)'),
(1557140, 0, 0, 114, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 10 (object data 0) (trt AZ1)'),
(1557160, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 11, 0, 0, 0, 3464.808838, -6650.078613, -7.5, 0, 0, 'Maws - on to point 11 (trt AZ1)'),
(1557141, 0, 0, 114, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 11 (object data 0) (trt AZ1)'),
(1557161, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 12, 0, 0, 0, 3482.844238, -6667.317383, -7.5, 0, 0, 'Maws - on to point 12 (trt AZ1)'),
(1557142, 0, 0, 114, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 12 (object data 0) (trt AZ1)'),
(1557162, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 13, 0, 0, 0, 3506.620361, -6675.02002, -7.5, 0, 0, 'Maws - on to point 13 (trt AZ1)'),
(1557143, 0, 0, 114, 0, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 13 (object data 0) (trt AZ1)'),
(1557163, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 14, 0, 0, 0, 3525.41333, -6673.905273, -7.5, 0, 0, 'Maws - on to point 14 (trt AZ1)'),
(1557144, 0, 0, 114, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - last point 14 (object data 0) (trt AZ1)'),
(1557164, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, 3561.725098, -6647.203613, -7.5, 0, 0, 'Maws - on to point 1 (trt AZ1)'),
(1557111, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - phase two (trt AZ1)'),
(1557112, 0, 0, 15, 25744, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - Rampage on his victim (trt AZ1)'),
(1557113, 0, 0, 15, 25744, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - Rampage on his victim (trt AZ1)'),
(1557114, 0, 0, 15, 19812, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - Frenzy on himself (trt AZ1)'),
(1557115, 0, 0, 15, 19812, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - Frenzy on himself (trt AZ1)'),
(1557116, 0, 0, 15, 25743, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - Dark Water on himself (trt AZ1)'),
(1557117, 0, 0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - every aura off (RemoveAllAuras) (trt AZ1)'),
(1557117, 0, 1, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - combat and threat off, no evade, no heal (trt AZ1)'),
(1557117, 0, 2, 39, 1557170, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - to the last point (trt AZ1)'),
(1557118, 0, 0, 115, 1557117, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - anti-kite in 30 s (trt AZ1)'),
(1557122, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - phase one (trt AZ1)'),
(1557121, 0, 0, 39, 1557170, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - to the last point (trt AZ1)'),
(1557119, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 11160, 0, 0, 0, 0, 0, 0, 0, 0, 'Maws - "The beast returns from whence it came. ..." to every player (trt AZ1)');

DELETE FROM `generic_scripts` WHERE `id` IN (1557170);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1557170, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 16, 2, 0, 0, 0, 3569.491211, -6601.534668, -7.5, 0, 329152, 'Maws - no point reached yet: to point 2 (trt AZ1)'),
(1557170, 0, 1, 3, 0, 0, 0, 2, 0, 0, 0, 16, 1, 0, 0, 0, 3561.725098, -6647.203613, -7.5, 0, 409407, 'Maws - back to point 1, the last one (trt AZ1)'),
(1557170, 0, 2, 3, 0, 0, 0, 2, 0, 0, 0, 16, 2, 0, 0, 0, 3569.491211, -6601.534668, -7.5, 0, 531332, 'Maws - back to point 2, the last one (trt AZ1)'),
(1557170, 0, 3, 3, 0, 0, 0, 2, 0, 0, 0, 16, 3, 0, 0, 0, 3567.581787, -6601.534668, -7.5, 0, 531333, 'Maws - back to point 3, the last one (trt AZ1)'),
(1557170, 0, 4, 3, 0, 0, 0, 2, 0, 0, 0, 16, 4, 0, 0, 0, 3556.089844, -6580.337402, -7.5, 0, 1557176, 'Maws - back to point 4, the last one (trt AZ1)'),
(1557170, 0, 5, 3, 0, 0, 0, 2, 0, 0, 0, 16, 5, 0, 0, 0, 3535.929199, -6566.029785, -7.5, 0, 1557177, 'Maws - back to point 5, the last one (trt AZ1)'),
(1557170, 0, 6, 3, 0, 0, 0, 2, 0, 0, 0, 16, 6, 0, 0, 0, 3512.707275, -6560.118164, -7.5, 0, 1557178, 'Maws - back to point 6, the last one (trt AZ1)'),
(1557170, 0, 7, 3, 0, 0, 0, 2, 0, 0, 0, 16, 7, 0, 0, 0, 3481.141113, -6564.093262, -7.5, 0, 1557179, 'Maws - back to point 7, the last one (trt AZ1)'),
(1557170, 0, 8, 3, 0, 0, 0, 2, 0, 0, 0, 16, 8, 0, 0, 0, 3471.087158, -6577.640137, -7.5, 0, 1557180, 'Maws - back to point 8, the last one (trt AZ1)'),
(1557170, 0, 9, 3, 0, 0, 0, 2, 0, 0, 0, 16, 9, 0, 0, 0, 3457.589844, -6601.105957, -7.5, 0, 1557181, 'Maws - back to point 9, the last one (trt AZ1)'),
(1557170, 0, 10, 3, 0, 0, 0, 2, 0, 0, 0, 16, 10, 0, 0, 0, 3455.857666, -6626.84082, -7.5, 0, 1557182, 'Maws - back to point 10, the last one (trt AZ1)'),
(1557170, 0, 11, 3, 0, 0, 0, 2, 0, 0, 0, 16, 11, 0, 0, 0, 3464.808838, -6650.078613, -7.5, 0, 1557183, 'Maws - back to point 11, the last one (trt AZ1)'),
(1557170, 0, 12, 3, 0, 0, 0, 2, 0, 0, 0, 16, 12, 0, 0, 0, 3482.844238, -6667.317383, -7.5, 0, 1557184, 'Maws - back to point 12, the last one (trt AZ1)'),
(1557170, 0, 13, 3, 0, 0, 0, 2, 0, 0, 0, 16, 13, 0, 0, 0, 3506.620361, -6675.02002, -7.5, 0, 1557185, 'Maws - back to point 13, the last one (trt AZ1)'),
(1557170, 0, 14, 3, 0, 0, 0, 2, 0, 0, 0, 16, 14, 0, 0, 0, 3525.41333, -6673.905273, -7.5, 0, 1557186, 'Maws - back to point 14, the last one (trt AZ1)');

DELETE FROM `gossip_scripts` WHERE `id` IN (778301, 778302);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(778301, 0, 0, 7, 2744, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Loramus Thalipedes - The Demon Hunter (2744) complete for the player (trt AZ1)'),
(778302, 0, 0, 7, 3141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Loramus Thalipedes - Loramus (3141) complete for the player (trt AZ1)');

DELETE FROM `gossip_menu` WHERE `entry` = 778300 AND `text_id` = 1796;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(778300, 1796, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 778300 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(778300, 0, 0, 'Can you help me?', 0, 1, 1, -1, 0, 778301, 0, 0, '', 0, 778306);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 778300 AND `id` = 1;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(778300, 1, 0, 'Tell me your story', 0, 1, 1, 778301, 0, 0, 0, 0, '', 0, 778307);

DELETE FROM `gossip_menu` WHERE `entry` = 778301 AND `text_id` = 1813;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(778301, 1813, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 778301 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(778301, 0, 0, 'Please continue', 0, 1, 1, 778302, 0, 0, 0, 0, '', 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 778302 AND `text_id` = 1814;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(778302, 1814, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 778302 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(778302, 0, 0, 'I do not understand', 0, 1, 1, 778303, 0, 0, 0, 0, '', 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 778303 AND `text_id` = 1815;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(778303, 1815, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 778303 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(778303, 0, 0, 'Indeed', 0, 1, 1, 778304, 0, 0, 0, 0, '', 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 778304 AND `text_id` = 1816;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(778304, 1816, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 778304 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(778304, 0, 0, 'I will do this with or without your help, Loramus', 0, 1, 1, 778305, 0, 0, 0, 0, '', 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 778305 AND `text_id` = 1817;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(778305, 1817, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 778305 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(778305, 0, 0, 'Yes', 0, 1, 1, -1, 0, 778302, 0, 0, '', 0, 0);

