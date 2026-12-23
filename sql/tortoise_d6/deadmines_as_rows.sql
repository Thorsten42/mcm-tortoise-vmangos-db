-- The Deadmines' C++ (mod-deadmines: boss_mr_smite, instance_deadmines, the three object scripts) as
-- rows -- the port notes item 2; the pilot rule of 2026-10-31 (the C++ is the reference, every parity
-- difference D1-D17 of test-cases/Deadmines/SHEET.md fixed in the rows; the per-D reading is
-- Claude outputs/d6-wip/dm-pilot-rows/README.md).
-- Written by the trt repo's scripts/d6_deadmines_rows.py; deadmines_restore.sql puts back what this
-- replaces. Written from d6_world -- R8: a person applies it. Safe to run twice; it also replaces the
-- earlier version of these rows (the doors' gameobject_requirement, the gunpowder's 12 h respawn, its
-- click row and its emptied loot event are taken back out).
--
-- The C++ keeps its script names: mod-deadmines is the switch (AM1, the port notes). Loaded, the C++
-- runs and every row here that could also fire stands down on CONDITION_INSTANCE_SCRIPTED (63), but for the
-- bosses' death rules: they open a door the C++ opens too, and the second finds it open and stops. Unloaded
-- (`module unload mod-deadmines`), the names find nothing and these rows run.
--
-- Load: the server stopped (gameobject_spawn_state, map_player_script, instance_data_slot and
-- gameobject_use_generic_script load at boot; the object templates' event too).

-- The conditions, first: each one's variable names the entry the world holds it under (its own if it has one, conditions' unique key refuses a second), every row below names it through that
DELETE FROM `conditions` WHERE `condition_entry` IN (10036001, 10036002, 10036003, 10036004, 10036005, 10036006, 10036007, 10036008, 10036009, 10036010, 10036011, 10036012, 10036013, 10036014, 10036015, 10036016, 10036017, 10036018, 10036019, 10036020, 10036021, 10036022, 10036023, 10036024, 10036025);
SET @dm_c01 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 55 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036001, 55, 1, 0, 0, 0, 0 FROM DUAL WHERE @dm_c01 IS NULL;
SET @dm_c01 = IFNULL(@dm_c01, 10036001);
SET @dm_c02 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 50 AND `value1` = 30534 AND `value2` = @dm_c01 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036002, 50, 30534, @dm_c01, 0, 0, 0 FROM DUAL WHERE @dm_c02 IS NULL;
SET @dm_c02 = IFNULL(@dm_c02, 10036002);
SET @dm_c03 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 63 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036003, 63, 0, 0, 0, 0, 0 FROM DUAL WHERE @dm_c03 IS NULL;
SET @dm_c03 = IFNULL(@dm_c03, 10036003);
SET @dm_c04 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 63 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036004, 63, 0, 0, 0, 0, 1 FROM DUAL WHERE @dm_c04 IS NULL;
SET @dm_c04 = IFNULL(@dm_c04, 10036004);
SET @dm_c05 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 10 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036005, 34, 10, 1, 0, 0, 0 FROM DUAL WHERE @dm_c05 IS NULL;
SET @dm_c05 = IFNULL(@dm_c05, 10036005);
SET @dm_c06 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 11 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036006, 34, 11, 1, 0, 0, 0 FROM DUAL WHERE @dm_c06 IS NULL;
SET @dm_c06 = IFNULL(@dm_c06, 10036006);
SET @dm_c07 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 50 AND `value1` = 30534 AND `value2` = @dm_c01 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036007, 50, 30534, @dm_c01, 0, 0, 1 FROM DUAL WHERE @dm_c07 IS NULL;
SET @dm_c07 = IFNULL(@dm_c07, 10036007);
SET @dm_c08 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @dm_c04 AND `value2` = @dm_c07 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @dm_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @dm_c08 IS NULL AND (@dm_c04 >= 10036008 OR @dm_c07 >= 10036008));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036008, -1, @dm_c04, @dm_c07, 0, 0, 0 FROM DUAL WHERE @dm_c08 IS NULL;
SET @dm_c08 = IFNULL(@dm_c08, 10036008);
SET @dm_c09 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 7938 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036009, 9, 7938, 2, 0, 0, 0 FROM DUAL WHERE @dm_c09 IS NULL;
SET @dm_c09 = IFNULL(@dm_c09, 10036009);
SET @dm_c10 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 7938 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036010, 8, 7938, 0, 0, 0, 0 FROM DUAL WHERE @dm_c10 IS NULL;
SET @dm_c10 = IFNULL(@dm_c10, 10036010);
SET @dm_c11 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = @dm_c09 AND `value2` = @dm_c10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @dm_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @dm_c11 IS NULL AND (@dm_c09 >= 10036011 OR @dm_c10 >= 10036011));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036011, -2, @dm_c09, @dm_c10, 0, 0, 0 FROM DUAL WHERE @dm_c11 IS NULL;
SET @dm_c11 = IFNULL(@dm_c11, 10036011);
SET @dm_c12 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @dm_c04 AND `value2` = @dm_c11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @dm_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @dm_c12 IS NULL AND (@dm_c04 >= 10036012 OR @dm_c11 >= 10036012));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036012, -1, @dm_c04, @dm_c11, 0, 0, 0 FROM DUAL WHERE @dm_c12 IS NULL;
SET @dm_c12 = IFNULL(@dm_c12, 10036012);
SET @dm_c13 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036013, 71, 0, 1, 0, 0, 0 FROM DUAL WHERE @dm_c13 IS NULL;
SET @dm_c13 = IFNULL(@dm_c13, 10036013);
SET @dm_c14 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 32 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036014, 41, 32, 2, 0, 0, 0 FROM DUAL WHERE @dm_c14 IS NULL;
SET @dm_c14 = IFNULL(@dm_c14, 10036014);
SET @dm_c15 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 33 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036015, 41, 33, 1, 0, 0, 0 FROM DUAL WHERE @dm_c15 IS NULL;
SET @dm_c15 = IFNULL(@dm_c15, 10036015);
SET @dm_c16 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 21 AND `value1` = 144111 AND `value2` = 150 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036016, 21, 144111, 150, 0, 0, 1 FROM DUAL WHERE @dm_c16 IS NULL;
SET @dm_c16 = IFNULL(@dm_c16, 10036016);
SET @dm_c17 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 1 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036017, 75, 1, 0, 0, 0, 1 FROM DUAL WHERE @dm_c17 IS NULL;
SET @dm_c17 = IFNULL(@dm_c17, 10036017);
SET @dm_c18 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 9 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036018, 38, 9, 2, 0, 0, 0 FROM DUAL WHERE @dm_c18 IS NULL;
SET @dm_c18 = IFNULL(@dm_c18, 10036018);
SET @dm_c19 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @dm_c17 AND `value2` = @dm_c18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @dm_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @dm_c19 IS NULL AND (@dm_c17 >= 10036019 OR @dm_c18 >= 10036019));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036019, -1, @dm_c17, @dm_c18, 0, 0, 0 FROM DUAL WHERE @dm_c19 IS NULL;
SET @dm_c19 = IFNULL(@dm_c19, 10036019);
SET @dm_c20 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036020, 71, 0, 1, 0, 0, 2 FROM DUAL WHERE @dm_c20 IS NULL;
SET @dm_c20 = IFNULL(@dm_c20, 10036020);
SET @dm_c21 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 65 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036021, 41, 65, 2, 0, 0, 2 FROM DUAL WHERE @dm_c21 IS NULL;
SET @dm_c21 = IFNULL(@dm_c21, 10036021);
SET @dm_c22 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 33 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036022, 41, 33, 1, 0, 0, 2 FROM DUAL WHERE @dm_c22 IS NULL;
SET @dm_c22 = IFNULL(@dm_c22, 10036022);
SET @dm_c23 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @dm_c21 AND `value2` = @dm_c22 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @dm_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @dm_c23 IS NULL AND (@dm_c21 >= 10036023 OR @dm_c22 >= 10036023));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036023, -1, @dm_c21, @dm_c22, 0, 0, 0 FROM DUAL WHERE @dm_c23 IS NULL;
SET @dm_c23 = IFNULL(@dm_c23, 10036023);
SET @dm_c24 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 32 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036024, 41, 32, 2, 0, 0, 2 FROM DUAL WHERE @dm_c24 IS NULL;
SET @dm_c24 = IFNULL(@dm_c24, 10036024);
SET @dm_c25 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 66 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10036025, 41, 66, 1, 0, 0, 2 FROM DUAL WHERE @dm_c25 IS NULL;
SET @dm_c25 = IFNULL(@dm_c25, 10036025);

