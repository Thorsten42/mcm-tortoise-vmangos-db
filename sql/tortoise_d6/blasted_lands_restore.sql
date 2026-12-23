-- Puts back what blasted_lands_as_rows.sql changed: the servants' events and scripts xx02 as the base holds them, xx04,
-- xx05, xx06 and the condition 766810 and the stones' use rows and scripts gone, the xx01 and xx03 floor back at 1
-- percent. The shared conditions 230121, 509001 and 2800026 stay (other rows sets write them too). Safe to run twice.
-- Restart the world server after it.

DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141812 AND `script_id` = 14181201 AND `condition_id` = 230121 AND `flags` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 14181201 AND `command` = 15 AND `datalong` = 12938;
DELETE FROM `creature_ai_events` WHERE `id` IN (766802, 766804, 766805, 766806) AND `creature_id` = 7668;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (766802, 766804, 766805) AND `command` IN (15, 32, 44, 48, 52);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(766802, 7668, 0, 8, 0, 100, 0, 12938, -1, 0, 0, 766802, 0, 0, 'Servant of Razelikh - Remove Invincible on Fel Curse Spellhit');
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(766802, 0, 0, 52, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Razelikh - Set Invincibility at 0%');
UPDATE `creature_ai_scripts` SET `datalong` = 1 WHERE `id` IN (766801, 766803) AND `command` = 52 AND `datalong` IN (0, 10) AND `datalong2` = 1;
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141857 AND `script_id` = 14185701 AND `condition_id` = 230121 AND `flags` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 14185701 AND `command` = 15 AND `datalong` = 12938;
DELETE FROM `creature_ai_events` WHERE `id` IN (766902, 766904, 766905, 766906) AND `creature_id` = 7669;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (766902, 766904, 766905) AND `command` IN (15, 32, 44, 48, 52);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(766902, 7669, 0, 8, 0, 100, 0, 12938, -1, 0, 0, 766902, 0, 0, 'Servant of Grol - Remove Invincible on Fel Curse Spellhit');
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(766902, 0, 0, 52, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Grol - Set Invincibility at 0%');
UPDATE `creature_ai_scripts` SET `datalong` = 1 WHERE `id` IN (766901, 766903) AND `command` = 52 AND `datalong` IN (0, 10) AND `datalong2` = 1;
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141858 AND `script_id` = 14185801 AND `condition_id` = 230121 AND `flags` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 14185801 AND `command` = 15 AND `datalong` = 12938;
DELETE FROM `creature_ai_events` WHERE `id` IN (767002, 767004, 767005, 767006) AND `creature_id` = 7670;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (767002, 767004, 767005) AND `command` IN (15, 32, 44, 48, 52);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(767002, 7670, 0, 8, 0, 100, 0, 12938, -1, 0, 0, 767002, 0, 0, 'Servant of Allistarj - Remove Invincible on Fel Curse Spellhit');
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(767002, 0, 0, 52, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Allistarj - Set Invincibility at 0%');
UPDATE `creature_ai_scripts` SET `datalong` = 1 WHERE `id` IN (767001, 767003) AND `command` = 52 AND `datalong` IN (0, 10) AND `datalong2` = 1;
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141859 AND `script_id` = 14185901 AND `condition_id` = 230121 AND `flags` = 0;
DELETE FROM `generic_scripts` WHERE `id` = 14185901 AND `command` = 15 AND `datalong` = 12938;
DELETE FROM `creature_ai_events` WHERE `id` IN (767102, 767104, 767105, 767106) AND `creature_id` = 7671;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (767102, 767104, 767105) AND `command` IN (15, 32, 44, 48, 52);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(767102, 7671, 0, 8, 0, 100, 0, 12938, -1, 0, 0, 767102, 0, 0, 'Servant of Sevine - Remove Invincible on Fel Curse Spellhit');
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(767102, 0, 0, 52, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Sevine - Set Invincibility at 0%');
UPDATE `creature_ai_scripts` SET `datalong` = 1 WHERE `id` IN (767101, 767103) AND `command` = 52 AND `datalong` IN (0, 10) AND `datalong2` = 1;
DELETE FROM `conditions` WHERE `condition_entry` = 766810 AND `type` = 1 AND `value1` = 10794;
