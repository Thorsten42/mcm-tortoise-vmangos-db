-- 2026-11-09: takes the Tirisfal Glades mausoleum rows out again. Deletes exactly the rows they added, every value named.
-- The shared condition 230121 stays (other as_rows files use it). Every world that took them, then restart the world
-- server. Safe to run twice.
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 104593 AND `script_id` = 10459301 AND `flags` = 2;
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 176594 AND `script_id` = 10459302 AND `flags` = 0;
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 176594 AND `script_id` = 17659401 AND `flags` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 10459301 AND `delay` = 0 AND `priority` = 0 AND `command` = 80 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `condition_id` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 10459301 AND `delay` = 0 AND `priority` = 1 AND `command` = 4 AND `datalong` = 9 AND `datalong2` = 4 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 176594 AND `target_param2` = 30 AND `target_type` = 11 AND `data_flags` = 258 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `condition_id` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 10459302 AND `delay` = 0 AND `priority` = 0 AND `command` = 80 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 104593 AND `target_param2` = 30 AND `target_type` = 11 AND `data_flags` = 256 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `condition_id` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 10459302 AND `delay` = 0 AND `priority` = 1 AND `command` = 10 AND `datalong` = 6390 AND `datalong2` = 300000 AND `datalong3` = 1 AND `datalong4` = 100 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1 AND `dataint` = 4 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 1 AND `condition_id` = 0;
DELETE FROM `conditions` WHERE `condition_entry` = 10459305 AND `type` = -1 AND `flags` = 0 AND `value4` = 0
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 10459305);
DELETE FROM `conditions` WHERE `condition_entry` = 10459304 AND `type` = -1 AND `flags` = 0 AND `value4` = 0
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 10459304);
DELETE FROM `conditions` WHERE `condition_entry` = 10459303 AND `type` = 21 AND `flags` = 0 AND `value1` = 104593 AND `value2` = 30 AND `value3` = 0 AND `value4` = 0
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE c.`type` < 0 AND 10459303 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`));
DELETE FROM `conditions` WHERE `condition_entry` = 10459302 AND `type` = 21 AND `flags` = 0 AND `value1` = 176594 AND `value2` = 30 AND `value3` = 0 AND `value4` = 0
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE c.`type` < 0 AND 10459302 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`));
DELETE FROM `conditions` WHERE `condition_entry` = 10459301 AND `type` = 9 AND `flags` = 0 AND `value1` = 1819 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE c.`type` < 0 AND 10459301 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`));
