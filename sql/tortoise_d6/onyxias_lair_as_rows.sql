-- Onyxia's Lair (map 249): the instance's slot 0, the Onyxian Whelp, the whelp spawner egg and Broodcommander Axelus,
-- the C++ of mod-onyxias-lair (instance_onyxia_lair.cpp, onyxian_whelp.cpp, boss_axelus.cpp) as rows.
-- onyxias_lair_restore.sql puts back what this replaces.
--
-- The creatures keep their script names. With the module loaded its scripts, found by name, run and these rows are
-- inert: every Axelus rule carries condition 43001 (the map's instance script is not C++), the egg's hook runs only on
-- the generic instance store, and the whelp's rule does what its C++ does. With the module off the names find no script
-- and the creatures run these rows (their ai_name). Slot 0 is Onyxia's (1 in progress, 3 dead), saved. Needs the table
-- script_polygon (the Warder camp's points) and a core with TEMP_SUMMON position 22, CAST_SPELL at a position
-- (datalong3 6) and the EventAI flag 0x10000 (one action per update). Unobservable divergences: the Warders he heals
-- and despawns are every 40068 of the map (only he summons them), the chains' partner is any chained player of the map
-- (only he casts them), Seared Scales comes at the next update (as the C++'s 1 ms timer), and the Banner of Command
-- needs a hit with an attacker (every damage call has one).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11262;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 49018;

-- Shared conditions, written by other rows sets too: only where neither the entry nor the values are there.
-- The variable is the entry that holds the values on this world.
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 309321, 44, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 309321)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 44 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
SET @ol_hostile = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 189002, 37, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 189002)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
SET @ol_los = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 531107, 75, 0, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 531107)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
SET @ol_melee = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5501892, 44, 2, 0, 0, 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5501892)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
SET @ol_attack = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0);
DELETE FROM `conditions` WHERE `condition_entry` IN (2490176, 2490177, 2490179, 2490180, 2490181, 2490182, 2490183, 2490184, 2490185, 2490186, 2490187);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(2490176, 1, 47406, 0, 0, 0, 1),
(2490177, -1, @ol_attack, @ol_hostile, @ol_los, 2490176, 0),
(2490179, -1, @ol_attack, @ol_hostile, @ol_melee, 0, 0),
(2490180, 117, 2490179, 100, 4, 9, 0),
(2490181, 1, 47406, 0, 0, 0, 0),
(2490182, -1, 2490181, 116, 0, 0, 0),
(2490183, 116, 2490182, 0, 0, 0, 0),
(2490184, 116, 2490182, 0, 1, 0, 0),
(2490185, -1, 2490184, 121, 0, 0, 0),
(2490186, -2, 2490183, 2490185, 0, 0, 0),
(2490187, -1, 1000, 116, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (1126201, 2490105, 2490130, 2490131, 2490132, 2490133, 2490134, 2490135, 2490136, 2490137, 2490138, 2490139, 2490140, 2490141);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1126201, 11262, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1126201, 0, 0, 'Onyxian Whelp - the zone pulled as it aggroes'),
(2490130, 49018, 43001, 4, 0, 100, 0, 0, 0, 0, 0, 2490130, 0, 0, 'Broodcommander Axelus - aggro: yells'),
(2490131, 49018, 43001, 0, 0, 100, 129, 15000, 15000, 45000, 45000, 2490131, 0, 0, 'Broodcommander Axelus - an Onyxian Warder at 15 s, then every 45 s'),
(2490105, 49018, 43001, 0, 0, 100, 129, 6000, 6000, 6000, 6000, 0, 0, 0, 'Broodcommander Axelus - every 6 s, cast or not: the Quaking Stomp check (2490132) follows'),
(2490132, 49018, 43001, 0, 0, 100, 65672, 0, 0, 2490105, 0, 2490132, 0, 0, 'Broodcommander Axelus - after 2490105: Quaking Stomp if 4 players he can reach stand within 1 yd of each other (a cast ends his update)'),
(2490133, 49018, 43001, 0, 0, 100, 65677, 15000, 15000, 15000, 15000, 2490133, 0, 0, 'Broodcommander Axelus - Searing Chains every 15 s (a cast ends his update)'),
(2490134, 49018, 43001, 36, 0, 100, 1, 41537, 0, 0, 0, 2490134, 0, 0, 'Broodcommander Axelus - Searing Chains: two random players chained'),
(2490135, 49018, 43001, 0, 0, 100, 65677, 12000, 14000, 12000, 14000, 2490135, 0, 0, 'Broodcommander Axelus - Commanding Shout every 12-14 s (a cast ends his update)'),
(2490136, 49018, 43001, 0, 0, 100, 65677, 21000, 23000, 21000, 23000, 2490136, 0, 0, 'Broodcommander Axelus - Throw Glaive on the victim every 21-23 s (a cast ends his update)'),
(2490137, 49018, 43001, 37, 0, 100, 0, 5, 258, 0, 0, 2490137, 0, 0, 'Broodcommander Axelus - a hit that leaves 5 % or less: absorbed, Banner of Command, a Warder, all healed'),
(2490138, 49018, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 2490138, 0, 0, 'Broodcommander Axelus - dead: yells, his Warders despawn'),
(2490139, 49018, 43001, 21, 0, 100, 0, 0, 0, 0, 0, 2490139, 0, 0, 'Broodcommander Axelus - home: his Warders despawn'),
(2490140, 49018, 43001, 7, 0, 100, 1024, 0, 0, 0, 0, 2490140, 0, 0, 'Broodcommander Axelus - evade: his Warders despawn'),
(2490141, 49018, 43001, 11, 0, 100, 0, 0, 0, 0, 0, 2490141, 0, 0, 'Broodcommander Axelus - spawned: his Warders despawn');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1126201, 2490130, 2490131, 2490132, 2490133, 2490134, 2490135, 2490136, 2490137, 2490138, 2490139, 2490140, 2490141);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1126201, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Onyxian Whelp - SetInCombatWithZone'),
(2490130, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 4901801, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodcommander Axelus - "She must not be disturbed!"'),
(2490131, 0, 0, 10, 40068, 300000, 0, 0, 0, 0, 0, 0, 1075183616, 2490221, -1, 2, -176.0, -84.0, -67.75, 249101.0, 0, 'an Onyxian Warder at a random point of the camp polygon (64 tries, else -176, -84), on the ground, facing at random'),
(2490132, 0, 0, 115, 2490132, 0, 0, 0, 0, 0, 0, 16, 0, 0, 3, 0, 0, 0, 0, 0, 0, 'this check is spent: a stomp that is not cast waits for the next 6 s'),
(2490132, 0, 1, 15, 36883, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 2490180, 'Quaking Stomp, 4 players within 1 yd'),
(2490132, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 4901802, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodcommander Axelus - "Break under my heel!"'),
(2490133, 0, 0, 15, 41537, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Searing Chains'),
(2490133, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 4901803, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodcommander Axelus - "There will be nothing but ash."'),
(2490134, 0, 0, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first chained player forgotten'),
(2490134, 0, 1, 107, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the second chained player forgotten'),
(2490134, 0, 2, 107, 0, 0, 0, 0, 60, 153, 36, 24, 0, 0, 0, 0, 0, 0, 0, 0, 2490177, 'the first: a random player within 60 yd he can attack, hostile, in sight, not chained, not his victim'),
(2490134, 0, 3, 15, 47406, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Searing Chains on the first'),
(2490134, 0, 4, 107, 1, 0, 0, 0, 60, 153, 36, 24, 0, 0, 0, 0, 0, 0, 0, 0, 2490177, 'the second: a random player within 60 yd he can attack, hostile, in sight, not chained, not his victim'),
(2490134, 0, 5, 15, 47406, 2, 0, 0, 1, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Searing Chains on the second'),
(2490134, 0, 6, 39, 2490223, 0, 0, 0, 0, 0, 31, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'with two chained: the chain between them'),
(2490135, 0, 0, 15, 47404, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Commanding Shout'),
(2490136, 0, 0, 15, 47403, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Throw Glaive on the victim'),
(2490136, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 4901804, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodcommander Axelus - "Yours will be a slow death."'),
(2490137, 0, 0, 15, 47408, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Banner of Command'),
(2490137, 0, 1, 10, 40068, 300000, 0, 0, 0, 0, 0, 0, 1075183616, 2490221, -1, 2, -176.0, -84.0, -67.75, 249101.0, 0, 'an Onyxian Warder at a random point of the camp polygon (64 tries, else -176, -84), on the ground, facing at random'),
(2490137, 0, 2, 94, 100, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he is healed to full'),
(2490137, 0, 3, 68, 2490224, 2, 40068, 0, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 'every living Onyxian Warder of the camp (40068) on the map is healed to full'),
(2490137, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 4901805, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodcommander Axelus - "I will not fall, warders to me!"'),
(2490138, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 4901806, 0, 0, 0, 0, 0, 0, 0, 0, 'Broodcommander Axelus - "Broodmother, they''re... coming..."'),
(2490138, 0, 1, 68, 2490220, 2, 40068, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Onyxian Warder of the camp (40068) on the map despawns'),
(2490139, 0, 0, 68, 2490220, 2, 40068, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Onyxian Warder of the camp (40068) on the map despawns'),
(2490140, 0, 0, 68, 2490220, 2, 40068, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Onyxian Warder of the camp (40068) on the map despawns'),
(2490141, 0, 0, 68, 2490220, 2, 40068, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'every Onyxian Warder of the camp (40068) on the map despawns');

DELETE FROM `generic_scripts` WHERE `id` IN (2490220, 2490221, 2490223, 2490224, 2490225, 2490226, 2490227, 2490228, 2490229);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2490220, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Onyxian Warder despawns'),
(2490221, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Onyxian Warder pulls the zone'),
(2490223, 0, 0, 15, 47405, 2, 0, 0, 1, 0, 31, 272, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first chained player: the chain to the second'),
(2490223, 0, 1, 15, 47405, 2, 0, 0, 1, 0, 31, 274, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the second chained player: the chain to the first'),
(2490224, 0, 0, 94, 100, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Onyxian Warder is healed to full'),
(2490225, 0, 0, 39, 2490226, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 2490187, 'the chains ran out, both alive: Conflagrate'),
(2490226, 0, 0, 15, 47409, 2, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Axelus: Conflagrate on the chained player'),
(2490226, 0, 1, 14, 47405, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the chain visual off'),
(2490227, 0, 0, 39, 2490228, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 2490186, 'Axelus between the two chained, or dead with both chained: Seared Scales'),
(2490228, 0, 0, 15, 47407, 2, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Axelus, if alive: Seared Scales on himself'),
(2490228, 0, 1, 14, 47406, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the chains off this player'),
(2490228, 0, 2, 14, 47405, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the chain visual off this player'),
(2490228, 0, 3, 14, 47405, 0, 0, 0, 0, 1, 36, 18, 0, 0, 0, 0, 0, 0, 0, 0, 2490182, 'the chain visual off the other'),
(2490228, 0, 4, 14, 47406, 0, 0, 0, 0, 1, 36, 18, 0, 0, 0, 0, 0, 0, 0, 0, 2490182, 'the chains off the other'),
(2490229, 0, 0, 15, 17646, 2, 6, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the egg casts Summon Onyxian Whelp (17646) at its own spot, triggered');

DELETE FROM `aura_event_script` WHERE `spell_id` = 47406 AND `script_id` IN (2490225, 2490227);
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `script_id`, `comment`)
VALUES
(47406, 0, 2, 2490225, 'Searing Chains ran out: Conflagrate while both are alive'),
(47406, 1, 3, 2490227, 'Searing Chains, each tick: Seared Scales when Axelus stands between the two');

DELETE FROM `instance_hook_script` WHERE `map` = 249 AND `event` = 4 AND `entry` = 176510;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(249, 4, 176510, 2490229, 0, 'Onyxian whelp spawner: a whelp at the egg');

-- the generic store's slot 0: Onyxia (1 in progress, 3 dead), an encounter, saved
DELETE FROM `instance_data_slot` WHERE `map` = 249 AND `slot` = 0;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(249, 0, 3, 'Onyxia (1 in progress, 3 dead)');

-- the stomp's generic script of the first round (now the rule's own steps)
DELETE FROM `generic_scripts` WHERE `id` = 2490222;

-- the Onyxian Warder camp: the polygon the Warder summon draws its point in
DELETE FROM `script_polygon` WHERE `id` = 249101;
INSERT INTO `script_polygon`
(`id`, `point`, `x`, `y`, `comment`)
VALUES
(249101, 1, -145.547684, -66.676308, 'Onyxia''s Lair - the Onyxian Warder camp'),
(249101, 2, -141.855316, -79.578644, ''),
(249101, 3, -148.508057, -94.943718, ''),
(249101, 4, -166.236832, -110.796234, ''),
(249101, 5, -183.326996, -107.137802, ''),
(249101, 6, -190.623413, -105.073563, ''),
(249101, 7, -199.040344, -93.546791, ''),
(249101, 8, -200.901123, -84.949928, ''),
(249101, 9, -200.090897, -72.266724, ''),
(249101, 10, -193.654831, -54.372437, ''),
(249101, 11, -182.009186, -48.023052, ''),
(249101, 12, -170.366592, -47.452789, ''),
(249101, 13, -153.490448, -53.985733, '');
