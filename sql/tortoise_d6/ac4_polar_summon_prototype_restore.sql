-- Undoes ac4_polar_summon_prototype.sql: the residues back at contact distance (x = y = z = 0).
-- WH1 R1 (2026-11-09): guarded, only a polar residue (type 1, or 5 after ac4_positions_whole.sql) goes back --
-- the residues at OFFSET_SOURCE 4 (windhorn_storm_guardian_as_rows.sql since WH1 R1) stay.
UPDATE `creature_ai_scripts` SET `dataint` = 2, `x` = 0, `y` = 0, `z` = 0
WHERE `id` IN (6286501, 6286502, 6286503) AND `command` = 10 AND ((`dataint` >> 16) & 0xFF) IN (1, 5);
