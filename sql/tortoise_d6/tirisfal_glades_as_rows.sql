-- 2026-11-09: the Tirisfal Glades mausoleum (quest 1819, Ulag the Cleaver) as rows. A person applies it into the world database.
-- tirisfal_glades_restore.sql takes it out again.
--
-- The C++ keeps its script names (go_mausoleum_trigger, go_mausoleum_door). Every row here is behind condition 230121, the
-- used object has no loaded script: with mod-zone-tirisfal-glades on, the names find the module, the rows start nothing
-- and the use goes on to the C++ hook. Off, the rows do what the hooks did.
--
-- The trigger (tirisfal_glades.cpp:67-80): a user on quest 1819, incomplete, with the door within 30 yd. The trigger
-- goes active, the door loses its interact-condition flag, and the use ends there (the hook returned true).
-- The door (tirisfal_glades.cpp:49-65): a user on quest 1819, incomplete, with the trigger within 30 yd. The trigger is
-- ready again, and Ulag the Cleaver comes at the tomb for 5 minutes unless one lives within 100 yd of the user. The door
-- then opens as any door (the hook returned false).
-- Differences: the steps run at the next map update, not inside the use, and before the core's immunity and mount checks.
--
-- Ids: conditions 10459301-10459305, generic_scripts 10459301 and 10459302. 230121 is shared with other as_rows files.
-- Conditions are found by their unique key first, so a row already there under another id is used, not doubled.
-- Load: run into the world database, then restart the world server (read at start).

-- `conditions`
-- 230121: the used object has no loaded script (SCRIPT_LOADED, swapped and reversed)
SET @tg_loaded = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 230121, 62, 0, 0, 0, 0, 3 FROM DUAL WHERE @tg_loaded IS NULL;
SET @tg_loaded = IFNULL(@tg_loaded, 230121);
-- 10459301: the user has quest 1819 taken and incomplete
SET @tg_quest = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 1819 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10459301, 9, 1819, 1, 0, 0, 0 FROM DUAL WHERE @tg_quest IS NULL;
SET @tg_quest = IFNULL(@tg_quest, 10459301);
-- 10459302: the mausoleum door within 30 yd of the user
SET @tg_door_near = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 21 AND `value1` = 176594 AND `value2` = 30 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10459302, 21, 176594, 30, 0, 0, 0 FROM DUAL WHERE @tg_door_near IS NULL;
SET @tg_door_near = IFNULL(@tg_door_near, 10459302);
-- 10459303: the Mausoleum Trigger within 30 yd of the user
SET @tg_trigger_near = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 21 AND `value1` = 104593 AND `value2` = 30 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10459303, 21, 104593, 30, 0, 0, 0 FROM DUAL WHERE @tg_trigger_near IS NULL;
SET @tg_trigger_near = IFNULL(@tg_trigger_near, 10459303);
-- 10459304: use of the trigger: no script, quest, door near
SET @tg_on_trigger = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @tg_loaded AND `value2` = @tg_quest AND `flags` = 0 AND `value3` = @tg_door_near AND `value4` = 0);
SET @tg_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @tg_on_trigger IS NULL AND (@tg_loaded >= 10459304 OR @tg_quest >= 10459304 OR @tg_door_near >= 10459304));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10459304, -1, @tg_loaded, @tg_quest, @tg_door_near, 0, 0 FROM DUAL WHERE @tg_on_trigger IS NULL;
SET @tg_on_trigger = IFNULL(@tg_on_trigger, 10459304);
-- 10459305: use of the door: no script, quest, trigger near
SET @tg_on_door = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @tg_loaded AND `value2` = @tg_quest AND `flags` = 0 AND `value3` = @tg_trigger_near AND `value4` = 0);
SET @tg_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @tg_on_door IS NULL AND (@tg_loaded >= 10459305 OR @tg_quest >= 10459305 OR @tg_trigger_near >= 10459305));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10459305, -1, @tg_loaded, @tg_quest, @tg_trigger_near, 0, 0 FROM DUAL WHERE @tg_on_door IS NULL;
SET @tg_on_door = IFNULL(@tg_on_door, 10459305);

-- `gameobject_use_generic_script`
-- The conditions, as the conditions part wrote them. If one is missing the run stops here.
SET @tg_loaded = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0);
SET @tg_quest = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 1819 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @tg_door_near = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 21 AND `value1` = 176594 AND `value2` = 30 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @tg_on_trigger = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @tg_loaded AND `value2` = @tg_quest AND `flags` = 0 AND `value3` = @tg_door_near AND `value4` = 0);
SET @tg_trigger_near = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 21 AND `value1` = 104593 AND `value2` = 30 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @tg_on_door = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @tg_loaded AND `value2` = @tg_quest AND `flags` = 0 AND `value3` = @tg_trigger_near AND `value4` = 0);
SET @tg_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE (@tg_loaded + @tg_quest + @tg_door_near + @tg_on_trigger + @tg_trigger_near + @tg_on_door) IS NULL);
-- A first version of this update named script 17659401 for the door, beyond generic_scripts.id. Point such a row at the new id.
UPDATE `gameobject_use_generic_script` SET `script_id` = 10459302 WHERE `entry` = 176594 AND `script_id` = 17659401 AND `flags` = 0;
INSERT INTO `gameobject_use_generic_script` (`entry`, `script_id`, `condition_id`, `flags`, `comment`)
  SELECT 104593, 10459301, @tg_on_trigger, 2, 'Mausoleum Trigger: on quest 1819 with the door near, the trigger goes active and the door loses its interact condition, the use ends there' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `entry` = 104593);
INSERT INTO `gameobject_use_generic_script` (`entry`, `script_id`, `condition_id`, `flags`, `comment`)
  SELECT 176594, 10459302, @tg_on_door, 0, 'Mausoleum door: on quest 1819 with the trigger near, the trigger is reset and Ulag comes if none lives, the door still opens' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `entry` = 176594);

-- `generic_scripts`
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
  SELECT 10459301, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mausoleum Trigger - goes active' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 10459301 AND `priority` = 0);
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
  SELECT 10459301, 0, 1, 4, 9, 4, 2, 0, 176594, 30, 11, 258, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mausoleum Trigger - the door near the user loses its interact condition' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 10459301 AND `priority` = 1);
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
  SELECT 10459302, 0, 0, 80, 1, 0, 0, 0, 104593, 30, 11, 256, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mausoleum door - the trigger near the user is ready again' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 10459302 AND `priority` = 0);
INSERT INTO `generic_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
  SELECT 10459302, 0, 1, 10, 6390, 300000, 1, 100, 0, 0, 0, 1, 4, 0, -1, 1, 2390.26, 336.47, 40.01, 2.26, 0, 'Mausoleum door - Ulag the Cleaver comes unless one lives within 100 yd of the user' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `id` = 10459302 AND `priority` = 1);
