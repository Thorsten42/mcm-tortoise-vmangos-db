-- Blackfathom Deeps' C++ (mod-blackfathom-deeps: boss_velthelaxx_the_defiler, instance_blackfathom_deeps,
-- go_fire_of_akumai, go_fathom_stone) as rows -- wave 1, package bfd-rows; the pilot rule of
-- 2026-10-31 (the C++ is the reference, every parity difference D1-D6 of
-- test-cases/Blackfathom-Deeps/SHEET.md section 1.7 fixed in the rows or named; the per-D reading is
-- Claude outputs/d6-wip/bfd-rows/README.md).
-- Written by the trt repo's scripts/d6_bfd_rows.py; blackfathom_deeps_restore.sql puts back what this
-- replaces. Written from d6_world -- R8: a person applies it. Safe to run twice; it also replaces the
-- earlier version of these rows (scripts/tier2/blackfathom_deeps.py: Kelris's wave-death rules, Aquanis's
-- EventAI, the fires' gameobject_scripts and spawn states, slot 14 and conditions 48002-48009 are taken out).
--
-- The C++ keeps its script names: mod-blackfathom-deeps is the switch (AM1, the port notes). Loaded, the
-- C++ runs: Velthelaxx's script wins over his EventAI, the fires' rows stand down on
-- CONDITION_INSTANCE_SCRIPTED (63), the stone's read the slot the C++ has set already, the portal's spawn state
-- is what OnObjectCreate does too; instance_hook_script and instance_data_slot act only in the rows' store.
-- Unloaded (`module unload mod-blackfathom-deeps`), the names find nothing and these rows run.
--
-- Load: the server stopped (gameobject_spawn_state, gameobject_use_generic_script, instance_hook_script and
-- instance_data_slot load at boot).

-- The conditions, first: each one's variable names the entry the world holds it under (its own if it has one, conditions' unique key refuses a second), every row below names it through that
DELETE FROM `conditions` WHERE `condition_entry` IN (10048001, 10048002, 10048003, 10048004, 10048005, 10048006, 10048007, 10048008, 10048009, 10048010, 10048011, 10048012, 10048013, 10048014, 10048015, 10048016, 10048017, 10048018, 10048019, 10048020, 10048021, 10048022, 10048023, 10048024, 10048025, 10048026, 10048027, 10048028);
SET @bfd_c01 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 63 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048001, 63, 0, 0, 0, 0, 1 FROM DUAL WHERE @bfd_c01 IS NULL;
SET @bfd_c01 = IFNULL(@bfd_c01, 10048001);
SET @bfd_c02 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 10 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048002, 34, 10, 3, 0, 0, 0 FROM DUAL WHERE @bfd_c02 IS NULL;
SET @bfd_c02 = IFNULL(@bfd_c02, 10048002);
SET @bfd_c03 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c01 AND `value2` = @bfd_c02 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c03 IS NULL AND (@bfd_c01 >= 10048003 OR @bfd_c02 >= 10048003));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048003, -1, @bfd_c01, @bfd_c02, 0, 0, 0 FROM DUAL WHERE @bfd_c03 IS NULL;
SET @bfd_c03 = IFNULL(@bfd_c03, 10048003);
SET @bfd_c04 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 13 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048004, 34, 13, 1, 0, 0, 0 FROM DUAL WHERE @bfd_c04 IS NULL;
SET @bfd_c04 = IFNULL(@bfd_c04, 10048004);
SET @bfd_c05 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 13 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048005, 34, 13, 2, 0, 0, 0 FROM DUAL WHERE @bfd_c05 IS NULL;
SET @bfd_c05 = IFNULL(@bfd_c05, 10048005);
SET @bfd_c06 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 13 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048006, 34, 13, 3, 0, 0, 0 FROM DUAL WHERE @bfd_c06 IS NULL;
SET @bfd_c06 = IFNULL(@bfd_c06, 10048006);
SET @bfd_c07 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 13 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048007, 34, 13, 4, 0, 0, 0 FROM DUAL WHERE @bfd_c07 IS NULL;
SET @bfd_c07 = IFNULL(@bfd_c07, 10048007);
SET @bfd_c08 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 11 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048008, 34, 11, 1, 0, 0, 0 FROM DUAL WHERE @bfd_c08 IS NULL;
SET @bfd_c08 = IFNULL(@bfd_c08, 10048008);
SET @bfd_c09 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048009, 46, 0, 0, 0, 0, 0 FROM DUAL WHERE @bfd_c09 IS NULL;
SET @bfd_c09 = IFNULL(@bfd_c09, 10048009);
SET @bfd_c10 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4832 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048010, 71, 0, 4832, 0, 0, 0 FROM DUAL WHERE @bfd_c10 IS NULL;
SET @bfd_c10 = IFNULL(@bfd_c10, 10048010);
SET @bfd_c11 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c09 AND `value2` = @bfd_c10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c11 IS NULL AND (@bfd_c09 >= 10048011 OR @bfd_c10 >= 10048011));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048011, -1, @bfd_c09, @bfd_c10, 0, 0, 0 FROM DUAL WHERE @bfd_c11 IS NULL;
SET @bfd_c11 = IFNULL(@bfd_c11, 10048011);
SET @bfd_c12 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = @bfd_c11 AND `value2` = 533 AND `flags` = 1 AND `value3` = 2 AND `value4` = 1);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c12 IS NULL AND (@bfd_c11 >= 10048012));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048012, 80, @bfd_c11, 533, 2, 1, 1 FROM DUAL WHERE @bfd_c12 IS NULL;
SET @bfd_c12 = IFNULL(@bfd_c12, 10048012);
SET @bfd_c13 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c08 AND `value2` = @bfd_c12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c13 IS NULL AND (@bfd_c08 >= 10048013 OR @bfd_c12 >= 10048013));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048013, -1, @bfd_c08, @bfd_c12, 0, 0, 0 FROM DUAL WHERE @bfd_c13 IS NULL;
SET @bfd_c13 = IFNULL(@bfd_c13, 10048013);
SET @bfd_c14 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c13 AND `value2` = @bfd_c02 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c14 IS NULL AND (@bfd_c13 >= 10048014 OR @bfd_c02 >= 10048014));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048014, -1, @bfd_c13, @bfd_c02, 0, 0, 0 FROM DUAL WHERE @bfd_c14 IS NULL;
SET @bfd_c14 = IFNULL(@bfd_c14, 10048014);
SET @bfd_c15 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 11 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048015, 34, 11, 3, 0, 0, 0 FROM DUAL WHERE @bfd_c15 IS NULL;
SET @bfd_c15 = IFNULL(@bfd_c15, 10048015);
SET @bfd_c16 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c02 AND `value2` = @bfd_c15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c16 IS NULL AND (@bfd_c02 >= 10048016 OR @bfd_c15 >= 10048016));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048016, -1, @bfd_c02, @bfd_c15, 0, 0, 0 FROM DUAL WHERE @bfd_c16 IS NULL;
SET @bfd_c16 = IFNULL(@bfd_c16, 10048016);
SET @bfd_c17 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 12 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048017, 34, 12, 0, 0, 0, 0 FROM DUAL WHERE @bfd_c17 IS NULL;
SET @bfd_c17 = IFNULL(@bfd_c17, 10048017);
SET @bfd_c18 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048018, 43, 0, 0, 0, 0, 3 FROM DUAL WHERE @bfd_c18 IS NULL;
SET @bfd_c18 = IFNULL(@bfd_c18, 10048018);
SET @bfd_c19 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048019, 71, 0, 0, 0, 0, 2 FROM DUAL WHERE @bfd_c19 IS NULL;
SET @bfd_c19 = IFNULL(@bfd_c19, 10048019);
SET @bfd_c20 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048020, 71, 1, 0, 0, 0, 2 FROM DUAL WHERE @bfd_c20 IS NULL;
SET @bfd_c20 = IFNULL(@bfd_c20, 10048020);
SET @bfd_c21 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048021, 71, 2, 0, 0, 0, 2 FROM DUAL WHERE @bfd_c21 IS NULL;
SET @bfd_c21 = IFNULL(@bfd_c21, 10048021);
SET @bfd_c22 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048022, 71, 3, 0, 0, 0, 2 FROM DUAL WHERE @bfd_c22 IS NULL;
SET @bfd_c22 = IFNULL(@bfd_c22, 10048022);
SET @bfd_c23 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 49 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048023, 41, 49, 2, 0, 0, 2 FROM DUAL WHERE @bfd_c23 IS NULL;
SET @bfd_c23 = IFNULL(@bfd_c23, 10048023);
SET @bfd_c24 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 19 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048024, 41, 19, 2, 0, 0, 2 FROM DUAL WHERE @bfd_c24 IS NULL;
SET @bfd_c24 = IFNULL(@bfd_c24, 10048024);
SET @bfd_c25 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c23 AND `value2` = @bfd_c20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c25 IS NULL AND (@bfd_c23 >= 10048025 OR @bfd_c20 >= 10048025));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048025, -1, @bfd_c23, @bfd_c20, 0, 0, 0 FROM DUAL WHERE @bfd_c25 IS NULL;
SET @bfd_c25 = IFNULL(@bfd_c25, 10048025);
SET @bfd_c26 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c23 AND `value2` = @bfd_c21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c26 IS NULL AND (@bfd_c23 >= 10048026 OR @bfd_c21 >= 10048026));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048026, -1, @bfd_c23, @bfd_c21, 0, 0, 0 FROM DUAL WHERE @bfd_c26 IS NULL;
SET @bfd_c26 = IFNULL(@bfd_c26, 10048026);
SET @bfd_c27 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @bfd_c24 AND `value2` = @bfd_c22 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @bfd_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @bfd_c27 IS NULL AND (@bfd_c24 >= 10048027 OR @bfd_c22 >= 10048027));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048027, -1, @bfd_c24, @bfd_c22, 0, 0, 0 FROM DUAL WHERE @bfd_c27 IS NULL;
SET @bfd_c27 = IFNULL(@bfd_c27, 10048027);
SET @bfd_c28 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 51187 AND `value2` = -1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10048028, 1, 51187, -1, 0, 0, 3 FROM DUAL WHERE @bfd_c28 IS NULL;
SET @bfd_c28 = IFNULL(@bfd_c28, 10048028);

