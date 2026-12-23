-- First the Spirit Shade's offering held by phase 1 taken back (the undo of update/20261119170000_world.sql), so the
-- statements below find the events by their values.
UPDATE `creature_ai_events` SET `event_flags` = 1, `event_inverse_phase_mask` = 0
WHERE `id` = 5503591 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 14 AND `event_param2` = 52350 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52350: Dark Offering on him';
UPDATE `creature_ai_events` SET `event_flags` = 1, `event_inverse_phase_mask` = 0
WHERE `id` = 5503592 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 14 AND `event_param2` = 52359 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52359: Dark Offering on him';
UPDATE `creature_ai_events` SET `event_flags` = 1, `event_inverse_phase_mask` = 0
WHERE `id` = 5503593 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 14 AND `event_param2` = 52364 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52364: Dark Offering on him';
UPDATE `creature_ai_events` SET `event_flags` = 1, `event_inverse_phase_mask` = 0
WHERE `id` = 5503594 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 14 AND `event_param2` = 52357 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52357: Dark Offering on him';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503591 AND `delay` = 0 AND `priority` = 1 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spirit Shade - offered: phase 1, where its follow arrivals no longer fire';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503590 AND `delay` = 0 AND `priority` = 3 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`), 5503553) AND `comments` = 'Spirit Shade - Lethon within 5 yd: offered, phase 1';
-- First the event back to event_flags 1 (the undo of update/20261119130000_world.sql), so the statements below find
-- it by its values.
UPDATE `creature_ai_events` SET `event_flags` = 1
WHERE `id` = 5503595 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 36 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 24804 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503595 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its Dark Offering hit: gone in 0.3 s';
-- Puts back what dragons_of_nightmare_as_rows.sql changed: undo/dn_rows_undo.sql (the undo of the package).
-- 2026-11-22 Dragons of Nightmare, undo of the rows of mod-wboss-dragons-of-nightmare: the eight units' ai_name back
-- to empty (only where the row is the one the rows set), their events and the scripts deleted by their full values,
-- then the texts (only where no step names them) and each condition by its id and values, only once nothing names
-- it. Every world that took the update; restart the world server after it. Safe to run twice.
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 14887 AND `display_id1` = 15364 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Ysondre' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 832750 AND `health_max` = 832750 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 4211 AND `faction` = 50 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 2289.6) < 0.01 AND ABS(`dmg_max` - 2827.2) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 738 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 200 AND `unit_class` = 1 AND `unit_flags` = 32832 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 2 AND `type_flags` = 44 AND `loot_id` = 2000146 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 15413 AND `holy_res` = 0 AND `fire_res` = 126 AND `nature_res` = 126 AND `frost_res` = 126 AND `shadow_res` = 126 AND `arcane_res` = 126 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 1300000 AND `gold_max` = 1820000 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2797682687 AND `school_immune_mask` = 8 AND `immunity_flags` = 0 AND `flags_extra` = 2129920 AND `phase_quest_id` = 0 AND `script_name` = 'boss_dragon_of_nightmare';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 14888 AND `display_id1` = 15365 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Lethon' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 832750 AND `health_max` = 832750 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 4211 AND `faction` = 50 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 2465.1) < 0.01 AND ABS(`dmg_max` - 3016.2) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 1150 AND ABS(`dmg_multiplier` - 1.1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 200 AND `unit_class` = 1 AND `unit_flags` = 32832 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 608.08) < 0.01 AND ABS(`ranged_dmg_max` - 836.11) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 2 AND `type_flags` = 44 AND `loot_id` = 2000147 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 15413 AND `holy_res` = 0 AND `fire_res` = 126 AND `nature_res` = 126 AND `frost_res` = 126 AND `shadow_res` = 126 AND `arcane_res` = 126 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 1300000 AND `gold_max` = 1820000 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2797682687 AND `school_immune_mask` = 8 AND `immunity_flags` = 0 AND `flags_extra` = 2129920 AND `phase_quest_id` = 0 AND `script_name` = 'boss_dragon_of_nightmare';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 14889 AND `display_id1` = 15366 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Emeriss' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 832750 AND `health_max` = 832750 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 4211 AND `faction` = 50 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 2422) < 0.01 AND ABS(`dmg_max` - 2822) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 605 AND ABS(`dmg_multiplier` - 2) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 200 AND `unit_class` = 1 AND `unit_flags` = 32832 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 1192) < 0.01 AND ABS(`ranged_dmg_max` - 1639) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 2 AND `type_flags` = 44 AND `loot_id` = 2000148 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 15413 AND `holy_res` = 0 AND `fire_res` = 126 AND `nature_res` = 126 AND `frost_res` = 126 AND `shadow_res` = 126 AND `arcane_res` = 126 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 1300000 AND `gold_max` = 1820000 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2797682679 AND `school_immune_mask` = 8 AND `immunity_flags` = 0 AND `flags_extra` = 2129920 AND `phase_quest_id` = 0 AND `script_name` = 'boss_dragon_of_nightmare';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 14890 AND `display_id1` = 15363 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Taerar' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 832750 AND `health_max` = 832750 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 4211 AND `faction` = 50 AND `npc_flags` = 0 AND ABS(`speed_walk` - 2) < 0.01 AND ABS(`speed_run` - 1.71429) < 0.01 AND ABS(`scale` - 2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 2583) < 0.01 AND ABS(`dmg_max` - 3213) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 743 AND ABS(`dmg_multiplier` - 1.8) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 32832 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 936) < 0.01 AND ABS(`ranged_dmg_max` - 1287) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 2 AND `type_flags` = 44 AND `loot_id` = 2000149 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 15413 AND `holy_res` = 0 AND `fire_res` = 126 AND `nature_res` = 126 AND `frost_res` = 126 AND `shadow_res` = 126 AND `arcane_res` = 126 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 1300000 AND `gold_max` = 1820000 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2797699071 AND `school_immune_mask` = 8 AND `immunity_flags` = 0 AND `flags_extra` = 2129920 AND `phase_quest_id` = 0 AND `script_name` = 'boss_dragon_of_nightmare';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 15224 AND `display_id1` = 11686 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Dream Fog' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 1000 AND `health_max` = 1000 AND `mana_min` = 1000 AND `mana_max` = 1000 AND `armor` = 3790 AND `faction` = 50 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.2) < 0.01 AND ABS(`speed_run` - 0.428571) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 1 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 0) < 0.01 AND ABS(`dmg_max` - 0) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 33554434 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 1.4664) < 0.01 AND ABS(`ranged_dmg_max` - 2.0163) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 4 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 15 AND `nature_res` = 15 AND `frost_res` = 15 AND `shadow_res` = 15 AND `arcane_res` = 15 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 1073741823 AND `school_immune_mask` = 0 AND `immunity_flags` = 2 AND `flags_extra` = 8194 AND `phase_quest_id` = 0 AND `script_name` = 'npc_dream_fog';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 15260 AND `display_id1` = 11242 AND `display_id2` = 15403 AND `display_id3` = 15341 AND `display_id4` = 15342 AND `mount_display_id` = 0 AND `name` = 'Demented Druid Spirit' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 2686 AND `health_max` = 2686 AND `mana_min` = 4868 AND `mana_max` = 4868 AND `armor` = 1000 AND `faction` = 50 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.26) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 386.1) < 0.01 AND ABS(`dmg_max` - 481.8) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1410 AND `ranged_attack_time` = 1551 AND `unit_class` = 2 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 81.8928) < 0.01 AND ABS(`ranged_dmg_max` - 112.6026) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 10 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 64 AND `gold_max` = 318 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 15260 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_demented_druid';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 15261 AND `display_id1` = 1825 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Spirit Shade' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 1 AND `health_max` = 1 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 2500 AND `faction` = 16 AND `npc_flags` = 0 AND ABS(`speed_walk` - 0.5) < 0.01 AND ABS(`speed_run` - 0.5) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 386.1) < 0.01 AND ABS(`dmg_max` - 481.8) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1410 AND `ranged_attack_time` = 1551 AND `unit_class` = 1 AND `unit_flags` = 33280 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 81.8928) < 0.01 AND ABS(`ranged_dmg_max` - 112.6026) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 10 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` = '24809' AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 651116543 AND `school_immune_mask` = 0 AND `immunity_flags` = 3 AND `flags_extra` = 536883202 AND `phase_quest_id` = 0 AND `script_name` = 'npc_spirit_shade';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 15302 AND `display_id1` = 15367 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Shade of Taerar' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 96100 AND `health_max` = 96100 AND `mana_min` = 192 AND `mana_max` = 192 AND `armor` = 3790 AND `faction` = 50 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.3) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 1.3) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 1 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 1435) < 0.01 AND ABS(`dmg_max` - 1785) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1666 AND `ranged_attack_time` = 1833 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 1.4664) < 0.01 AND ABS(`ranged_dmg_max` - 2.0163) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 2 AND `type_flags` = 44 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 15 AND `nature_res` = 15 AND `frost_res` = 15 AND `shadow_res` = 15 AND `arcane_res` = 15 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 617316187 AND `school_immune_mask` = 8 AND `immunity_flags` = 0 AND `flags_extra` = 2097152 AND `phase_quest_id` = 0 AND `script_name` = 'npc_shade_of_taerar';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503501 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 14888 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14888) `c`), 5503505) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14889) `c`), 5503506) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503507) AND `comments` = 'Dragon of Nightmare - spawned as Ysondre: the variable 30004 holds 14888: becomes Lethon';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503501 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 14889 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14889) `c`), 5503508) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14890) `c`), 5503509) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503510) AND `comments` = 'Dragon of Nightmare - spawned as Ysondre: the variable 30004 holds 14889: becomes Emeriss';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503501 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 14890 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14890) `c`), 5503511) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14891) `c`), 5503512) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503513) AND `comments` = 'Dragon of Nightmare - spawned as Ysondre: the variable 30004 holds 14890: becomes Taerar';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24883 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: Self Stun as the AI casts; not Taerar or a refused cast ends this script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24841 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24841), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 24842 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24842), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 3 AND `command` = 15 AND `datalong` = 24843 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24843), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 4 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: not selectable';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 5 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: no melee while banished';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 6 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503508 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar: the special yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 7 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish phase (the dragon timers wait)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 8 AND `command` = 115 AND `datalong` = 5503519 AND `datalong2` = 120000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish ends in 120 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503505 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special went: its number 0 (the specials done) plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503513 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503514 AND `datalong2` = 6001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - in reach: the Summon Player wait back to 6 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503522 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 14887 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14887) `c`), 5503514) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14888) `c`), 5503515) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503516) AND `comments` = 'Dragon of Nightmare - spawned as Lethon: the variable 30005 holds 14887: becomes Ysondre';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503522 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 14889 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14889) `c`), 5503517) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14890) `c`), 5503518) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503519) AND `comments` = 'Dragon of Nightmare - spawned as Lethon: the variable 30005 holds 14889: becomes Emeriss';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503522 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 14890 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14890) `c`), 5503520) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14891) `c`), 5503521) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503522) AND `comments` = 'Dragon of Nightmare - spawned as Lethon: the variable 30005 holds 14890: becomes Taerar';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24883 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: Self Stun as the AI casts; not Taerar or a refused cast ends this script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24841 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24841), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 24842 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24842), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 3 AND `command` = 15 AND `datalong` = 24843 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24843), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 4 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: not selectable';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 5 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: no melee while banished';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 6 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503508 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar: the special yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 7 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish phase (the dragon timers wait)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 8 AND `command` = 115 AND `datalong` = 5503540 AND `datalong2` = 120000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish ends in 120 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503526 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special went: its number 0 (the specials done) plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503534 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503535 AND `datalong2` = 6001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - in reach: the Summon Player wait back to 6 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503543 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 14887 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14887) `c`), 5503523) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14888) `c`), 5503524) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503525) AND `comments` = 'Dragon of Nightmare - spawned as Emeriss: the variable 30006 holds 14887: becomes Ysondre';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503543 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 14888 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14888) `c`), 5503526) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14889) `c`), 5503527) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503528) AND `comments` = 'Dragon of Nightmare - spawned as Emeriss: the variable 30006 holds 14888: becomes Lethon';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503543 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 14890 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14890) `c`), 5503529) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14891) `c`), 5503530) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503531) AND `comments` = 'Dragon of Nightmare - spawned as Emeriss: the variable 30006 holds 14890: becomes Taerar';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24883 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: Self Stun as the AI casts; not Taerar or a refused cast ends this script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24841 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24841), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 24842 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24842), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 3 AND `command` = 15 AND `datalong` = 24843 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24843), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 4 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: not selectable';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 5 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: no melee while banished';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 6 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503508 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar: the special yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 7 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish phase (the dragon timers wait)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 8 AND `command` = 115 AND `datalong` = 5503561 AND `datalong2` = 120000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish ends in 120 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503547 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special went: its number 0 (the specials done) plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503555 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503556 AND `datalong2` = 6001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - in reach: the Summon Player wait back to 6 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503564 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 14887 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14887) `c`), 5503532) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14888) `c`), 5503533) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503534) AND `comments` = 'Dragon of Nightmare - spawned as Taerar: the variable 30007 holds 14887: becomes Ysondre';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503564 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 14888 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14888) `c`), 5503535) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14889) `c`), 5503536) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503537) AND `comments` = 'Dragon of Nightmare - spawned as Taerar: the variable 30007 holds 14888: becomes Lethon';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503564 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 14889 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14889) `c`), 5503538) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14890) `c`), 5503539) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503540) AND `comments` = 'Dragon of Nightmare - spawned as Taerar: the variable 30007 holds 14889: becomes Emeriss';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24883 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: Self Stun as the AI casts; not Taerar or a refused cast ends this script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24841 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24841), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 24842 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24842), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 3 AND `command` = 15 AND `datalong` = 24843 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: a Shade of Taerar (24843), triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 4 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: not selectable';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 5 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: no melee while banished';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 6 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503508 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar: the special yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 7 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish phase (the dragon timers wait)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 8 AND `command` = 115 AND `datalong` = 5503582 AND `datalong2` = 120000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special: the banish ends in 120 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503568 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar special went: its number 0 (the specials done) plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503576 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503577 AND `datalong2` = 6001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - in reach: the Summon Player wait back to 6 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 0 AND `command` = 10 AND `datalong` = 15260 AND `datalong2` = 30 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 512 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262656 AND `dataint2` = 0 AND `dataint3` = 4 AND `dataint4` = 4 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0.001) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `comments` = 'Dragon of Nightmare - Ysondre special: Demented Druid Spirit 1 of 3 at her, 30 ms out of combat, on a random non-GM player';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 1 AND `command` = 10 AND `datalong` = 15260 AND `datalong2` = 30 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 512 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262656 AND `dataint2` = 0 AND `dataint3` = 4 AND `dataint4` = 4 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0.001) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `comments` = 'Dragon of Nightmare - Ysondre special: Demented Druid Spirit 2 of 3 at her, 30 ms out of combat, on a random non-GM player';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 2 AND `command` = 10 AND `datalong` = 15260 AND `datalong2` = 30 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 512 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 262656 AND `dataint2` = 0 AND `dataint3` = 4 AND `dataint4` = 4 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0.001) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `comments` = 'Dragon of Nightmare - Ysondre special: Demented Druid Spirit 3 of 3 at her, 30 ms out of combat, on a random non-GM player';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503502 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `comments` = 'Dragon of Nightmare - Ysondre: the special yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `comments` = 'Dragon of Nightmare - Ysondre special went (it always does): its number 0 plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 5 AND `command` = 15 AND `datalong` = 24811 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `comments` = 'Dragon of Nightmare - Lethon special: Draw Spirit as the AI casts; not Lethon or a refused cast ends this script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 6 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503504 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `comments` = 'Dragon of Nightmare - Lethon: the special yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503506 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `comments` = 'Dragon of Nightmare - Lethon special went: its number 0 plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503507 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24910 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `comments` = 'Dragon of Nightmare - Emeriss special: Corruption of the Earth as the AI casts; not Emeriss or a refused cast ends this script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503507 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503506 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `comments` = 'Dragon of Nightmare - Emeriss: the special yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503507 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `comments` = 'Dragon of Nightmare - Emeriss special went: its number 0 plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 25041 AND `datalong2` = 16418 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - aggro: Mark of Nature on itself, triggered, if not on it';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24834 AND `datalong2` = 16418 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `comments` = 'Dragon of Nightmare - Lethon aggro: Shadow Bolt Whirl on itself, triggered, if not on it';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 2 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503501 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `comments` = 'Dragon of Nightmare - Ysondre: the aggro yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 3 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503503 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `comments` = 'Dragon of Nightmare - Lethon: the aggro yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 4 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503505 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `comments` = 'Dragon of Nightmare - Emeriss: the aggro yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 5 AND `command` = 0 AND `datalong` = 6 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5503507 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar: the aggro yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - aggro: no special done yet (its number 0 is 0)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503502 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - aggro: no shade dead yet (its number 1 is 0)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 0 AND `command` = 14 AND `datalong` = 24883 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar evade: Self Stun off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 1 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar evade: selectable again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 2 AND `command` = 42 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar evade: melee again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 3 AND `command` = 44 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar evade: out of the banish phase, its timers count again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `comments` = 'Dragon of Nightmare - Taerar evade: no shade dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 5 AND `command` = 56 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - evade: every guardian gone (the fogs, the shades)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 6 AND `command` = 14 AND `datalong` = 25041 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - evade: Mark of Nature off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503503 AND `delay` = 0 AND `priority` = 7 AND `command` = 14 AND `datalong` = 24834 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `comments` = 'Dragon of Nightmare - Lethon evade: the reset takes Shadow Bolt Whirl off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503504 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 25044 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Aura of Nature on itself as the AI casts; a refused cast ends the script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503508 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24819 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 512 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Ysondre: Lightning Wave on a random non-GM player as the AI casts; none or a refused cast ends the script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503509 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24906 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Emeriss: Emeriss Aura on itself as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503510 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24928 AND `datalong2` = 16416 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 512 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Emeriss: Volatile Infection on a random non-GM player without it as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503511 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24857 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 512 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Taerar: Arcane Blast on a random non-GM player as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503512 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 22686 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Taerar: Bellowing Roar on itself as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503514 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24776 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Summon Player on the victim, triggered, as the AI casts; a refused cast is tried again next update';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503515 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24813 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Seeping Fog right, triggered (a Dream Fog)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503515 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24814 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Seeping Fog left, triggered (a Dream Fog)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503516 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24818 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Noxious Breath on the victim as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503517 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 15847 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Tail Sweep on itself as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503518 AND `delay` = 0 AND `priority` = 0 AND `command` = 157 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - banished: the leash timer starts over';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503519 AND `delay` = 0 AND `priority` = 0 AND `command` = 14 AND `datalong` = 24883 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - banish over: Self Stun off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503519 AND `delay` = 0 AND `priority` = 1 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - banish over: selectable again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503519 AND `delay` = 0 AND `priority` = 2 AND `command` = 42 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - banish over: melee again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503519 AND `delay` = 0 AND `priority` = 3 AND `command` = 44 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - banish over: out of the banish phase, its timers count again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503519 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - banish over: no shade dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503520 AND `delay` = 0 AND `priority` = 0 AND `command` = 10 AND `datalong` = 15261 AND `datalong2` = 60000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 65664 AND `dataint2` = 0 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Lethon: a Spirit Shade at the player Draw Spirit hit, his facing, hidden, 60 s or dead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503521 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dragon of Nightmare - Taerar: a shade died: its number 1 plus 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503521 AND `delay` = 0 AND `priority` = 1 AND `command` = 14 AND `datalong` = 24883 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503552) AND `comments` = 'Dragon of Nightmare - Taerar third shade dead: Self Stun off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503521 AND `delay` = 0 AND `priority` = 2 AND `command` = 4 AND `datalong` = 46 AND `datalong2` = 33554432 AND `datalong3` = 2 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503552) AND `comments` = 'Dragon of Nightmare - Taerar third shade dead: selectable again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503521 AND `delay` = 0 AND `priority` = 3 AND `command` = 42 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503552) AND `comments` = 'Dragon of Nightmare - Taerar third shade dead: melee again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503521 AND `delay` = 0 AND `priority` = 4 AND `command` = 44 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503552) AND `comments` = 'Dragon of Nightmare - Taerar third shade dead: out of the banish phase, its timers count again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503521 AND `delay` = 0 AND `priority` = 5 AND `command` = 56 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503552) AND `comments` = 'Dragon of Nightmare - Taerar third shade dead: every guardian gone (the fogs too)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503521 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503552) AND `comments` = 'Dragon of Nightmare - Taerar third shade dead: the count back to 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503585 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24777 AND `datalong2` = 16418 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Dream Fog - Dream Fog on itself, triggered, if not on it';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503586 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 16247 AND `datalong2` = 16416 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 512 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Demented Druid Spirit - Curse of Thorns as the AI casts, if not on him; none or a refused cast ends the script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503587 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24957 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Demented Druid Spirit - Moonfire on the victim as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503588 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 6726 AND `datalong2` = 16416 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 516 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Demented Druid Spirit - Silence as the AI casts, if not on him; none or a refused cast ends the script';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503589 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503590 AND `datalong2` = 2500 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spirit Shade - its 2.5 s wait armed';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503590 AND `delay` = 0 AND `priority` = 0 AND `command` = 103 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spirit Shade - visible';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503590 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24804 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`), 5503553) AND `comments` = 'Spirit Shade - Lethon within 5 yd: Dark Offering on him at once, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503590 AND `delay` = 0 AND `priority` = 2 AND `command` = 20 AND `datalong` = 14 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `flags` = 1 AND `value3` = 12 AND `value4` = 0) `c`), 5503554) AND `comments` = 'Spirit Shade - Lethon farther: it follows him';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503591 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24804 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spirit Shade - Dark Offering on Lethon, triggered';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503595 AND `delay` = 0 AND `priority` = 0 AND `command` = 18 AND `datalong` = 300 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spirit Shade - gone in 0.3 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503597 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24839 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shade of Taerar - Acid Breath on the victim as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503598 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24840 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shade of Taerar - Poison Cloud on itself as the AI casts';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503501 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503501 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - spawned as Ysondre: at every AI start the entry its saved variable 30004 names';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503502 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503502 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - aggro: Mark of Nature, the whirl, the yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503503 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503503 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - evade: the clean-up, at every evade';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503504 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 3000 AND `event_param4` = 5000 AND `action1_script` = 5503504 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Aura of Nature from the first update, then 3-5 s on a cast that went';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503505 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 25 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503543) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503546) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503549) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503505 AND `comment` = 'Dragon of Nightmare - the special below 25 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503506 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503542) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503545) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503548) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503505 AND `comment` = 'Dragon of Nightmare - the special below 50 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503507 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 75 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503541) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503544) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503547) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503505 AND `comment` = 'Dragon of Nightmare - the special below 75 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503508 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 13001 AND `event_param3` = 8001 AND `event_param4` = 12001 AND `action1_script` = 5503508 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Ysondre: Lightning Wave on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503509 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 10000 AND `event_param4` = 10000 AND `action1_script` = 5503509 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Emeriss Aura from the first update, then 10 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503510 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503510 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Volatile Infection on a random player without it';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503511 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503511 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Arcane Blast on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503512 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 27000 AND `event_param2` = 30000 AND `event_param3` = 25000 AND `event_param4` = 28000 AND `action1_script` = 5503512 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Bellowing Roar';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503513 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503550) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503513 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - the victim in melee reach and in sight: the Summon Player wait starts over';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503514 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503551) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 16521 AND `event_param1` = 6001 AND `event_param2` = 6001 AND `event_param3` = 6001 AND `event_param4` = 6001 AND `action1_script` = 5503514 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Summon Player on a victim out of reach or sight for more than 6 s (counted only then)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503515 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 20000 AND `event_param2` = 20000 AND `event_param3` = 120300 AND `event_param4` = 120300 AND `action1_script` = 5503515 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Seeping Fog at 20 s, then every 120.3 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503516 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 7000 AND `event_param2` = 10000 AND `event_param3` = 9000 AND `event_param4` = 11000 AND `action1_script` = 5503516 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Noxious Breath on the victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503517 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10000 AND `event_param2` = 10000 AND `event_param3` = 6000 AND `event_param4` = 8000 AND `action1_script` = 5503517 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Tail Sweep';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503518 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503518 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the leash kept from running out, every update';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503519 AND `creature_id` = 14887 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503519 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the banish ends when its 120 s are out (set by the special)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503520 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `event_type` = 36 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 24811 AND `event_param2` = 1 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503520 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Lethon: Draw Spirit hit a player: a Spirit Shade at him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503521 AND `creature_id` = 14887 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 25 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 15302 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503521 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: a Shade of Taerar died';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503522 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503522 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - spawned as Lethon: at every AI start the entry its saved variable 30005 names';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503523 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503502 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - aggro: Mark of Nature, the whirl, the yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503524 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503503 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - evade: the clean-up, at every evade';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503525 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 3000 AND `event_param4` = 5000 AND `action1_script` = 5503504 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Aura of Nature from the first update, then 3-5 s on a cast that went';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503526 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 25 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503543) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503546) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503549) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503526 AND `comment` = 'Dragon of Nightmare - the special below 25 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503527 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503542) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503545) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503548) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503526 AND `comment` = 'Dragon of Nightmare - the special below 50 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503528 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 75 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503541) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503544) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503547) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503526 AND `comment` = 'Dragon of Nightmare - the special below 75 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503529 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 13001 AND `event_param3` = 8001 AND `event_param4` = 12001 AND `action1_script` = 5503508 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Ysondre: Lightning Wave on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503530 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 10000 AND `event_param4` = 10000 AND `action1_script` = 5503509 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Emeriss Aura from the first update, then 10 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503531 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503510 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Volatile Infection on a random player without it';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503532 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503511 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Arcane Blast on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503533 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 27000 AND `event_param2` = 30000 AND `event_param3` = 25000 AND `event_param4` = 28000 AND `action1_script` = 5503512 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Bellowing Roar';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503534 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503550) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503534 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - the victim in melee reach and in sight: the Summon Player wait starts over';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503535 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503551) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 16521 AND `event_param1` = 6001 AND `event_param2` = 6001 AND `event_param3` = 6001 AND `event_param4` = 6001 AND `action1_script` = 5503514 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Summon Player on a victim out of reach or sight for more than 6 s (counted only then)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503536 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 20000 AND `event_param2` = 20000 AND `event_param3` = 120300 AND `event_param4` = 120300 AND `action1_script` = 5503515 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Seeping Fog at 20 s, then every 120.3 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503537 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 7000 AND `event_param2` = 10000 AND `event_param3` = 9000 AND `event_param4` = 11000 AND `action1_script` = 5503516 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Noxious Breath on the victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503538 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10000 AND `event_param2` = 10000 AND `event_param3` = 6000 AND `event_param4` = 8000 AND `action1_script` = 5503517 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Tail Sweep';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503539 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503518 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the leash kept from running out, every update';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503540 AND `creature_id` = 14888 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503519 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the banish ends when its 120 s are out (set by the special)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503541 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `event_type` = 36 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 24811 AND `event_param2` = 1 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503520 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Lethon: Draw Spirit hit a player: a Spirit Shade at him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503542 AND `creature_id` = 14888 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 25 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 15302 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503521 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: a Shade of Taerar died';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503543 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503543 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - spawned as Emeriss: at every AI start the entry its saved variable 30006 names';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503544 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503502 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - aggro: Mark of Nature, the whirl, the yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503545 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503503 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - evade: the clean-up, at every evade';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503546 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 3000 AND `event_param4` = 5000 AND `action1_script` = 5503504 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Aura of Nature from the first update, then 3-5 s on a cast that went';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503547 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 25 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503543) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503546) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503549) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503547 AND `comment` = 'Dragon of Nightmare - the special below 25 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503548 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503542) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503545) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503548) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503547 AND `comment` = 'Dragon of Nightmare - the special below 50 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503549 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 75 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503541) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503544) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503547) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503547 AND `comment` = 'Dragon of Nightmare - the special below 75 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503550 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 13001 AND `event_param3` = 8001 AND `event_param4` = 12001 AND `action1_script` = 5503508 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Ysondre: Lightning Wave on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503551 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 10000 AND `event_param4` = 10000 AND `action1_script` = 5503509 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Emeriss Aura from the first update, then 10 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503552 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503510 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Volatile Infection on a random player without it';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503553 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503511 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Arcane Blast on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503554 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 27000 AND `event_param2` = 30000 AND `event_param3` = 25000 AND `event_param4` = 28000 AND `action1_script` = 5503512 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Bellowing Roar';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503555 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503550) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503555 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - the victim in melee reach and in sight: the Summon Player wait starts over';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503556 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503551) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 16521 AND `event_param1` = 6001 AND `event_param2` = 6001 AND `event_param3` = 6001 AND `event_param4` = 6001 AND `action1_script` = 5503514 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Summon Player on a victim out of reach or sight for more than 6 s (counted only then)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503557 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 20000 AND `event_param2` = 20000 AND `event_param3` = 120300 AND `event_param4` = 120300 AND `action1_script` = 5503515 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Seeping Fog at 20 s, then every 120.3 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503558 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 7000 AND `event_param2` = 10000 AND `event_param3` = 9000 AND `event_param4` = 11000 AND `action1_script` = 5503516 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Noxious Breath on the victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503559 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10000 AND `event_param2` = 10000 AND `event_param3` = 6000 AND `event_param4` = 8000 AND `action1_script` = 5503517 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Tail Sweep';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503560 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503518 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the leash kept from running out, every update';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503561 AND `creature_id` = 14889 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503519 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the banish ends when its 120 s are out (set by the special)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503562 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `event_type` = 36 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 24811 AND `event_param2` = 1 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503520 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Lethon: Draw Spirit hit a player: a Spirit Shade at him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503563 AND `creature_id` = 14889 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 25 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 15302 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503521 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: a Shade of Taerar died';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503564 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503564 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - spawned as Taerar: at every AI start the entry its saved variable 30007 names';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503565 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503502 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - aggro: Mark of Nature, the whirl, the yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503566 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503503 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - evade: the clean-up, at every evade';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503567 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 3000 AND `event_param4` = 5000 AND `action1_script` = 5503504 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Aura of Nature from the first update, then 3-5 s on a cast that went';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503568 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 25 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503543) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503546) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503549) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503568 AND `comment` = 'Dragon of Nightmare - the special below 25 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503569 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503542) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503545) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503548) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503568 AND `comment` = 'Dragon of Nightmare - the special below 50 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503570 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 75 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503541) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503544) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503547) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503506 AND `action2_script` = 5503507 AND `action3_script` = 5503568 AND `comment` = 'Dragon of Nightmare - the special below 75 % health (one per update; tried again while it fails)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503571 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503501) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 13001 AND `event_param3` = 8001 AND `event_param4` = 12001 AND `action1_script` = 5503508 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Ysondre: Lightning Wave on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503572 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 10000 AND `event_param4` = 10000 AND `action1_script` = 5503509 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Emeriss Aura from the first update, then 10 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503573 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503503) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503510 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Emeriss: Volatile Infection on a random player without it';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503574 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 11000 AND `event_param2` = 13000 AND `event_param3` = 10000 AND `event_param4` = 16000 AND `action1_script` = 5503511 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Arcane Blast on a random player';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503575 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 27000 AND `event_param2` = 30000 AND `event_param3` = 25000 AND `event_param4` = 28000 AND `action1_script` = 5503512 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: Bellowing Roar';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503576 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503550) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503576 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - the victim in melee reach and in sight: the Summon Player wait starts over';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503577 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503551) AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 16521 AND `event_param1` = 6001 AND `event_param2` = 6001 AND `event_param3` = 6001 AND `event_param4` = 6001 AND `action1_script` = 5503514 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Summon Player on a victim out of reach or sight for more than 6 s (counted only then)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503578 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 20000 AND `event_param2` = 20000 AND `event_param3` = 120300 AND `event_param4` = 120300 AND `action1_script` = 5503515 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Seeping Fog at 20 s, then every 120.3 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503579 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 7000 AND `event_param2` = 10000 AND `event_param3` = 9000 AND `event_param4` = 11000 AND `action1_script` = 5503516 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Noxious Breath on the victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503580 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10000 AND `event_param2` = 10000 AND `event_param3` = 6000 AND `event_param4` = 8000 AND `action1_script` = 5503517 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Tail Sweep';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503581 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503518 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the leash kept from running out, every update';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503582 AND `creature_id` = 14890 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503519 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - banished: the banish ends when its 120 s are out (set by the special)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503583 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503502) AND `event_type` = 36 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 24811 AND `event_param2` = 1 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503520 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Lethon: Draw Spirit hit a player: a Spirit Shade at him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503584 AND `creature_id` = 14890 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503504) AND `event_type` = 25 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 15302 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503521 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dragon of Nightmare - Taerar: a Shade of Taerar died';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503585 AND `creature_id` = 15224 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503585 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Dream Fog - spawned: its Dream Fog aura';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503586 AND `creature_id` = 15260 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 4001 AND `event_param2` = 10001 AND `event_param3` = 13001 AND `event_param4` = 16001 AND `action1_script` = 5503586 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Demented Druid Spirit - Curse of Thorns on a random non-GM player without it';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503587 AND `creature_id` = 15260 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 1001 AND `event_param2` = 5001 AND `event_param3` = 3001 AND `event_param4` = 6001 AND `action1_script` = 5503587 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Demented Druid Spirit - Moonfire on the victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503588 AND `creature_id` = 15260 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 5001 AND `event_param2` = 12001 AND `event_param3` = 10001 AND `event_param4` = 14001 AND `action1_script` = 5503588 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Demented Druid Spirit - Silence on a random non-GM player with mana';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503589 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503589 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - spawned (hidden by its summon): shown and sent in 2.5 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503590 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503590 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - 2.5 s on: visible, then its offering within 5 yd of Lethon, else it follows him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503591 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 14 AND `event_param2` = 52350 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52350: Dark Offering on him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503592 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 14 AND `event_param2` = 52359 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52359: Dark Offering on him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503593 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 14 AND `event_param2` = 52364 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52364: Dark Offering on him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503594 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 29 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 14 AND `event_param2` = 52357 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503591 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its follow reached the dragon of spawn 52357: Dark Offering on him';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503595 AND `creature_id` = 15261 AND `condition_id` = 0 AND `event_type` = 36 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 24804 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503595 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - its Dark Offering hit: gone in 0.3 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503596 AND `creature_id` = 15261 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 15261 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503555) AND `event_type` = 40 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 1 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 0 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spirit Shade - attacks no one (its empty hooks); the threat stays';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503597 AND `creature_id` = 15302 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10000 AND `event_param2` = 12000 AND `event_param3` = 10000 AND `event_param4` = 15000 AND `action1_script` = 5503597 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Shade of Taerar - Acid Breath on the victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503598 AND `creature_id` = 15302 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 8000 AND `event_param2` = 15000 AND `event_param3` = 15000 AND `event_param4` = 20000 AND `action1_script` = 5503598 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Shade of Taerar - Poison Cloud on itself';
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503501 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Les liens de VIE ont Ã©tÃ© rompus ! Les RÃªveurs doivent Ãªtre vengÃ©s !' AND `male_text_loc3` = '' AND `male_text_loc4` = '生命之线已被切断！必须为梦想家报仇！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503501 OR `dataint2` = 5503501 OR `dataint3` = 5503501 OR `dataint4` = 5503501));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503502 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Venez, vous les RÃªveurs.' AND `male_text_loc3` = '' AND `male_text_loc4` = '出来吧，你们这些梦想家——并报仇！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503502 OR `dataint2` = 5503502 OR `dataint3` = 5503502 OR `dataint4` = 5503502));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503503 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = '' AND `male_text_loc3` = '' AND `male_text_loc4` = '我能感觉到你们心中的阴影。恶人不得安息！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503503 OR `dataint2` = 5503503 OR `dataint3` = 5503503 OR `dataint4` = 5503503));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503504 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = '' AND `male_text_loc3` = '' AND `male_text_loc4` = '你们邪恶的灵魂将滋养我的力量！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503504 OR `dataint2` = 5503504 OR `dataint3` = 5503504 OR `dataint4` = 5503504));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503505 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'L\'espoir est une MALADIE de l\'Ã¢meÂ ! Ces terres vont flÃ©trir et mourirÂ !' AND `male_text_loc3` = '' AND `male_text_loc4` = '希望是灵魂的疾病！这片土地将会枯萎、死亡！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503505 OR `dataint2` = 5503505 OR `dataint3` = 5503505 OR `dataint4` = 5503505));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503506 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'GoÃ»tez le monde de la corruption !' AND `male_text_loc3` = '' AND `male_text_loc4` = '尝尝你的世界的腐败吧！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503506 OR `dataint2` = 5503506 OR `dataint3` = 5503506 OR `dataint4` = 5503506));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503507 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'La paix est un rÃªve Ã©phÃ©mÃ¨re ! Que le CAUCHEMARD rÃ¨gne !' AND `male_text_loc3` = '' AND `male_text_loc4` = '和平只是一个转瞬即逝的梦想！让噩梦统治吧！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503507 OR `dataint2` = 5503507 OR `dataint3` = 5503507 OR `dataint4` = 5503507));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5503508 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Enfant de la Folie - Je vous libÃ¨re de ce monde !' AND `male_text_loc3` = '' AND `male_text_loc4` = '疯狂之子 - 我将你们释放到这个世界上！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503508 OR `dataint2` = 5503508 OR `dataint3` = 5503508 OR `dataint4` = 5503508));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503501 AND `male_text` = 'The strands of LIFE have been severed! The Dreamers must be avenged!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503501 OR `dataint2` = 5503501 OR `dataint3` = 5503501 OR `dataint4` = 5503501));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503502 AND `male_text` = 'Come forth, ye Dreamers â€“ and claim your vengeance!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503502 OR `dataint2` = 5503502 OR `dataint3` = 5503502 OR `dataint4` = 5503502));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503503 AND `male_text` = 'I can sense the SHADOW on your hearts. There can be no rest for the wicked!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503503 OR `dataint2` = 5503503 OR `dataint3` = 5503503 OR `dataint4` = 5503503));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503504 AND `male_text` = 'Your wicked souls shall feed my power!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503504 OR `dataint2` = 5503504 OR `dataint3` = 5503504 OR `dataint4` = 5503504));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503505 AND `male_text` = 'Hope is a DISEASE of the soul! This land shall wither and die!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503505 OR `dataint2` = 5503505 OR `dataint3` = 5503505 OR `dataint4` = 5503505));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503506 AND `male_text` = 'Taste your world\'s corruption!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503506 OR `dataint2` = 5503506 OR `dataint3` = 5503506 OR `dataint4` = 5503506));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503507 AND `male_text` = 'Peace is but a fleeting dream! Let the NIGHTMARE reign!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503507 OR `dataint2` = 5503507 OR `dataint3` = 5503507 OR `dataint4` = 5503507));
DELETE FROM `broadcast_text`
WHERE `entry` = 5503508 AND `male_text` = 'Children of Madness - I release you upon this world!' AND `female_text` = '' AND `chat_type` = 6 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5503508 OR `dataint2` = 5503508 OR `dataint3` = 5503508 OR `dataint4` = 5503508));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503555 AND `type` = 16 AND `value1` = 15261 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503555)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503555) OR (`command` IN (61, 63, 69) AND 5503555 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503555) OR (`command` IN (68, 151) AND `dataint` = 5503555))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503555 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503555) OR (c.`type` = 80 AND c.`value1` = 5503555));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503554 AND `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `value3` = 12 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503554)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503554) OR (`command` IN (61, 63, 69) AND 5503554 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503554) OR (`command` IN (68, 151) AND `dataint` = 5503554))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503554 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503554) OR (c.`type` = 80 AND c.`value1` = 5503554));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503553 AND `type` = 38 AND `value1` = 5 AND `value2` = 2 AND `value3` = 12 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503553)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503553) OR (`command` IN (61, 63, 69) AND 5503553 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503553) OR (`command` IN (68, 151) AND `dataint` = 5503553))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503553 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503553) OR (c.`type` = 80 AND c.`value1` = 5503553));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503552 AND `type` = 71 AND `value1` = 1 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503552)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503552) OR (`command` IN (61, 63, 69) AND 5503552 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503552) OR (`command` IN (68, 151) AND `dataint` = 5503552))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503552 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503552) OR (c.`type` = 80 AND c.`value1` = 5503552));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503551 AND `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503551)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503551) OR (`command` IN (61, 63, 69) AND 5503551 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503551) OR (`command` IN (68, 151) AND `dataint` = 5503551))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503551 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503551) OR (c.`type` = 80 AND c.`value1` = 5503551));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503550 AND `type` = 75 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503550)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503550) OR (`command` IN (61, 63, 69) AND 5503550 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503550) OR (`command` IN (68, 151) AND `dataint` = 5503550))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503550 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503550) OR (c.`type` = 80 AND c.`value1` = 5503550));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503549 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 25 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503543) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503546) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503549)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503549) OR (`command` IN (61, 63, 69) AND 5503549 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503549) OR (`command` IN (68, 151) AND `dataint` = 5503549))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503549 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503549) OR (c.`type` = 80 AND c.`value1` = 5503549));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503548 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503542) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503545) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503548)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503548) OR (`command` IN (61, 63, 69) AND 5503548 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503548) OR (`command` IN (68, 151) AND `dataint` = 5503548))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503548 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503548) OR (c.`type` = 80 AND c.`value1` = 5503548));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503547 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 75 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503541) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503544) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503547)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503547) OR (`command` IN (61, 63, 69) AND 5503547 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503547) OR (`command` IN (68, 151) AND `dataint` = 5503547))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503547 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503547) OR (c.`type` = 80 AND c.`value1` = 5503547));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503546 AND `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503546)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503546) OR (`command` IN (61, 63, 69) AND 5503546 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503546) OR (`command` IN (68, 151) AND `dataint` = 5503546))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503546 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503546) OR (c.`type` = 80 AND c.`value1` = 5503546));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503545 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503545)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503545) OR (`command` IN (61, 63, 69) AND 5503545 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503545) OR (`command` IN (68, 151) AND `dataint` = 5503545))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503545 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503545) OR (c.`type` = 80 AND c.`value1` = 5503545));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503544 AND `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503544)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503544) OR (`command` IN (61, 63, 69) AND 5503544 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503544) OR (`command` IN (68, 151) AND `dataint` = 5503544))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503544 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503544) OR (c.`type` = 80 AND c.`value1` = 5503544));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503543 AND `type` = 41 AND `value1` = 25 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503543)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503543) OR (`command` IN (61, 63, 69) AND 5503543 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503543) OR (`command` IN (68, 151) AND `dataint` = 5503543))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503543 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503543) OR (c.`type` = 80 AND c.`value1` = 5503543));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503542 AND `type` = 41 AND `value1` = 50 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503542)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503542) OR (`command` IN (61, 63, 69) AND 5503542 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503542) OR (`command` IN (68, 151) AND `dataint` = 5503542))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503542 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503542) OR (c.`type` = 80 AND c.`value1` = 5503542));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503541 AND `type` = 41 AND `value1` = 75 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503541)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503541) OR (`command` IN (61, 63, 69) AND 5503541 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503541) OR (`command` IN (68, 151) AND `dataint` = 5503541))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503541 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503541) OR (c.`type` = 80 AND c.`value1` = 5503541));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503540 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14889) `c`), 5503538) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14890) `c`), 5503539) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503540)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503540) OR (`command` IN (61, 63, 69) AND 5503540 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503540) OR (`command` IN (68, 151) AND `dataint` = 5503540))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503540 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503540) OR (c.`type` = 80 AND c.`value1` = 5503540));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503539 AND `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14890 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503539)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503539) OR (`command` IN (61, 63, 69) AND 5503539 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503539) OR (`command` IN (68, 151) AND `dataint` = 5503539))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503539 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503539) OR (c.`type` = 80 AND c.`value1` = 5503539));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503538 AND `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14889 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503538)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503538) OR (`command` IN (61, 63, 69) AND 5503538 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503538) OR (`command` IN (68, 151) AND `dataint` = 5503538))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503538 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503538) OR (c.`type` = 80 AND c.`value1` = 5503538));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503537 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14888) `c`), 5503535) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14889) `c`), 5503536) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503537)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503537) OR (`command` IN (61, 63, 69) AND 5503537 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503537) OR (`command` IN (68, 151) AND `dataint` = 5503537))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503537 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503537) OR (c.`type` = 80 AND c.`value1` = 5503537));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503536 AND `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14889 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503536)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503536) OR (`command` IN (61, 63, 69) AND 5503536 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503536) OR (`command` IN (68, 151) AND `dataint` = 5503536))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503536 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503536) OR (c.`type` = 80 AND c.`value1` = 5503536));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503535 AND `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14888 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503535)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503535) OR (`command` IN (61, 63, 69) AND 5503535 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503535) OR (`command` IN (68, 151) AND `dataint` = 5503535))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503535 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503535) OR (c.`type` = 80 AND c.`value1` = 5503535));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503534 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14887) `c`), 5503532) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14888) `c`), 5503533) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503534)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503534) OR (`command` IN (61, 63, 69) AND 5503534 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503534) OR (`command` IN (68, 151) AND `dataint` = 5503534))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503534 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503534) OR (c.`type` = 80 AND c.`value1` = 5503534));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503533 AND `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14888 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503533)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503533) OR (`command` IN (61, 63, 69) AND 5503533 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503533) OR (`command` IN (68, 151) AND `dataint` = 5503533))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503533 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503533) OR (c.`type` = 80 AND c.`value1` = 5503533));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503532 AND `type` = 70 AND `value1` = 30007 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14887 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503532)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503532) OR (`command` IN (61, 63, 69) AND 5503532 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503532) OR (`command` IN (68, 151) AND `dataint` = 5503532))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503532 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503532) OR (c.`type` = 80 AND c.`value1` = 5503532));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503531 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14890) `c`), 5503529) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14891) `c`), 5503530) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503531)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503531) OR (`command` IN (61, 63, 69) AND 5503531 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503531) OR (`command` IN (68, 151) AND `dataint` = 5503531))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503531 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503531) OR (c.`type` = 80 AND c.`value1` = 5503531));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503530 AND `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14891 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503530)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503530) OR (`command` IN (61, 63, 69) AND 5503530 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503530) OR (`command` IN (68, 151) AND `dataint` = 5503530))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503530 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503530) OR (c.`type` = 80 AND c.`value1` = 5503530));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503529 AND `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14890 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503529)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503529) OR (`command` IN (61, 63, 69) AND 5503529 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503529) OR (`command` IN (68, 151) AND `dataint` = 5503529))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503529 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503529) OR (c.`type` = 80 AND c.`value1` = 5503529));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503528 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14888) `c`), 5503526) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14889) `c`), 5503527) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503528)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503528) OR (`command` IN (61, 63, 69) AND 5503528 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503528) OR (`command` IN (68, 151) AND `dataint` = 5503528))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503528 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503528) OR (c.`type` = 80 AND c.`value1` = 5503528));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503527 AND `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14889 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503527)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503527) OR (`command` IN (61, 63, 69) AND 5503527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503527) OR (`command` IN (68, 151) AND `dataint` = 5503527))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503527 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503527) OR (c.`type` = 80 AND c.`value1` = 5503527));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503526 AND `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14888 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503526)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503526) OR (`command` IN (61, 63, 69) AND 5503526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503526) OR (`command` IN (68, 151) AND `dataint` = 5503526))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503526 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503526) OR (c.`type` = 80 AND c.`value1` = 5503526));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503525 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14887) `c`), 5503523) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14888) `c`), 5503524) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503525)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503525) OR (`command` IN (61, 63, 69) AND 5503525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503525) OR (`command` IN (68, 151) AND `dataint` = 5503525))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503525 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503525) OR (c.`type` = 80 AND c.`value1` = 5503525));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503524 AND `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14888 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503524)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503524) OR (`command` IN (61, 63, 69) AND 5503524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503524) OR (`command` IN (68, 151) AND `dataint` = 5503524))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503524 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503524) OR (c.`type` = 80 AND c.`value1` = 5503524));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503523 AND `type` = 70 AND `value1` = 30006 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14887 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503523)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503523) OR (`command` IN (61, 63, 69) AND 5503523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503523) OR (`command` IN (68, 151) AND `dataint` = 5503523))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503523 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503523) OR (c.`type` = 80 AND c.`value1` = 5503523));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503522 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14890) `c`), 5503520) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14891) `c`), 5503521) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503522)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503522) OR (`command` IN (61, 63, 69) AND 5503522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503522) OR (`command` IN (68, 151) AND `dataint` = 5503522))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503522 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503522) OR (c.`type` = 80 AND c.`value1` = 5503522));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503521 AND `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14891 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503521)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503521) OR (`command` IN (61, 63, 69) AND 5503521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503521) OR (`command` IN (68, 151) AND `dataint` = 5503521))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503521 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503521) OR (c.`type` = 80 AND c.`value1` = 5503521));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503520 AND `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14890 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503520)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503520) OR (`command` IN (61, 63, 69) AND 5503520 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503520) OR (`command` IN (68, 151) AND `dataint` = 5503520))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503520 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503520) OR (c.`type` = 80 AND c.`value1` = 5503520));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503519 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14889) `c`), 5503517) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14890) `c`), 5503518) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503519)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503519) OR (`command` IN (61, 63, 69) AND 5503519 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503519) OR (`command` IN (68, 151) AND `dataint` = 5503519))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503519 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503519) OR (c.`type` = 80 AND c.`value1` = 5503519));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503518 AND `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14890 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503518)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503518) OR (`command` IN (61, 63, 69) AND 5503518 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503518) OR (`command` IN (68, 151) AND `dataint` = 5503518))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503518 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503518) OR (c.`type` = 80 AND c.`value1` = 5503518));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503517 AND `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14889 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503517)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503517) OR (`command` IN (61, 63, 69) AND 5503517 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503517) OR (`command` IN (68, 151) AND `dataint` = 5503517))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503517 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503517) OR (c.`type` = 80 AND c.`value1` = 5503517));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503516 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14887) `c`), 5503514) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14888) `c`), 5503515) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503516)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503516) OR (`command` IN (61, 63, 69) AND 5503516 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503516) OR (`command` IN (68, 151) AND `dataint` = 5503516))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503516 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503516) OR (c.`type` = 80 AND c.`value1` = 5503516));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503515 AND `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14888 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503515)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503515) OR (`command` IN (61, 63, 69) AND 5503515 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503515) OR (`command` IN (68, 151) AND `dataint` = 5503515))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503515 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503515) OR (c.`type` = 80 AND c.`value1` = 5503515));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503514 AND `type` = 70 AND `value1` = 30005 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14887 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503514)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503514) OR (`command` IN (61, 63, 69) AND 5503514 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503514) OR (`command` IN (68, 151) AND `dataint` = 5503514))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503514 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503514) OR (c.`type` = 80 AND c.`value1` = 5503514));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503513 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14890) `c`), 5503511) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14891) `c`), 5503512) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503513)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503513) OR (`command` IN (61, 63, 69) AND 5503513 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503513) OR (`command` IN (68, 151) AND `dataint` = 5503513))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503513 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503513) OR (c.`type` = 80 AND c.`value1` = 5503513));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503512 AND `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14891 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503512)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503512) OR (`command` IN (61, 63, 69) AND 5503512 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503512) OR (`command` IN (68, 151) AND `dataint` = 5503512))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503512 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503512) OR (c.`type` = 80 AND c.`value1` = 5503512));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503511 AND `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14890 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503511)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503511) OR (`command` IN (61, 63, 69) AND 5503511 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503511) OR (`command` IN (68, 151) AND `dataint` = 5503511))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503511 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503511) OR (c.`type` = 80 AND c.`value1` = 5503511));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503510 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14889) `c`), 5503508) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14890) `c`), 5503509) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503510)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503510) OR (`command` IN (61, 63, 69) AND 5503510 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503510) OR (`command` IN (68, 151) AND `dataint` = 5503510))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503510 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503510) OR (c.`type` = 80 AND c.`value1` = 5503510));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503509 AND `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14890 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503509)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503509) OR (`command` IN (61, 63, 69) AND 5503509 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503509) OR (`command` IN (68, 151) AND `dataint` = 5503509))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503509 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503509) OR (c.`type` = 80 AND c.`value1` = 5503509));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503508 AND `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14889 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503508)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503508) OR (`command` IN (61, 63, 69) AND 5503508 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503508) OR (`command` IN (68, 151) AND `dataint` = 5503508))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503508 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503508) OR (c.`type` = 80 AND c.`value1` = 5503508));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503507 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 14888) `c`), 5503505) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 14889) `c`), 5503506) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503507)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503507) OR (`command` IN (61, 63, 69) AND 5503507 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503507) OR (`command` IN (68, 151) AND `dataint` = 5503507))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503507 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503507) OR (c.`type` = 80 AND c.`value1` = 5503507));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503506 AND `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14889 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503506)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503506) OR (`command` IN (61, 63, 69) AND 5503506 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503506) OR (`command` IN (68, 151) AND `dataint` = 5503506))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503506 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503506) OR (c.`type` = 80 AND c.`value1` = 5503506));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503505 AND `type` = 70 AND `value1` = 30004 AND `value2` = 0 AND `value3` = 0 AND `value4` = 14888 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503505)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503505) OR (`command` IN (61, 63, 69) AND 5503505 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503505) OR (`command` IN (68, 151) AND `dataint` = 5503505))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503505 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503505) OR (c.`type` = 80 AND c.`value1` = 5503505));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503504 AND `type` = 16 AND `value1` = 14890 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503504)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503504) OR (`command` IN (61, 63, 69) AND 5503504 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503504) OR (`command` IN (68, 151) AND `dataint` = 5503504))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503504 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503504) OR (c.`type` = 80 AND c.`value1` = 5503504));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503503 AND `type` = 16 AND `value1` = 14889 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503503)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503503) OR (`command` IN (61, 63, 69) AND 5503503 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503503) OR (`command` IN (68, 151) AND `dataint` = 5503503))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503503 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503503) OR (c.`type` = 80 AND c.`value1` = 5503503));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503502 AND `type` = 16 AND `value1` = 14888 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503502)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503502) OR (`command` IN (61, 63, 69) AND 5503502 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503502) OR (`command` IN (68, 151) AND `dataint` = 5503502))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503502 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503502) OR (c.`type` = 80 AND c.`value1` = 5503502));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503501 AND `type` = 16 AND `value1` = 14887 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503501)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503501) OR (`command` IN (61, 63, 69) AND 5503501 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503501) OR (`command` IN (68, 151) AND `dataint` = 5503501))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503501 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503501) OR (c.`type` = 80 AND c.`value1` = 5503501));
