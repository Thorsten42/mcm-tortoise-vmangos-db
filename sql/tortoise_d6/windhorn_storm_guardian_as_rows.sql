-- Windhorn Canyon (map 820), the Storm Guardian: its C++ as rows -- EPIC10 tier 1, the port notes
-- Written by the trt repo's scripts/tier1_rows.py from t1_world; windhorn_storm_guardian_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-windhorn-canyon is the switch (AM1, the port notes), read
-- once as the world starts (src/mod_windhorn_canyon_loader.cpp:16): mod-windhorn-canyon.Enable = 1, the
-- default, registers the scripts and the C++ runs -- a script found by name comes first. 0 registers
-- none: the names find no script and the creatures run these rows (their ai_name). The world log says
-- which. Not `module unload`: the worlds pick the mode at start (the d6 core had no such command, B278 cut 25).
--
-- The Storm Guardian summons three Storm Residues as it dies, as npc_windhorn_storm_guardian does
-- (windhorn_canyon.cpp:100-115): 1.5 yd from the corpse in world axes -- (+1.5, 0), (-0.75, +1.3),
-- (-0.75, -1.3) -- at its z and facing, active, gone after 5 min or dead. TEMP_SUMMON position type
-- OFFSET_SOURCE 4 (dataint 262146 = ACTIVE 2 | 4 << 16, ScriptMgr.h eScriptPosition): x, y the
-- C++'s offsets added to the summoner's, z 0, o 0 its facing (WH1 R1). This replaces AC4's polar
-- form (ac4_polar_summon_prototype.sql, ac4_positions_whole.sql: 1.5 yd at angle o from the facing).
-- They attack the killer, as the C++ does: its random attacker never exists, the threat list is gone
-- before JustDied (WH1 D2, Unit.cpp:1418, :1429). Apply after windhorn_canyon_as_rows.sql.
-- Load: restart the world server (or .reload creature_template 62865, .reload creature_ai_events,
-- then `ai reinit 62865` on the console).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 62865;

DELETE FROM `creature_ai_events` WHERE `id` IN (6286501, 6286502, 6286503);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(6286501, 62865, 0, 6, 0, 100, 0, 0, 0, 0, 0, 6286501, 0, 0, 'Storm Guardian - death: a Storm Residue, 0 deg'),
(6286502, 62865, 0, 6, 0, 100, 0, 0, 0, 0, 0, 6286502, 0, 0, 'Storm Guardian - death: a Storm Residue, 120 deg'),
(6286503, 62865, 0, 6, 0, 100, 0, 0, 0, 0, 0, 6286503, 0, 0, 'Storm Guardian - death: a Storm Residue, 240 deg');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (6286501, 6286502, 6286503);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6286501, 0, 0, 10, 62866, 300000, 0, 0, 0, 0, 0, 0, 262146, 0, 0, 1, 1.5, 0, 0, 0, 0, 'Storm Guardian - a Storm Residue, 1.5 yd at 0 deg in world axes (+1.5, 0)'),
(6286502, 0, 0, 10, 62866, 300000, 0, 0, 0, 0, 0, 0, 262146, 0, 0, 1, -0.75, 1.3, 0, 0, 0, 'Storm Guardian - a Storm Residue, 1.5 yd at 120 deg in world axes (-0.75, +1.3)'),
(6286503, 0, 0, 10, 62866, 300000, 0, 0, 0, 0, 0, 0, 262146, 0, 0, 1, -0.75, -1.3, 0, 0, 0, 'Storm Guardian - a Storm Residue, 1.5 yd at 240 deg in world axes (-0.75, -1.3)');

