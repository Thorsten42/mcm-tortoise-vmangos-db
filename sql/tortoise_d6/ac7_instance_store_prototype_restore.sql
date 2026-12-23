-- Undoes ac7_instance_store_prototype.sql.
-- On a lab world (t1_*) only: the conditions' guard reads tier 2's own tables, which d6_world and tw_world have not (error 1146 there).
DELETE FROM `creature_ai_scripts` WHERE `id` = 6313003 AND `command` = 37;
DELETE FROM `creature_ai_events` WHERE `id` = 3651904;
DELETE FROM `creature_ai_scripts` WHERE `id` = 3651904;
-- The conditions go only once nothing names them: a migration that writes them too is then not applied either.