-- The boss doors -- every route past a boss on rows waits on them: opened on the death (D13), not usable by hand (D11, D12)
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` IN (644, 643, 1763);
DELETE FROM `creature_ai_events` WHERE `id` IN (64402, 64301, 176302);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(64402, 644, 0, 6, 0, 100, 0, 0, 0, 0, 0, 64402, 0, 0, 'Factory Door -- Rhahk''Zor: open on the death (OnCreatureDeath)'),
(64301, 643, 0, 6, 0, 100, 0, 0, 0, 0, 0, 64301, 0, 0, 'Heavy Door (..6649) -- Sneed: open on the death (OnCreatureDeath)'),
(176302, 1763, 0, 6, 0, 100, 0, 0, 0, 0, 0, 176302, 0, 0, 'Heavy Door (..6646) -- Gilnid: open on the death (OnCreatureDeath)');
DELETE FROM `creature_ai_scripts` WHERE `id` IN (64402, 64301, 176302) AND `command` = 11;
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(64402, 0, 0, 11, 30533, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Factory Door -- Rhahk''Zor: open on the death'),
(64301, 0, 0, 11, 26185, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Heavy Door (..6649) -- Sneed: open on the death'),
(176302, 0, 0, 11, 26182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Heavy Door (..6646) -- Gilnid: open on the death');
DELETE FROM `gameobject_requirement` WHERE `guid` IN (30533, 26182, 26185);
DELETE FROM `gameobject_spawn_state` WHERE `guid` IN (30533, 26185, 26182);
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(30533, 0, 0, -1, 16, 0, 0, 0, 'Factory Door -- Rhahk''Zor: not usable by hand (OnObjectCreate)'),
(26185, 0, 0, -1, 16, 0, 0, 0, 'Heavy Door (..6649) -- Sneed: not usable by hand (OnObjectCreate)'),
(26182, 0, 0, -1, 16, 0, 0, 0, 'Heavy Door (..6646) -- Gilnid: not usable by hand (OnObjectCreate)');

-- Mr. Smite on EventAI: the fight, the weapon change by arrival and hold (D1-D7)
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 646;
DELETE FROM `creature_ai_events` WHERE `creature_id` = 646;
DELETE FROM `creature_ai_events` WHERE `id` IN (63403, 63404);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(64602, 646, @dm_c23, 0, 14, 100, 141, 100, 100, 100, 100, 3600101, 0, 0, 'Mr. Smite - Stomp below 66 % (33 % or more): melee off, say, hold, to the chest for the axes'),
(64603, 646, @dm_c24, 0, 10, 100, 141, 100, 100, 100, 100, 3600102, 0, 0, 'Mr. Smite - Stomp below 33 %: melee off, say, hold, to the chest for the hammer'),
(64604, 646, 0, 0, 11, 100, 137, 4000, 4000, 1500, 4000, 3600103, 0, 0, 'Mr. Smite - Thrash: 4 s into phase 2, then 1.5-4 s after each cast that lands'),
(64605, 646, 0, 0, 7, 100, 137, 9000, 9000, 11000, 11000, 3600104, 0, 0, 'Mr. Smite - Smite Slam: 9 s into phase 3, then 11 s after each cast that lands'),
(64606, 646, 0, 7, 0, 100, 0, 0, 0, 0, 0, 3600105, 0, 0, 'Mr. Smite - Evade: his sword back, phase 0 (Reset)'),
(64607, 646, 0, 11, 0, 100, 1, 0, 0, 0, 0, 3600105, 0, 0, 'Mr. Smite - Spawned: his sword back, phase 0 (Reset)'),
(64608, 646, 0, 29, 13, 100, 1, 8, 0, 0, 0, 3600106, 0, 0, 'Mr. Smite - At the chest: unarmed, kneel, 3 s'),
(64609, 646, @dm_c25, 0, 14, 100, 129, 100, 100, 100, 100, 3600107, 0, 0, 'Mr. Smite - Phase 0, 66 % or more: out of melee reach within twice the reach, a step toward the victim'),
(64610, 646, 0, 29, 2, 100, 1, 8, 1, 0, 0, 3600108, 0, 0, 'Mr. Smite - At that point: chase the victim again'),
(64611, 646, @dm_c22, 0, 11, 100, 129, 100, 100, 100, 100, 3600107, 0, 0, 'Mr. Smite - Phase 2, 33 % or more: out of melee reach within twice the reach, a step toward the victim'),
(64612, 646, 0, 0, 7, 100, 129, 100, 100, 100, 100, 3600107, 0, 0, 'Mr. Smite - Phase 3: out of melee reach within twice the reach, a step toward the victim'),
(63403, 634, @dm_c20, 29, 0, 100, 1, 8, 100, 0, 0, 3600109, 0, 0, 'Defias Overseer - the gunpowder one down the ramp: on to the powder'),
(63404, 634, @dm_c20, 29, 0, 100, 1, 8, 101, 0, 0, 3600110, 0, 0, 'Defias Overseer - the gunpowder one at the powder: stays there');
DELETE FROM `creature_ai_scripts` WHERE `id` IN (3600101, 3600102, 3600103, 3600104, 3600105, 3600106, 3600107, 3600108, 3600109, 3600110);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3600101, 0, 0, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - no swing while Stomp is due (the C++ returns before DoMeleeAttackIfReady)'),
(3600101, 0, 1, 15, 6432, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Smite Stomp; the rest only once it lands (below 66 %)'),
(3600101, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1344, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Say 1344'),
(3600101, 0, 3, 14, 6433, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Nimble Reflexes off'),
(3600101, 0, 4, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - phase 1: changing weapons'),
(3600101, 0, 5, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - data 0 = 1: changing weapons'),
(3600101, 0, 6, 106, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - stop: no victim, no swing, no move'),
(3600101, 0, 7, 113, 3600105, 2500, 2500, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - to the chest in 2.5 s'),
(3600102, 0, 0, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - no swing while Stomp is due (the C++ returns before DoMeleeAttackIfReady)'),
(3600102, 0, 1, 15, 6432, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Smite Stomp; the rest only once it lands (below 33 %)'),
(3600102, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1345, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Say 1345'),
(3600102, 0, 3, 14, 6433, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Nimble Reflexes off'),
(3600102, 0, 4, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - phase 1: changing weapons'),
(3600102, 0, 5, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - data 0 = 1: changing weapons'),
(3600102, 0, 6, 106, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - stop: no victim, no swing, no move'),
(3600102, 0, 7, 113, 3600105, 2500, 2500, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - to the chest in 2.5 s'),
(3600103, 0, 0, 15, 3391, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Thrash'),
(3600104, 0, 0, 15, 6435, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - Smite Slam'),
(3600105, 0, 0, 19, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - his own equipment again'),
(3600105, 0, 1, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - phase 0'),
(3600105, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - data 0 = 0: not changing'),
(3600105, 0, 3, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - melee on'),
(3600106, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - unarmed (LoadEquipment(0))'),
(3600106, 0, 1, 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - sheath: unarmed'),
(3600106, 0, 2, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - kneel'),
(3600106, 0, 3, 113, 3600106, 3000, 3000, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - the weapons in 3 s'),
(3600107, 0, 0, 3, 2, 0, 0, 2, 0, 0, 1, 16, 1, 0, 0, 0, 3.01, 0, 0, -1, @dm_c19, 'Mr. Smite - a point on the line to the victim, on his side, re-aimed every 100 ms (point 1)'),
(3600108, 0, 0, 20, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - chase the victim'),
(3600109, 0, 0, 3, 0, 0, 1, 2, 0, 0, 0, 0, 101, 0, 0, 0, -115.263672, -617.396118, 13.579387, 6.182347, 0, 'Defias Overseer (gunpowder) - to the powder (point 101)'),
(3600110, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -115.263672, -617.396118, 13.579387, 6.182347, 0, 'Defias Overseer (gunpowder) - stays there');
DELETE FROM `generic_scripts` WHERE `id` IN (3600101, 3600102, 3600103, 3600104, 3600105, 3600106, 3600107);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3600105, 0, 0, 32, 999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - out of combat: the rest goes'),
(3600105, 0, 1, 32, @dm_c13, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - not changing weapons (reset since): the rest goes'),
(3600105, 0, 2, 35, 0, 0, 0, 0, 144111, 150, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - turn to the chest (:163); cosmetic, a no-op while he still moves (Unit.cpp:3202-3206)'),
(3600105, 0, 3, 3, 2, 0, 1, 2, 144111, 150, 11, 16, 0, 0, 0, 0, 1.67, 0, 0, -1, 0, 'Mr. Smite - to the chest''s contact point (point 0)'),
(3600105, 0, 4, 113, 3600106, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @dm_c16, 'Mr. Smite - no chest within 150 yd: the weapons at once'),
(3600106, 0, 0, 32, 999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - out of combat: the rest goes'),
(3600106, 0, 1, 32, @dm_c13, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - not changing weapons (reset since): the rest goes'),
(3600106, 0, 2, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - stand (before the cast, D19)'),
(3600106, 0, 3, 19, 0, 0, 0, 0, 0, 0, 0, 0, 10756, 0, 0, 0, 0, 0, 0, 0, @dm_c14, 'Mr. Smite - below 33 %: the hammer'),
(3600106, 0, 4, 15, 6436, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, @dm_c14, 'Mr. Smite - below 33 %: Smite Hammer'),
(3600106, 0, 5, 19, 0, 0, 0, 0, 0, 0, 0, 0, 2183, 2183, 0, 0, 0, 0, 0, 0, @dm_c15, 'Mr. Smite - 33 % or more: the two axes'),
(3600106, 0, 6, 113, 3600107, 1000, 1000, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - back to the fight in 1 s'),
(3600107, 0, 0, 32, 999, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - out of combat: the rest goes'),
(3600107, 0, 1, 32, @dm_c13, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - not changing weapons (reset since): the rest goes'),
(3600107, 0, 2, 51, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - sheath: melee'),
(3600107, 0, 3, 44, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @dm_c14, 'Mr. Smite - phase 3'),
(3600107, 0, 4, 44, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @dm_c15, 'Mr. Smite - phase 2'),
(3600107, 0, 5, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - data 0 = 0: done changing'),
(3600107, 0, 6, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - melee on'),
(3600107, 0, 7, 106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mr. Smite - release: the top of the threat list is attacked, an empty list evades'),
(3600101, 0, 0, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defias Overseer (gunpowder) - data 0 = 1: the gunpowder''s'),
(3600101, 0, 1, 3, 0, 0, 1, 2, 0, 0, 0, 0, 100, 0, 0, 0, -128.92598, -616.494629, 13.53234, 6.269623, 0, 'Defias Overseer (gunpowder) - down the ramp (point 100)'),
(3600102, 0, 0, 32, @dm_c06, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defias Gunpowder - once an instance (slot 11)'),
(3600102, 0, 1, 37, 11, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Defias Gunpowder - slot 11 = 1: used'),
(3600102, 0, 2, 10, 634, 310000, 0, 0, 0, 0, 0, 0, 0, 3600101, -1, 4, -131.290833, -591.243103, 18.07719, 4.792192, 0, 'Defias Gunpowder - summon the Defias Overseer'),
(3600103, 0, 0, 32, @dm_c04, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Iron Clad Door lever - the door is not closed: nothing moves'),
(3600104, 0, 0, 82, 18927, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Darkmoon chest - there once a player with 7938 complete enters');

-- The Iron Clad Door: the cannon once an instance, the alarm in the C++'s words (D8, D9); the lever (D10)
DELETE FROM `broadcast_text` WHERE `entry` IN (3600101, 3600102);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(3600101, 'You there, check out that noise!', 'You there, check out that noise!', 6, 5775, 7, 0, 0, 0, 0, 0, 0),
(3600102, 'We''re under attack! A vast, ye swabs! Repel the invaders!', 'We''re under attack! A vast, ye swabs! Repel the invaders!', 6, 5777, 7, 0, 0, 0, 0, 0, 0);
DELETE FROM `event_scripts` WHERE `id` IN (3600101, 619);
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3600101, 0, 0, 32, @dm_c03, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Deadmines cannon - the C++ instance script runs it: nothing here'),
(3600101, 0, 1, 32, @dm_c05, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Deadmines cannon - once an instance (slot 10)'),
(3600101, 0, 2, 37, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Deadmines cannon - slot 10 = 1: fired'),
(3600101, 0, 3, 80, 2, 0, 0, 0, 30534, 0, 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, @dm_c02, 'Deadmines cannon - the Iron Clad Door blown open, if closed'),
(3600101, 3, 0, 0, 6, 0, 0, 0, 646, 400, 8, 18, 3600101, 0, 0, 0, 0, 0, 0, 0, 0, 'Deadmines cannon - Mr. Smite: You there, check out that noise!'),
(3600101, 18, 0, 0, 6, 0, 0, 0, 646, 400, 8, 18, 3600102, 0, 0, 0, 0, 0, 0, 0, 0, 'Deadmines cannon - Mr. Smite: We''re under attack! ...');
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(619, 3, 0, 10, 634, 300000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -18.44, -617.46, 14.12, 0.08, 0, '');
UPDATE `gameobject_template` SET `data2` = 3600101 WHERE `entry` = 16398;
DELETE FROM `gameobject_scripts` WHERE `id` = 26203;
UPDATE `gameobject_scripts` SET `condition_id` = @dm_c02 WHERE `id` = 26206 AND `command` = 11;
DELETE FROM `instance_data_slot` WHERE `map` = 36 AND `slot` IN (10, 11);
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(36, 10, 4, 'cannon fired (TYPE_DEFIAS_ENDDOOR IN_PROGRESS)'),
(36, 11, 4, 'gunpowder used (GUN_POWDER_EVENT)');

-- The gunpowder: the use consumed, the Overseer once an instance, his walk by arrival (D15-D17)
UPDATE `gameobject` SET `spawntimesecsmin` = 180, `spawntimesecsmax` = 180 WHERE `guid` = 26203;
DELETE FROM `gameobject_use_generic_script` WHERE `entry` IN (17155, 101833);
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(17155, 3600102, @dm_c04, 2, 'Defias Gunpowder: the use is the rows'' (GOHello returns true)'),
(101833, 3600103, @dm_c08, 2, 'Iron Clad Door lever: nothing while the door is not closed (GOHello)');

-- The Darkmoon chest: there once a player whose 7938 is complete enters (D14)
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 18927;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(18927, 0, @dm_c04, -1, 0, 0, 1, 0, 'Darkmoon chest: not there until a player with 7938 complete enters');
DELETE FROM `map_player_script` WHERE `map_id` = 36 AND `script_id` = 3600104;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
VALUES
(36, 0, 3600104, @dm_c12, 0, 0, 'Darkmoon chest: a player with 7938 complete enters (OnPlayerEnter)');

-- The earlier rows' 3600102 (the lever's condition, now the Iron Clad one above): deleted only while no row of d6_world's tables names it (3600101 is shared: never touched)
DELETE FROM `conditions` WHERE `condition_entry` = 3600102
  AND 3600102 NOT IN (@dm_c01, @dm_c02, @dm_c03, @dm_c04, @dm_c05, @dm_c06, @dm_c07, @dm_c08, @dm_c09, @dm_c10, @dm_c11, @dm_c12, @dm_c13, @dm_c14, @dm_c15, @dm_c16, @dm_c17, @dm_c18, @dm_c19, @dm_c20, @dm_c21, @dm_c22, @dm_c23, @dm_c24, @dm_c25)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 3600102 OR (`command` = 32 AND `datalong` = 3600102) OR (`command` IN (61, 63, 69) AND 3600102 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 3600102) OR (`command` = 64 AND `datalong2` = 3600102))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 3600102)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 3600102 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 3600102) OR (c.`type` = 80 AND c.`value1` = 3600102));
