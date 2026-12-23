-- Undoes ac8_areatrigger_script_prototype.sql. The table stays, empty: the prototype's core reads it
-- at start and would log a missing one as an error.
-- On a lab world (t1_*) only: the conditions' guard reads tier 2's own tables, which d6_world and tw_world have not (error 1146 there).
DELETE FROM `areatrigger_generic_script` WHERE `trigger_id` = 3746;
DELETE FROM `generic_scripts` WHERE `id` = 3746;
-- The conditions go only once nothing names them: a migration that writes them too is then not applied either.