-- Velthelaxx the Defiler on EventAI: the idle beam without a cast (D1), back 1 s into an evade (D2), the fight
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 62530;
DELETE FROM `creature_ai_events` WHERE `creature_id` = 62530 OR `id` IN (483207, 483208, 483209, 483210, 1287601, 6253001, 6253002, 6253003, 6253004, 6253005, 6253006, 6253007, 6253008, 6253009, 6253010);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(6253001, 62530, @bfd_c19, 1, 0, 100, 129, 1000, 1000, 1000, 1000, 4800101, 0, 0, 'Velthelaxx the Defiler - idle: the beam on Woji, 1 s after a reset, again 1 s after it went off'),
(6253002, 62530, @bfd_c18, 38, 0, 100, 128, 0, 0, 0, 0, 4800101, 0, 0, 'Velthelaxx the Defiler - evade + 1 s (armed by 6253008): the beam, out of combat'),
(6253003, 62530, 0, 4, 0, 100, 0, 0, 0, 0, 0, 4800102, 0, 0, 'Velthelaxx the Defiler - aggro: beam off, aggro line (velt:59-64)'),
(6253004, 62530, @bfd_c25, 0, 0, 100, 129, 100, 100, 100, 100, 4800103, 0, 0, 'Velthelaxx the Defiler - below 50 %: the half-health line, once (velt:85-89)'),
(6253005, 62530, @bfd_c26, 0, 0, 100, 141, 100, 100, 100, 100, 4800104, 0, 0, 'Velthelaxx the Defiler - below 50 %: Howl of Terror, tried every update until it lands (velt:91-95)'),
(6253006, 62530, @bfd_c27, 0, 0, 100, 141, 100, 100, 100, 100, 4800105, 0, 0, 'Velthelaxx the Defiler - below 20 %: Enrage, tried every update until it lands (velt:98-104)'),
(6253007, 62530, 0, 0, 0, 100, 141, 1000, 1000, 16000, 19000, 4800106, 0, 0, 'Velthelaxx the Defiler - Mind Flay: 1 s, then 16-19 s after each cast that lands (velt:107-116)'),
(6253008, 62530, 0, 7, 0, 100, 0, 0, 0, 0, 0, 4800107, 0, 0, 'Velthelaxx the Defiler - evade: Reset (data 0-3), the beam in 1 s'),
(6253009, 62530, 0, 11, 0, 100, 1, 0, 0, 0, 0, 4800108, 0, 0, 'Velthelaxx the Defiler - spawned: Reset (data 0-3)'),
(6253010, 62530, 0, 6, 0, 100, 0, 0, 0, 0, 0, 4800109, 0, 0, 'Velthelaxx the Defiler - death: beam off, death line (velt:66-70)');
DELETE FROM `creature_ai_scripts` WHERE `id` IN (483207, 1287601, 4800101, 4800102, 4800103, 4800104, 4800105, 4800106, 4800107, 4800108, 4800109, 6253001, 6253002, 6253003, 6253004, 6253005, 6253006, 6253007);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4800101, 0, 0, 2, 20, 0, 1, 0, 2589822, 0, 9, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel object = Woji (no Woji: nothing)'),
(4800101, 0, 1, 2, 144, 51187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel spell = 51187'),
(4800101, 0, 2, 74, 51187, 0, 1, 0, 2589822, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c28, 'Velthelaxx the Defiler - 51187 on Woji, Velthelaxx its caster, if Woji has none'),
(4800101, 0, 3, 114, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 0 = 1: the beam is on'),
(4800102, 0, 0, 2, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel object cleared (low half)'),
(4800102, 0, 1, 2, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel object cleared (high half)'),
(4800102, 0, 2, 2, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel spell cleared'),
(4800102, 0, 3, 14, 51187, 0, 0, 0, 2589822, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - Woji''s 51187 off'),
(4800102, 0, 4, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 0 = 0: the beam is off'),
(4800102, 0, 5, 115, 6253002, 86400000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - the evade beam pushed off a day: a pull inside its second does not keep it for the next evade'),
(4800102, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6253001, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - The power of Elune shall be mine!'),
(4800103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6253002, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - Behold the power of Velthelaxx!'),
(4800103, 0, 1, 114, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 1 = 1: said'),
(4800104, 0, 0, 15, 5484, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - Howl of Terror at the victim; the rest only once it lands'),
(4800104, 0, 1, 114, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 2 = 1: Howl done'),
(4800105, 0, 0, 15, 8269, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - Enrage on himself; the rest only once it lands'),
(4800105, 0, 1, 114, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 3 = 1: Enrage done'),
(4800106, 0, 0, 15, 18807, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - Mind Flay at the victim'),
(4800107, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 0 = 0 (Reset)'),
(4800107, 0, 1, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 1 = 0 (Reset)'),
(4800107, 0, 2, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 2 = 0 (Reset)'),
(4800107, 0, 3, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 3 = 0 (Reset)'),
(4800107, 0, 4, 115, 6253002, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - the beam 1 s into the evade (Reset: m_idleChannelTimer = 1 s)'),
(4800108, 0, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 0 = 0 (Reset)'),
(4800108, 0, 1, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 1 = 0 (Reset)'),
(4800108, 0, 2, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 2 = 0 (Reset)'),
(4800108, 0, 3, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 3 = 0 (Reset)'),
(4800109, 0, 0, 2, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel object cleared (low half)'),
(4800109, 0, 1, 2, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel object cleared (high half)'),
(4800109, 0, 2, 2, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - channel spell cleared'),
(4800109, 0, 3, 14, 51187, 0, 0, 0, 2589822, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - Woji''s 51187 off'),
(4800109, 0, 4, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - data 0 = 0: the beam is off'),
(4800109, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6253003, 0, 0, 0, 0, 0, 0, 0, 0, 'Velthelaxx the Defiler - I serve in death?');

-- The shrine of Aku'mai: the fires, the waves walking home to Kelris (D3), the end polled (D6), the portal, the slots saved on DONE (D4) and one count (D5)
DELETE FROM `generic_scripts` WHERE `id` IN (483210, 483211, 483212, 483213, 483220, 4800101, 4800102, 4800103, 4800104, 4800105, 4800106, 4800107, 4800108);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4800101, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Fire of Aku''mai - lit (SetGoState ACTIVE)'),
(4800101, 0, 1, 4, 9, 16, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Fire of Aku''mai - No Interact'),
(4800101, 0, 2, 37, 11, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Fire of Aku''mai - slot 11 = 1: the shrine in progress'),
(4800101, 0, 3, 37, 13, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Fire of Aku''mai - slot 13 += 1: the fires lit (the C++ m_uiShrinesLit)'),
(4800101, 0, 4, 113, 4800102, 3000, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c04, 'Fire of Aku''mai - fire 1: wave 1 in 3 s (m_uiSpawnMobsTimer[0])'),
(4800101, 0, 5, 113, 4800103, 3000, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c05, 'Fire of Aku''mai - fire 2: wave 2 in 3 s (m_uiSpawnMobsTimer[1])'),
(4800101, 0, 6, 113, 4800104, 3000, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c06, 'Fire of Aku''mai - fire 3: wave 3 in 3 s (m_uiSpawnMobsTimer[2])'),
(4800101, 0, 7, 113, 4800105, 3000, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c07, 'Fire of Aku''mai - fire 4: wave 4 in 3 s (m_uiSpawnMobsTimer[3])'),
(4800101, 0, 8, 113, 4800107, 5000, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c07, 'Fire of Aku''mai - fire 4: the end checked in 5 s, then each second (m_uiCheckEventEnd; before the 4th fire IsWaveEventFinished is false)'),
(4800102, 0, 0, 10, 4825, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.949, -174.413, -25.87, 3.09, 0, 'Twilight Lord Kelris - wave 1: Aku''mai Snapjaw at 0'),
(4800102, 0, 1, 10, 4825, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.888, -164.238, -25.87, 3.09, 0, 'Twilight Lord Kelris - wave 1: Aku''mai Snapjaw at 1'),
(4800102, 0, 2, 10, 4825, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.859, -153.927, -25.88, 6.27, 0, 'Twilight Lord Kelris - wave 1: Aku''mai Snapjaw at 5'),
(4800102, 0, 3, 10, 4825, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.875, -164.089, -25.87, 6.27, 0, 'Twilight Lord Kelris - wave 1: Aku''mai Snapjaw at 4'),
(4800103, 0, 0, 10, 4978, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.888, -164.238, -25.87, 3.09, 0, 'Twilight Lord Kelris - wave 2: Aku''mai Servant at 1'),
(4800103, 0, 1, 10, 4978, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.875, -164.089, -25.87, 6.27, 0, 'Twilight Lord Kelris - wave 2: Aku''mai Servant at 4'),
(4800104, 0, 0, 10, 4815, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.949, -174.413, -25.87, 3.09, 0, 'Twilight Lord Kelris - wave 3: Murkshallow Snapclaw at 0'),
(4800104, 0, 1, 10, 4815, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.951, -153.911, -25.88, 3.09, 0, 'Twilight Lord Kelris - wave 3: Murkshallow Snapclaw at 2'),
(4800104, 0, 2, 10, 4815, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.782, -174.352, -25.87, 6.27, 0, 'Twilight Lord Kelris - wave 3: Murkshallow Snapclaw at 3'),
(4800104, 0, 3, 10, 4815, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.875, -164.089, -25.87, 6.27, 0, 'Twilight Lord Kelris - wave 3: Murkshallow Snapclaw at 4'),
(4800105, 0, 0, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.949, -176.913, -25.87, 3.09, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 0'),
(4800105, 0, 1, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.949, -174.413, -25.87, 3.09, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 0'),
(4800105, 0, 2, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.888, -164.238, -25.87, 3.09, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 1'),
(4800105, 0, 3, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -768.951, -153.911, -25.88, 3.09, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 2'),
(4800105, 0, 4, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.782, -174.352, -25.87, 6.27, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 3'),
(4800105, 0, 5, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.875, -164.089, -25.87, 6.27, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 4'),
(4800105, 0, 6, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.859, -156.427, -25.88, 6.27, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 5'),
(4800105, 0, 7, 10, 4977, 0, 0, 0, 27424, 0, 9, 18, 0, 4800106, -1, 7, -867.859, -153.927, -25.88, 6.27, 0, 'Twilight Lord Kelris - wave 4: Murkshallow Softshell at 5'),
(4800106, 0, 0, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackfathom wave - walks (SetWalk(true), D3)'),
(4800106, 0, 1, 15, 7741, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackfathom wave - Summoned Demon (visual)'),
(4800106, 0, 2, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -818.832, -155.576, -25.7923, 0, 0, 'Blackfathom wave - home = Kelris''s respawn point, o 0 (D3)'),
(4800106, 0, 3, 114, 0, 4832, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackfathom wave - data 0 = 4832: one of the shrine''s (m_lWaveMobsGUIDList)'),
(4800106, 0, 4, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Blackfathom wave - SetInCombatWithZone'),
(4800107, 0, 0, 87, 0, 0, 0, 0, 32682, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c14, 'Shrine of Aku''mai - no wave mob alive, the portal opened by a script this session: shut (ResetDoorOrButton)'),
(4800107, 0, 1, 12, 32682, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c14, 'Shrine of Aku''mai - no wave mob alive, the portal open (OnObjectCreate after a load): shut (DoUseDoorOrButton toggles)'),
(4800107, 0, 2, 11, 32682, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c14, 'Shrine of Aku''mai - no wave mob alive, the portal shut: the Portal of Aku''mai opens (DoUseDoorOrButton)'),
(4800107, 0, 3, 37, 11, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c13, 'Shrine of Aku''mai - no wave mob alive: slot 11 = 3, the shrine done'),
(4800107, 0, 4, 113, 4800107, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c08, 'Shrine of Aku''mai - still in progress: again in 1 s');
DELETE FROM `gameobject_use_generic_script` WHERE `entry` IN (21118, 21119, 21120, 21121);
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(21118, 4800101, @bfd_c03, 2, 'Fire of Aku''mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)'),
(21119, 4800101, @bfd_c03, 2, 'Fire of Aku''mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)'),
(21120, 4800101, @bfd_c03, 2, 'Fire of Aku''mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)'),
(21121, 4800101, @bfd_c03, 2, 'Fire of Aku''mai: lit, a wave, once Kelris is done (go_fire_of_akumai OnUse returns true)');
DELETE FROM `gameobject_spawn_state` WHERE `guid` IN (32682, 32930, 32931, 32932, 32933);
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(32682, 0, @bfd_c16, 0, 0, 0, 0, 0, 'Portal of Aku''mai: open at spawn once the shrine and Kelris are done (OnObjectCreate)');
DELETE FROM `instance_data_slot` WHERE `map` = 48 AND `slot` IN (10, 11, 12, 13, 14);
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(48, 10, 17, 'Twilight Lord Kelris (TYPE_KELRIS)'),
(48, 11, 17, 'the shrine (TYPE_SHRINE)'),
(48, 12, 17, 'Baron Aquanis (TYPE_AQUANIS)'),
(48, 13, 4, 'fires lit (m_uiShrinesLit, not saved)');

-- Baron Aquanis: the Fathom Stone once, his death (OnCreatureDeath); his own AI as the world has it
UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 12876;
DELETE FROM `gameobject_scripts` WHERE `id` IN (32686, 32930, 32931, 32932, 32933);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(32686, 0, 0, 10, 12876, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 7, -782.21, -63.26, -42.43, 2.36, @bfd_c17, 'Fathom Stone - Baron Aquanis summoned'),
(32686, 0, 1, 37, 12, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @bfd_c17, 'Fathom Stone - slot 12 = 1: Aquanis in progress');
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4800108, 0, 0, 37, 12, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Baron Aquanis - dead: slot 12 = 3 (OnCreatureDeath)');
DELETE FROM `instance_hook_script` WHERE `map` = 48 AND `event` = 1 AND `entry` = 12876;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(48, 1, 12876, 4800108, 0, 'Baron Aquanis: dead -> slot 12 = 3 (OnCreatureDeath; the rows'' store only)');

-- The earlier rows' conditions (48003, 48009, 48008, 48007, 48005, 48004, 48002): deleted only while no row of d6_world's tables names them and none is one of ours (48002 and 48008 are written by other packages too)
DELETE FROM `conditions` WHERE `condition_entry` = 48003
  AND 48003 NOT IN (@bfd_c01, @bfd_c02, @bfd_c03, @bfd_c04, @bfd_c05, @bfd_c06, @bfd_c07, @bfd_c08, @bfd_c09, @bfd_c10, @bfd_c11, @bfd_c12, @bfd_c13, @bfd_c14, @bfd_c15, @bfd_c16, @bfd_c17, @bfd_c18, @bfd_c19, @bfd_c20, @bfd_c21, @bfd_c22, @bfd_c23, @bfd_c24, @bfd_c25, @bfd_c26, @bfd_c27, @bfd_c28)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 48003 OR (`command` = 32 AND `datalong` = 48003) OR (`command` IN (61, 63, 69) AND 48003 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48003) OR (`command` = 64 AND `datalong2` = 48003))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 48003)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 48003)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 48003 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 48003) OR (c.`type` = 80 AND c.`value1` = 48003));
DELETE FROM `conditions` WHERE `condition_entry` = 48009
  AND 48009 NOT IN (@bfd_c01, @bfd_c02, @bfd_c03, @bfd_c04, @bfd_c05, @bfd_c06, @bfd_c07, @bfd_c08, @bfd_c09, @bfd_c10, @bfd_c11, @bfd_c12, @bfd_c13, @bfd_c14, @bfd_c15, @bfd_c16, @bfd_c17, @bfd_c18, @bfd_c19, @bfd_c20, @bfd_c21, @bfd_c22, @bfd_c23, @bfd_c24, @bfd_c25, @bfd_c26, @bfd_c27, @bfd_c28)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 48009 OR (`command` = 32 AND `datalong` = 48009) OR (`command` IN (61, 63, 69) AND 48009 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48009) OR (`command` = 64 AND `datalong2` = 48009))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 48009)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 48009)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 48009 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 48009) OR (c.`type` = 80 AND c.`value1` = 48009));
DELETE FROM `conditions` WHERE `condition_entry` = 48008
  AND 48008 NOT IN (@bfd_c01, @bfd_c02, @bfd_c03, @bfd_c04, @bfd_c05, @bfd_c06, @bfd_c07, @bfd_c08, @bfd_c09, @bfd_c10, @bfd_c11, @bfd_c12, @bfd_c13, @bfd_c14, @bfd_c15, @bfd_c16, @bfd_c17, @bfd_c18, @bfd_c19, @bfd_c20, @bfd_c21, @bfd_c22, @bfd_c23, @bfd_c24, @bfd_c25, @bfd_c26, @bfd_c27, @bfd_c28)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 48008 OR (`command` = 32 AND `datalong` = 48008) OR (`command` IN (61, 63, 69) AND 48008 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48008) OR (`command` = 64 AND `datalong2` = 48008))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 48008)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 48008)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 48008 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 48008) OR (c.`type` = 80 AND c.`value1` = 48008));
DELETE FROM `conditions` WHERE `condition_entry` = 48007
  AND 48007 NOT IN (@bfd_c01, @bfd_c02, @bfd_c03, @bfd_c04, @bfd_c05, @bfd_c06, @bfd_c07, @bfd_c08, @bfd_c09, @bfd_c10, @bfd_c11, @bfd_c12, @bfd_c13, @bfd_c14, @bfd_c15, @bfd_c16, @bfd_c17, @bfd_c18, @bfd_c19, @bfd_c20, @bfd_c21, @bfd_c22, @bfd_c23, @bfd_c24, @bfd_c25, @bfd_c26, @bfd_c27, @bfd_c28)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 48007 OR (`command` = 32 AND `datalong` = 48007) OR (`command` IN (61, 63, 69) AND 48007 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48007) OR (`command` = 64 AND `datalong2` = 48007))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 48007)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 48007)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 48007 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 48007) OR (c.`type` = 80 AND c.`value1` = 48007));
DELETE FROM `conditions` WHERE `condition_entry` = 48005
  AND 48005 NOT IN (@bfd_c01, @bfd_c02, @bfd_c03, @bfd_c04, @bfd_c05, @bfd_c06, @bfd_c07, @bfd_c08, @bfd_c09, @bfd_c10, @bfd_c11, @bfd_c12, @bfd_c13, @bfd_c14, @bfd_c15, @bfd_c16, @bfd_c17, @bfd_c18, @bfd_c19, @bfd_c20, @bfd_c21, @bfd_c22, @bfd_c23, @bfd_c24, @bfd_c25, @bfd_c26, @bfd_c27, @bfd_c28)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 48005 OR (`command` = 32 AND `datalong` = 48005) OR (`command` IN (61, 63, 69) AND 48005 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48005) OR (`command` = 64 AND `datalong2` = 48005))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 48005)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 48005)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 48005 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 48005) OR (c.`type` = 80 AND c.`value1` = 48005));
DELETE FROM `conditions` WHERE `condition_entry` = 48004
  AND 48004 NOT IN (@bfd_c01, @bfd_c02, @bfd_c03, @bfd_c04, @bfd_c05, @bfd_c06, @bfd_c07, @bfd_c08, @bfd_c09, @bfd_c10, @bfd_c11, @bfd_c12, @bfd_c13, @bfd_c14, @bfd_c15, @bfd_c16, @bfd_c17, @bfd_c18, @bfd_c19, @bfd_c20, @bfd_c21, @bfd_c22, @bfd_c23, @bfd_c24, @bfd_c25, @bfd_c26, @bfd_c27, @bfd_c28)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 48004 OR (`command` = 32 AND `datalong` = 48004) OR (`command` IN (61, 63, 69) AND 48004 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48004) OR (`command` = 64 AND `datalong2` = 48004))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 48004)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 48004)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 48004 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 48004) OR (c.`type` = 80 AND c.`value1` = 48004));
DELETE FROM `conditions` WHERE `condition_entry` = 48002
  AND 48002 NOT IN (@bfd_c01, @bfd_c02, @bfd_c03, @bfd_c04, @bfd_c05, @bfd_c06, @bfd_c07, @bfd_c08, @bfd_c09, @bfd_c10, @bfd_c11, @bfd_c12, @bfd_c13, @bfd_c14, @bfd_c15, @bfd_c16, @bfd_c17, @bfd_c18, @bfd_c19, @bfd_c20, @bfd_c21, @bfd_c22, @bfd_c23, @bfd_c24, @bfd_c25, @bfd_c26, @bfd_c27, @bfd_c28)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 48002 OR (`command` = 32 AND `datalong` = 48002) OR (`command` IN (61, 63, 69) AND 48002 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 48002) OR (`command` = 64 AND `datalong2` = 48002))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 48002)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 48002)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 48002 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 48002) OR (c.`type` = 80 AND c.`value1` = 48002));
