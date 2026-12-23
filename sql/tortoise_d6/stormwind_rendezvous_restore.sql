-- Puts back what stormwind_rendezvous_as_rows.sql changed: undo/rv_rows_undo.sql (the undo of the package),
-- with the start script of The Great Masquerade under the quest id 6403 and Windsor's ride on a straight line
-- as update/20261118980000_world.sql leaves them, and the four map event steps as update/20261119000000_world.sql
-- leaves them (the update's statements first, for a world in the 970000 or 980000 state). The scripted_areatrigger
-- row 2786 of at_stormwind_gates stays deleted: no module registers the name, on a C++ world either.
UPDATE `creature_ai_scripts` SET `data_flags` = 2
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 4 AND `command` = 63
AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard saluted (once)';
UPDATE `creature_ai_scripts` SET `data_flags` = 2
WHERE `id` = 5503006 AND `delay` = 0 AND `priority` = 4 AND `command` = 63
AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard saluted (once)';
UPDATE `generic_scripts` SET `data_flags` = 530
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 45 AND `command` = 63
AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar joins the escort (his evade and death answer it)';
UPDATE `generic_scripts` SET `data_flags` = 2
WHERE `id` = 5503050 AND `delay` = 0 AND `priority` = 1 AND `command` = 64
AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar leaves the escort';
UPDATE `quest_start_scripts` SET `id` = 6403
WHERE `id` = 5503003
AND EXISTS (SELECT 1 FROM `quest_template` WHERE `entry` = 6403 AND `StartScript` = 5503003)
AND 9 = (SELECT COUNT(*) FROM (SELECT DISTINCT `id`, `priority` FROM `quest_start_scripts` WHERE `id` = 5503003) `n`)
AND 9 = (SELECT COUNT(*) FROM (SELECT DISTINCT `id`, `priority` FROM `quest_start_scripts` WHERE `id` = 5503003 AND `comments` LIKE 'Windsor masquerade - %') `n`)
AND 0 = (SELECT COUNT(*) FROM (SELECT DISTINCT `id`, `priority` FROM `quest_start_scripts` WHERE `id` = 6403) `n`);
UPDATE `quest_template` SET `StartScript` = 6403
WHERE `entry` = 6403 AND `StartScript` = 5503003
AND 9 = (SELECT COUNT(*) FROM (SELECT DISTINCT `id`, `priority` FROM `quest_start_scripts` WHERE `id` = 6403) `n`)
AND 9 = (SELECT COUNT(*) FROM (SELECT DISTINCT `id`, `priority` FROM `quest_start_scripts` WHERE `id` = 6403 AND `comments` LIKE 'Windsor masquerade - %') `n`)
AND 0 = (SELECT COUNT(*) FROM (SELECT DISTINCT `id`, `priority` FROM `quest_start_scripts` WHERE `id` = 5503003) `n`);
UPDATE `generic_scripts` SET `datalong3` = 0, `comments` = 'Windsor - ride to the meeting point (straight line), then the arrival'
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 6 AND `command` = 3 AND `datalong3` = 1 AND `datalong4` = 10
AND `comments` = 'Windsor - ride to the meeting point (pathfinding), then the arrival';
-- 2026-11-21 Stormwind Rendezvous, undo of the rows of mod-event-stormwind-rendezvous: the start script of The Great
-- Masquerade, the gossip menus of Rowe and Windsor and the ai_name of Windsor back (each only where the row is the
-- one the rows set), the steps, events, menus and options deleted by their full values, then the pages of Rowe (only
-- where no menu names them) and each condition by its id and values, only once nothing names it. Every world that
-- took the update; restart the world server after it. Safe to run twice.
UPDATE `quest_template` SET `StartScript` = 0
WHERE `entry` = 6403 AND `StartScript` = 6403;
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 17804 AND `display_id1` = 17250 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Squire Rowe' AND `subname` = '' AND `gossip_menu_id` = 5503001 AND `level_min` = 52 AND `level_max` = 52 AND `health_min` = 3390 AND `health_max` = 3390 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 2669 AND `faction` = 12 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 376.2) < 0.01 AND ABS(`dmg_max` - 457.6) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 234 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 36864 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 268.5914) < 0.01 AND ABS(`ranged_dmg_max` - 374.44) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = '' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 524298 AND `phase_quest_id` = 0 AND `script_name` = 'npc_squire_rowe';
UPDATE `creature_template` SET `ai_name` = '', `gossip_menu_id` = 0
WHERE `entry` = 12580 AND `display_id1` = 9052 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Reginald Windsor' AND `subname` = '' AND `gossip_menu_id` = 5503002 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 9993 AND `health_max` = 9993 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 4391 AND `faction` = 534 AND `npc_flags` = 2 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.38571) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 1 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 571) < 0.01 AND ABS(`dmg_max` - 737) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 220.81) < 0.01 AND ABS(`ranged_dmg_max` - 320.77) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 4 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 15 AND `nature_res` = 15 AND `frost_res` = 15 AND `shadow_res` = 15 AND `arcane_res` = 15 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 12580 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 1572866 AND `phase_quest_id` = 0 AND `script_name` = 'npc_reginald_windsor';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5500201) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - stop where the module answers';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 0 AND `priority` = 2 AND `command` = 107 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - remember the player who took the quest';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 0 AND `priority` = 3 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 2 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - quest giver flag off';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - the escort runs';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 0 AND `priority` = 5 AND `command` = 62 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - no escort left from before';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 1 AND `priority` = 6 AND `command` = 61 AND `datalong` = 5503001 AND `datalong2` = 5400 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - the escort, its target the player, 1.5 h at most';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 1 AND `priority` = 7 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 5503007 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - cancel the desp 5 script for the 20 min one';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 1 AND `priority` = 8 AND `command` = 39 AND `datalong` = 5503008 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - start the 20 min despawn';
DELETE FROM `quest_start_scripts`
WHERE `id` = 6403 AND `delay` = 1 AND `priority` = 9 AND `command` = 39 AND `datalong` = 5503011 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor masquerade - start the gate scene';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503059) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503066) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503069) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - only with 6402 complete and Rowe idle';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - the signal runs';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 3 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - gossip flag off';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 4 AND `command` = 25 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - run';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503001 AND `delay` = 2000 AND `priority` = 5 AND `command` = 108 AND `datalong` = 1 AND `datalong2` = 110 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - run rate 1.1';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503001 AND `delay` = 2000 AND `priority` = 6 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 10 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 1 AND `dataint2` = 5503001 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9058.07) < 0.01 AND ABS(`y` - 441.32) < 0.01 AND ABS(`z` - 93.06) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - run to the first point, then on';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503071) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor word - only while he waits for the word';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 2 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 8208 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor word - Windsor says 8208';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 3 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor word - no npc flags';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 4 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503009 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor word - cancel the desp 10 script for the 30 min one';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 5 AND `command` = 39 AND `datalong` = 5503010 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor word - start the 30 min despawn';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor word - the word is given';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 7 AND `command` = 39 AND `datalong` = 5503042 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor word - start the walk on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 10 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 2 AND `dataint2` = 5503002 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9084.88) < 0.01 AND ABS(`y` - 419.23) < 0.01 AND ABS(`z` - 92.42) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - on to the flare point';
DELETE FROM `generic_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 1 AND `command` = 1 AND `datalong` = 16 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - kneel';
DELETE FROM `generic_scripts`
WHERE `id` = 5503002 AND `delay` = 5000 AND `priority` = 2 AND `command` = 76 AND `datalong` = 181987 AND `datalong2` = 10 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9095.839844) < 0.01 AND ABS(`y` - 411.178986) < 0.01 AND ABS(`z` - 92.244499) < 0.01 AND ABS(`o` - 2.30383) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - the Flare of Justice for 10 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503002 AND `delay` = 5000 AND `priority` = 3 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 3 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9058.07) < 0.01 AND ABS(`y` - 441.32) < 0.01 AND ABS(`z` - 93.06) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - back to the first point';
DELETE FROM `generic_scripts`
WHERE `id` = 5503002 AND `delay` = 6500 AND `priority` = 4 AND `command` = 10 AND `datalong` = 12580 AND `datalong2` = 5400000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 2 AND `dataint2` = 5503004 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - -9148.4) < 0.01 AND ABS(`y` - 371.32) < 0.01 AND ABS(`z` - 91) < 0.01 AND ABS(`o` - 0.7) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - Windsor at the gate road, active, for 1.5 h';
DELETE FROM `generic_scripts`
WHERE `id` = 5503002 AND `delay` = 6500 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - Windsor is up';
DELETE FROM `generic_scripts`
WHERE `id` = 5503002 AND `delay` = 6500 AND `priority` = 6 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 10 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 4 AND `dataint2` = 5503003 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9041.34) < 0.01 AND ABS(`y` - 432.94) < 0.01 AND ABS(`z` - 93.2962) < 0.01 AND ABS(`o` - 2.22516) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - home to his spawn point';
DELETE FROM `generic_scripts`
WHERE `id` = 5503003 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503064) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - home while Windsor is up only';
DELETE FROM `generic_scripts`
WHERE `id` = 5503003 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - gossip flag on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503003 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 14389 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rowe signal - says 14389';
DELETE FROM `generic_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 1 AND `command` = 107 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - remember the player who signalled';
DELETE FROM `generic_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 2 AND `command` = 24 AND `datalong` = 2410 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - mount';
DELETE FROM `generic_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 3 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 2 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - quest giver flag off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 4 AND `command` = 25 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - run';
DELETE FROM `generic_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 5 AND `command` = 108 AND `datalong` = 1 AND `datalong2` = 100 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - run rate 1.0';
DELETE FROM `generic_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 6 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 10 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 1 AND `dataint2` = 5503005 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9050.40625) < 0.01 AND ABS(`y` - 443.974792) < 0.01 AND ABS(`z` - 93.056458) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - ride to the meeting point (straight line), then the arrival';
DELETE FROM `generic_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 7 AND `command` = 39 AND `datalong` = 5503007 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - start the 5 min despawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 1 AND `command` = 24 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - dismount';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 20000 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - Dismiss Horse 20000 on himself';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 3 AND `command` = 25 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12581 AND `target_param2` = 10 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - Mercutio runs (if within 10 yd)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 4 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12581 AND `target_param2` = 10 AND `target_type` = 8 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - face Mercutio (if within 10 yd)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 2000 AND `priority` = 5 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12581 AND `target_param2` = 10 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 8091 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - says 8091 (Mercutio within 10 yd)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 2000 AND `priority` = 6 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 10 AND `target_param1` = 12581 AND `target_param2` = 10 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 2 AND `dataint2` = 5503006 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9148.395508) < 0.01 AND ABS(`y` - 371.322174) < 0.01 AND ABS(`z` - 90.543655) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - Mercutio rides off, then despawns';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 7000 AND `priority` = 7 AND `command` = 25 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - walk';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 7000 AND `priority` = 8 AND `command` = 108 AND `datalong` = 0 AND `datalong2` = 100 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - walk rate 1.0';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 7000 AND `priority` = 9 AND `command` = 1 AND `datalong` = 66 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 17804 AND `target_param2` = 50 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor arrival - Rowe salutes (if within 50 yd)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 9000 AND `priority` = 10 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503070) AND `comments` = 'Windsor arrival - face the player (before the quest)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 9000 AND `priority` = 11 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 2 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503070) AND `comments` = 'Windsor arrival - quest giver flag on (before the quest)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503005 AND `delay` = 9000 AND `priority` = 12 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 528 AND `dataint` = 8090 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503070) AND `comments` = 'Windsor arrival - says 8090 to the player (before the quest)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503006 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Mercutio - despawn at his end point';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 1 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Bolvar npc flags back to the template (if taken, after 5 min)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 2 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Katrana npc flags back to the template (if taken)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the flags no longer taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 4 AND `command` = 71 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503073) AND `comments` = 'Windsor despawn - Marcus back at his post (if he left it)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 5 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Marcus no longer away';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe idle again (the summoner)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 7 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe gossip flag on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 8 AND `command` = 62 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the escort ends';
DELETE FROM `generic_scripts`
WHERE `id` = 5503007 AND `delay` = 300000 AND `priority` = 9 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - despawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 1 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Bolvar npc flags back to the template (if taken, after 20 min)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 2 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Katrana npc flags back to the template (if taken)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the flags no longer taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 4 AND `command` = 71 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503073) AND `comments` = 'Windsor despawn - Marcus back at his post (if he left it)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 5 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Marcus no longer away';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe idle again (the summoner)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 7 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe gossip flag on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 8 AND `command` = 62 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the escort ends';
DELETE FROM `generic_scripts`
WHERE `id` = 5503008 AND `delay` = 1200000 AND `priority` = 9 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - despawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 1 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Bolvar npc flags back to the template (if taken, after 10 min)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 2 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Katrana npc flags back to the template (if taken)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the flags no longer taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 4 AND `command` = 71 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503073) AND `comments` = 'Windsor despawn - Marcus back at his post (if he left it)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 5 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Marcus no longer away';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe idle again (the summoner)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 7 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe gossip flag on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 8 AND `command` = 62 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the escort ends';
DELETE FROM `generic_scripts`
WHERE `id` = 5503009 AND `delay` = 600000 AND `priority` = 9 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - despawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 1 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Bolvar npc flags back to the template (if taken, after 30 min)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 2 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor despawn - Katrana npc flags back to the template (if taken)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the flags no longer taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 4 AND `command` = 71 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503073) AND `comments` = 'Windsor despawn - Marcus back at his post (if he left it)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 5 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Marcus no longer away';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe idle again (the summoner)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 7 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - Rowe gossip flag on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 8 AND `command` = 62 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - the escort ends';
DELETE FROM `generic_scripts`
WHERE `id` = 5503010 AND `delay` = 1800000 AND `priority` = 9 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor despawn - despawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 8107 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Windsor says 8107';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 5000 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0.659) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - face the gate';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 5000 AND `priority` = 3 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8109 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Windsor says 8109';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 4 AND `command` = 10 AND `datalong` = 68 AND `datalong2` = 240000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503012 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -8963.196289) < 0.01 AND ABS(`y` - 510.056549) < 0.01 AND ABS(`z` - 96.35524) < 0.01 AND ABS(`o` - 3.835189) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 1 for 240 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 5 AND `command` = 10 AND `datalong` = 68 AND `datalong2` = 240000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503013 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -8961.235352) < 0.01 AND ABS(`y` - 507.696808) < 0.01 AND ABS(`z` - 96.595337) < 0.01 AND ABS(`o` - 3.835189) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 2 for 240 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 6 AND `command` = 10 AND `datalong` = 68 AND `datalong2` = 240000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503014 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -8959.59668) < 0.01 AND ABS(`y` - 505.725403) < 0.01 AND ABS(`z` - 96.59549) < 0.01 AND ABS(`o` - 3.835189) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 3 for 240 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 7 AND `command` = 10 AND `datalong` = 68 AND `datalong2` = 240000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503015 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -8967.410156) < 0.01 AND ABS(`y` - 515.123535) < 0.01 AND ABS(`z` - 96.354881) < 0.01 AND ABS(`o` - 3.835189) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 4 for 240 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 8 AND `command` = 10 AND `datalong` = 68 AND `datalong2` = 240000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503016 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -8968.84082) < 0.01 AND ABS(`y` - 516.844482) < 0.01 AND ABS(`z` - 96.595253) < 0.01 AND ABS(`o` - 3.835189) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 5 for 240 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 9 AND `command` = 10 AND `datalong` = 68 AND `datalong2` = 240000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503017 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -8970.6875) < 0.01 AND ABS(`y` - 519.065796) < 0.01 AND ABS(`z` - 96.595245) < 0.01 AND ABS(`o` - 3.835189) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 6 for 240 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 10 AND `command` = 10 AND `datalong` = 1749 AND `datalong2` = 10000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503018 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -9075.6) < 0.01 AND ABS(`y` - 466.11) < 0.01 AND ABS(`z` - 120.383) < 0.01 AND ABS(`o` - 6.27) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - the unseen Katrana for 10 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 11 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8964.973633) < 0.01 AND ABS(`y` - 512.194519) < 0.01 AND ABS(`z` - 96.355247) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus walks out to the road';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 12 AND `command` = 24 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus dismounts';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 13 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus is away';
DELETE FROM `generic_scripts`
WHERE `id` = 5503011 AND `delay` = 10000 AND `priority` = 14 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503019 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8968.008789) < 0.01 AND ABS(`y` - 509.771759) < 0.01 AND ABS(`z` - 96.350754) < 0.01 AND ABS(`o` - 0.67946) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - walk to waypoint 1, then the gate talk';
DELETE FROM `generic_scripts`
WHERE `id` = 5503012 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - its number 1';
DELETE FROM `generic_scripts`
WHERE `id` = 5503012 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - gossip flag off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503012 AND `delay` = 0 AND `priority` = 3 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - it joins the escort, so it never salutes (the C++ holds it in the salute list)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503013 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - its number 2';
DELETE FROM `generic_scripts`
WHERE `id` = 5503013 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - gossip flag off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503013 AND `delay` = 0 AND `priority` = 3 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - it joins the escort, so it never salutes (the C++ holds it in the salute list)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503014 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - its number 3';
DELETE FROM `generic_scripts`
WHERE `id` = 5503014 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - gossip flag off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503014 AND `delay` = 0 AND `priority` = 3 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - it joins the escort, so it never salutes (the C++ holds it in the salute list)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503015 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - its number 4';
DELETE FROM `generic_scripts`
WHERE `id` = 5503015 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - gossip flag off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503015 AND `delay` = 0 AND `priority` = 3 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - it joins the escort, so it never salutes (the C++ holds it in the salute list)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503016 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - its number 5';
DELETE FROM `generic_scripts`
WHERE `id` = 5503016 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - gossip flag off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503016 AND `delay` = 0 AND `priority` = 3 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - it joins the escort, so it never salutes (the C++ holds it in the salute list)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503017 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - its number 6';
DELETE FROM `generic_scripts`
WHERE `id` = 5503017 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - gossip flag off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503017 AND `delay` = 0 AND `priority` = 3 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - it joins the escort, so it never salutes (the C++ holds it in the salute list)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503018 AND `delay` = 0 AND `priority` = 1 AND `command` = 23 AND `datalong` = 11686 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Katrana unseen - the unseen model';
DELETE FROM `generic_scripts`
WHERE `id` = 5503018 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Katrana unseen - not selectable';
DELETE FROM `generic_scripts`
WHERE `id` = 5503018 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 8119 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Katrana unseen - says 8119';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - stop if Windsor is dead (at waypoint 1)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 1000 AND `priority` = 2 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8121 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8121';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 6000 AND `priority` = 3 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8123 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Windsor says 8123';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 11000 AND `priority` = 4 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8133 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Windsor says 8133';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 16000 AND `priority` = 5 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8124 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8124';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 21000 AND `priority` = 6 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8125 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8125';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 26000 AND `priority` = 7 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8132 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8132';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 36000 AND `priority` = 8 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8126 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Windsor says 8126';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 41000 AND `priority` = 9 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8134 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Windsor says 8134';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 46000 AND `priority` = 10 AND `command` = 68 AND `datalong` = 5503056 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503087) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus faces gate guard 1';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 46000 AND `priority` = 11 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8127 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8127';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 46000 AND `priority` = 12 AND `command` = 68 AND `datalong` = 5503020 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503087) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 1 walks to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 47000 AND `priority` = 13 AND `command` = 68 AND `datalong` = 5503021 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503088) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 2 walks to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 48000 AND `priority` = 14 AND `command` = 68 AND `datalong` = 5503022 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503089) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 3 walks to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 49000 AND `priority` = 15 AND `command` = 68 AND `datalong` = 5503056 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503090) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus faces gate guard 4';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 49000 AND `priority` = 16 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8128 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8128';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 49000 AND `priority` = 17 AND `command` = 68 AND `datalong` = 5503023 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503090) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 4 walks to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 50000 AND `priority` = 18 AND `command` = 68 AND `datalong` = 5503024 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503091) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 5 walks to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 51000 AND `priority` = 19 AND `command` = 68 AND `datalong` = 5503025 AND `datalong2` = 2 AND `datalong3` = 68 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503092) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - gate guard 6 walks to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 52000 AND `priority` = 20 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus faces Windsor';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 52000 AND `priority` = 21 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8129 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8129';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 57000 AND `priority` = 22 AND `command` = 1 AND `datalong` = 66 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus salutes';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 62000 AND `priority` = 23 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8130 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus says 8130';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 67000 AND `priority` = 24 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8976.549805) < 0.01 AND ABS(`y` - 514.405701) < 0.01 AND ABS(`z` - 96.590057) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus walks to Windsor';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 72714 AND `priority` = 25 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus kneels';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 72714 AND `priority` = 26 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 5.38879) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Marcus turns';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 72714 AND `priority` = 27 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - face Marcus';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 72714 AND `priority` = 28 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 8205 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - says 8205 (Marcus there)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 82714 AND `priority` = 29 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 68 AND `target_param2` = 150 AND `target_type` = 29 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503087) AND `comments` = 'Windsor gate - face gate guard 1';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 82714 AND `priority` = 30 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8206 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - Windsor says 8206';
DELETE FROM `generic_scripts`
WHERE `id` = 5503019 AND `delay` = 87714 AND `priority` = 31 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503026 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8954.638672) < 0.01 AND ABS(`y` - 519.92041) < 0.01 AND ABS(`z` - 96.355453) < 0.01 AND ABS(`o` - 0.680187) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor gate - walk to waypoint 2, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503020 AND `delay` = 0 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8958.585938) < 0.01 AND ABS(`y` - 506.907959) < 0.01 AND ABS(`z` - 96.595634) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - walk to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503020 AND `delay` = 3233 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 2.294317) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - turn to the road';
DELETE FROM `generic_scripts`
WHERE `id` = 5503020 AND `delay` = 3233 AND `priority` = 3 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - kneel';
DELETE FROM `generic_scripts`
WHERE `id` = 5503021 AND `delay` = 0 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8960.827148) < 0.01 AND ABS(`y` - 505.079407) < 0.01 AND ABS(`z` - 96.593971) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - walk to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503021 AND `delay` = 2059 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 2.255047) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - turn to the road';
DELETE FROM `generic_scripts`
WHERE `id` = 5503021 AND `delay` = 2059 AND `priority` = 3 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - kneel';
DELETE FROM `generic_scripts`
WHERE `id` = 5503022 AND `delay` = 0 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8962.866211) < 0.01 AND ABS(`y` - 503.415009) < 0.01 AND ABS(`z` - 96.591331) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - walk to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503022 AND `delay` = 2601 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 2.255047) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - turn to the road';
DELETE FROM `generic_scripts`
WHERE `id` = 5503022 AND `delay` = 2601 AND `priority` = 3 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - kneel';
DELETE FROM `generic_scripts`
WHERE `id` = 5503023 AND `delay` = 0 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8969.5625) < 0.01 AND ABS(`y` - 520.014587) < 0.01 AND ABS(`z` - 96.595673) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - walk to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503023 AND `delay` = 3137 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 5.38879) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - turn to the road';
DELETE FROM `generic_scripts`
WHERE `id` = 5503023 AND `delay` = 3137 AND `priority` = 3 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - kneel';
DELETE FROM `generic_scripts`
WHERE `id` = 5503024 AND `delay` = 0 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8971.773438) < 0.01 AND ABS(`y` - 518.239868) < 0.01 AND ABS(`z` - 96.5942) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - walk to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503024 AND `delay` = 2299 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 5.38879) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - turn to the road';
DELETE FROM `generic_scripts`
WHERE `id` = 5503024 AND `delay` = 2299 AND `priority` = 3 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - kneel';
DELETE FROM `generic_scripts`
WHERE `id` = 5503025 AND `delay` = 0 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8973.923828) < 0.01 AND ABS(`y` - 516.513611) < 0.01 AND ABS(`z` - 96.590904) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - walk to its place';
DELETE FROM `generic_scripts`
WHERE `id` = 5503025 AND `delay` = 2648 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 5.475183) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - turn to the road';
DELETE FROM `generic_scripts`
WHERE `id` = 5503025 AND `delay` = 2648 AND `priority` = 3 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate guard - kneel';
DELETE FROM `generic_scripts`
WHERE `id` = 5503056 AND `delay` = 0 AND `priority` = 1 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Marcus - face the gate guard';
DELETE FROM `generic_scripts`
WHERE `id` = 5503026 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 2)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503026 AND `delay` = 1000 AND `priority` = 2 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - the guards salute from now on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503026 AND `delay` = 1000 AND `priority` = 3 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503027 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8933.738281) < 0.01 AND ABS(`y` - 500.683533) < 0.01 AND ABS(`z` - 93.842247) < 0.01 AND ABS(`o` - 5.941573) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 3, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503027 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 3)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503027 AND `delay` = 1000 AND `priority` = 2 AND `command` = 71 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - Marcus back at his post';
DELETE FROM `generic_scripts`
WHERE `id` = 5503027 AND `delay` = 1000 AND `priority` = 3 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - Marcus no longer away';
DELETE FROM `generic_scripts`
WHERE `id` = 5503027 AND `delay` = 1000 AND `priority` = 4 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503028 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8923.248047) < 0.01 AND ABS(`y` - 496.464294) < 0.01 AND ABS(`z` - 93.858475) < 0.01 AND ABS(`o` - 0.688045) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 4, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503028 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 4)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503028 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503029 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8907.830078) < 0.01 AND ABS(`y` - 509.035645) < 0.01 AND ABS(`z` - 93.842529) < 0.01 AND ABS(`o` - 2.163023) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 5, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503029 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 5)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503029 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503030 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8927.302734) < 0.01 AND ABS(`y` - 542.173523) < 0.01 AND ABS(`z` - 94.291695) < 0.01 AND ABS(`o` - 0.606364) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 6, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503030 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 6)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503030 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503031 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8825.773438) < 0.01 AND ABS(`y` - 623.565918) < 0.01 AND ABS(`z` - 93.838066) < 0.01 AND ABS(`o` - 5.484471) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 7, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503031 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 7)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503031 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503032 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8795.209961) < 0.01 AND ABS(`y` - 590.400269) < 0.01 AND ABS(`z` - 97.49556) < 0.01 AND ABS(`o` - 0.644063) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 8, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503032 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 8)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503032 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503033 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8769.717773) < 0.01 AND ABS(`y` - 608.193298) < 0.01 AND ABS(`z` - 97.130692) < 0.01 AND ABS(`o` - 5.507248) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 9, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503033 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 9)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503033 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503034 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8736.326172) < 0.01 AND ABS(`y` - 574.955811) < 0.01 AND ABS(`z` - 97.385048) < 0.01 AND ABS(`o` - 3.886185) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 10, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503034 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 10)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503034 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503035 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8749.043945) < 0.01 AND ABS(`y` - 560.52533) < 0.01 AND ABS(`z` - 97.400307) < 0.01 AND ABS(`o` - 5.502535) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 11, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503035 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 11)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503035 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503036 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8730.701172) < 0.01 AND ABS(`y` - 540.46637) < 0.01 AND ABS(`z` - 101.10537) < 0.01 AND ABS(`o` - 5.43185) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 12, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503036 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 12)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503036 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503037 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8713.182617) < 0.01 AND ABS(`y` - 519.765442) < 0.01 AND ABS(`z` - 97.185402) < 0.01 AND ABS(`o` - 0.707678) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 13, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503037 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 13)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503037 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503038 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8673.321289) < 0.01 AND ABS(`y` - 554.135986) < 0.01 AND ABS(`z` - 97.267708) < 0.01 AND ABS(`o` - 6.174048) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 14, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503038 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 14)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503038 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503039 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8651.262695) < 0.01 AND ABS(`y` - 551.696045) < 0.01 AND ABS(`z` - 97.002983) < 0.01 AND ABS(`o` - 5.525308) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 15, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503039 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 15)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503039 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503040 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8618.138672) < 0.01 AND ABS(`y` - 518.573425) < 0.01 AND ABS(`z` - 103.123642) < 0.01 AND ABS(`o` - 5.497819) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 16, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503040 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 16)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503040 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503041 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8566.013672) < 0.01 AND ABS(`y` - 465.536804) < 0.01 AND ABS(`z` - 104.59716) < 0.01 AND ABS(`o` - 5.481625) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 17, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503041 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 17)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503041 AND `delay` = 1000 AND `priority` = 2 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 5503008 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - cancel the desp 20 script for the 10 min one';
DELETE FROM `generic_scripts`
WHERE `id` = 5503041 AND `delay` = 1000 AND `priority` = 3 AND `command` = 39 AND `datalong` = 5503009 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - start the 10 min despawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503041 AND `delay` = 1000 AND `priority` = 4 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - waits for the word';
DELETE FROM `generic_scripts`
WHERE `id` = 5503041 AND `delay` = 1000 AND `priority` = 5 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - npc flags gossip only';
DELETE FROM `generic_scripts`
WHERE `id` = 5503041 AND `delay` = 1000 AND `priority` = 6 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8207 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - Windsor says 8207';
DELETE FROM `generic_scripts`
WHERE `id` = 5503041 AND `delay` = 1000 AND `priority` = 7 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8548.40332) < 0.01 AND ABS(`y` - 466.680695) < 0.01 AND ABS(`z` - 104.533554) < 0.01 AND ABS(`o` - 5.387382) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 18';
DELETE FROM `generic_scripts`
WHERE `id` = 5503042 AND `delay` = 8058 AND `priority` = 1 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503043 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8529.294922) < 0.01 AND ABS(`y` - 443.376495) < 0.01 AND ABS(`z` - 104.917046) < 0.01 AND ABS(`o` - 5.399162) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 19, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503043 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 19)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503043 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503044 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8507.087891) < 0.01 AND ABS(`y` - 415.847321) < 0.01 AND ABS(`z` - 108.385857) < 0.01 AND ABS(`o` - 5.371674) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 20, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503044 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 20)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503044 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503045 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8486.496094) < 0.01 AND ABS(`y` - 389.750427) < 0.01 AND ABS(`z` - 108.590248) < 0.01 AND ABS(`o` - 5.391308) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 21, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503045 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 21)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503045 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503046 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8455.6875) < 0.01 AND ABS(`y` - 351.054321) < 0.01 AND ABS(`z` - 120.88591) < 0.01 AND ABS(`o` - 5.391308) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 22, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503046 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - stop if Windsor is dead (at waypoint 22)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503046 AND `delay` = 1000 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 50 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 5503047 AND `dataint3` = 100 AND `dataint4` = 0 AND ABS(`x` - -8446.392578) < 0.01 AND ABS(`y` - 339.602783) < 0.01 AND ABS(`z` - 121.329506) < 0.01 AND ABS(`o` - 5.359892) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor march - walk to waypoint 23, then the next leg';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - stop if Windsor is dead (at waypoint 23)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 1000 AND `priority` = 2 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8210 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Windsor says 8210';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 1000 AND `priority` = 3 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar quest giver and gossip flags off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 1000 AND `priority` = 4 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Katrana quest giver and gossip flags off';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 1000 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - the flags taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 5000 AND `priority` = 6 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8212 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar says 8212';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 5000 AND `priority` = 7 AND `command` = 25 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1747 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Anduin runs';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 5000 AND `priority` = 8 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 1747 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8506.34082) < 0.01 AND ABS(`y` - 338.364441) < 0.01 AND ABS(`z` - 120.88584) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Anduin runs aside';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 10000 AND `priority` = 9 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - face Katrana';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 10000 AND `priority` = 10 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 8211 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - says 8211 (Katrana there)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 15000 AND `priority` = 11 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8214 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Katrana says 8214';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 19000 AND `priority` = 12 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8215 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Katrana says 8215';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 29000 AND `priority` = 13 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8216 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Katrana says 8216';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 34000 AND `priority` = 14 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8218 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Windsor says 8218';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 39000 AND `priority` = 15 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 516 AND `dataint` = 8226 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Windsor says 8226';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 44000 AND `priority` = 16 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8227 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Windsor says 8227';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 48000 AND `priority` = 17 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8219 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Windsor says 8219';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 53000 AND `priority` = 18 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 516 AND `dataint` = 8228 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Windsor says 8228';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 55000 AND `priority` = 19 AND `command` = 15 AND `datalong` = 20358 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - read the tablets 20358 on Katrana';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 65000 AND `priority` = 20 AND `command` = 27 AND `datalong` = 12756 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Katrana becomes Lady Onyxia';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 65000 AND `priority` = 21 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 514 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia not attackable and immune to creatures';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 66000 AND `priority` = 22 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 534 AND `dataint` = 8236 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar says 8236';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 68000 AND `priority` = 23 AND `command` = 25 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar runs';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 68000 AND `priority` = 24 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8449.006836) < 0.01 AND ABS(`y` - 337.693451) < 0.01 AND ABS(`z` - 121.32955) < 0.01 AND ABS(`o` - 5.740616) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar runs before Onyxia';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 68000 AND `priority` = 25 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8235 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia says 8235';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 73905 AND `priority` = 26 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8237 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar says 8237';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 73905 AND `priority` = 27 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8238 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia says 8238';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 75905 AND `priority` = 28 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8239 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia says 8239';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 75905 AND `priority` = 29 AND `command` = 68 AND `datalong` = 5503048 AND `datalong2` = 514 AND `datalong3` = 1756 AND `datalong4` = 25 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - the live royal guards within 25 yd of Onyxia turn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 79905 AND `priority` = 30 AND `command` = 15 AND `datalong` = 20465 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia casts 20465 on Windsor';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 79905 AND `priority` = 31 AND `command` = 1 AND `datalong` = 27 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar readies';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 81405 AND `priority` = 32 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8247 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Windsor says 8247';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 82405 AND `priority` = 33 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8246 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia says 8246';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 82405 AND `priority` = 34 AND `command` = 22 AND `datalong` = 11 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar fights (faction 11 until his combat stops)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 82405 AND `priority` = 35 AND `command` = 68 AND `datalong` = 5503049 AND `datalong2` = 2 AND `datalong3` = 12739 AND `datalong4` = 150 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503076) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503086) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - the elite guards of the scene attack Bolvar';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 87405 AND `priority` = 36 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 8248 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia says 8248';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 87405 AND `priority` = 37 AND `command` = 15 AND `datalong` = 20466 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 534 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia casts 20466 on herself';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 88405 AND `priority` = 38 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Onyxia despawns';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 39 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 534 AND `dataint` = 8266 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar says 8266';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 40 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 5503007 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - cancel the desp 5 script in the fight';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 41 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 5503008 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - cancel the desp 20 script in the fight';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 42 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 5503009 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - cancel the desp 10 script in the fight';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 43 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 5503010 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - cancel the desp 30 script in the fight';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 44 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - the end of the scene';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 45 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - Bolvar joins the escort (his evade and death answer it)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 46 AND `command` = 39 AND `datalong` = 5503050 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 528 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 117) AND `comments` = 'Windsor keep - start the end at once (Bolvar out of combat)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 47 AND `command` = 31 AND `datalong` = 1748 AND `datalong2` = 150 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - stop here while Bolvar lives';
DELETE FROM `generic_scripts`
WHERE `id` = 5503047 AND `delay` = 103405 AND `priority` = 48 AND `command` = 39 AND `datalong` = 5503053 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor keep - start the fail (no live Bolvar)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503048 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 12739 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - a royal guard becomes an elite guard of Onyxia';
DELETE FROM `generic_scripts`
WHERE `id` = 5503048 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 2 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - not attackable';
DELETE FROM `generic_scripts`
WHERE `id` = 5503048 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 8245 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502351) AND `comments` = 'Elite guard - hisses (one in three)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503048 AND `delay` = 0 AND `priority` = 4 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - it joins the escort';
DELETE FROM `generic_scripts`
WHERE `id` = 5503049 AND `delay` = 0 AND `priority` = 1 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 2 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - attackable again';
DELETE FROM `generic_scripts`
WHERE `id` = 5503049 AND `delay` = 0 AND `priority` = 2 AND `command` = 26 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - attack Bolvar';
DELETE FROM `generic_scripts`
WHERE `id` = 5503049 AND `delay` = 0 AND `priority` = 3 AND `command` = 75 AND `datalong` = 5000 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - 5000 threat on Bolvar, directly';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 0 AND `priority` = 1 AND `command` = 64 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar leaves the escort';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 0 AND `priority` = 2 AND `command` = 25 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar walks';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 0 AND `priority` = 3 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8447.39) < 0.01 AND ABS(`y` - 335.35) < 0.01 AND ABS(`z` - 121.747) < 0.01 AND ABS(`o` - 1.29) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar walks to Windsor';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 0 AND `priority` = 4 AND `command` = 22 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar back to his own faction';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 5000 AND `priority` = 5 AND `command` = 1 AND `datalong` = 26 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 514 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar stands easy';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 5000 AND `priority` = 6 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 514 AND `dataint` = 8249 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar says 8249';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 5000 AND `priority` = 7 AND `command` = 25 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 514 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar walks on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 5000 AND `priority` = 8 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 514 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar npc flags back to the template';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 5000 AND `priority` = 9 AND `command` = 28 AND `datalong` = 8 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 514 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar kneels';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 5000 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - the flags no longer taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 6000 AND `priority` = 11 AND `command` = 7 AND `datalong` = 6403 AND `datalong2` = 0 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 528 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - the credit to the group at reward distance';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 6000 AND `priority` = 12 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8250 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Windsor says 8250';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 14000 AND `priority` = 13 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 8251 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Windsor says 8251';
DELETE FROM `generic_scripts`
WHERE `id` = 5503050 AND `delay` = 14000 AND `priority` = 14 AND `command` = 39 AND `datalong` = 5503051 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 512 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - start the walk home and his death';
DELETE FROM `generic_scripts`
WHERE `id` = 5503051 AND `delay` = 0 AND `priority` = 1 AND `command` = 28 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar stands';
DELETE FROM `generic_scripts`
WHERE `id` = 5503051 AND `delay` = 0 AND `priority` = 2 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8439.98) < 0.01 AND ABS(`y` - 329.392) < 0.01 AND ABS(`z` - 122.579) < 0.01 AND ABS(`o` - 2.293) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar walks home';
DELETE FROM `generic_scripts`
WHERE `id` = 5503051 AND `delay` = 0 AND `priority` = 3 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 1747 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8439.71) < 0.01 AND ABS(`y` - 331.023) < 0.01 AND ABS(`z` - 122.579) < 0.01 AND ABS(`o` - 2.34047) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Anduin walks home';
DELETE FROM `generic_scripts`
WHERE `id` = 5503051 AND `delay` = 0 AND `priority` = 4 AND `command` = 14 AND `datalong` = 16380 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Onyxia loses 16380 (if there)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503051 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 23452 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 22 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Onyxia casts 23452 on herself (if there)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503051 AND `delay` = 0 AND `priority` = 6 AND `command` = 39 AND `datalong` = 5503052 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - start the last turns';
DELETE FROM `generic_scripts`
WHERE `id` = 5503051 AND `delay` = 0 AND `priority` = 7 AND `command` = 15 AND `datalong` = 5 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - he dies (spell 5 on himself)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503052 AND `delay` = 27813 AND `priority` = 1 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 2.293) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Bolvar turns at his spawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503052 AND `delay` = 27813 AND `priority` = 2 AND `command` = 35 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1747 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 2.34047) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Anduin turns at his spawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503052 AND `delay` = 27813 AND `priority` = 3 AND `command` = 27 AND `datalong` = 1749 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12756 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 530 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor end - Onyxia back to Katrana (if there)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 1 AND `command` = 68 AND `datalong` = 5503054 AND `datalong2` = 2 AND `datalong3` = 12739 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503076) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503086) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - the elite guards of the scene turn back';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 2 AND `command` = 68 AND `datalong` = 5503055 AND `datalong2` = 2 AND `datalong3` = 1748 AND `datalong4` = 150 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 121) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - a dead Bolvar respawns';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 3 AND `command` = 3 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 1747 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -8439.71) < 0.01 AND ABS(`y` - 331.023) < 0.01 AND ABS(`z` - 122.579) < 0.01 AND ABS(`o` - 2.34047) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - Anduin walks home';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 4 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor fail - Bolvar npc flags back to the template (if taken, the scene failed)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 5 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor fail - Katrana npc flags back to the template (if taken)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - the flags no longer taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 7 AND `command` = 71 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503073) AND `comments` = 'Windsor fail - Marcus back at his post (if he left it)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - Marcus no longer away';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - Rowe idle again (the summoner)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 10 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - Rowe gossip flag on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 11 AND `command` = 62 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - the escort ends';
DELETE FROM `generic_scripts`
WHERE `id` = 5503053 AND `delay` = 0 AND `priority` = 12 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor fail - despawn';
DELETE FROM `generic_scripts`
WHERE `id` = 5503054 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 1756 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - back to a royal guard';
DELETE FROM `generic_scripts`
WHERE `id` = 5503054 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 2 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - attackable';
DELETE FROM `generic_scripts`
WHERE `id` = 5503054 AND `delay` = 0 AND `priority` = 3 AND `command` = 33 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Elite guard - evade home';
DELETE FROM `generic_scripts`
WHERE `id` = 5503055 AND `delay` = 0 AND `priority` = 1 AND `command` = 71 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Bolvar - respawn';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 1 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503005 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the w arrive script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 2 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503007 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the desp 5 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 3 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503008 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the desp 20 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 4 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503009 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the desp 10 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 5 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503010 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the desp 30 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 6 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503011 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the m0 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 7 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503019 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the m gate script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 8 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503026 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l2 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 9 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503027 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l3 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 10 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503028 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l4 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 11 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503029 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l5 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 12 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503030 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l6 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 13 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503031 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l7 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 14 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503032 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l8 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 15 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503033 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l9 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 16 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503034 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l10 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 17 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503035 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l11 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 18 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503036 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l12 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 19 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503037 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l13 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 20 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503038 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l14 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 21 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503039 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l15 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 22 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503040 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l16 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 23 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503041 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l17 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 24 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503042 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the kw script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 25 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503043 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l19 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 26 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503044 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l20 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 27 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503045 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l21 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 28 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503046 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the l22 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 29 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503047 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the k scene script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 30 AND `command` = 31 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503050 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - cancel the end1 script at his death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 31 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1748 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor death - Bolvar npc flags back to the template (if taken, at his death)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 32 AND `command` = 2 AND `datalong` = 147 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 1749 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503072) AND `comments` = 'Windsor death - Katrana npc flags back to the template (if taken)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 33 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - the flags no longer taken';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 34 AND `command` = 71 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 466 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503073) AND `comments` = 'Windsor death - Marcus back at his post (if he left it)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 35 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - Marcus no longer away';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 36 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - Rowe idle again (the summoner)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 37 AND `command` = 4 AND `datalong` = 147 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - Rowe gossip flag on';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 38 AND `command` = 62 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - the escort ends';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503001 AND `delay` = 0 AND `priority` = 39 AND `command` = 18 AND `datalong` = 420000 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor death - the corpse goes after 7 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503002 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 29266 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor - feign death (29266) when 20465 hits him';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 1 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard faces Windsor';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 2 AND `command` = 1 AND `datalong` = 66 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard salutes';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 8167 AND `dataint2` = 8170 AND `dataint3` = 8172 AND `dataint4` = 8175 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard says one of 8167, 8170, 8172, 8175';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503005 AND `delay` = 0 AND `priority` = 4 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard saluted (once)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503006 AND `delay` = 0 AND `priority` = 1 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard faces Windsor';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503006 AND `delay` = 0 AND `priority` = 2 AND `command` = 1 AND `datalong` = 66 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard salutes';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503006 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 8177 AND `dataint2` = 8180 AND `dataint3` = 8183 AND `dataint4` = 8184 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard says one of 8177, 8180, 8183, 8184';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503006 AND `delay` = 0 AND `priority` = 4 AND `command` = 63 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Windsor salute - the guard saluted (once)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503003 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503076) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Bolvar evade - only in the fight of the scene';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503003 AND `delay` = 0 AND `priority` = 2 AND `command` = 64 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Bolvar evade - leave the escort';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503003 AND `delay` = 0 AND `priority` = 3 AND `command` = 39 AND `datalong` = 5503050 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12580 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Bolvar evade - start Windsor ends the scene';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503076) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Bolvar death - only in the fight of the scene';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 2 AND `command` = 64 AND `datalong` = 5503001 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Bolvar death - leave the escort';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503004 AND `delay` = 0 AND `priority` = 3 AND `command` = 39 AND `datalong` = 5503053 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 12580 AND `target_param2` = 150 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Bolvar death - start Windsor fails the scene';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503001 AND `creature_id` = 12580 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503001 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Windsor - death: the scene undone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503002 AND `creature_id` = 12580 AND `condition_id` = 0 AND `event_type` = 8 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 20465 AND `event_param2` = 127 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503002 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Windsor - hit by 20465: feign death';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503003 AND `creature_id` = 12580 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 68 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503078) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1756 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503079) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1976 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503080) AND `value4` = 0) `c`), 5503081) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 8 AND `value2` = 2 AND `flags` = 0 AND `value3` = 13 AND `value4` = 0) `c`), 5503083) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 68 AND `value1` = 360 AND `value2` = 1 AND `flags` = 3 AND `value3` = 2 AND `value4` = 0) `c`), 5503082)) `c`), 5503084) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503077) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503074) AND `value4` = 0) `c`), 5503085) AND `event_type` = 10 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 3 AND `event_param1` = 256 AND `event_param2` = 10 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503005 AND `action2_script` = 5503006 AND `action3_script` = 0 AND `comment` = 'Windsor - a live guard within 8 yd on the march salutes, once';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503004 AND `creature_id` = 1748 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503003 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Bolvar - evade in the scene fight: Windsor ends the scene';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503005 AND `creature_id` = 1748 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503004 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Bolvar - death in the scene fight: Windsor fails the scene';
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503001 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'Let Marshal Windsor know that I am ready.' AND `option_broadcast_text` = 14388 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = -1 AND `action_poi_id` = 0 AND `action_script_id` = 5503001 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503059) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503063) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503065) AND `value4` = 0) `c`), 5503067);
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503002 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I am ready, as are my forces. Let us end this masquerade!' AND `option_broadcast_text` = 8256 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = -1 AND `action_poi_id` = 0 AND `action_script_id` = 5503002 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503075);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503001 AND `text_id` = 9063 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503001 AND `text_id` = 9065 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503059) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503063) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503065) AND `value4` = 0) `c`), 5503067);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503001 AND `text_id` = 9064 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503059) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503063) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503064) AND `value4` = 0) `c`), 5503068);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503001 AND `text_id` = 9066 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503062);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503002 AND `text_id` = 5633 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `npc_text`
WHERE `ID` = 9063 AND `BroadcastTextID0` = 14385 AND ABS(`Probability0` - 1) < 0.01 AND `BroadcastTextID1` = 0 AND ABS(`Probability1` - 0) < 0.01 AND `BroadcastTextID2` = 0 AND ABS(`Probability2` - 0) < 0.01 AND `BroadcastTextID3` = 0 AND ABS(`Probability3` - 0) < 0.01 AND `BroadcastTextID4` = 0 AND ABS(`Probability4` - 0) < 0.01 AND `BroadcastTextID5` = 0 AND ABS(`Probability5` - 0) < 0.01 AND `BroadcastTextID6` = 0 AND ABS(`Probability6` - 0) < 0.01 AND `BroadcastTextID7` = 0 AND ABS(`Probability7` - 0) < 0.01
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `text_id` = 9063);
DELETE FROM `npc_text`
WHERE `ID` = 9065 AND `BroadcastTextID0` = 14387 AND ABS(`Probability0` - 1) < 0.01 AND `BroadcastTextID1` = 0 AND ABS(`Probability1` - 0) < 0.01 AND `BroadcastTextID2` = 0 AND ABS(`Probability2` - 0) < 0.01 AND `BroadcastTextID3` = 0 AND ABS(`Probability3` - 0) < 0.01 AND `BroadcastTextID4` = 0 AND ABS(`Probability4` - 0) < 0.01 AND `BroadcastTextID5` = 0 AND ABS(`Probability5` - 0) < 0.01 AND `BroadcastTextID6` = 0 AND ABS(`Probability6` - 0) < 0.01 AND `BroadcastTextID7` = 0 AND ABS(`Probability7` - 0) < 0.01
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `text_id` = 9065);
DELETE FROM `npc_text`
WHERE `ID` = 9066 AND `BroadcastTextID0` = 14390 AND ABS(`Probability0` - 1) < 0.01 AND `BroadcastTextID1` = 0 AND ABS(`Probability1` - 0) < 0.01 AND `BroadcastTextID2` = 0 AND ABS(`Probability2` - 0) < 0.01 AND `BroadcastTextID3` = 0 AND ABS(`Probability3` - 0) < 0.01 AND `BroadcastTextID4` = 0 AND ABS(`Probability4` - 0) < 0.01 AND `BroadcastTextID5` = 0 AND ABS(`Probability5` - 0) < 0.01 AND `BroadcastTextID6` = 0 AND ABS(`Probability6` - 0) < 0.01 AND `BroadcastTextID7` = 0 AND ABS(`Probability7` - 0) < 0.01
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `text_id` = 9066);
DELETE FROM `conditions`
WHERE `condition_entry` = 5503092 AND `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503092)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503092) OR (`command` IN (61, 63, 69) AND 5503092 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503092) OR (`command` IN (68, 151) AND `dataint` = 5503092))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503092 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503092) OR (c.`type` = 80 AND c.`value1` = 5503092));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503091 AND `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503091)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503091) OR (`command` IN (61, 63, 69) AND 5503091 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503091) OR (`command` IN (68, 151) AND `dataint` = 5503091))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503091 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503091) OR (c.`type` = 80 AND c.`value1` = 5503091));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503090 AND `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503090)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503090) OR (`command` IN (61, 63, 69) AND 5503090 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503090) OR (`command` IN (68, 151) AND `dataint` = 5503090))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503090 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503090) OR (c.`type` = 80 AND c.`value1` = 5503090));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503089 AND `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503089)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503089) OR (`command` IN (61, 63, 69) AND 5503089 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503089) OR (`command` IN (68, 151) AND `dataint` = 5503089))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503089 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503089) OR (c.`type` = 80 AND c.`value1` = 5503089));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503088 AND `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503088)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503088) OR (`command` IN (61, 63, 69) AND 5503088 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503088) OR (`command` IN (68, 151) AND `dataint` = 5503088))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503088 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503088) OR (c.`type` = 80 AND c.`value1` = 5503088));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503087 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503087)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503087) OR (`command` IN (61, 63, 69) AND 5503087 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503087) OR (`command` IN (68, 151) AND `dataint` = 5503087))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503087 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503087) OR (c.`type` = 80 AND c.`value1` = 5503087));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503086 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503076) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503086)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503086) OR (`command` IN (61, 63, 69) AND 5503086 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503086) OR (`command` IN (68, 151) AND `dataint` = 5503086))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503086 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503086) OR (c.`type` = 80 AND c.`value1` = 5503086));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503085 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 68 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503078) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1756 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503079) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1976 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503080) AND `value4` = 0) `c`), 5503081) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 8 AND `value2` = 2 AND `flags` = 0 AND `value3` = 13 AND `value4` = 0) `c`), 5503083) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 68 AND `value1` = 360 AND `value2` = 1 AND `flags` = 3 AND `value3` = 2 AND `value4` = 0) `c`), 5503082)) `c`), 5503084) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503077) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503074) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503085)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503085) OR (`command` IN (61, 63, 69) AND 5503085 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503085) OR (`command` IN (68, 151) AND `dataint` = 5503085))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503085 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503085) OR (c.`type` = 80 AND c.`value1` = 5503085));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503084 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 68 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503078) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1756 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503079) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1976 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503080) AND `value4` = 0) `c`), 5503081) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 116) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 8 AND `value2` = 2 AND `flags` = 0 AND `value3` = 13 AND `value4` = 0) `c`), 5503083) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 68 AND `value1` = 360 AND `value2` = 1 AND `flags` = 3 AND `value3` = 2 AND `value4` = 0) `c`), 5503082) AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503084)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503084) OR (`command` IN (61, 63, 69) AND 5503084 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503084) OR (`command` IN (68, 151) AND `dataint` = 5503084))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503084 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503084) OR (c.`type` = 80 AND c.`value1` = 5503084));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503083 AND `type` = 38 AND `value1` = 8 AND `value2` = 2 AND `value3` = 13 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503083)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503083) OR (`command` IN (61, 63, 69) AND 5503083 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503083) OR (`command` IN (68, 151) AND `dataint` = 5503083))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503083 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503083) OR (c.`type` = 80 AND c.`value1` = 5503083));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503082 AND `type` = 68 AND `value1` = 360 AND `value2` = 1 AND `value3` = 2 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503082)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503082) OR (`command` IN (61, 63, 69) AND 5503082 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503082) OR (`command` IN (68, 151) AND `dataint` = 5503082))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503082 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503082) OR (c.`type` = 80 AND c.`value1` = 5503082));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503081 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 68 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503078) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1756 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503079) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 1976 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503080) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503081)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503081) OR (`command` IN (61, 63, 69) AND 5503081 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503081) OR (`command` IN (68, 151) AND `dataint` = 5503081))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503081 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503081) OR (c.`type` = 80 AND c.`value1` = 5503081));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503080 AND `type` = 16 AND `value1` = 1976 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503080)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503080) OR (`command` IN (61, 63, 69) AND 5503080 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503080) OR (`command` IN (68, 151) AND `dataint` = 5503080))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503080 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503080) OR (c.`type` = 80 AND c.`value1` = 5503080));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503079 AND `type` = 16 AND `value1` = 1756 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503079)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503079) OR (`command` IN (61, 63, 69) AND 5503079 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503079) OR (`command` IN (68, 151) AND `dataint` = 5503079))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503079 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503079) OR (c.`type` = 80 AND c.`value1` = 5503079));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503078 AND `type` = 16 AND `value1` = 68 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503078)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503078) OR (`command` IN (61, 63, 69) AND 5503078 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503078) OR (`command` IN (68, 151) AND `dataint` = 5503078))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503078 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503078) OR (c.`type` = 80 AND c.`value1` = 5503078));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503077 AND `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503077)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503077) OR (`command` IN (61, 63, 69) AND 5503077 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503077) OR (`command` IN (68, 151) AND `dataint` = 5503077))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503077 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503077) OR (c.`type` = 80 AND c.`value1` = 5503077));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503076 AND `type` = 107 AND `value1` = 5503001 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503076)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503076) OR (`command` IN (61, 63, 69) AND 5503076 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503076) OR (`command` IN (68, 151) AND `dataint` = 5503076))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503076 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503076) OR (c.`type` = 80 AND c.`value1` = 5503076));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503075 AND `type` = 107 AND `value1` = 5503001 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503075)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503075) OR (`command` IN (61, 63, 69) AND 5503075 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503075) OR (`command` IN (68, 151) AND `dataint` = 5503075))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503075 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503075) OR (c.`type` = 80 AND c.`value1` = 5503075));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503074 AND `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503074)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503074) OR (`command` IN (61, 63, 69) AND 5503074 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503074) OR (`command` IN (68, 151) AND `dataint` = 5503074))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503074 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503074) OR (c.`type` = 80 AND c.`value1` = 5503074));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503073 AND `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503073)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503073) OR (`command` IN (61, 63, 69) AND 5503073 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503073) OR (`command` IN (68, 151) AND `dataint` = 5503073))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503073 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503073) OR (c.`type` = 80 AND c.`value1` = 5503073));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503072 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503072)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503072) OR (`command` IN (61, 63, 69) AND 5503072 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503072) OR (`command` IN (68, 151) AND `dataint` = 5503072))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503072 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503072) OR (c.`type` = 80 AND c.`value1` = 5503072));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503071 AND `type` = 71 AND `value1` = 3 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503071)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503071) OR (`command` IN (61, 63, 69) AND 5503071 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503071) OR (`command` IN (68, 151) AND `dataint` = 5503071))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503071 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503071) OR (c.`type` = 80 AND c.`value1` = 5503071));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503070 AND `type` = 71 AND `value1` = 3 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503070)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503070) OR (`command` IN (61, 63, 69) AND 5503070 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503070) OR (`command` IN (68, 151) AND `dataint` = 5503070))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503070 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503070) OR (c.`type` = 80 AND c.`value1` = 5503070));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503069 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503059) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503066) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503069)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503069) OR (`command` IN (61, 63, 69) AND 5503069 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503069) OR (`command` IN (68, 151) AND `dataint` = 5503069))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503069 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503069) OR (c.`type` = 80 AND c.`value1` = 5503069));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503068 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503059) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503063) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503064) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503068)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503068) OR (`command` IN (61, 63, 69) AND 5503068 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503068) OR (`command` IN (68, 151) AND `dataint` = 5503068))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503068 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503068) OR (c.`type` = 80 AND c.`value1` = 5503068));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503067 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503059) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503063) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503065) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503067)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503067) OR (`command` IN (61, 63, 69) AND 5503067 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503067) OR (`command` IN (68, 151) AND `dataint` = 5503067))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503067 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503067) OR (c.`type` = 80 AND c.`value1` = 5503067));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503066 AND `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503066)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503066) OR (`command` IN (61, 63, 69) AND 5503066 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503066) OR (`command` IN (68, 151) AND `dataint` = 5503066))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503066 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503066) OR (c.`type` = 80 AND c.`value1` = 5503066));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503065 AND `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503065)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503065) OR (`command` IN (61, 63, 69) AND 5503065 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503065) OR (`command` IN (68, 151) AND `dataint` = 5503065))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503065 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503065) OR (c.`type` = 80 AND c.`value1` = 5503065));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503064 AND `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503064)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503064) OR (`command` IN (61, 63, 69) AND 5503064 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503064) OR (`command` IN (68, 151) AND `dataint` = 5503064))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503064 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503064) OR (c.`type` = 80 AND c.`value1` = 5503064));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503063 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503063)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503063) OR (`command` IN (61, 63, 69) AND 5503063 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503063) OR (`command` IN (68, 151) AND `dataint` = 5503063))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503063 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503063) OR (c.`type` = 80 AND c.`value1` = 5503063));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503062 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503060) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503061) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503062)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503062) OR (`command` IN (61, 63, 69) AND 5503062 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503062) OR (`command` IN (68, 151) AND `dataint` = 5503062))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503062 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503062) OR (c.`type` = 80 AND c.`value1` = 5503062));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503061 AND `type` = 8 AND `value1` = 6403 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503061)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503061) OR (`command` IN (61, 63, 69) AND 5503061 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503061) OR (`command` IN (68, 151) AND `dataint` = 5503061))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503061 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503061) OR (c.`type` = 80 AND c.`value1` = 5503061));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503060 AND `type` = 9 AND `value1` = 6403 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503060)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503060) OR (`command` IN (61, 63, 69) AND 5503060 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503060) OR (`command` IN (68, 151) AND `dataint` = 5503060))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503060 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503060) OR (c.`type` = 80 AND c.`value1` = 5503060));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503059 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503057) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503058) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503059)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503059) OR (`command` IN (61, 63, 69) AND 5503059 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503059) OR (`command` IN (68, 151) AND `dataint` = 5503059))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503059 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503059) OR (c.`type` = 80 AND c.`value1` = 5503059));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503058 AND `type` = 8 AND `value1` = 6402 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503058)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503058) OR (`command` IN (61, 63, 69) AND 5503058 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503058) OR (`command` IN (68, 151) AND `dataint` = 5503058))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503058 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503058) OR (c.`type` = 80 AND c.`value1` = 5503058));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503057 AND `type` = 9 AND `value1` = 6402 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503057)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503057) OR (`command` IN (61, 63, 69) AND 5503057 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503057) OR (`command` IN (68, 151) AND `dataint` = 5503057))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503057 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503057) OR (c.`type` = 80 AND c.`value1` = 5503057));
DELETE FROM `scripted_areatrigger` WHERE `entry` = 2786 AND `script_name` = 'at_stormwind_gates';
