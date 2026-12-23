-- Puts back what scourge_invasion_as_rows.sql changed: undo/sx_rows_undo.sql (the undo of the package).
-- 2026-11-21 Scourge Invasion, undo of the rows of mod-event-scourge-invasion: the seven creatures' ai_name back to
-- empty (only where the row is the one the rows set), their events, steps and generic steps deleted by their full
-- values, then each condition by its id and values, only once nothing names it. Every world that took the update;
-- restart the world server after it. Safe to run twice.
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 20100 AND `display_id1` = 7555 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Flameshocker' AND `subname` = 'Spawn Point' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 1 AND `health_max` = 1 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 1866 AND `faction` = 35 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 1) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 40) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 0) < 0.01 AND ABS(`dmg_max` - 0) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 0 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2147500032 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 32898 AND `phase_quest_id` = 0 AND `script_name` = 'npc_flameshocker_spawn_point';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 20099 AND `display_id1` = 14697 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Pallid Horror' AND `subname` = 'Spawn Point' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 1 AND `health_max` = 1 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 0 AND `faction` = 35 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 1) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 40) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 0) < 0.01 AND ABS(`dmg_max` - 0) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 0 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 130 AND `phase_quest_id` = 0 AND `script_name` = 'npc_horror_pallid_spawn_point';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16383 AND `display_id1` = 7555 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Flameshocker' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 53 AND `level_max` = 55 AND `health_min` = 28623 AND `health_max` = 30503 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3271 AND `faction` = 1634 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 1 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 107.207) < 0.01 AND ABS(`dmg_max` - 144.906) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 16383 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8405008 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_flameshocker';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16394 AND `display_id1` = 14697 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Pallid Horror' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 100716 AND `health_max` = 100716 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3640 AND `faction` = 1634 AND `npc_flags` = 0 AND ABS(`speed_walk` - 0.9) < 0.01 AND ABS(`speed_run` - 1.14) < 0.01 AND ABS(`scale` - 1) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 1 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 273.9) < 0.01 AND ABS(`dmg_max` - 454.3) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0.453477) < 0.01 AND ABS(`ranged_dmg_max` - 0.547349) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8388624 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_pallid_horror';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16382 AND `display_id1` = 14701 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Patchwork Terror' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 100716 AND `health_max` = 100716 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3640 AND `faction` = 1634 AND `npc_flags` = 0 AND ABS(`speed_walk` - 0.9) < 0.01 AND ABS(`speed_run` - 1.14) < 0.01 AND ABS(`scale` - 1) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 1 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 273.9) < 0.01 AND ABS(`dmg_max` - 454.3) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0.453477) < 0.01 AND ABS(`ranged_dmg_max` - 0.547349) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8388624 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_pallid_horror';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16431 AND `display_id1` = 16136 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Cracked Necrotic Crystal' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 3357 AND `health_max` = 3357 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 2500 AND `faction` = 35 AND `npc_flags` = 2 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 12.1) < 0.01 AND ABS(`dmg_max` - 12.1) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2500 AND `ranged_attack_time` = 3000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 1.1) < 0.01 AND ABS(`ranged_dmg_max` - 1.1) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 10 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 1 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2097154 AND `phase_quest_id` = 0 AND `script_name` = 'npc_faint_necrotic_crystal';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16531 AND `display_id1` = 16136 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Faint Necrotic Crystal' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 3357 AND `health_max` = 3357 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 2500 AND `faction` = 35 AND `npc_flags` = 2 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 12.1) < 0.01 AND ABS(`dmg_max` - 12.1) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2500 AND `ranged_attack_time` = 3000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 1.1) < 0.01 AND ABS(`ranged_dmg_max` - 1.1) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 10 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 1 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2097154 AND `phase_quest_id` = 0 AND `script_name` = 'npc_faint_necrotic_crystal';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502741 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502742 AND `datalong2` = 2001 AND `datalong3` = 0 AND `datalong4` = 5001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker spawn point - the first check in 2-5 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 0 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502781 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502717) AND `comments` = 'Flameshocker spawn point - a Flameshocker at its spot, facing 0, active, if none of its own is alive';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker spawn point - draw: 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Flameshocker spawn point - draw: 1 at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502702) AND `comments` = 'Flameshocker spawn point - draw: 2 at one in 3';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502703) AND `comments` = 'Flameshocker spawn point - draw: 3 at one in 4';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502704) AND `comments` = 'Flameshocker spawn point - draw: 4 at one in 5';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker spawn point - draw: a third, 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Flameshocker spawn point - draw: a third, 1 at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502702) AND `comments` = 'Flameshocker spawn point - draw: a third, 2 at one in 3';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502708) AND `comments` = 'Flameshocker spawn point - draw: 5 more on a third of 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502709) AND `comments` = 'Flameshocker spawn point - draw: 10 more on a third of 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Flameshocker spawn point - draw: 15 more at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 30 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Flameshocker spawn point - draw: 30 more at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker spawn point - draw: 1 more';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 61 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502705) AND `comments` = 'Flameshocker spawn point - draw: 0 at one in 61';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502742 AND `delay` = 0 AND `priority` = 15 AND `command` = 115 AND `datalong` = 5502742 AND `datalong2` = 180001 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 1000 AND `dataint2` = 120001 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker spawn point - the next check in 120-180 whole s: 180001 ms less 1000 per drawn step';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502743 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge spawn point - none of its own alive';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502745 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502746 AND `datalong2` = 12001 AND `datalong3` = 0 AND `datalong4` = 30001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror spawn point - the first check in 12-30 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror spawn point - the pick: a Horror';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Pallid Horror spawn point - the pick: a Terror at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 2 AND `command` = 10 AND `datalong` = 16382 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502781 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502717) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502708) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502720) AND `comments` = 'Pallid Horror spawn point - the Terror at its spot, facing 0, active, if none of its own is alive';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 3 AND `command` = 10 AND `datalong` = 16394 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502781 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502717) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502707) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502721) AND `comments` = 'Pallid Horror spawn point - the Horror at its spot, facing 0, active, if none of its own is alive';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror spawn point - draw: 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Pallid Horror spawn point - draw: 1 at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502702) AND `comments` = 'Pallid Horror spawn point - draw: 2 at one in 3';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502703) AND `comments` = 'Pallid Horror spawn point - draw: 3 at one in 4';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502704) AND `comments` = 'Pallid Horror spawn point - draw: 4 at one in 5';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror spawn point - draw: a third, 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Pallid Horror spawn point - draw: a third, 1 at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502702) AND `comments` = 'Pallid Horror spawn point - draw: a third, 2 at one in 3';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502708) AND `comments` = 'Pallid Horror spawn point - draw: 5 more on a third of 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502709) AND `comments` = 'Pallid Horror spawn point - draw: 10 more on a third of 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Pallid Horror spawn point - draw: 15 more at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 30 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Pallid Horror spawn point - draw: 30 more at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 60 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Pallid Horror spawn point - draw: 60 more at one in 2';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror spawn point - draw: 1 more';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 18 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 121 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502706) AND `comments` = 'Pallid Horror spawn point - draw: 0 at one in 121';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502746 AND `delay` = 0 AND `priority` = 19 AND `command` = 115 AND `datalong` = 5502746 AND `datalong2` = 1020001 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 1000 AND `dataint2` = 900001 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror spawn point - the next check in 900-1020 whole s: 1020001 ms less 1000 per drawn step';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502751 AND `delay` = 0 AND `priority` = 0 AND `command` = 112 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker - no aggro by sight (the C++ never picks a player up, nor a creature but the help case)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502751 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5502752 AND `datalong2` = 2001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker - the 2 s check armed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502751 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5502753 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker - the update poll armed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502751 AND `delay` = 0 AND `priority` = 3 AND `command` = 74 AND `datalong` = 28330 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker - the Flameshocker visual';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502752 AND `delay` = 0 AND `priority` = 0 AND `command` = 34 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge attacker - the home where it stands';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502753 AND `delay` = 0 AND `priority` = 0 AND `command` = 157 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5502729) AND `comments` = 'Scourge attacker - a creature victim keeps its leash (none, no line)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502753 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 3 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502719) AND `comments` = 'Scourge attacker - summoned by a script of these rows: marked to go';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502753 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge attacker - its summoner is in the world: not to go (none, no line)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502753 AND `delay` = 0 AND `priority` = 3 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502718) AND `comments` = 'Scourge attacker - its summoner left the world: it goes too';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502754 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28314 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker - Touch on the victim, not triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502755 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28323 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker - Revenge on the victim, not triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502756 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28330 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Flameshocker - the Flameshocker visual';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 0 AND `command` = 112 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - no aggro by sight';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5502758 AND `datalong2` = 2001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - the 2 s check armed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5502759 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - the update poll armed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 3 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - escort 1 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 4 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - escort 2 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 5 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - escort 3 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 6 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - escort 4 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 7 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - the purple visual';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 8 AND `command` = 74 AND `datalong` = 28313 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - Aura of Fear';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502757 AND `delay` = 0 AND `priority` = 9 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 12326 AND `dataint2` = 12343 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Pallid Horror - yell one of two';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 0 AND `command` = 112 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - no aggro by sight';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5502763 AND `datalong2` = 2001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - the 2 s check armed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 2 AND `command` = 115 AND `datalong` = 5502764 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - the update poll armed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 3 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - escort 1 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 4 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - escort 2 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 5 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - escort 3 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 6 AND `command` = 10 AND `datalong` = 16383 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262146 AND `dataint2` = 5502782 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - escort 4 of 4 at its spot, facing 0, active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 7 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - the purple visual';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 8 AND `command` = 74 AND `datalong` = 28313 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - Aura of Fear';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502762 AND `delay` = 0 AND `priority` = 9 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 12326 AND `dataint2` = 12343 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Patchwork Terror - yell one of two';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502759 AND `delay` = 0 AND `priority` = 0 AND `command` = 68 AND `datalong` = 5502784 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 16 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502724) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 106 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502725) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502727) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror - each living escort with no victim attacks its victim (none, no line)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502759 AND `delay` = 0 AND `priority` = 1 AND `command` = 68 AND `datalong` = 5502785 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502724) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 106 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502725) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 109 AND `value1` = 14 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502726) AND `value4` = 0) `c`), 5502728) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 106 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502725) AND `comments` = 'Scourge horror - with no victim: each living escort with no victim, not following, follows it';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502760 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror - the purple visual';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502760 AND `delay` = 0 AND `priority` = 1 AND `command` = 74 AND `datalong` = 28313 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror - Aura of Fear';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502761 AND `delay` = 0 AND `priority` = 0 AND `command` = 10 AND `datalong` = 16431 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262144 AND `dataint2` = 5502783 AND `dataint3` = -1 AND `dataint4` = 5 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 4 AND `value1` = 1519 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502722) AND `comments` = 'Scourge horror - in Stormwind: the Cracked Necrotic Crystal, facing 0, gone with its corpse';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502761 AND `delay` = 0 AND `priority` = 1 AND `command` = 10 AND `datalong` = 16531 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262144 AND `dataint2` = 5502783 AND `dataint3` = -1 AND `dataint4` = 5 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 6.2831855) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 4 AND `value1` = 1519 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502723) AND `comments` = 'Scourge horror - elsewhere: the Faint Necrotic Crystal, facing 0, gone with its corpse';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502761 AND `delay` = 0 AND `priority` = 2 AND `command` = 14 AND `datalong` = 28313 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror - Aura of Fear off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502767 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502768 AND `datalong2` = 30001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cracked Necrotic Crystal - dead in 30 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502769 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502770 AND `datalong2` = 30001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Faint Necrotic Crystal - dead in 30 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502768 AND `delay` = 0 AND `priority` = 0 AND `command` = 48 AND `datalong` = 100 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Crystal - it dies: its whole health as damage from itself';
DELETE FROM `generic_scripts`
WHERE `id` = 5502781 AND `delay` = 0 AND `priority` = 0 AND `command` = 35 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge spawn point summon - facing 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5502781 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge spawn point summon - summoned by a script of these rows';
DELETE FROM `generic_scripts`
WHERE `id` = 5502781 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge spawn point summon - the spawn point: its own is alive';
DELETE FROM `generic_scripts`
WHERE `id` = 5502782 AND `delay` = 0 AND `priority` = 0 AND `command` = 35 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror escort - facing 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5502782 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 3 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror escort - summoned by a script of these rows';
DELETE FROM `generic_scripts`
WHERE `id` = 5502782 AND `delay` = 0 AND `priority` = 2 AND `command` = 188 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror escort - into the horror escort list (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502783 AND `delay` = 0 AND `priority` = 0 AND `command` = 35 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Crystal - facing 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5502784 AND `delay` = 0 AND `priority` = 0 AND `command` = 26 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502731) AND `comments` = 'Scourge horror escort - attacks the horror victim if it can (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Scourge horror escort - distance draw: 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Scourge horror escort - distance draw: 1 at one in 2';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502702) AND `comments` = 'Scourge horror escort - distance draw: 2 at one in 3';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502703) AND `comments` = 'Scourge horror escort - distance draw: 3 at one in 4';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502704) AND `comments` = 'Scourge horror escort - distance draw: 4 at one in 5';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 5 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502701) AND `comments` = 'Scourge horror escort - distance draw: 5 more at one in 2';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 6 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0.25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502707) AND `comments` = 'Scourge horror escort - follows the horror at 0.25 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 7 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0.75) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502708) AND `comments` = 'Scourge horror escort - follows the horror at 0.75 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 8 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 1.25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502709) AND `comments` = 'Scourge horror escort - follows the horror at 1.25 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 9 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 1.75) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502710) AND `comments` = 'Scourge horror escort - follows the horror at 1.75 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 10 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 2.25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 4 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502711) AND `comments` = 'Scourge horror escort - follows the horror at 2.25 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 11 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 2.75) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 5 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502712) AND `comments` = 'Scourge horror escort - follows the horror at 2.75 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 12 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 3.25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 6 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502713) AND `comments` = 'Scourge horror escort - follows the horror at 3.25 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 13 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 3.75) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 7 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502714) AND `comments` = 'Scourge horror escort - follows the horror at 3.75 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 14 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 4.25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 8 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502715) AND `comments` = 'Scourge horror escort - follows the horror at 4.25 yd, at its side (none, no line)';
DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 15 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 4.75) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.5707964) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 9 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502716) AND `comments` = 'Scourge horror escort - follows the horror at 4.75 yd, at its side (none, no line)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502741 AND `creature_id` = 20100 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502741 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker spawn point - at every spawn: the first check in 2-5 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502742 AND `creature_id` = 20100 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 120001 AND `event_param4` = 180001 AND `action1_script` = 5502742 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker spawn point - the check: a Flameshocker if its own is gone or dead, the next check in 120-180 whole s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502743 AND `creature_id` = 20100 AND `condition_id` = 0 AND `event_type` = 25 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 16383 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502743 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker spawn point - its Flameshocker died: none of its own alive';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502744 AND `creature_id` = 20100 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502724) AND `event_type` = 26 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 16383 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502743 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker spawn point - its living Flameshocker left the world: none of its own alive';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502745 AND `creature_id` = 20099 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502745 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror spawn point - at every spawn: the first check in 12-30 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502746 AND `creature_id` = 20099 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 900001 AND `event_param4` = 1020001 AND `action1_script` = 5502746 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror spawn point - the check: a Horror or a Terror if its own is gone or dead, the next check in 900-1020 whole s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502747 AND `creature_id` = 20099 AND `condition_id` = 0 AND `event_type` = 25 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 16394 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502743 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror spawn point - its Pallid Horror died: none of its own alive';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502748 AND `creature_id` = 20099 AND `condition_id` = 0 AND `event_type` = 25 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 16382 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502743 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror spawn point - its Patchwork Terror died: none of its own alive';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502749 AND `creature_id` = 20099 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502724) AND `event_type` = 26 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 16394 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502743 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror spawn point - its living Pallid Horror left the world: none of its own alive';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502750 AND `creature_id` = 20099 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502724) AND `event_type` = 26 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 16382 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502743 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror spawn point - its living Patchwork Terror left the world: none of its own alive';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502751 AND `creature_id` = 16383 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502751 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker - at every spawn: no aggro by sight, the timers armed, the visual';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502752 AND `creature_id` = 16383 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 2001 AND `event_param4` = 2001 AND `action1_script` = 5502752 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker - every 2 s: the home where it stands';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502753 AND `creature_id` = 16383 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5502753 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker - on every update: the victim leash kept, gone if its summoner left';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502754 AND `creature_id` = 16383 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 4225 AND `event_param1` = 5001 AND `event_param2` = 5001 AND `event_param3` = 5001 AND `event_param4` = 10001 AND `action1_script` = 5502754 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker - Touch on the victim: first at 5 s with a victim, kept through fights, then 5-10 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502755 AND `creature_id` = 16383 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5502730) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 20609 AND `event_param1` = 2001 AND `event_param2` = 2001 AND `event_param3` = 12001 AND `event_param4` = 15001 AND `action1_script` = 5502755 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker - Revenge on the victim: counted only below 50 % health with a victim, first at 2 s, then 12-15 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502756 AND `creature_id` = 16383 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502756 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Flameshocker - every evade: the visual again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502757 AND `creature_id` = 16394 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502757 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror - at every spawn: four escorts, the auras, a yell of two';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502758 AND `creature_id` = 16394 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 2001 AND `event_param4` = 2001 AND `action1_script` = 5502752 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror - every 2 s: the home where it stands';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502759 AND `creature_id` = 16394 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5502759 AND `action2_script` = 5502753 AND `action3_script` = 0 AND `comment` = 'Pallid Horror - on every update: the escorts take its victim or follow it; the victim leash kept, gone if its summoner left';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502760 AND `creature_id` = 16394 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502760 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror - every evade: the auras again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502761 AND `creature_id` = 16394 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502761 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Pallid Horror - death: the crystal of the zone, the fear aura off';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502762 AND `creature_id` = 16382 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502762 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Patchwork Terror - at every spawn: four escorts, the auras, a yell of two';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502763 AND `creature_id` = 16382 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 2001 AND `event_param4` = 2001 AND `action1_script` = 5502752 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Patchwork Terror - every 2 s: the home where it stands';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502764 AND `creature_id` = 16382 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5502759 AND `action2_script` = 5502753 AND `action3_script` = 0 AND `comment` = 'Patchwork Terror - on every update: the escorts take its victim or follow it; the victim leash kept, gone if its summoner left';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502765 AND `creature_id` = 16382 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502760 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Patchwork Terror - every evade: the auras again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502766 AND `creature_id` = 16382 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502761 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Patchwork Terror - death: the crystal of the zone, the fear aura off';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502767 AND `creature_id` = 16431 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502767 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Cracked Necrotic Crystal - at its summon: dead in 30 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502768 AND `creature_id` = 16431 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502768 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Cracked Necrotic Crystal - 30 s after the summon: it dies';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502769 AND `creature_id` = 16531 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502769 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Faint Necrotic Crystal - at its summon: dead in 30 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502770 AND `creature_id` = 16531 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502768 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Faint Necrotic Crystal - 30 s after the summon: it dies';
DELETE FROM `conditions`
WHERE `condition_entry` = 5502731 AND `type` = 44 AND `value1` = 2 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502731)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502731) OR (`command` IN (61, 63, 69) AND 5502731 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502731) OR (`command` IN (68, 151) AND `dataint` = 5502731))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502731 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502731) OR (c.`type` = 80 AND c.`value1` = 5502731));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502730 AND `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502730)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502730) OR (`command` IN (61, 63, 69) AND 5502730 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502730) OR (`command` IN (68, 151) AND `dataint` = 5502730))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502730 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502730) OR (c.`type` = 80 AND c.`value1` = 5502730));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502729 AND `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502729)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502729) OR (`command` IN (61, 63, 69) AND 5502729 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502729) OR (`command` IN (68, 151) AND `dataint` = 5502729))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502729 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502729) OR (c.`type` = 80 AND c.`value1` = 5502729));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502728 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502724) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 106 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502725) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 109 AND `value1` = 14 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502726) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502728)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502728) OR (`command` IN (61, 63, 69) AND 5502728 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502728) OR (`command` IN (68, 151) AND `dataint` = 5502728))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502728 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502728) OR (c.`type` = 80 AND c.`value1` = 5502728));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502727 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502724) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 106 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502725) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502727)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502727) OR (`command` IN (61, 63, 69) AND 5502727 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502727) OR (`command` IN (68, 151) AND `dataint` = 5502727))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502727 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502727) OR (c.`type` = 80 AND c.`value1` = 5502727));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502726 AND `type` = 109 AND `value1` = 14 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502726)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502726) OR (`command` IN (61, 63, 69) AND 5502726 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502726) OR (`command` IN (68, 151) AND `dataint` = 5502726))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502726 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502726) OR (c.`type` = 80 AND c.`value1` = 5502726));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502725 AND `type` = 106 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502725)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502725) OR (`command` IN (61, 63, 69) AND 5502725 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502725) OR (`command` IN (68, 151) AND `dataint` = 5502725))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502725 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502725) OR (c.`type` = 80 AND c.`value1` = 5502725));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502724 AND `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502724)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502724) OR (`command` IN (61, 63, 69) AND 5502724 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502724) OR (`command` IN (68, 151) AND `dataint` = 5502724))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502724 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502724) OR (c.`type` = 80 AND c.`value1` = 5502724));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502723 AND `type` = 4 AND `value1` = 1519 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502723)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502723) OR (`command` IN (61, 63, 69) AND 5502723 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502723) OR (`command` IN (68, 151) AND `dataint` = 5502723))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502723 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502723) OR (c.`type` = 80 AND c.`value1` = 5502723));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502722 AND `type` = 4 AND `value1` = 1519 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502722)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502722) OR (`command` IN (61, 63, 69) AND 5502722 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502722) OR (`command` IN (68, 151) AND `dataint` = 5502722))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502722 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502722) OR (c.`type` = 80 AND c.`value1` = 5502722));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502721 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502717) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502707) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502721)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502721) OR (`command` IN (61, 63, 69) AND 5502721 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502721) OR (`command` IN (68, 151) AND `dataint` = 5502721))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502721 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502721) OR (c.`type` = 80 AND c.`value1` = 5502721));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502720 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502717) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502708) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502720)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502720) OR (`command` IN (61, 63, 69) AND 5502720 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502720) OR (`command` IN (68, 151) AND `dataint` = 5502720))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502720 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502720) OR (c.`type` = 80 AND c.`value1` = 5502720));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502719 AND `type` = 71 AND `value1` = 3 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502719)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502719) OR (`command` IN (61, 63, 69) AND 5502719 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502719) OR (`command` IN (68, 151) AND `dataint` = 5502719))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502719 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502719) OR (c.`type` = 80 AND c.`value1` = 5502719));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502718 AND `type` = 71 AND `value1` = 2 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502718)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502718) OR (`command` IN (61, 63, 69) AND 5502718 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502718) OR (`command` IN (68, 151) AND `dataint` = 5502718))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502718 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502718) OR (c.`type` = 80 AND c.`value1` = 5502718));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502717 AND `type` = 71 AND `value1` = 2 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502717)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502717) OR (`command` IN (61, 63, 69) AND 5502717 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502717) OR (`command` IN (68, 151) AND `dataint` = 5502717))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502717 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502717) OR (c.`type` = 80 AND c.`value1` = 5502717));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502716 AND `type` = 71 AND `value1` = 1 AND `value2` = 9 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502716)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502716) OR (`command` IN (61, 63, 69) AND 5502716 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502716) OR (`command` IN (68, 151) AND `dataint` = 5502716))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502716 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502716) OR (c.`type` = 80 AND c.`value1` = 5502716));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502715 AND `type` = 71 AND `value1` = 1 AND `value2` = 8 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502715)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502715) OR (`command` IN (61, 63, 69) AND 5502715 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502715) OR (`command` IN (68, 151) AND `dataint` = 5502715))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502715 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502715) OR (c.`type` = 80 AND c.`value1` = 5502715));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502714 AND `type` = 71 AND `value1` = 1 AND `value2` = 7 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502714)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502714) OR (`command` IN (61, 63, 69) AND 5502714 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502714) OR (`command` IN (68, 151) AND `dataint` = 5502714))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502714 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502714) OR (c.`type` = 80 AND c.`value1` = 5502714));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502713 AND `type` = 71 AND `value1` = 1 AND `value2` = 6 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502713)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502713) OR (`command` IN (61, 63, 69) AND 5502713 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502713) OR (`command` IN (68, 151) AND `dataint` = 5502713))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502713 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502713) OR (c.`type` = 80 AND c.`value1` = 5502713));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502712 AND `type` = 71 AND `value1` = 1 AND `value2` = 5 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502712)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502712) OR (`command` IN (61, 63, 69) AND 5502712 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502712) OR (`command` IN (68, 151) AND `dataint` = 5502712))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502712 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502712) OR (c.`type` = 80 AND c.`value1` = 5502712));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502711 AND `type` = 71 AND `value1` = 1 AND `value2` = 4 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502711)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502711) OR (`command` IN (61, 63, 69) AND 5502711 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502711) OR (`command` IN (68, 151) AND `dataint` = 5502711))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502711 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502711) OR (c.`type` = 80 AND c.`value1` = 5502711));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502710 AND `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502710)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502710) OR (`command` IN (61, 63, 69) AND 5502710 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502710) OR (`command` IN (68, 151) AND `dataint` = 5502710))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502710 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502710) OR (c.`type` = 80 AND c.`value1` = 5502710));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502709 AND `type` = 71 AND `value1` = 1 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502709)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502709) OR (`command` IN (61, 63, 69) AND 5502709 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502709) OR (`command` IN (68, 151) AND `dataint` = 5502709))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502709 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502709) OR (c.`type` = 80 AND c.`value1` = 5502709));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502708 AND `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502708)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502708) OR (`command` IN (61, 63, 69) AND 5502708 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502708) OR (`command` IN (68, 151) AND `dataint` = 5502708))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502708 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502708) OR (c.`type` = 80 AND c.`value1` = 5502708));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502707 AND `type` = 71 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502707)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502707) OR (`command` IN (61, 63, 69) AND 5502707 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502707) OR (`command` IN (68, 151) AND `dataint` = 5502707))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502707 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502707) OR (c.`type` = 80 AND c.`value1` = 5502707));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502706 AND `type` = 108 AND `value1` = 1 AND `value2` = 121 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502706)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502706) OR (`command` IN (61, 63, 69) AND 5502706 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502706) OR (`command` IN (68, 151) AND `dataint` = 5502706))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502706 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502706) OR (c.`type` = 80 AND c.`value1` = 5502706));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502705 AND `type` = 108 AND `value1` = 1 AND `value2` = 61 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502705)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502705) OR (`command` IN (61, 63, 69) AND 5502705 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502705) OR (`command` IN (68, 151) AND `dataint` = 5502705))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502705 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502705) OR (c.`type` = 80 AND c.`value1` = 5502705));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502704 AND `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502704)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502704) OR (`command` IN (61, 63, 69) AND 5502704 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502704) OR (`command` IN (68, 151) AND `dataint` = 5502704))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502704 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502704) OR (c.`type` = 80 AND c.`value1` = 5502704));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502703 AND `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502703)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502703) OR (`command` IN (61, 63, 69) AND 5502703 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502703) OR (`command` IN (68, 151) AND `dataint` = 5502703))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502703 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502703) OR (c.`type` = 80 AND c.`value1` = 5502703));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502702 AND `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502702)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502702) OR (`command` IN (61, 63, 69) AND 5502702 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502702) OR (`command` IN (68, 151) AND `dataint` = 5502702))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502702 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502702) OR (c.`type` = 80 AND c.`value1` = 5502702));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502701 AND `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502701)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502701) OR (`command` IN (61, 63, 69) AND 5502701 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502701) OR (`command` IN (68, 151) AND `dataint` = 5502701))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502701 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502701) OR (c.`type` = 80 AND c.`value1` = 5502701));

-- 2026-11-22 Scourge Invasion, the escort and crystal steps.
-- The escorts' follow distance (generic 5502785) is one follow step at a random distance below 5 yd (datalong3 1),
-- as the module draws it, in place of a draw of ten fixed distances; the crystal's death (creature_ai_scripts
-- 5502768) deals its current health (datalong2 2), as the module's kill does, in place of its maximum health. Both
-- forms need the core at c166ecc6f and 26248d088 (MOVEMENT FOLLOW datalong3, DEAL_DAMAGE datalong2): an older core
-- loads both but reads them its old way (a fixed 5 yd follow, the maximum health). Each statement changes only a
-- step as written before.
-- Safe to run twice. Restart the world server after it.
UPDATE `creature_ai_scripts` SET `datalong2` = 2, `comments` = 'Necrotic Crystal - it dies: its current health as damage from itself'
WHERE `id` = 5502768 AND `delay` = 0 AND `priority` = 0 AND `command` = 48 AND `datalong` = 100 AND `datalong2` = 1
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `x` = 0
AND `y` = 0 AND `z` = 0 AND `o` = 0;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `x` = 0
AND `y` = 0 AND `z` = 0 AND `o` = 0;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `x` = 0
AND `y` = 0 AND `z` = 0 AND `o` = 0;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `x` = 0
AND `y` = 0 AND `z` = 0 AND `o` = 0;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 3
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `x` = 0
AND `y` = 0 AND `z` = 0 AND `o` = 0;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 4
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `x` = 0
AND `y` = 0 AND `z` = 0 AND `o` = 0;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 5
AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND `x` = 0
AND `y` = 0 AND `z` = 0 AND `o` = 0;

UPDATE `generic_scripts` SET `datalong3` = 1, `x` = 5, `condition_id` = 0, `comments` = 'Scourge horror escort - follows the horror at a random distance below 5 yd, at its side (none, no line)'
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 6 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 0.25) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 7 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 0.75) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 8 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 1.25) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 9 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 1.75) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 10 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 2.25) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 11 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 2.75) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 12 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 3.25) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 13 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 3.75) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 14 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 4.25) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;

DELETE FROM `generic_scripts`
WHERE `id` = 5502785 AND `delay` = 0 AND `priority` = 15 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0
AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0
AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0
AND ABS(`x` - 4.75) < 0.01 AND `y` = 0 AND `z` = 0 AND ABS(`o` - 1.5707964) < 0.01;
