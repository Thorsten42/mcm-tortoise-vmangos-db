-- First the quiet skip taken back (the undo of update/20261119210000_world.sql), so the statements below find the
-- rows by their values.
UPDATE `generic_scripts` SET `data_flags` = 4
WHERE `id` = 5503804 AND `delay` = 0 AND `priority` = 0 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 20 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius summon - gone';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503805 AND `delay` = 0 AND `priority` = 0 AND `command` = 81 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius object - gone';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 0 AND `command` = 105 AND `datalong` = 1 AND `datalong2` = 5503807 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503853) AND `comments` = 'Debilitating Device - no Ostarius within 500 yd: checked again on its next update';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - no Ostarius within 500 yd: nothing more';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 2 AND `command` = 89 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `comments` = 'Debilitating Device - not used: its animation';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 3 AND `command` = 68 AND `datalong` = 5503811 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 10 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 77 AND `value1` = 16 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503860) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 90 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503861) AND `value4` = 0) `c`), 5503862) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `comments` = 'Debilitating Device - not used: Piercing Cold on every alive player within 10 yd, not stealthed, not a GM';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 4 AND `command` = 105 AND `datalong` = 2001 AND `datalong2` = 5503807 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `comments` = 'Debilitating Device - not used: the next check in 2 s';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 5 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - not used: nothing more';
UPDATE `generic_scripts` SET `data_flags` = 0
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 7 AND `command` = 81 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - used: gone';
-- First the attack at the summon taken back (the undo of update/20261119200000_world.sql), so the statements below
-- find the rows by their values.
DELETE FROM `generic_scripts`
WHERE `id` = 5503810 AND `delay` = 0 AND `priority` = 0 AND `command` = 26 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 999) AND `comments` = 'Ostarius - out of combat: attacks the player, forced, as the AI attacks the first enemy put in combat with it';
UPDATE `generic_scripts` SET `priority` = 0
WHERE `id` = 5503810 AND `delay` = 0 AND `priority` = 1 AND `command` = 75 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the player goes on its threat list'
AND NOT EXISTS (SELECT 1 FROM (SELECT DISTINCT `id` FROM `generic_scripts` WHERE `id` = 5503810 AND `priority` = 0) `g`);
-- First the module's fixes taken back (the undo of update/20261119180000_world.sql), so the statements below find
-- the rows by their values.
UPDATE `gameobject_template` SET `flags` = 4
WHERE `entry` = 142343 AND `type` = 2 AND `displayId` = 1627 AND `name` = 'Uldum Pedestal' AND `faction` = 0 AND `flags` = 0 AND ABS(`size` - 1) < 0.01 AND `data0` = 0 AND `data1` = 2410 AND `data2` = 0 AND `data3` = 5503801 AND `data4` = 4 AND `data5` = 0 AND `data6` = 0 AND `data7` = 0 AND `data8` = 0 AND `data9` = 0 AND `data10` = 0 AND `data11` = 0 AND `data12` = 0 AND `data13` = 0 AND `data14` = 0 AND `data15` = 0 AND `data16` = 0 AND `data17` = 0 AND `data18` = 0 AND `data19` = 0 AND `data20` = 0 AND `data21` = 0 AND `data22` = 0 AND `data23` = 0 AND `mingold` = 0 AND `maxgold` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'GO_pedestal_of_uldum';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503843 AND `delay` = 0 AND `priority` = 3 AND `command` = 15 AND `datalong` = 25425 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - Shockwave 25425 on itself, triggered, as the AI casts';
UPDATE `creature_ai_scripts` SET `command` = 15, `datalong` = 26638, `dataint` = 0, `comments` = 'Defense Sentry - the teleport visual on itself'
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 4 AND `command` = 39 AND `datalong` = 5503819 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - the teleport visual on the next update, once the clients have it';
UPDATE `creature_ai_scripts` SET `command` = 15, `datalong` = 26638, `datalong2` = 2, `dataint` = 0, `comments` = 'Ostarius - the teleport visual on itself, triggered'
WHERE `id` = 5503825 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503819 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the teleport visual on the next update, once the clients have him';
UPDATE `creature_ai_scripts` SET `condition_id` = 0
WHERE `id` = 5503827 AND `delay` = 0 AND `priority` = 0 AND `command` = 71 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 2565818 AND `target_param2` = 0 AND `target_type` = 9 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `comments` = 'Ostarius - the lock reset: the pedestal bunny back';
UPDATE `creature_ai_scripts` SET `datalong2` = 16384
WHERE `id` = 5503821 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 27993 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Stomp on the victim as the AI casts';
DELETE FROM `generic_scripts`
WHERE `id` = 5503819 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 26638 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4612 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Teleport visual 26638 on the source, triggered, on the next map update (after its creation reached the clients)'
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 39 AND `datalong` = 5503819);
-- Puts back what ostarius_as_rows.sql changed: undo/os_rows_undo.sql (the undo of the package).
-- 2026-11-23 Ostarius, undo of the rows of mod-wboss-ostarius: the four units' ai_name back, the pedestal's gossip
-- menu back to 0 and the two raid quests' start script back to 0 (only where the row is the one the rows set), the
-- use rows, the gossip options and menu, the scripts and the events deleted by their full values, then the texts
-- (only where no step names them) and each condition by its id and values, only once nothing names it. Every world
-- that took the update; restart the world server after it. Safe to run twice. The pedestal bunny's saved respawn
-- (the rows' lock, up to 7 days) is not a world row: it is in `creature_respawn` of the characters DB. With the
-- world server stopped, run there: DELETE FROM `creature_respawn` WHERE `guid` = 2565818 AND `map` = 1;
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 80935 AND `display_id1` = 5988 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Ostarius' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 2376000 AND `health_max` = 2376000 AND `mana_min` = 174500 AND `mana_max` = 174500 AND `armor` = 5980 AND `faction` = 7 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.2) < 0.01 AND ABS(`speed_run` - 1.24286) < 0.01 AND ABS(`scale` - 2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 4617) < 0.01 AND ABS(`dmg_max` - 4818) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 650 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 1000 AND `unit_class` = 2 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 5 AND `type_flags` = 0 AND `loot_id` = 80935 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 50 AND `fire_res` = 80 AND `nature_res` = 50 AND `frost_res` = 50 AND `shadow_res` = 80 AND `arcane_res` = 80 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 1065700 AND `gold_max` = 1065700 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 1073741823 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'boss_ostarius';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 80938 AND `display_id1` = 10798 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Gate Construct' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 61 AND `level_max` = 61 AND `health_min` = 30800 AND `health_max` = 38060 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 2040 AND `faction` = 14 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 1.25) < 0.01 AND ABS(`detection_range` - 50) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 1232) < 0.01 AND ABS(`dmg_max` - 1815) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 450 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2500 AND `ranged_attack_time` = 0 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 4 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 10094 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 72060 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 0 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 551911947 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 32 AND `phase_quest_id` = 0 AND `script_name` = 'mob_uldum_construct';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 80939 AND `display_id1` = 6010 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Defense Sentry' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 61 AND `level_max` = 61 AND `health_min` = 59180 AND `health_max` = 93060 AND `mana_min` = 90000 AND `mana_max` = 90000 AND `armor` = 2540 AND `faction` = 14 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 6) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 0) < 0.01 AND ABS(`dmg_max` - 0) < 0.01 AND `dmg_school` = 4 AND `attack_power` = 0 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 0 AND `ranged_attack_time` = 0 AND `unit_class` = 2 AND `unit_flags` = 0 AND `dynamic_flags` = 8 AND `beast_family` = 1 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 5 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 0 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'mob_uldum_sentry';
UPDATE `creature_template` SET `ai_name` = 'NullAI'
WHERE `entry` = 80970 AND `display_id1` = 6908 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Uldum Pedestal' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 1 AND `level_max` = 1 AND `health_min` = 1 AND `health_max` = 1 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 0 AND `faction` = 35 AND `npc_flags` = 0 AND ABS(`speed_walk` - 0.91) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0.2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 7.7) < 0.01 AND ABS(`dmg_max` - 7.7) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2200 AND `unit_class` = 1 AND `unit_flags` = 33554432 AND `dynamic_flags` = 0 AND `beast_family` = 8 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 1.936) < 0.01 AND ABS(`ranged_dmg_max` - 2.662) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 8 AND `type_flags` = 5242886 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 15 AND `nature_res` = 15 AND `frost_res` = 15 AND `shadow_res` = 15 AND `arcane_res` = 15 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2147483648 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 128 AND `phase_quest_id` = 0 AND `script_name` = 'npc_uldum_pedestal';
UPDATE `gameobject_template` SET `data3` = 0
WHERE `entry` = 142343 AND `type` = 2 AND `displayId` = 1627 AND `name` = 'Uldum Pedestal' AND `faction` = 0 AND `flags` = 4 AND ABS(`size` - 1) < 0.01 AND `data0` = 0 AND `data1` = 2410 AND `data2` = 0 AND `data3` = 5503801 AND `data4` = 4 AND `data5` = 0 AND `data6` = 0 AND `data7` = 0 AND `data8` = 0 AND `data9` = 0 AND `data10` = 0 AND `data11` = 0 AND `data12` = 0 AND `data13` = 0 AND `data14` = 0 AND `data15` = 0 AND `data16` = 0 AND `data17` = 0 AND `data18` = 0 AND `data19` = 0 AND `data20` = 0 AND `data21` = 0 AND `data22` = 0 AND `data23` = 0 AND `mingold` = 0 AND `maxgold` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'GO_pedestal_of_uldum';
UPDATE `quest_template` SET `StartScript` = 0
WHERE `entry` = 40107 AND `Method` = 2 AND `ZoneOrSort` = 440 AND `MinLevel` = 58 AND `MaxLevel` = 0 AND `QuestLevel` = 60 AND `Type` = 62 AND `RequiredClasses` = 0 AND `RequiredRaces` = 589 AND `RequiredSkill` = 0 AND `RequiredSkillValue` = 0 AND `RequiredCondition` = 0 AND `RepObjectiveFaction` = 0 AND `RepObjectiveValue` = 0 AND `RequiredMinRepFaction` = 0 AND `RequiredMinRepValue` = 0 AND `RequiredMaxRepFaction` = 0 AND `RequiredMaxRepValue` = 0 AND `SuggestedPlayers` = 0 AND `LimitTime` = 0 AND `QuestFlags` = 64 AND `SpecialFlags` = 0 AND `PrevQuestId` = 40106 AND `NextQuestId` = 0 AND `ExclusiveGroup` = 0 AND `NextQuestInChain` = 0 AND `SrcItemId` = 0 AND `SrcItemCount` = 0 AND `SrcSpell` = 0 AND `Title` = 'Gate Keeper' AND `Details` = '"<As you place the plates on the pedestal, a pillar of light suddenly erupts forth and surrounds the pedestal.>$B$BInitiating unlock sequence.$B$BPlates present, scanning for item validation.$B$BPlates authentication complete, unlocking the gates.$B$BActivating Gate Keeper to greet the guests.' AND `Objectives` = 'Defeat Ostarius. Return to the Hall of Explorers and inform High Explorer Magellas about the events that occurred at the gate.' AND `OfferRewardText` = 'And the prodigy returns. In one piece, too. I\'m glad to see you, $N. So, how did it go?$B$B<Magellas listens to your story with eyes wide open.>$B$BYou fought a what? And the Gate has been locked again? Marvelous. Well, not the part about Uldum getting locked again, but imagine what awaits us inside if the entrance alone was that exciting.$B$BNow we can inspect the second lock, and who knows, maybe one day make it into the Uldum itself. But don\'t think for a second that I forgot about your reward. Here. I think you have more than earned this.' AND `RequestItemsText` = 'Yes?' AND `EndText` = '' AND `ObjectiveText1` = '' AND `ObjectiveText2` = '' AND `ObjectiveText3` = '' AND `ObjectiveText4` = '' AND `ReqItemId1` = 60102 AND `ReqItemId2` = 60103 AND `ReqItemId3` = 0 AND `ReqItemId4` = 0 AND `ReqItemCount1` = 1 AND `ReqItemCount2` = 1 AND `ReqItemCount3` = 0 AND `ReqItemCount4` = 0 AND `ReqSourceId1` = 60102 AND `ReqSourceId2` = 60103 AND `ReqSourceId3` = 0 AND `ReqSourceId4` = 0 AND `ReqSourceCount1` = 1 AND `ReqSourceCount2` = 1 AND `ReqSourceCount3` = 0 AND `ReqSourceCount4` = 0 AND `ReqCreatureOrGOId1` = 80935 AND `ReqCreatureOrGOId2` = 0 AND `ReqCreatureOrGOId3` = 0 AND `ReqCreatureOrGOId4` = 0 AND `ReqCreatureOrGOCount1` = 1 AND `ReqCreatureOrGOCount2` = 0 AND `ReqCreatureOrGOCount3` = 0 AND `ReqCreatureOrGOCount4` = 0 AND `ReqSpellCast1` = 0 AND `ReqSpellCast2` = 0 AND `ReqSpellCast3` = 0 AND `ReqSpellCast4` = 0 AND `RewChoiceItemId1` = 0 AND `RewChoiceItemId2` = 0 AND `RewChoiceItemId3` = 0 AND `RewChoiceItemId4` = 0 AND `RewChoiceItemId5` = 0 AND `RewChoiceItemId6` = 0 AND `RewChoiceItemCount1` = 0 AND `RewChoiceItemCount2` = 0 AND `RewChoiceItemCount3` = 0 AND `RewChoiceItemCount4` = 0 AND `RewChoiceItemCount5` = 0 AND `RewChoiceItemCount6` = 0 AND `RewItemId1` = 0 AND `RewItemId2` = 0 AND `RewItemId3` = 0 AND `RewItemId4` = 0 AND `RewItemCount1` = 0 AND `RewItemCount2` = 0 AND `RewItemCount3` = 0 AND `RewItemCount4` = 0 AND `RewRepFaction1` = 47 AND `RewRepFaction2` = 0 AND `RewRepFaction3` = 0 AND `RewRepFaction4` = 0 AND `RewRepFaction5` = 0 AND `RewRepValue1` = 250 AND `RewRepValue2` = 0 AND `RewRepValue3` = 0 AND `RewRepValue4` = 0 AND `RewRepValue5` = 0 AND `RewXP` = 9950 AND `RewOrReqMoney` = 50000 AND `RewMoneyMaxLevel` = 59700 AND `RewSpell` = 0 AND `RewSpellCast` = 0 AND `RewMailTemplateId` = 0 AND `RewMailDelaySecs` = 0 AND `RewMailMoney` = 0 AND `PointMapId` = 0 AND ABS(`PointX` - 0) < 0.01 AND ABS(`PointY` - 0) < 0.01 AND `PointOpt` = 0 AND `DetailsEmote1` = 0 AND `DetailsEmote2` = 0 AND `DetailsEmote3` = 0 AND `DetailsEmote4` = 0 AND `DetailsEmoteDelay1` = 0 AND `DetailsEmoteDelay2` = 0 AND `DetailsEmoteDelay3` = 0 AND `DetailsEmoteDelay4` = 0 AND `IncompleteEmote` = 0 AND `CompleteEmote` = 0 AND `OfferRewardEmote1` = 0 AND `OfferRewardEmote2` = 0 AND `OfferRewardEmote3` = 0 AND `OfferRewardEmote4` = 0 AND `OfferRewardEmoteDelay1` = 0 AND `OfferRewardEmoteDelay2` = 0 AND `OfferRewardEmoteDelay3` = 0 AND `OfferRewardEmoteDelay4` = 0 AND `StartScript` = 40107 AND `CompleteScript` = 0;
UPDATE `quest_template` SET `StartScript` = 0
WHERE `entry` = 40115 AND `Method` = 2 AND `ZoneOrSort` = 440 AND `MinLevel` = 58 AND `MaxLevel` = 0 AND `QuestLevel` = 60 AND `Type` = 62 AND `RequiredClasses` = 0 AND `RequiredRaces` = 434 AND `RequiredSkill` = 0 AND `RequiredSkillValue` = 0 AND `RequiredCondition` = 0 AND `RepObjectiveFaction` = 0 AND `RepObjectiveValue` = 0 AND `RequiredMinRepFaction` = 0 AND `RequiredMinRepValue` = 0 AND `RequiredMaxRepFaction` = 0 AND `RequiredMaxRepValue` = 0 AND `SuggestedPlayers` = 0 AND `LimitTime` = 0 AND `QuestFlags` = 64 AND `SpecialFlags` = 0 AND `PrevQuestId` = 40114 AND `NextQuestId` = 0 AND `ExclusiveGroup` = 0 AND `NextQuestInChain` = 0 AND `SrcItemId` = 0 AND `SrcItemCount` = 0 AND `SrcSpell` = 0 AND `Title` = 'Guardian of the Gate' AND `Details` = '<As you place the plates on the pedestal, a sudden burst of light suddenly surrounds the pedestal.>$B$BInitiating unlock sequence.$B$BPlates present, scanning for item validation.$B$BPlates authentication complete, unlocking the gates.$B$BActivating Gate Keeper to greet the guests.' AND `Objectives` = 'Defeat Ostarius. Return to the Thunder Bluff and inform Sage Truthseeker about the events that occurred at the gate.' AND `OfferRewardText` = 'This only shows that there is much we need to learn. Between the gatekeeper that you have fought and the new lock on the gate, it would appear that we have our work cut out for us. I can only imagine what secrets Uldum hides inside. But, $N, that is the story for another time. You have done for us more than you can imagine, and for that, you have my eternal gratitude. I know that there will come a day when we will have to ask you for assistance again. Until then, I want you to have this for all you had to go through to help us.' AND `RequestItemsText` = 'How are you my friend?' AND `EndText` = '' AND `ObjectiveText1` = '' AND `ObjectiveText2` = '' AND `ObjectiveText3` = '' AND `ObjectiveText4` = '' AND `ReqItemId1` = 60102 AND `ReqItemId2` = 60103 AND `ReqItemId3` = 0 AND `ReqItemId4` = 0 AND `ReqItemCount1` = 1 AND `ReqItemCount2` = 1 AND `ReqItemCount3` = 0 AND `ReqItemCount4` = 0 AND `ReqSourceId1` = 60102 AND `ReqSourceId2` = 60103 AND `ReqSourceId3` = 0 AND `ReqSourceId4` = 0 AND `ReqSourceCount1` = 1 AND `ReqSourceCount2` = 1 AND `ReqSourceCount3` = 0 AND `ReqSourceCount4` = 0 AND `ReqCreatureOrGOId1` = 80935 AND `ReqCreatureOrGOId2` = 0 AND `ReqCreatureOrGOId3` = 0 AND `ReqCreatureOrGOId4` = 0 AND `ReqCreatureOrGOCount1` = 1 AND `ReqCreatureOrGOCount2` = 0 AND `ReqCreatureOrGOCount3` = 0 AND `ReqCreatureOrGOCount4` = 0 AND `ReqSpellCast1` = 0 AND `ReqSpellCast2` = 0 AND `ReqSpellCast3` = 0 AND `ReqSpellCast4` = 0 AND `RewChoiceItemId1` = 0 AND `RewChoiceItemId2` = 0 AND `RewChoiceItemId3` = 0 AND `RewChoiceItemId4` = 0 AND `RewChoiceItemId5` = 0 AND `RewChoiceItemId6` = 0 AND `RewChoiceItemCount1` = 0 AND `RewChoiceItemCount2` = 0 AND `RewChoiceItemCount3` = 0 AND `RewChoiceItemCount4` = 0 AND `RewChoiceItemCount5` = 0 AND `RewChoiceItemCount6` = 0 AND `RewItemId1` = 0 AND `RewItemId2` = 0 AND `RewItemId3` = 0 AND `RewItemId4` = 0 AND `RewItemCount1` = 0 AND `RewItemCount2` = 0 AND `RewItemCount3` = 0 AND `RewItemCount4` = 0 AND `RewRepFaction1` = 47 AND `RewRepFaction2` = 0 AND `RewRepFaction3` = 0 AND `RewRepFaction4` = 0 AND `RewRepFaction5` = 0 AND `RewRepValue1` = 250 AND `RewRepValue2` = 0 AND `RewRepValue3` = 0 AND `RewRepValue4` = 0 AND `RewRepValue5` = 0 AND `RewXP` = 9950 AND `RewOrReqMoney` = 50000 AND `RewMoneyMaxLevel` = 59700 AND `RewSpell` = 0 AND `RewSpellCast` = 0 AND `RewMailTemplateId` = 0 AND `RewMailDelaySecs` = 0 AND `RewMailMoney` = 0 AND `PointMapId` = 0 AND ABS(`PointX` - 0) < 0.01 AND ABS(`PointY` - 0) < 0.01 AND `PointOpt` = 0 AND `DetailsEmote1` = 0 AND `DetailsEmote2` = 0 AND `DetailsEmote3` = 0 AND `DetailsEmote4` = 0 AND `DetailsEmoteDelay1` = 0 AND `DetailsEmoteDelay2` = 0 AND `DetailsEmoteDelay3` = 0 AND `DetailsEmoteDelay4` = 0 AND `IncompleteEmote` = 0 AND `CompleteEmote` = 0 AND `OfferRewardEmote1` = 0 AND `OfferRewardEmote2` = 0 AND `OfferRewardEmote3` = 0 AND `OfferRewardEmote4` = 0 AND `OfferRewardEmoteDelay1` = 0 AND `OfferRewardEmoteDelay2` = 0 AND `OfferRewardEmoteDelay3` = 0 AND `OfferRewardEmoteDelay4` = 0 AND `StartScript` = 40107 AND `CompleteScript` = 0;
DELETE FROM `gameobject_use_generic_script`
WHERE `entry` = 3000270 AND `script_id` = 5503809 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503864) AND `flags` = 2 AND `comment` = 'Defense Portal - used while no C++ script answers: Ostarius lists it no more, gone';
DELETE FROM `gameobject_use_generic_script`
WHERE `entry` = 3000271 AND `script_id` = 5503808 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503864) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`), 5503863) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503865) AND `flags` = 2 AND `comment` = 'Debilitating Device - used within 5 yd while no C++ script answers: active, checked in 3 s';
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503801 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = '' AND `option_broadcast_text` = 0 AND `option_id` = 2 AND `npc_option_npcflag` = 2 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503868) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40106 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503891) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40106 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503893) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40114 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503892) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40114 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503894)) `c`), 5503895) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 45 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503896) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503889) AND `value4` = 0) `c`), 5503897) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503898);
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503801 AND `id` = 1 AND `option_icon` = 0 AND `option_text` = 'Summon Stone Watcher' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = -1 AND `action_poi_id` = 0 AND `action_script_id` = 5503801 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503869) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 2946 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503870) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 2966 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503871) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 7918 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503872) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503874) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503875) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503876);
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503801 AND `id` = 2 AND `option_icon` = 4 AND `option_text` = '<Pedestal is regaining energy...>' AND `option_broadcast_text` = 0 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = -1 AND `action_poi_id` = 0 AND `action_script_id` = 5503802 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503869) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40106 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503891) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40106 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503893) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40114 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503892) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40114 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503894)) `c`), 5503895) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 45 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503896) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `flags` = 1 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503890)) `c`), 5503899);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503801 AND `text_id` = 90630 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `quest_start_scripts`
WHERE `id` = 40107 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503864) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the accept: a C++ script answers to the pedestal, it does the accept: nothing more';
DELETE FROM `quest_start_scripts`
WHERE `id` = 40107 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 24 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503884) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the accept: before content phase 2 nothing more';
DELETE FROM `quest_start_scripts`
WHERE `id` = 40107 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503812 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503864) AND `comments` = 'Uldum Pedestal - the accept: the first plate (no C++ script answers)';
DELETE FROM `quest_start_scripts`
WHERE `id` = 40107 AND `delay` = 0 AND `priority` = 3 AND `command` = 39 AND `datalong` = 5503813 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503864) AND `comments` = 'Uldum Pedestal - the accept: the second plate (no C++ script answers)';
DELETE FROM `quest_start_scripts`
WHERE `id` = 40107 AND `delay` = 0 AND `priority` = 4 AND `command` = 39 AND `datalong` = 5503814 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503864) AND `comments` = 'Uldum Pedestal - the accept: the checks after the plates (no C++ script answers)';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503801 AND `delay` = 0 AND `priority` = 0 AND `command` = 10 AND `datalong` = 7918 AND `datalong2` = 60000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 3 AND ABS(`x` - -9619.19) < 0.01 AND ABS(`y` - -2815.02) < 0.01 AND ABS(`z` - 10.8949) < 0.01 AND ABS(`o` - 0.001) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the Stone Watcher of Norgannon for 60 s';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503802 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 5503823 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 90 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503861) AND `comments` = 'Uldum Pedestal - not a GM: the notice Ostarius is on cooldown and cannot be summoned yet.';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503802 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 90 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503861) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - not a GM: nothing more';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503802 AND `delay` = 0 AND `priority` = 2 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 5503824 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - a GM: the notice Ostarius cooldown has been reset.';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503802 AND `delay` = 0 AND `priority` = 3 AND `command` = 71 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 2565818 AND `target_param2` = 0 AND `target_type` = 9 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - a GM: the lock reset, the pedestal bunny back';
DELETE FROM `generic_scripts`
WHERE `id` = 5503801 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 49 AND `flags` = 2 AND `value3` = 2 AND `value4` = 0) `c`), 5503833) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Portal - 50 constructs listed: nothing more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503801 AND `delay` = 0 AND `priority` = 1 AND `command` = 10 AND `datalong` = 80938 AND `datalong2` = 10000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 10 AND `dataint` = 65538 AND `dataint2` = 5503802 AND `dataint3` = -1 AND `dataint4` = 2 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Portal - Ostarius summons a Gate Construct on it, 10 s or corpse';
DELETE FROM `generic_scripts`
WHERE `id` = 5503801 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Portal - Ostarius lists the construct';
DELETE FROM `generic_scripts`
WHERE `id` = 5503802 AND `delay` = 0 AND `priority` = 0 AND `command` = 26 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 100 AND `target_param2` = 0 AND `target_type` = 24 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - attacks the nearest hostile player within 100 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503803 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - the frost phase: its number 0 is 1';
DELETE FROM `generic_scripts`
WHERE `id` = 5503804 AND `delay` = 0 AND `priority` = 0 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius summon - gone';
DELETE FROM `generic_scripts`
WHERE `id` = 5503805 AND `delay` = 0 AND `priority` = 0 AND `command` = 81 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius object - gone';
DELETE FROM `generic_scripts`
WHERE `id` = 5503806 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - its checks started';
DELETE FROM `generic_scripts`
WHERE `id` = 5503806 AND `delay` = 0 AND `priority` = 1 AND `command` = 105 AND `datalong` = 501 AND `datalong2` = 5503807 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - the first check in 0.5 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 0 AND `command` = 105 AND `datalong` = 1 AND `datalong2` = 5503807 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503853) AND `comments` = 'Debilitating Device - no Ostarius within 500 yd: checked again on its next update';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - no Ostarius within 500 yd: nothing more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 2 AND `command` = 89 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `comments` = 'Debilitating Device - not used: its animation';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 3 AND `command` = 68 AND `datalong` = 5503811 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 10 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 77 AND `value1` = 16 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503860) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 90 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503861) AND `value4` = 0) `c`), 5503862) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `comments` = 'Debilitating Device - not used: Piercing Cold on every alive player within 10 yd, not stealthed, not a GM';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 4 AND `command` = 105 AND `datalong` = 2001 AND `datalong2` = 5503807 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `comments` = 'Debilitating Device - not used: the next check in 2 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 5 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503859) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - not used: nothing more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4294967295 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - used: the pedestal lists it no more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 7 AND `command` = 81 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - used: gone';
DELETE FROM `generic_scripts`
WHERE `id` = 5503808 AND `delay` = 0 AND `priority` = 0 AND `command` = 80 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - used within 5 yd: active';
DELETE FROM `generic_scripts`
WHERE `id` = 5503808 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - used';
DELETE FROM `generic_scripts`
WHERE `id` = 5503808 AND `delay` = 0 AND `priority` = 2 AND `command` = 105 AND `datalong` = 3001 AND `datalong2` = 5503807 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - checked in 3 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503809 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4294967295 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 80935 AND `target_param2` = 500 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Portal - used: Ostarius within 500 yd lists it no more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503809 AND `delay` = 0 AND `priority` = 1 AND `command` = 81 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852) AND `comments` = 'Defense Portal - used, Ostarius within 500 yd: gone';
DELETE FROM `generic_scripts`
WHERE `id` = 5503810 AND `delay` = 0 AND `priority` = 0 AND `command` = 75 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the player goes on its threat list';
DELETE FROM `generic_scripts`
WHERE `id` = 5503811 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 57003 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Debilitating Device - Piercing Cold on the player';
DELETE FROM `generic_scripts`
WHERE `id` = 5503812 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 60102 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503885) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the player holds the plate 60102: nothing more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503812 AND `delay` = 0 AND `priority` = 1 AND `command` = 17 AND `datalong` = 60102 AND `datalong2` = 1 AND `datalong3` = 4 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the plate 60102 into the bags (a full bag ends this script)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 60103 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503886) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the player holds the plate 60103: nothing more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 1 AND `command` = 17 AND `datalong` = 60103 AND `datalong2` = 1 AND `datalong3` = 4 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the plate 60103 into the bags (a full bag ends this script)';
DELETE FROM `generic_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503815 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 60102 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503885) AND `comments` = 'Uldum Pedestal - the player holds the plate 60102: on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 60102 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503885) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the player holds the plate 60102: nothing more here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503817 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - else: the quests back, the bags full notice';
DELETE FROM `generic_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503816 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 60103 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503886) AND `comments` = 'Uldum Pedestal - the player holds the plate 60103: on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 60103 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503886) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the player holds the plate 60103: nothing more here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503817 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - else: the quests back, the bags full notice';
DELETE FROM `generic_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503818 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `comments` = 'Uldum Pedestal - the bunny alive within 10 yd (no lock): on';
DELETE FROM `generic_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the bunny alive within 10 yd (no lock): nothing more here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503817 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - else: the quests back, the bags full notice';
DELETE FROM `generic_scripts`
WHERE `id` = 5503817 AND `delay` = 0 AND `priority` = 0 AND `command` = 185 AND `datalong` = 40107 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - refused: the quest 40107 off the log, never taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503817 AND `delay` = 0 AND `priority` = 1 AND `command` = 185 AND `datalong` = 40115 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - refused: the quest 40115 off the log, never taken';
DELETE FROM `generic_scripts`
WHERE `id` = 5503817 AND `delay` = 0 AND `priority` = 2 AND `command` = 0 AND `datalong` = 11 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5503822 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - refused: the notice Your bags are full!';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503817 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `flags` = 1 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503890) AND `comments` = 'Uldum Pedestal - locked meanwhile (an earlier accept in the same update): the quests back, the bags full notice';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 1 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `flags` = 1 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503890) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - locked meanwhile: nothing more';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 2 AND `command` = 10 AND `datalong` = 80970 AND `datalong2` = 120000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9619.19) < 0.01 AND ABS(`y` - -2815.02) < 0.01 AND ABS(`z` - 10.8949) < 0.01 AND ABS(`o` - 2.23) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the Uldum Pedestal NPC, 120 s, out of combat or dead';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 3 AND `command` = 100 AND `datalong` = 604800 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 80969 AND `target_param2` = 10 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the lock: the bunny within 10 yd respawns in 604800 s';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 4 AND `command` = 48 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 80969 AND `target_param2` = 10 AND `target_type` = 8 AND `data_flags` = 22 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the lock: the bunny within 10 yd dies';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 5 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 7918 AND `target_param2` = 10 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the Stone Watcher of Norgannon within 10 yd gone';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 55 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503878) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503880) AND `comments` = 'Uldum Pedestal - ready for use and closed: it is to be used';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 7 AND `command` = 80 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503881) AND `comments` = 'Uldum Pedestal - used: active';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 8 AND `command` = 4 AND `datalong` = 9 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503881) AND `comments` = 'Uldum Pedestal - used: in use';
DELETE FROM `generic_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the choice cleared';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503801 AND `delay` = 0 AND `priority` = 0 AND `command` = 14 AND `datalong` = 31366 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - with a victim: Root Forever off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503801 AND `delay` = 0 AND `priority` = 1 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 262148 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - with a victim: stunned and unmoving no more';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503801 AND `delay` = 0 AND `priority` = 2 AND `command` = 42 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - with a victim: melee on';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503802 AND `delay` = 0 AND `priority` = 0 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - phase 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503802 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its number 3 (the phase) is 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503803 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30288 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30288';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503803 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503809 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Activating defensive system for threat elimination.';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503803 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503802 AND `datalong2` = 6000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 6000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503804 AND `delay` = 0 AND `priority` = 0 AND `command` = 5 AND `datalong` = 0 AND `datalong2` = 57004 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the target channel stopped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503804 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503803 AND `datalong2` = 2000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 2000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503805 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 57004 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the target channel on itself, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503805 AND `delay` = 0 AND `priority` = 1 AND `command` = 16 AND `datalong` = 30287 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30287';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503805 AND `delay` = 0 AND `priority` = 2 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503808 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Initiating manual gate override... Gate locked successfully.';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503805 AND `delay` = 0 AND `priority` = 3 AND `command` = 115 AND `datalong` = 5503804 AND `datalong2` = 5000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 5000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503806 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30291 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30291';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503806 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503807 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: WARNING! Curse of the flesh detected!';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503806 AND `delay` = 0 AND `priority` = 2 AND `command` = 22 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - hostile';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503806 AND `delay` = 0 AND `priority` = 3 AND `command` = 115 AND `datalong` = 5503805 AND `datalong2` = 4000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 4000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 57000 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Scan of Ostarius on the victim, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503807 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503806 AND `datalong2` = 6000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 6000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503808 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30286 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30286';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503808 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503806 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Please wait for the initial scanning...';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503808 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503807 AND `datalong2` = 4000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 4000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503809 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30285 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30285';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503809 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503805 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Welcome, honored guests, to the research facility.';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503809 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503808 AND `datalong2` = 6000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 6000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503810 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503809 AND `datalong2` = 2000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the next step in 2000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503811 AND `delay` = 0 AND `priority` = 0 AND `command` = 33 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - evade';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503812 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 26229 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503837) AND `comments` = 'Ostarius - Summon Player on a victim it cannot reach, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 57002 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Sandstorm on itself, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 1 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 65538 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - attackable';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 2 AND `command` = 16 AND `datalong` = 30278 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30278';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503810 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Guardians, awaken and smite these intruders!';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 4 AND `command` = 115 AND `datalong` = 5503818 AND `datalong2` = 2501 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the portals open in 2.5 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503813 AND `delay` = 0 AND `priority` = 5 AND `command` = 115 AND `datalong` = 5503819 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the portal wave now';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30277 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30277';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503811 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Fire will burn your corruption!';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30276 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30276';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503812 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Elusive... Then face the might of the frost!';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30283 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30283';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503813 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Still you persist, servants of the old ones? Very well.';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 2 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9613.08) < 0.01 AND ABS(`y` - -2828.02) < 0.01 AND ABS(`z` - 10.7) < 0.01 AND ABS(`o` - 1.145) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 1, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 3 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9617.7) < 0.01 AND ABS(`y` - -2743.983) < 0.01 AND ABS(`z` - 14.8) < 0.01 AND ABS(`o` - 5.265) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 2, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 4 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9572.8427) < 0.01 AND ABS(`y` - -2840.13) < 0.01 AND ABS(`z` - 10) < 0.01 AND ABS(`o` - 1.41) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 3, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 5 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9581.63) < 0.01 AND ABS(`y` - -2728.22) < 0.01 AND ABS(`z` - 12.5) < 0.01 AND ABS(`o` - 4.91) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 4, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 6 AND `command` = 44 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - phase 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503814 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its number 3 (the phase) is 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 2 AND `command` = 68 AND `datalong` = 5503803 AND `datalong2` = 2 AND `datalong3` = 80939 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the frost phase: every Defense Sentry of the map marks it';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 3 AND `command` = 44 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - phase 3';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its number 3 (the phase) is 3';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503815 AND `delay` = 0 AND `priority` = 5 AND `command` = 115 AND `datalong` = 5503820 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the device wave now';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503801 AND `datalong2` = 5000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - melee in 5 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 3 AND `command` = 14 AND `datalong` = 57002 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Sandstorm off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 4 AND `command` = 44 AND `datalong` = 4 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - phase 4';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503816 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its number 3 (the phase) is 4';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503817 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503816 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: Hostile units are retreating. Deactivating defensive system.';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503817 AND `delay` = 0 AND `priority` = 1 AND `command` = 33 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - evade';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 0 AND `command` = 68 AND `datalong` = 5503801 AND `datalong2` = 0 AND `datalong3` = 3000270 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - every Defense Portal of the map: a construct';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503818 AND `datalong2` = 12001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503834) AND `comments` = 'Ostarius - phase 1: again in 12 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503818 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503818 AND `datalong2` = 10001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503835) AND `comments` = 'Ostarius - later phases: again in 10 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503819 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - one portal more in each wave';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503819 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503819 AND `datalong2` = 40001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - again in 40 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503820 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - two devices more in each wave (the pedestal keeps the number)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503820 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503820 AND `datalong2` = 20001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - again in 20 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503821 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 27993 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Stomp on the victim as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503821 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 19798 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Earthquake on itself, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503821 AND `delay` = 0 AND `priority` = 2 AND `command` = 104 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its health percent, truncated, is the mark';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503822 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 23918 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Sonic Burst on itself as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503823 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28293 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 30 AND `target_param2` = 17 AND `target_type` = 36 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 15 AND `value2` = 1 AND `flags` = 0 AND `value3` = 5 AND `value4` = 0) `c`), 5503850)) `c`), 5503851) AND `comments` = 'Ostarius - Chain Lightning on a random player within 30 yd, 15 or more away, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503824 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503821 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the emote: all defenses again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503824 AND `delay` = 0 AND `priority` = 1 AND `command` = 16 AND `datalong` = 30289 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30289';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503824 AND `delay` = 0 AND `priority` = 2 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503814 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: NO! I will not fail again!';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503824 AND `delay` = 0 AND `priority` = 3 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 5503803 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9613.08) < 0.01 AND ABS(`y` - -2828.02) < 0.01 AND ABS(`z` - 10.7) < 0.01 AND ABS(`o` - 1.145) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 1, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503824 AND `delay` = 0 AND `priority` = 4 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 5503803 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9617.7) < 0.01 AND ABS(`y` - -2743.983) < 0.01 AND ABS(`z` - 14.8) < 0.01 AND ABS(`o` - 5.265) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 2, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503824 AND `delay` = 0 AND `priority` = 5 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 5503803 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9572.8427) < 0.01 AND ABS(`y` - -2840.13) < 0.01 AND ABS(`z` - 10) < 0.01 AND ABS(`o` - 1.41) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 3, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503824 AND `delay` = 0 AND `priority` = 6 AND `command` = 10 AND `datalong` = 80939 AND `datalong2` = 1800000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 5503803 AND `dataint3` = -1 AND `dataint4` = 9 AND ABS(`x` - -9581.63) < 0.01 AND ABS(`y` - -2728.22) < 0.01 AND ABS(`z` - 12.5) < 0.01 AND ABS(`o` - 4.91) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Defense Sentry 4, 30 min or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503825 AND `delay` = 0 AND `priority` = 0 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 262148 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - stunned, unmoving';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503825 AND `delay` = 0 AND `priority` = 1 AND `command` = 74 AND `datalong` = 31366 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Root Forever';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503825 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 26638 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the teleport visual on itself, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503826 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503810 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the intro starts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503827 AND `delay` = 0 AND `priority` = 0 AND `command` = 71 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 2565818 AND `target_param2` = 0 AND `target_type` = 9 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the lock reset: the pedestal bunny back';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503828 AND `delay` = 0 AND `priority` = 0 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 262148 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - stunned, unmoving';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503828 AND `delay` = 0 AND `priority` = 1 AND `command` = 74 AND `datalong` = 31366 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - Root Forever';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503829 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503817 AND `dataint2` = 5503818 AND `dataint3` = 5503819 AND `dataint4` = 5503820 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - one of the four kill yells';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503829 AND `delay` = 0 AND `priority` = 1 AND `command` = 16 AND `datalong` = 80284 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 80284';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503830 AND `delay` = 0 AND `priority` = 0 AND `command` = 16 AND `datalong` = 30290 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the sound 30290';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503830 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503815 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the text: You will bring your own, undoing... it has already begun...';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503830 AND `delay` = 0 AND `priority` = 2 AND `command` = 100 AND `datalong` = 25 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 80969 AND `target_param2` = 300 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the pedestal bunny within 300 yd, alive (the lock reset by a GM): its respawn as the line has it, 25 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503830 AND `delay` = 0 AND `priority` = 3 AND `command` = 48 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 2 AND `target_param1` = 80969 AND `target_param2` = 300 AND `target_type` = 8 AND `data_flags` = 22 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the pedestal bunny within 300 yd dies, by its own hand (a dead source kills nothing)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503801 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503802 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503803 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 3 AND `command` = 115 AND `datalong` = 5503804 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 4 AND `command` = 115 AND `datalong` = 5503805 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 5 AND `command` = 115 AND `datalong` = 5503806 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 6 AND `command` = 115 AND `datalong` = 5503807 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 7 AND `command` = 115 AND `datalong` = 5503808 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 8 AND `command` = 115 AND `datalong` = 5503809 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 9 AND `command` = 115 AND `datalong` = 5503810 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 3 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: a pending intro or phase step is dropped';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 10 AND `command` = 44 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: phase 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: its number 0 is 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: its number 1 is 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: its number 2 is 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: its number 3 is 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: the pedestal number 0 is 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: the pedestal number 1 is 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 17 AND `command` = 104 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: the mark is 100 percent';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 18 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 19 AND `command` = 22 AND `datalong` = 7 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: neutral';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503846 AND `delay` = 0 AND `priority` = 20 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 65538 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - reset: not attackable';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503847 AND `delay` = 0 AND `priority` = 0 AND `command` = 68 AND `datalong` = 5503804 AND `datalong2` = 2 AND `datalong3` = 80939 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its summons gone: every Defense Sentry of the map';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503847 AND `delay` = 0 AND `priority` = 1 AND `command` = 68 AND `datalong` = 5503804 AND `datalong2` = 2 AND `datalong3` = 80938 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its summons gone: every Gate Construct of the map';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503847 AND `delay` = 0 AND `priority` = 2 AND `command` = 68 AND `datalong` = 5503805 AND `datalong2` = 0 AND `datalong3` = 3000270 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its summons gone: every Defense Portal of the map';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503847 AND `delay` = 0 AND `priority` = 3 AND `command` = 68 AND `datalong` = 5503805 AND `datalong2` = 0 AND `datalong3` = 3000271 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its summons gone: every Debilitating Device of the map';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503847 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its summons gone: its number 0 is 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503847 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its summons gone: its number 2 is 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503847 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - its summons gone: the pedestal number 0 is 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503801) AND `comments` = 'Ostarius - portal 1 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 1 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 2 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 1 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 1 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503802) AND `comments` = 'Ostarius - portal 2 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 2 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 6 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 2 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 2 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503803) AND `comments` = 'Ostarius - portal 3 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 3 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 10 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 3 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 3 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503804) AND `comments` = 'Ostarius - portal 4 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 4 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 14 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 4 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 4 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503805) AND `comments` = 'Ostarius - portal 5 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 5 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 18 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 5 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 5 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503806) AND `comments` = 'Ostarius - portal 6 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 21 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 6 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 22 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 6 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 23 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 6 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 24 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503807) AND `comments` = 'Ostarius - portal 7 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 25 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 7 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 26 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 7 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 27 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 7 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 28 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503808) AND `comments` = 'Ostarius - portal 8 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 29 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 8 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 30 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 8 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 31 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 8 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 32 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503809) AND `comments` = 'Ostarius - portal 9 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 33 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 9 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 34 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 9 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 35 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 9 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 36 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503810) AND `comments` = 'Ostarius - portal 10 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 37 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 10 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 38 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 10 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 39 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 10 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 40 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503811) AND `comments` = 'Ostarius - portal 11 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 41 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 11 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 42 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 11 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 43 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 11 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 44 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503812) AND `comments` = 'Ostarius - portal 12 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 45 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 12 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 46 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 12 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 47 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 12 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 48 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503813) AND `comments` = 'Ostarius - portal 13 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 49 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 13 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 50 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 13 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 51 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 13 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 52 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503814) AND `comments` = 'Ostarius - portal 14 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 53 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 14 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 54 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 14 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 55 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 14 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 56 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503815) AND `comments` = 'Ostarius - portal 15 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 57 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 15 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 58 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 15 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 59 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 15 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 60 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503816) AND `comments` = 'Ostarius - portal 16 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 61 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 16 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 62 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 16 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 63 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 16 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 64 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503817) AND `comments` = 'Ostarius - portal 17 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 65 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 17 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 66 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 17 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 67 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 17 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 68 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503818) AND `comments` = 'Ostarius - portal 18 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 69 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 18 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 70 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 18 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 71 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 18 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 72 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503819) AND `comments` = 'Ostarius - portal 19 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 73 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 19 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 74 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 19 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 75 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 19 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 76 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503820) AND `comments` = 'Ostarius - portal 20 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 77 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503831) AND `comments` = 'Ostarius - portal 20 of the wave: below 20 portals listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 78 AND `command` = 76 AND `datalong` = 3000270 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 20 of the wave: a Defense Portal in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503848 AND `delay` = 0 AND `priority` = 79 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - portal 20 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503801) AND `comments` = 'Ostarius - device 1 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 1 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 2 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 1 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 1 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503802) AND `comments` = 'Ostarius - device 2 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 2 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 6 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 2 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 2 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503803) AND `comments` = 'Ostarius - device 3 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 3 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 10 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 3 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 3 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503804) AND `comments` = 'Ostarius - device 4 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 4 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 14 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 4 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 4 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503805) AND `comments` = 'Ostarius - device 5 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 5 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 18 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 5 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 5 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503806) AND `comments` = 'Ostarius - device 6 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 21 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 6 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 22 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 6 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 23 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 6 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 24 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503807) AND `comments` = 'Ostarius - device 7 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 25 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 7 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 26 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 7 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 27 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 7 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 28 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503808) AND `comments` = 'Ostarius - device 8 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 29 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 8 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 30 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 8 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 31 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 8 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 32 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503809) AND `comments` = 'Ostarius - device 9 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 33 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 9 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 34 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 9 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 35 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 9 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 36 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503810) AND `comments` = 'Ostarius - device 10 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 37 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 10 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 38 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 10 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 39 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 10 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 40 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503811) AND `comments` = 'Ostarius - device 11 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 41 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 11 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 42 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 11 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 43 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 11 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 44 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503812) AND `comments` = 'Ostarius - device 12 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 45 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 12 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 46 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 12 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 47 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 12 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 48 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503813) AND `comments` = 'Ostarius - device 13 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 49 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 13 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 50 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 13 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 51 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 13 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 52 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503814) AND `comments` = 'Ostarius - device 14 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 53 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 14 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 54 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 14 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 55 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 14 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 56 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503815) AND `comments` = 'Ostarius - device 15 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 57 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 15 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 58 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 15 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 59 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 15 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 60 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503816) AND `comments` = 'Ostarius - device 16 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 61 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 16 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 62 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 16 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 63 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 16 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 64 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503817) AND `comments` = 'Ostarius - device 17 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 65 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 17 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 66 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 17 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 67 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 17 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 68 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503818) AND `comments` = 'Ostarius - device 18 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 69 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 18 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 70 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 18 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 71 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 18 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 72 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503819) AND `comments` = 'Ostarius - device 19 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 73 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 19 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 74 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 19 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 75 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 19 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 76 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503820) AND `comments` = 'Ostarius - device 20 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 77 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 20 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 78 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 20 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 79 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 20 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 80 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 21 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503821) AND `comments` = 'Ostarius - device 21 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 81 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 21 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 82 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 21 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 83 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 21 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 84 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 22 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503822) AND `comments` = 'Ostarius - device 22 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 85 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 22 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 86 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 22 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 87 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 22 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 88 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 23 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503823) AND `comments` = 'Ostarius - device 23 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 89 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 23 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 90 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 23 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 91 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 23 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 92 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 24 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503824) AND `comments` = 'Ostarius - device 24 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 93 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 24 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 94 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 24 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 95 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 24 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 96 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 25 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503825) AND `comments` = 'Ostarius - device 25 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 97 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 25 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 98 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 25 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 99 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 25 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 100 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 26 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503826) AND `comments` = 'Ostarius - device 26 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 101 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 26 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 102 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 26 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 103 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 26 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 104 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 27 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503827) AND `comments` = 'Ostarius - device 27 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 105 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 27 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 106 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 27 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 107 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 27 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 108 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 28 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503828) AND `comments` = 'Ostarius - device 28 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 109 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 28 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 110 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 28 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 111 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 28 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 112 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 29 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503829) AND `comments` = 'Ostarius - device 29 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 113 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 29 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 114 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 29 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 115 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 29 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 116 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 30 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503830) AND `comments` = 'Ostarius - device 30 of the wave: the wave is that large';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 117 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `flags` = 0 AND `value3` = 2 AND `value4` = 0) `c`), 5503832) AND `comments` = 'Ostarius - device 30 of the wave: below 30 devices listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 118 AND `command` = 76 AND `datalong` = 3000271 AND `datalong2` = 300 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - -9585.2562) < 0.01 AND ABS(`y` - -2785.2977) < 0.01 AND ABS(`z` - 7.838724) < 0.01 AND ABS(`o` - 20.9587) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 30 of the wave: a Debilitating Device in the square, 5 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503849 AND `delay` = 0 AND `priority` = 119 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 17230 AND `target_param2` = 0 AND `target_type` = 12 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - device 30 of the wave: listed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503850 AND `delay` = 0 AND `priority` = 0 AND `command` = 68 AND `datalong` = 5503806 AND `datalong2` = 0 AND `datalong3` = 3000271 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503835) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - every new Debilitating Device of the map starts its checks';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 0 AND `command` = 87 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the pedestal within 100 yd, activated: reset';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 55 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503878) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503880) AND `comments` = 'Ostarius - the pedestal ready for use and closed: it is to be used';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 2 AND `command` = 80 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503882) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503883) AND `comments` = 'Ostarius - the pedestal used by the rows: closed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 3 AND `command` = 4 AND `datalong` = 9 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503882) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503883) AND `comments` = 'Ostarius - the pedestal used by the rows: not in use';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 4 AND `command` = 81 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503882) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503883) AND `comments` = 'Ostarius - the pedestal used by the rows: just deactivated (it despawns for its respawn time)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 5 AND `command` = 80 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503881) AND `comments` = 'Ostarius - the pedestal used: active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 6 AND `command` = 4 AND `datalong` = 9 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503881) AND `comments` = 'Ostarius - the pedestal used: in use';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503851 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ostarius - the pedestal choice cleared';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503831 AND `delay` = 0 AND `priority` = 0 AND `command` = 14 AND `datalong` = 57005 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - the scan off its victim';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503831 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 16805 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - Conflagration on the victim, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503831 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503832 AND `datalong2` = 5001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - the scan again in 5 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503832 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 57005 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - Mortality Scan on the victim as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503832 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503831 AND `datalong2` = 11001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - Conflagration in 11 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503833 AND `delay` = 0 AND `priority` = 0 AND `command` = 55 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 100 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - no spell list (its C++ never casts it)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503833 AND `delay` = 0 AND `priority` = 1 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503834 AND `delay` = 0 AND `priority` = 0 AND `command` = 5 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - its casts stop';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503834 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - gone';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503835 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 4294967295 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 80935 AND `target_param2` = 500 AND `target_type` = 8 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - Ostarius within 500 yd: its number 2 one less';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503835 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gate Construct - its corpse gone at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503836 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503836 AND `datalong2` = 15501 AND `datalong3` = 0 AND `datalong4` = 25001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - again in 15.5-25 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503836 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24669 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 200 AND `target_param2` = 17 AND `target_type` = 36 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852)) `c`), 5503854) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503856) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503857) AND `comments` = 'Defense Sentry - not the frost phase, Ostarius within 500 yd: Rain of Fire on a random player within 200 yd, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503836 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 21367 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 200 AND `target_param2` = 17 AND `target_type` = 36 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852)) `c`), 5503854) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503855) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503858) AND `comments` = 'Defense Sentry - the frost phase, Ostarius within 500 yd: Blizzard on a random player within 200 yd, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503836 AND `delay` = 0 AND `priority` = 3 AND `command` = 115 AND `datalong` = 5503837 AND `datalong2` = 2501 AND `datalong3` = 0 AND `datalong4` = 3501 AND `target_param1` = 200 AND `target_param2` = 17 AND `target_type` = 36 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852)) `c`), 5503854) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503855) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503858) AND `comments` = 'Defense Sentry - after a Blizzard: Frost Breath in 2.5-3.5 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503837 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 22479 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - Frost Breath on itself, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 0 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33882118 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - not selectable, stunned, not attackable, unmoving';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 1 AND `command` = 2 AND `datalong` = 130 AND `datalong2` = 1127481344 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - its combat reach times 20 (the bits of the float)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 2 AND `command` = 2 AND `datalong` = 129 AND `datalong2` = 1109823324 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - its bounding radius times 20 (the bits of the float)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 3 AND `command` = 74 AND `datalong` = 31366 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - Root Forever';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 26638 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - the teleport visual on itself';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 5 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503838 AND `delay` = 0 AND `priority` = 6 AND `command` = 115 AND `datalong` = 5503836 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 8001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - the first cast in 0-8 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503839 AND `delay` = 0 AND `priority` = 0 AND `command` = 5 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - its casts stop';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503839 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Defense Sentry - gone';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503853 AND `delay` = 0 AND `priority` = 0 AND `command` = 10 AND `datalong` = 80935 AND `datalong2` = 30000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - -9637.72) < 0.01 AND ABS(`y` - -2787.4) < 0.01 AND ABS(`z` - 7.838) < 0.01 AND ABS(`o` - 0.001) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 76 AND `value1` = 1 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503877) AND `comments` = 'Uldum Pedestal - an alive player within 100 yd: Ostarius, 30 s or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503853 AND `delay` = 0 AND `priority` = 1 AND `command` = 68 AND `datalong` = 5503810 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 100 AND `target_param1` = 80935 AND `target_param2` = 100 AND `target_type` = 8 AND `data_flags` = 16 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 76 AND `value1` = 1 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503877) AND `comments` = 'Uldum Pedestal - every alive player within 100 yd goes on the threat list of Ostarius';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 76 AND `value1` = 1 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503877) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - an alive player within 100 yd: nothing more';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 1 AND `command` = 87 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the pedestal within 100 yd, activated: reset';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 55 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503878) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503880) AND `comments` = 'Uldum Pedestal - the pedestal ready for use and closed: it is to be used';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 3 AND `command` = 80 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503882) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503883) AND `comments` = 'Uldum Pedestal - the pedestal used by the rows: closed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 4 AND `command` = 4 AND `datalong` = 9 AND `datalong2` = 1 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503882) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503883) AND `comments` = 'Uldum Pedestal - the pedestal used by the rows: not in use';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 5 AND `command` = 81 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503882) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503883) AND `comments` = 'Uldum Pedestal - the pedestal used by the rows: just deactivated (it despawns for its respawn time)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 6 AND `command` = 80 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503881) AND `comments` = 'Uldum Pedestal - the pedestal used: active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 7 AND `command` = 4 AND `datalong` = 9 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503881) AND `comments` = 'Uldum Pedestal - the pedestal used: in use';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 142343 AND `target_param2` = 100 AND `target_type` = 11 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the pedestal choice cleared';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503852 AND `delay` = 0 AND `priority` = 9 AND `command` = 71 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 2565818 AND `target_param2` = 0 AND `target_type` = 9 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - no player: the lock reset, the pedestal bunny back';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503840 AND `delay` = 0 AND `priority` = 0 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - gone';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503841 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503804 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the text: Activating Gate Keeper to greet the guests...';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503841 AND `delay` = 0 AND `priority` = 1 AND `command` = 16 AND `datalong` = 30282 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the sound 30282';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503841 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503840 AND `datalong2` = 4000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the next step in 4000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503842 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503803 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the text: Plates authentication complete. Unlocking the gates...';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503842 AND `delay` = 0 AND `priority` = 1 AND `command` = 16 AND `datalong` = 30281 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the sound 30281';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503842 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503841 AND `datalong2` = 7000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the next step in 7000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503843 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503802 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the text: Plates present, scanning for item validation...';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503843 AND `delay` = 0 AND `priority` = 1 AND `command` = 16 AND `datalong` = 30280 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the sound 30280';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503843 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503842 AND `datalong2` = 6000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the next step in 6000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503844 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503801 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the text: Initiating unlock sequence...';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503844 AND `delay` = 0 AND `priority` = 1 AND `command` = 16 AND `datalong` = 30279 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the sound 30279';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503844 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5503843 AND `datalong2` = 4000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the next step in 4000 ms';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503845 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503844 AND `datalong2` = 2000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Uldum Pedestal - the unlock in 2 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503801 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503801 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - last phase, 5 s on: with a victim, rooted no more, melee again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503802 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503802 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro done, 6 s on: phase 1';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503803 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503803 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 8';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503804 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503851 AND `action2_script` = 5503804 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 7';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503805 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503805 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 6';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503806 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503806 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 5';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503807 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503807 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 4';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503808 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503808 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 3';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503809 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503809 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 2';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503810 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503810 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - the intro, step 1';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503811 AND `creature_id` = 80935 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 86 AND `value1` = -948772 AND `value2` = 0 AND `flags` = 2 AND `value3` = -948772 AND `value4` = -100) `c`), 5503836) AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503811 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - more than 150 yd east of home: evade';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503812 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 3000 AND `event_param2` = 3000 AND `event_param3` = 3000 AND `event_param4` = 3000 AND `action1_script` = 5503812 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - every 3 s: the victim out of melee reach is pulled';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503813 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 29 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503813 AND `action2_script` = 5503848 AND `action3_script` = 0 AND `comment` = 'Ostarius - phase 1 begins: Sandstorm, the portals';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503814 AND `creature_id` = 80935 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 70 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503838) AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503814 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - below 70 %: the next phase';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503815 AND `creature_id` = 80935 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503839) AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503815 AND `action2_script` = 5503849 AND `action3_script` = 5503850 AND `comment` = 'Ostarius - below 50 %: the next phase';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503816 AND `creature_id` = 80935 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 30 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503840) AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503816 AND `action2_script` = 5503847 AND `action3_script` = 0 AND `comment` = 'Ostarius - below 30 %: the next phase';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503817 AND `creature_id` = 80935 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 80 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503842) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503843) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503844) AND `value2` = 120 AND `flags` = 1 AND `value3` = 1 AND `value4` = 1) `c`), 5503845) AND `event_type` = 0 AND `event_inverse_phase_mask` = 17 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503817 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - phases 1-3, no hostile player within 120 yd: the evade yell, evade';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503818 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 17 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503818 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - phases 1-3: every portal brings a construct';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503819 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 29 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503848 AND `action2_script` = 5503819 AND `action3_script` = 0 AND `comment` = 'Ostarius - phase 1: the portal wave';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503820 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 23 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503849 AND `action2_script` = 5503820 AND `action3_script` = 5503850 AND `comment` = 'Ostarius - phase 3: the device wave';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503821 AND `creature_id` = 80935 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 65 AND `value1` = 10 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503846) AND `event_type` = 0 AND `event_inverse_phase_mask` = 15 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503821 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - phase 4, 10 % below the last stomp: Stomp';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503822 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 15 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 25001 AND `event_param4` = 53001 AND `action1_script` = 5503822 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - phase 4: Sonic Burst';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503823 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 15 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 15001 AND `event_param2` = 15001 AND `event_param3` = 15001 AND `event_param4` = 15001 AND `action1_script` = 5503823 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - phase 4: Chain Lightning on a player 15-30 yd off';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503824 AND `creature_id` = 80935 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 15 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503841) AND `event_type` = 0 AND `event_inverse_phase_mask` = 15 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503824 AND `action2_script` = 5503849 AND `action3_script` = 5503850 AND `comment` = 'Ostarius - phase 4 below 15 %: all defenses again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503825 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503846 AND `action2_script` = 5503847 AND `action3_script` = 5503825 AND `comment` = 'Ostarius - spawned: reset, rooted and stunned, the teleport visual';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503826 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503826 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - aggro: the intro';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503827 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503846 AND `action2_script` = 5503847 AND `action3_script` = 5503827 AND `comment` = 'Ostarius - evade: reset, its summons gone, the lock reset';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503828 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 21 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503846 AND `action2_script` = 5503847 AND `action3_script` = 5503828 AND `comment` = 'Ostarius - home: reset, rooted and stunned';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503829 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 50 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 0 AND `action1_script` = 5503829 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ostarius - a player killed: half the time a yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503830 AND `creature_id` = 80935 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503847 AND `action2_script` = 5503830 AND `action3_script` = 0 AND `comment` = 'Ostarius - death: the yell, the bunny dies';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503831 AND `creature_id` = 80938 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503831 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Gate Construct - 11 s into the scan: Conflagration';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503832 AND `creature_id` = 80938 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32904 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503832 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Gate Construct - the Mortality Scan';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503833 AND `creature_id` = 80938 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503833 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Gate Construct - spawned: no spell list, no melee';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503834 AND `creature_id` = 80938 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503834 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Gate Construct - evade: its casts stop, it is gone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503835 AND `creature_id` = 80938 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503835 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Gate Construct - death: Ostarius lists it no more';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503836 AND `creature_id` = 80939 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503836 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Defense Sentry - Rain of Fire or Blizzard on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503837 AND `creature_id` = 80939 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503837 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Defense Sentry - Frost Breath';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503838 AND `creature_id` = 80939 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503838 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Defense Sentry - spawned: stunned, rooted, the teleport visual, the first cast in 0-8 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503839 AND `creature_id` = 80939 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503839 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Defense Sentry - evade: its casts stop, it is gone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503840 AND `creature_id` = 80970 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503853 AND `action2_script` = 5503852 AND `action3_script` = 5503840 AND `comment` = 'Uldum Pedestal - the intro done: Ostarius for the players within 100 yd, else the pedestal back; then gone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503841 AND `creature_id` = 80970 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503841 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Uldum Pedestal - the unlock, step 4';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503842 AND `creature_id` = 80970 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503842 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Uldum Pedestal - the unlock, step 3';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503843 AND `creature_id` = 80970 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503843 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Uldum Pedestal - the unlock, step 2';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503844 AND `creature_id` = 80970 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503844 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Uldum Pedestal - the unlock, step 1';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503845 AND `creature_id` = 80970 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503845 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Uldum Pedestal - spawned: the unlock in 2 s';
DELETE FROM `broadcast_text`
WHERE `entry` = 5503801 AND `male_text` = 'Initiating unlock sequence...' AND `female_text` = '' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503801 OR `dataint2` = 5503801 OR `dataint3` = 5503801 OR `dataint4` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503801 OR `dataint2` = 5503801 OR `dataint3` = 5503801 OR `dataint4` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503801 OR `dataint2` = 5503801 OR `dataint3` = 5503801 OR `dataint4` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503801 OR `dataint2` = 5503801 OR `dataint3` = 5503801 OR `dataint4` = 5503801));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503802 AND `male_text` = 'Plates present, scanning for item validation...' AND `female_text` = '' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503802 OR `dataint2` = 5503802 OR `dataint3` = 5503802 OR `dataint4` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503802 OR `dataint2` = 5503802 OR `dataint3` = 5503802 OR `dataint4` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503802 OR `dataint2` = 5503802 OR `dataint3` = 5503802 OR `dataint4` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503802 OR `dataint2` = 5503802 OR `dataint3` = 5503802 OR `dataint4` = 5503802));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503803 AND `male_text` = 'Plates authentication complete. Unlocking the gates...' AND `female_text` = '' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503803 OR `dataint2` = 5503803 OR `dataint3` = 5503803 OR `dataint4` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503803 OR `dataint2` = 5503803 OR `dataint3` = 5503803 OR `dataint4` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503803 OR `dataint2` = 5503803 OR `dataint3` = 5503803 OR `dataint4` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503803 OR `dataint2` = 5503803 OR `dataint3` = 5503803 OR `dataint4` = 5503803));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503804 AND `male_text` = 'Activating Gate Keeper to greet the guests...' AND `female_text` = '' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503804 OR `dataint2` = 5503804 OR `dataint3` = 5503804 OR `dataint4` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503804 OR `dataint2` = 5503804 OR `dataint3` = 5503804 OR `dataint4` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503804 OR `dataint2` = 5503804 OR `dataint3` = 5503804 OR `dataint4` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503804 OR `dataint2` = 5503804 OR `dataint3` = 5503804 OR `dataint4` = 5503804));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503805 AND `male_text` = 'Welcome, honored guests, to the research facility.' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503805 OR `dataint2` = 5503805 OR `dataint3` = 5503805 OR `dataint4` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503805 OR `dataint2` = 5503805 OR `dataint3` = 5503805 OR `dataint4` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503805 OR `dataint2` = 5503805 OR `dataint3` = 5503805 OR `dataint4` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503805 OR `dataint2` = 5503805 OR `dataint3` = 5503805 OR `dataint4` = 5503805));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503806 AND `male_text` = 'Please wait for the initial scanning...' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503806 OR `dataint2` = 5503806 OR `dataint3` = 5503806 OR `dataint4` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503806 OR `dataint2` = 5503806 OR `dataint3` = 5503806 OR `dataint4` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503806 OR `dataint2` = 5503806 OR `dataint3` = 5503806 OR `dataint4` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503806 OR `dataint2` = 5503806 OR `dataint3` = 5503806 OR `dataint4` = 5503806));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503807 AND `male_text` = 'WARNING! Curse of the flesh detected!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503807 OR `dataint2` = 5503807 OR `dataint3` = 5503807 OR `dataint4` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503807 OR `dataint2` = 5503807 OR `dataint3` = 5503807 OR `dataint4` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503807 OR `dataint2` = 5503807 OR `dataint3` = 5503807 OR `dataint4` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503807 OR `dataint2` = 5503807 OR `dataint3` = 5503807 OR `dataint4` = 5503807));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503808 AND `male_text` = 'Initiating manual gate override... Gate locked successfully.' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503808 OR `dataint2` = 5503808 OR `dataint3` = 5503808 OR `dataint4` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503808 OR `dataint2` = 5503808 OR `dataint3` = 5503808 OR `dataint4` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503808 OR `dataint2` = 5503808 OR `dataint3` = 5503808 OR `dataint4` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503808 OR `dataint2` = 5503808 OR `dataint3` = 5503808 OR `dataint4` = 5503808));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503809 AND `male_text` = 'Activating defensive system for threat elimination.' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503809 OR `dataint2` = 5503809 OR `dataint3` = 5503809 OR `dataint4` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503809 OR `dataint2` = 5503809 OR `dataint3` = 5503809 OR `dataint4` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503809 OR `dataint2` = 5503809 OR `dataint3` = 5503809 OR `dataint4` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503809 OR `dataint2` = 5503809 OR `dataint3` = 5503809 OR `dataint4` = 5503809));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503810 AND `male_text` = 'Guardians, awaken and smite these intruders!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503810 OR `dataint2` = 5503810 OR `dataint3` = 5503810 OR `dataint4` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503810 OR `dataint2` = 5503810 OR `dataint3` = 5503810 OR `dataint4` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503810 OR `dataint2` = 5503810 OR `dataint3` = 5503810 OR `dataint4` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503810 OR `dataint2` = 5503810 OR `dataint3` = 5503810 OR `dataint4` = 5503810));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503811 AND `male_text` = 'Fire will burn your corruption!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503811 OR `dataint2` = 5503811 OR `dataint3` = 5503811 OR `dataint4` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503811 OR `dataint2` = 5503811 OR `dataint3` = 5503811 OR `dataint4` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503811 OR `dataint2` = 5503811 OR `dataint3` = 5503811 OR `dataint4` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503811 OR `dataint2` = 5503811 OR `dataint3` = 5503811 OR `dataint4` = 5503811));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503812 AND `male_text` = 'Elusive... Then face the might of the frost!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503812 OR `dataint2` = 5503812 OR `dataint3` = 5503812 OR `dataint4` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503812 OR `dataint2` = 5503812 OR `dataint3` = 5503812 OR `dataint4` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503812 OR `dataint2` = 5503812 OR `dataint3` = 5503812 OR `dataint4` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503812 OR `dataint2` = 5503812 OR `dataint3` = 5503812 OR `dataint4` = 5503812));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503813 AND `male_text` = 'Still you persist, servants of the old ones? Very well.' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503813 OR `dataint2` = 5503813 OR `dataint3` = 5503813 OR `dataint4` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503813 OR `dataint2` = 5503813 OR `dataint3` = 5503813 OR `dataint4` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503813 OR `dataint2` = 5503813 OR `dataint3` = 5503813 OR `dataint4` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503813 OR `dataint2` = 5503813 OR `dataint3` = 5503813 OR `dataint4` = 5503813));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503814 AND `male_text` = 'NO! I will not fail again!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503814 OR `dataint2` = 5503814 OR `dataint3` = 5503814 OR `dataint4` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503814 OR `dataint2` = 5503814 OR `dataint3` = 5503814 OR `dataint4` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503814 OR `dataint2` = 5503814 OR `dataint3` = 5503814 OR `dataint4` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503814 OR `dataint2` = 5503814 OR `dataint3` = 5503814 OR `dataint4` = 5503814));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503815 AND `male_text` = 'You will bring your own, undoing... it has already begun...' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503815 OR `dataint2` = 5503815 OR `dataint3` = 5503815 OR `dataint4` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503815 OR `dataint2` = 5503815 OR `dataint3` = 5503815 OR `dataint4` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503815 OR `dataint2` = 5503815 OR `dataint3` = 5503815 OR `dataint4` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503815 OR `dataint2` = 5503815 OR `dataint3` = 5503815 OR `dataint4` = 5503815));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503816 AND `male_text` = 'Hostile units are retreating. Deactivating defensive system.' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503816 OR `dataint2` = 5503816 OR `dataint3` = 5503816 OR `dataint4` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503816 OR `dataint2` = 5503816 OR `dataint3` = 5503816 OR `dataint4` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503816 OR `dataint2` = 5503816 OR `dataint3` = 5503816 OR `dataint4` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503816 OR `dataint2` = 5503816 OR `dataint3` = 5503816 OR `dataint4` = 5503816));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503817 AND `male_text` = 'So fragile.' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503817 OR `dataint2` = 5503817 OR `dataint3` = 5503817 OR `dataint4` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503817 OR `dataint2` = 5503817 OR `dataint3` = 5503817 OR `dataint4` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503817 OR `dataint2` = 5503817 OR `dataint3` = 5503817 OR `dataint4` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503817 OR `dataint2` = 5503817 OR `dataint3` = 5503817 OR `dataint4` = 5503817));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503818 AND `male_text` = 'You have failed!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503818 OR `dataint2` = 5503818 OR `dataint3` = 5503818 OR `dataint4` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503818 OR `dataint2` = 5503818 OR `dataint3` = 5503818 OR `dataint4` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503818 OR `dataint2` = 5503818 OR `dataint3` = 5503818 OR `dataint4` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503818 OR `dataint2` = 5503818 OR `dataint3` = 5503818 OR `dataint4` = 5503818));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503819 AND `male_text` = 'None shall pass!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503819 OR `dataint2` = 5503819 OR `dataint3` = 5503819 OR `dataint4` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503819 OR `dataint2` = 5503819 OR `dataint3` = 5503819 OR `dataint4` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503819 OR `dataint2` = 5503819 OR `dataint3` = 5503819 OR `dataint4` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503819 OR `dataint2` = 5503819 OR `dataint3` = 5503819 OR `dataint4` = 5503819));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503820 AND `male_text` = 'It had to be done.' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503820 OR `dataint2` = 5503820 OR `dataint3` = 5503820 OR `dataint4` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503820 OR `dataint2` = 5503820 OR `dataint3` = 5503820 OR `dataint4` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503820 OR `dataint2` = 5503820 OR `dataint3` = 5503820 OR `dataint4` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503820 OR `dataint2` = 5503820 OR `dataint3` = 5503820 OR `dataint4` = 5503820));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503821 AND `male_text` = 'Ostarius reactivates all defenses out of desperation!' AND `female_text` = '' AND `chat_type` = 3 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503821 OR `dataint2` = 5503821 OR `dataint3` = 5503821 OR `dataint4` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503821 OR `dataint2` = 5503821 OR `dataint3` = 5503821 OR `dataint4` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503821 OR `dataint2` = 5503821 OR `dataint3` = 5503821 OR `dataint4` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503821 OR `dataint2` = 5503821 OR `dataint3` = 5503821 OR `dataint4` = 5503821));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503822 AND `male_text` = 'Your bags are full!' AND `female_text` = '' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503822 OR `dataint2` = 5503822 OR `dataint3` = 5503822 OR `dataint4` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503822 OR `dataint2` = 5503822 OR `dataint3` = 5503822 OR `dataint4` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503822 OR `dataint2` = 5503822 OR `dataint3` = 5503822 OR `dataint4` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503822 OR `dataint2` = 5503822 OR `dataint3` = 5503822 OR `dataint4` = 5503822));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503823 AND `male_text` = 'Ostarius is on cooldown and cannot be summoned yet.' AND `female_text` = '' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503823 OR `dataint2` = 5503823 OR `dataint3` = 5503823 OR `dataint4` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503823 OR `dataint2` = 5503823 OR `dataint3` = 5503823 OR `dataint4` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503823 OR `dataint2` = 5503823 OR `dataint3` = 5503823 OR `dataint4` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503823 OR `dataint2` = 5503823 OR `dataint3` = 5503823 OR `dataint4` = 5503823));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503824 AND `male_text` = 'Ostarius cooldown has been reset.' AND `female_text` = '' AND `chat_type` = 0 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503824 OR `dataint2` = 5503824 OR `dataint3` = 5503824 OR `dataint4` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND (`dataint` = 5503824 OR `dataint2` = 5503824 OR `dataint3` = 5503824 OR `dataint4` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `command` = 0 AND (`dataint` = 5503824 OR `dataint2` = 5503824 OR `dataint3` = 5503824 OR `dataint4` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `command` = 0 AND (`dataint` = 5503824 OR `dataint2` = 5503824 OR `dataint3` = 5503824 OR `dataint4` = 5503824));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503899 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503869) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40106 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503891) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40106 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503893) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40114 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503892) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40114 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503894)) `c`), 5503895) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 45 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503896) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `flags` = 1 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503890) AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503899)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503899) OR (`command` IN (61, 63, 69) AND 5503899 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503899) OR (`command` IN (68, 151) AND `dataint` = 5503899))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503899 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503899) OR (c.`type` = 80 AND c.`value1` = 5503899));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503898 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503868) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40106 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503891) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40106 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503893) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40114 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503892) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40114 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503894)) `c`), 5503895) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 45 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503896) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503889) AND `value4` = 0) `c`), 5503897) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503898)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503898) OR (`command` IN (61, 63, 69) AND 5503898 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503898) OR (`command` IN (68, 151) AND `dataint` = 5503898))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503898 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503898) OR (c.`type` = 80 AND c.`value1` = 5503898));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503897 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40106 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503891) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40106 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503893) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40114 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503892) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40114 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503894)) `c`), 5503895) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 45 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503896) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503889) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503897)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503897) OR (`command` IN (61, 63, 69) AND 5503897 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503897) OR (`command` IN (68, 151) AND `dataint` = 5503897))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503897 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503897) OR (c.`type` = 80 AND c.`value1` = 5503897));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503896 AND `type` = 45 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503896)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503896) OR (`command` IN (61, 63, 69) AND 5503896 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503896) OR (`command` IN (68, 151) AND `dataint` = 5503896))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503896 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503896) OR (c.`type` = 80 AND c.`value1` = 5503896));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503895 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40106 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503891) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40106 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503893) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 40114 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503892) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 40114 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503894) AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503895)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503895) OR (`command` IN (61, 63, 69) AND 5503895 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503895) OR (`command` IN (68, 151) AND `dataint` = 5503895))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503895 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503895) OR (c.`type` = 80 AND c.`value1` = 5503895));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503894 AND `type` = 8 AND `value1` = 40114 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503894)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503894) OR (`command` IN (61, 63, 69) AND 5503894 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503894) OR (`command` IN (68, 151) AND `dataint` = 5503894))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503894 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503894) OR (c.`type` = 80 AND c.`value1` = 5503894));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503893 AND `type` = 8 AND `value1` = 40106 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503893)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503893) OR (`command` IN (61, 63, 69) AND 5503893 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503893) OR (`command` IN (68, 151) AND `dataint` = 5503893))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503893 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503893) OR (c.`type` = 80 AND c.`value1` = 5503893));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503892 AND `type` = 9 AND `value1` = 40114 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503892)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503892) OR (`command` IN (61, 63, 69) AND 5503892 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503892) OR (`command` IN (68, 151) AND `dataint` = 5503892))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503892 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503892) OR (c.`type` = 80 AND c.`value1` = 5503892));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503891 AND `type` = 9 AND `value1` = 40106 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503891)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503891) OR (`command` IN (61, 63, 69) AND 5503891 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503891) OR (`command` IN (68, 151) AND `dataint` = 5503891))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503891 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503891) OR (c.`type` = 80 AND c.`value1` = 5503891));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503890 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503890)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503890) OR (`command` IN (61, 63, 69) AND 5503890 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503890) OR (`command` IN (68, 151) AND `dataint` = 5503890))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503890 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503890) OR (c.`type` = 80 AND c.`value1` = 5503890));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503889 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503887) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503888) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503889)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503889) OR (`command` IN (61, 63, 69) AND 5503889 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503889) OR (`command` IN (68, 151) AND `dataint` = 5503889))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503889 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503889) OR (c.`type` = 80 AND c.`value1` = 5503889));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503888 AND `type` = 20 AND `value1` = 80935 AND `value2` = 150 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503888)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503888) OR (`command` IN (61, 63, 69) AND 5503888 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503888) OR (`command` IN (68, 151) AND `dataint` = 5503888))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503888 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503888) OR (c.`type` = 80 AND c.`value1` = 5503888));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503887 AND `type` = 20 AND `value1` = 80969 AND `value2` = 10 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503887)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503887) OR (`command` IN (61, 63, 69) AND 5503887 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503887) OR (`command` IN (68, 151) AND `dataint` = 5503887))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503887 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503887) OR (c.`type` = 80 AND c.`value1` = 5503887));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503886 AND `type` = 2 AND `value1` = 60103 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503886)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503886) OR (`command` IN (61, 63, 69) AND 5503886 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503886) OR (`command` IN (68, 151) AND `dataint` = 5503886))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503886 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503886) OR (c.`type` = 80 AND c.`value1` = 5503886));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503885 AND `type` = 2 AND `value1` = 60102 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503885)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503885) OR (`command` IN (61, 63, 69) AND 5503885 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503885) OR (`command` IN (68, 151) AND `dataint` = 5503885))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503885 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503885) OR (c.`type` = 80 AND c.`value1` = 5503885));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503884 AND `type` = 24 AND `value1` = 1 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503884)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503884) OR (`command` IN (61, 63, 69) AND 5503884 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503884) OR (`command` IN (68, 151) AND `dataint` = 5503884))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503884 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503884) OR (c.`type` = 80 AND c.`value1` = 5503884));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503883 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503882) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503883)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503883) OR (`command` IN (61, 63, 69) AND 5503883 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503883) OR (`command` IN (68, 151) AND `dataint` = 5503883))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503883 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503883) OR (c.`type` = 80 AND c.`value1` = 5503883));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503882 AND `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503882)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503882) OR (`command` IN (61, 63, 69) AND 5503882 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503882) OR (`command` IN (68, 151) AND `dataint` = 5503882))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503882 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503882) OR (c.`type` = 80 AND c.`value1` = 5503882));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503881 AND `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503881)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503881) OR (`command` IN (61, 63, 69) AND 5503881 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503881) OR (`command` IN (68, 151) AND `dataint` = 5503881))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503881 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503881) OR (c.`type` = 80 AND c.`value1` = 5503881));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503880 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503879) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 55 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503878) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503880)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503880) OR (`command` IN (61, 63, 69) AND 5503880 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503880) OR (`command` IN (68, 151) AND `dataint` = 5503880))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503880 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503880) OR (c.`type` = 80 AND c.`value1` = 5503880));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503879 AND `type` = 49 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503879)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503879) OR (`command` IN (61, 63, 69) AND 5503879 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503879) OR (`command` IN (68, 151) AND `dataint` = 5503879))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503879 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503879) OR (c.`type` = 80 AND c.`value1` = 5503879));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503878 AND `type` = 55 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503878)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503878) OR (`command` IN (61, 63, 69) AND 5503878 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503878) OR (`command` IN (68, 151) AND `dataint` = 5503878))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503878 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503878) OR (c.`type` = 80 AND c.`value1` = 5503878));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503877 AND `type` = 76 AND `value1` = 1 AND `value2` = 100 AND `value3` = 0 AND `value4` = 1 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503877)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503877) OR (`command` IN (61, 63, 69) AND 5503877 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503877) OR (`command` IN (68, 151) AND `dataint` = 5503877))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503877 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503877) OR (c.`type` = 80 AND c.`value1` = 5503877));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503876 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503869) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 2946 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503870) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 2966 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503871) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 7918 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503872) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503874) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503875) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503876)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503876) OR (`command` IN (61, 63, 69) AND 5503876 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503876) OR (`command` IN (68, 151) AND `dataint` = 5503876))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503876 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503876) OR (c.`type` = 80 AND c.`value1` = 5503876));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503875 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 2946 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503870) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 2966 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503871) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 7918 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503872) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0) `c`), 5503874) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503875)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503875) OR (`command` IN (61, 63, 69) AND 5503875 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503875) OR (`command` IN (68, 151) AND `dataint` = 5503875))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503875 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503875) OR (c.`type` = 80 AND c.`value1` = 5503875));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503874 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 8 AND `value1` = 2966 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503871) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 7918 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503872) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503873) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503874)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503874) OR (`command` IN (61, 63, 69) AND 5503874 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503874) OR (`command` IN (68, 151) AND `dataint` = 5503874))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503874 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503874) OR (c.`type` = 80 AND c.`value1` = 5503874));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503873 AND `type` = 20 AND `value1` = 80970 AND `value2` = 10 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503873)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503873) OR (`command` IN (61, 63, 69) AND 5503873 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503873) OR (`command` IN (68, 151) AND `dataint` = 5503873))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503873 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503873) OR (c.`type` = 80 AND c.`value1` = 5503873));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503872 AND `type` = 20 AND `value1` = 7918 AND `value2` = 10 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503872)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503872) OR (`command` IN (61, 63, 69) AND 5503872 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503872) OR (`command` IN (68, 151) AND `dataint` = 5503872))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503872 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503872) OR (c.`type` = 80 AND c.`value1` = 5503872));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503871 AND `type` = 8 AND `value1` = 2966 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503871)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503871) OR (`command` IN (61, 63, 69) AND 5503871 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503871) OR (`command` IN (68, 151) AND `dataint` = 5503871))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503871 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503871) OR (c.`type` = 80 AND c.`value1` = 5503871));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503870 AND `type` = 8 AND `value1` = 2946 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503870)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503870) OR (`command` IN (61, 63, 69) AND 5503870 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503870) OR (`command` IN (68, 151) AND `dataint` = 5503870))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503870 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503870) OR (c.`type` = 80 AND c.`value1` = 5503870));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503869 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503869)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503869) OR (`command` IN (61, 63, 69) AND 5503869 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503869) OR (`command` IN (68, 151) AND `dataint` = 5503869))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503869 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503869) OR (c.`type` = 80 AND c.`value1` = 5503869));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503868 AND `type` = -2 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503866) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503867) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503868)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503868) OR (`command` IN (61, 63, 69) AND 5503868 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503868) OR (`command` IN (68, 151) AND `dataint` = 5503868))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503868 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503868) OR (c.`type` = 80 AND c.`value1` = 5503868));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503867 AND `type` = 9 AND `value1` = 2966 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503867)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503867) OR (`command` IN (61, 63, 69) AND 5503867 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503867) OR (`command` IN (68, 151) AND `dataint` = 5503867))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503867 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503867) OR (c.`type` = 80 AND c.`value1` = 5503867));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503866 AND `type` = 9 AND `value1` = 2946 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503866)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503866) OR (`command` IN (61, 63, 69) AND 5503866 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503866) OR (`command` IN (68, 151) AND `dataint` = 5503866))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503866 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503866) OR (c.`type` = 80 AND c.`value1` = 5503866));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503865 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503864) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`), 5503863) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503865)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503865) OR (`command` IN (61, 63, 69) AND 5503865 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503865) OR (`command` IN (68, 151) AND `dataint` = 5503865))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503865 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503865) OR (c.`type` = 80 AND c.`value1` = 5503865));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503864 AND `type` = 62 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503864)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503864) OR (`command` IN (61, 63, 69) AND 5503864 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503864) OR (`command` IN (68, 151) AND `dataint` = 5503864))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503864 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503864) OR (c.`type` = 80 AND c.`value1` = 5503864));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503863 AND `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `value3` = 12 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503863)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503863) OR (`command` IN (61, 63, 69) AND 5503863 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503863) OR (`command` IN (68, 151) AND `dataint` = 5503863))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503863 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503863) OR (c.`type` = 80 AND c.`value1` = 5503863));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503862 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 77 AND `value1` = 16 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503860) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 90 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503861) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503862)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503862) OR (`command` IN (61, 63, 69) AND 5503862 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503862) OR (`command` IN (68, 151) AND `dataint` = 5503862))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503862 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503862) OR (c.`type` = 80 AND c.`value1` = 5503862));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503861 AND `type` = 90 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503861)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503861) OR (`command` IN (61, 63, 69) AND 5503861 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503861) OR (`command` IN (68, 151) AND `dataint` = 5503861))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503861 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503861) OR (c.`type` = 80 AND c.`value1` = 5503861));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503860 AND `type` = 77 AND `value1` = 16 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503860)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503860) OR (`command` IN (61, 63, 69) AND 5503860 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503860) OR (`command` IN (68, 151) AND `dataint` = 5503860))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503860 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503860) OR (c.`type` = 80 AND c.`value1` = 5503860));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503859 AND `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503859)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503859) OR (`command` IN (61, 63, 69) AND 5503859 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503859) OR (`command` IN (68, 151) AND `dataint` = 5503859))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503859 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503859) OR (c.`type` = 80 AND c.`value1` = 5503859));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503858 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852)) `c`), 5503854) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503855) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503858)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503858) OR (`command` IN (61, 63, 69) AND 5503858 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503858) OR (`command` IN (68, 151) AND `dataint` = 5503858))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503858 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503858) OR (c.`type` = 80 AND c.`value1` = 5503858));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503857 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852)) `c`), 5503854) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5503856) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503857)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503857) OR (`command` IN (61, 63, 69) AND 5503857 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503857) OR (`command` IN (68, 151) AND `dataint` = 5503857))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503857 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503857) OR (c.`type` = 80 AND c.`value1` = 5503857));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503856 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503856)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503856) OR (`command` IN (61, 63, 69) AND 5503856 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503856) OR (`command` IN (68, 151) AND `dataint` = 5503856))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503856 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503856) OR (c.`type` = 80 AND c.`value1` = 5503856));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503855 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503855)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503855) OR (`command` IN (61, 63, 69) AND 5503855 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503855) OR (`command` IN (68, 151) AND `dataint` = 5503855))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503855 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503855) OR (c.`type` = 80 AND c.`value1` = 5503855));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503854 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503852) AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503854)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503854) OR (`command` IN (61, 63, 69) AND 5503854 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503854) OR (`command` IN (68, 151) AND `dataint` = 5503854))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503854 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503854) OR (c.`type` = 80 AND c.`value1` = 5503854));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503853 AND `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503853)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503853) OR (`command` IN (61, 63, 69) AND 5503853 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503853) OR (`command` IN (68, 151) AND `dataint` = 5503853))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503853 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503853) OR (c.`type` = 80 AND c.`value1` = 5503853));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503852 AND `type` = 20 AND `value1` = 80935 AND `value2` = 500 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503852)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503852) OR (`command` IN (61, 63, 69) AND 5503852 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503852) OR (`command` IN (68, 151) AND `dataint` = 5503852))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503852 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503852) OR (c.`type` = 80 AND c.`value1` = 5503852));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503851 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503847) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503848) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503849) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 15 AND `value2` = 1 AND `flags` = 0 AND `value3` = 5 AND `value4` = 0) `c`), 5503850) AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503851)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503851) OR (`command` IN (61, 63, 69) AND 5503851 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503851) OR (`command` IN (68, 151) AND `dataint` = 5503851))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503851 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503851) OR (c.`type` = 80 AND c.`value1` = 5503851));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503850 AND `type` = 38 AND `value1` = 15 AND `value2` = 1 AND `value3` = 5 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503850)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503850) OR (`command` IN (61, 63, 69) AND 5503850 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503850) OR (`command` IN (68, 151) AND `dataint` = 5503850))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503850 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503850) OR (c.`type` = 80 AND c.`value1` = 5503850));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503849 AND `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503849)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503849) OR (`command` IN (61, 63, 69) AND 5503849 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503849) OR (`command` IN (68, 151) AND `dataint` = 5503849))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503849 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503849) OR (c.`type` = 80 AND c.`value1` = 5503849));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503848 AND `type` = 37 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503848)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503848) OR (`command` IN (61, 63, 69) AND 5503848 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503848) OR (`command` IN (68, 151) AND `dataint` = 5503848))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503848 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503848) OR (c.`type` = 80 AND c.`value1` = 5503848));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503847 AND `type` = 44 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503847)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503847) OR (`command` IN (61, 63, 69) AND 5503847 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503847) OR (`command` IN (68, 151) AND `dataint` = 5503847))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503847 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503847) OR (c.`type` = 80 AND c.`value1` = 5503847));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503846 AND `type` = 65 AND `value1` = 10 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503846)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503846) OR (`command` IN (61, 63, 69) AND 5503846 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503846) OR (`command` IN (68, 151) AND `dataint` = 5503846))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503846 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503846) OR (c.`type` = 80 AND c.`value1` = 5503846));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503845 AND `type` = 80 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503842) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503843) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503844) AND `value2` = 120 AND `value3` = 1 AND `value4` = 1 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503845)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503845) OR (`command` IN (61, 63, 69) AND 5503845 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503845) OR (`command` IN (68, 151) AND `dataint` = 5503845))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503845 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503845) OR (c.`type` = 80 AND c.`value1` = 5503845));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503844 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503842) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503843) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503844)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503844) OR (`command` IN (61, 63, 69) AND 5503844 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503844) OR (`command` IN (68, 151) AND `dataint` = 5503844))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503844 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503844) OR (c.`type` = 80 AND c.`value1` = 5503844));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503843 AND `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503843)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503843) OR (`command` IN (61, 63, 69) AND 5503843 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503843) OR (`command` IN (68, 151) AND `dataint` = 5503843))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503843 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503843) OR (c.`type` = 80 AND c.`value1` = 5503843));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503842 AND `type` = 44 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503842)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503842) OR (`command` IN (61, 63, 69) AND 5503842 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503842) OR (`command` IN (68, 151) AND `dataint` = 5503842))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503842 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503842) OR (c.`type` = 80 AND c.`value1` = 5503842));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503841 AND `type` = 41 AND `value1` = 15 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503841)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503841) OR (`command` IN (61, 63, 69) AND 5503841 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503841) OR (`command` IN (68, 151) AND `dataint` = 5503841))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503841 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503841) OR (c.`type` = 80 AND c.`value1` = 5503841));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503840 AND `type` = 41 AND `value1` = 30 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503840)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503840) OR (`command` IN (61, 63, 69) AND 5503840 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503840) OR (`command` IN (68, 151) AND `dataint` = 5503840))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503840 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503840) OR (c.`type` = 80 AND c.`value1` = 5503840));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503839 AND `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503839)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503839) OR (`command` IN (61, 63, 69) AND 5503839 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503839) OR (`command` IN (68, 151) AND `dataint` = 5503839))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503839 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503839) OR (c.`type` = 80 AND c.`value1` = 5503839));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503838 AND `type` = 41 AND `value1` = 70 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503838)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503838) OR (`command` IN (61, 63, 69) AND 5503838 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503838) OR (`command` IN (68, 151) AND `dataint` = 5503838))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503838 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503838) OR (c.`type` = 80 AND c.`value1` = 5503838));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503837 AND `type` = 75 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503837)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503837) OR (`command` IN (61, 63, 69) AND 5503837 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503837) OR (`command` IN (68, 151) AND `dataint` = 5503837))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503837 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503837) OR (c.`type` = 80 AND c.`value1` = 5503837));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503836 AND `type` = 86 AND `value1` = -948772 AND `value2` = 0 AND `value3` = -948772 AND `value4` = -100 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503836)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503836) OR (`command` IN (61, 63, 69) AND 5503836 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503836) OR (`command` IN (68, 151) AND `dataint` = 5503836))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503836 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503836) OR (c.`type` = 80 AND c.`value1` = 5503836));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503835 AND `type` = 71 AND `value1` = 3 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503835)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503835) OR (`command` IN (61, 63, 69) AND 5503835 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503835) OR (`command` IN (68, 151) AND `dataint` = 5503835))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503835 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503835) OR (c.`type` = 80 AND c.`value1` = 5503835));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503834 AND `type` = 71 AND `value1` = 3 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503834)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503834) OR (`command` IN (61, 63, 69) AND 5503834 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503834) OR (`command` IN (68, 151) AND `dataint` = 5503834))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503834 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503834) OR (c.`type` = 80 AND c.`value1` = 5503834));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503833 AND `type` = 71 AND `value1` = 2 AND `value2` = 49 AND `value3` = 2 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503833)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503833) OR (`command` IN (61, 63, 69) AND 5503833 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503833) OR (`command` IN (68, 151) AND `dataint` = 5503833))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503833 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503833) OR (c.`type` = 80 AND c.`value1` = 5503833));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503832 AND `type` = 71 AND `value1` = 0 AND `value2` = 29 AND `value3` = 2 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503832)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503832) OR (`command` IN (61, 63, 69) AND 5503832 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503832) OR (`command` IN (68, 151) AND `dataint` = 5503832))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503832 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503832) OR (c.`type` = 80 AND c.`value1` = 5503832));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503831 AND `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `value3` = 2 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503831)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503831) OR (`command` IN (61, 63, 69) AND 5503831 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503831) OR (`command` IN (68, 151) AND `dataint` = 5503831))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503831 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503831) OR (c.`type` = 80 AND c.`value1` = 5503831));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503830 AND `type` = 71 AND `value1` = 1 AND `value2` = 30 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503830)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503830) OR (`command` IN (61, 63, 69) AND 5503830 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503830) OR (`command` IN (68, 151) AND `dataint` = 5503830))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503830 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503830) OR (c.`type` = 80 AND c.`value1` = 5503830));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503829 AND `type` = 71 AND `value1` = 1 AND `value2` = 29 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503829)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503829) OR (`command` IN (61, 63, 69) AND 5503829 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503829) OR (`command` IN (68, 151) AND `dataint` = 5503829))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503829 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503829) OR (c.`type` = 80 AND c.`value1` = 5503829));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503828 AND `type` = 71 AND `value1` = 1 AND `value2` = 28 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503828)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503828) OR (`command` IN (61, 63, 69) AND 5503828 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503828) OR (`command` IN (68, 151) AND `dataint` = 5503828))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503828 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503828) OR (c.`type` = 80 AND c.`value1` = 5503828));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503827 AND `type` = 71 AND `value1` = 1 AND `value2` = 27 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503827)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503827) OR (`command` IN (61, 63, 69) AND 5503827 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503827) OR (`command` IN (68, 151) AND `dataint` = 5503827))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503827 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503827) OR (c.`type` = 80 AND c.`value1` = 5503827));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503826 AND `type` = 71 AND `value1` = 1 AND `value2` = 26 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503826)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503826) OR (`command` IN (61, 63, 69) AND 5503826 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503826) OR (`command` IN (68, 151) AND `dataint` = 5503826))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503826 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503826) OR (c.`type` = 80 AND c.`value1` = 5503826));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503825 AND `type` = 71 AND `value1` = 1 AND `value2` = 25 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503825)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503825) OR (`command` IN (61, 63, 69) AND 5503825 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503825) OR (`command` IN (68, 151) AND `dataint` = 5503825))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503825 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503825) OR (c.`type` = 80 AND c.`value1` = 5503825));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503824 AND `type` = 71 AND `value1` = 1 AND `value2` = 24 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503824)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503824) OR (`command` IN (61, 63, 69) AND 5503824 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503824) OR (`command` IN (68, 151) AND `dataint` = 5503824))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503824 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503824) OR (c.`type` = 80 AND c.`value1` = 5503824));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503823 AND `type` = 71 AND `value1` = 1 AND `value2` = 23 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503823)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503823) OR (`command` IN (61, 63, 69) AND 5503823 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503823) OR (`command` IN (68, 151) AND `dataint` = 5503823))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503823 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503823) OR (c.`type` = 80 AND c.`value1` = 5503823));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503822 AND `type` = 71 AND `value1` = 1 AND `value2` = 22 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503822)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503822) OR (`command` IN (61, 63, 69) AND 5503822 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503822) OR (`command` IN (68, 151) AND `dataint` = 5503822))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503822 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503822) OR (c.`type` = 80 AND c.`value1` = 5503822));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503821 AND `type` = 71 AND `value1` = 1 AND `value2` = 21 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503821)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503821) OR (`command` IN (61, 63, 69) AND 5503821 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503821) OR (`command` IN (68, 151) AND `dataint` = 5503821))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503821 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503821) OR (c.`type` = 80 AND c.`value1` = 5503821));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503820 AND `type` = 71 AND `value1` = 1 AND `value2` = 20 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503820)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503820) OR (`command` IN (61, 63, 69) AND 5503820 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503820) OR (`command` IN (68, 151) AND `dataint` = 5503820))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503820 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503820) OR (c.`type` = 80 AND c.`value1` = 5503820));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503819 AND `type` = 71 AND `value1` = 1 AND `value2` = 19 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503819)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503819) OR (`command` IN (61, 63, 69) AND 5503819 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503819) OR (`command` IN (68, 151) AND `dataint` = 5503819))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503819 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503819) OR (c.`type` = 80 AND c.`value1` = 5503819));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503818 AND `type` = 71 AND `value1` = 1 AND `value2` = 18 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503818)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503818) OR (`command` IN (61, 63, 69) AND 5503818 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503818) OR (`command` IN (68, 151) AND `dataint` = 5503818))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503818 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503818) OR (c.`type` = 80 AND c.`value1` = 5503818));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503817 AND `type` = 71 AND `value1` = 1 AND `value2` = 17 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503817)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503817) OR (`command` IN (61, 63, 69) AND 5503817 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503817) OR (`command` IN (68, 151) AND `dataint` = 5503817))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503817 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503817) OR (c.`type` = 80 AND c.`value1` = 5503817));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503816 AND `type` = 71 AND `value1` = 1 AND `value2` = 16 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503816)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503816) OR (`command` IN (61, 63, 69) AND 5503816 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503816) OR (`command` IN (68, 151) AND `dataint` = 5503816))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503816 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503816) OR (c.`type` = 80 AND c.`value1` = 5503816));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503815 AND `type` = 71 AND `value1` = 1 AND `value2` = 15 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503815)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503815) OR (`command` IN (61, 63, 69) AND 5503815 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503815) OR (`command` IN (68, 151) AND `dataint` = 5503815))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503815 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503815) OR (c.`type` = 80 AND c.`value1` = 5503815));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503814 AND `type` = 71 AND `value1` = 1 AND `value2` = 14 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503814)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503814) OR (`command` IN (61, 63, 69) AND 5503814 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503814) OR (`command` IN (68, 151) AND `dataint` = 5503814))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503814 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503814) OR (c.`type` = 80 AND c.`value1` = 5503814));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503813 AND `type` = 71 AND `value1` = 1 AND `value2` = 13 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503813)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503813) OR (`command` IN (61, 63, 69) AND 5503813 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503813) OR (`command` IN (68, 151) AND `dataint` = 5503813))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503813 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503813) OR (c.`type` = 80 AND c.`value1` = 5503813));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503812 AND `type` = 71 AND `value1` = 1 AND `value2` = 12 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503812)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503812) OR (`command` IN (61, 63, 69) AND 5503812 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503812) OR (`command` IN (68, 151) AND `dataint` = 5503812))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503812 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503812) OR (c.`type` = 80 AND c.`value1` = 5503812));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503811 AND `type` = 71 AND `value1` = 1 AND `value2` = 11 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503811)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503811) OR (`command` IN (61, 63, 69) AND 5503811 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503811) OR (`command` IN (68, 151) AND `dataint` = 5503811))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503811 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503811) OR (c.`type` = 80 AND c.`value1` = 5503811));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503810 AND `type` = 71 AND `value1` = 1 AND `value2` = 10 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503810)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503810) OR (`command` IN (61, 63, 69) AND 5503810 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503810) OR (`command` IN (68, 151) AND `dataint` = 5503810))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503810 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503810) OR (c.`type` = 80 AND c.`value1` = 5503810));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503809 AND `type` = 71 AND `value1` = 1 AND `value2` = 9 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503809)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503809) OR (`command` IN (61, 63, 69) AND 5503809 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503809) OR (`command` IN (68, 151) AND `dataint` = 5503809))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503809 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503809) OR (c.`type` = 80 AND c.`value1` = 5503809));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503808 AND `type` = 71 AND `value1` = 1 AND `value2` = 8 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503808)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503808) OR (`command` IN (61, 63, 69) AND 5503808 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503808) OR (`command` IN (68, 151) AND `dataint` = 5503808))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503808 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503808) OR (c.`type` = 80 AND c.`value1` = 5503808));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503807 AND `type` = 71 AND `value1` = 1 AND `value2` = 7 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503807)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503807) OR (`command` IN (61, 63, 69) AND 5503807 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503807) OR (`command` IN (68, 151) AND `dataint` = 5503807))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503807 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503807) OR (c.`type` = 80 AND c.`value1` = 5503807));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503806 AND `type` = 71 AND `value1` = 1 AND `value2` = 6 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503806)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503806) OR (`command` IN (61, 63, 69) AND 5503806 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503806) OR (`command` IN (68, 151) AND `dataint` = 5503806))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503806 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503806) OR (c.`type` = 80 AND c.`value1` = 5503806));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503805 AND `type` = 71 AND `value1` = 1 AND `value2` = 5 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503805)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503805) OR (`command` IN (61, 63, 69) AND 5503805 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503805) OR (`command` IN (68, 151) AND `dataint` = 5503805))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503805 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503805) OR (c.`type` = 80 AND c.`value1` = 5503805));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503804 AND `type` = 71 AND `value1` = 1 AND `value2` = 4 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503804)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503804) OR (`command` IN (61, 63, 69) AND 5503804 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503804) OR (`command` IN (68, 151) AND `dataint` = 5503804))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503804 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503804) OR (c.`type` = 80 AND c.`value1` = 5503804));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503803 AND `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503803)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503803) OR (`command` IN (61, 63, 69) AND 5503803 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503803) OR (`command` IN (68, 151) AND `dataint` = 5503803))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503803 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503803) OR (c.`type` = 80 AND c.`value1` = 5503803));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503802 AND `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503802)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503802) OR (`command` IN (61, 63, 69) AND 5503802 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503802) OR (`command` IN (68, 151) AND `dataint` = 5503802))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503802 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503802) OR (c.`type` = 80 AND c.`value1` = 5503802));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503801 AND `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503801)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503801) OR (`command` IN (61, 63, 69) AND 5503801 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503801) OR (`command` IN (68, 151) AND `dataint` = 5503801))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503801 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503801) OR (c.`type` = 80 AND c.`value1` = 5503801));
