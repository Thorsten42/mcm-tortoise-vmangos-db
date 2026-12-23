-- First the module's fixes in the rows and the givers' gossip taken back (the undo of
-- update/20261119190000_world.sql), so the statements below find the rows by their values.
DELETE FROM `gossip_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28319 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Initiate and Argent Dawn Paladin: spell 28319 on the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Initiate and Argent Dawn Paladin: the menu closed';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28320 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Cleric and Argent Dawn Crusader: spell 28320 on the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Cleric and Argent Dawn Crusader: the menu closed';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28321 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Priest and Argent Dawn Champion: spell 28321 on the player';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 1 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Priest and Argent Dawn Champion: the menu closed';
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503614 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'Give me one of your magic items.' AND `option_broadcast_text` = 12302 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5503603 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503615 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'Give me one of your magic items.' AND `option_broadcast_text` = 12302 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5503604 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503616 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'Give me one of your magic items.' AND `option_broadcast_text` = 12302 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5503605 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503614 AND `text_id` = 8527 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503614 AND `text_id` = 8526 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503615 AND `text_id` = 8527 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503615 AND `text_id` = 8526 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503616 AND `text_id` = 8527 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503616 AND `text_id` = 8526 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634);
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16384 AND `display_id1` = 16235 AND `display_id2` = 16238 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Initiate' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503614 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16435 AND `display_id1` = 16236 AND `display_id2` = 16239 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Cleric' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503615 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 0 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 8 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16435 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16436 AND `display_id1` = 16237 AND `display_id2` = 16240 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Priest' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503616 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 8 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16436 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16395 AND `display_id1` = 16229 AND `display_id2` = 16230 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Paladin' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503614 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16395 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16433 AND `display_id1` = 16233 AND `display_id2` = 16231 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Crusader' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503615 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16433 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16434 AND `display_id1` = 16234 AND `display_id2` = 16232 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Champion' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503616 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16434 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503666 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 12420 AND `dataint2` = 12422 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shadow of Doom: one of its two says, at random';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503666 AND `delay` = 0 AND `priority` = 1 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shadow of Doom: has spoken: phase 1, where its say no longer fires';
UPDATE `creature_ai_scripts` SET `dataint` = 0
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 2 AND `command` = 68 AND `datalong` = 5503616 AND `datalong2` = 2 AND `datalong3` = 16299 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503669) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: every Skeletal Shocktrooper of the map, alive or a corpse, runs its end';
UPDATE `creature_ai_scripts` SET `dataint` = 0
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 3 AND `command` = 68 AND `datalong` = 5503616 AND `datalong2` = 2 AND `datalong3` = 16141 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503669) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: every Ghoul Berserker of the map, alive or a corpse, runs its end';
UPDATE `creature_ai_scripts` SET `dataint` = 0
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 4 AND `command` = 68 AND `datalong` = 5503616 AND `datalong2` = 2 AND `datalong3` = 16298 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503669) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: every Spectral Soldier of the map, alive or a corpse, runs its end';
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 5503610, 0, 4, 15, 28681, 6, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 5503609, 'Necrotic Shard: damaged with no living engineer or Shadow in 100 yd: Soul Revival' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5503610 AND `priority` = 4)
AND EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 5 AND `command` = 48 AND `datalong` = 100 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 5503609 AND `comments` = 'Necrotic Shard: then it dies: its whole current health as a hit');
UPDATE `creature_ai_scripts` SET `datalong` = 11971, `comments` = 'Spectral Soldier: the shout: Sunder Armor on itself'
WHERE `id` = 5503626 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 27579 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: the shout: Demoralizing Shout';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503666 AND `creature_id` = 16143 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503666 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Shadow of Doom: at its first aggro, one of its two says';
UPDATE `creature_ai_events` SET `comment` = 'Spectral Soldier: the shout: Sunder Armor on itself'
WHERE `id` = 5503626 AND `creature_id` = 16298 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 15001 AND `event_param2` = 15001 AND `event_param3` = 30001 AND `event_param4` = 30001 AND `action1_script` = 5503626 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Soldier: the shout: Demoralizing Shout';
DELETE FROM `conditions`
WHERE `condition_entry` = 5503669 AND `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503669)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503669) OR (`command` IN (61, 63, 69) AND 5503669 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503669) OR (`command` IN (68, 151) AND `dataint` = 5503669))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503669 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503669) OR (c.`type` = 80 AND c.`value1` = 5503669));
-- Puts back what naxxramas_opening_as_rows.sql changed: undo/nc_rows_undo.sql (the undo of the package).
-- 2026-11-23 Naxxramas opening, undo of the rows of mod-event-naxxramas: the seventeen templates back to an empty
-- ai_name and gossip menu 0 (only where the row is the one the rows set), the gossip options, menus and scripts, the
-- generic scripts, the steps and the events deleted by their full values, then each condition by its id and values,
-- only once nothing names it. Every world that took the update; restart the world server after it. Safe to run
-- twice.
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16136 AND `display_id1` = 16135 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Necrotic Shard' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 3357 AND `health_max` = 3357 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 2.2) < 0.01 AND ABS(`dmg_max` - 2.2) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 44 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 10 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 0 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2097154 AND `phase_quest_id` = 0 AND `script_name` = 'npc_necrotic_shard';
UPDATE `creature_template` SET `ai_name` = '', `gossip_menu_id` = 0
WHERE `entry` = 16230 AND `display_id1` = 16151 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Cultist Engineer' AND `subname` = '' AND `gossip_menu_id` = 5503601 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 3357 AND `health_max` = 3357 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 190 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0.25) < 0.01 AND ABS(`dmg_min` - 2.2) < 0.01 AND ABS(`dmg_max` - 2.2) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 2 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 10 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_cultist_engineer';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16143 AND `display_id1` = 16168 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Shadow of Doom' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 53724 AND `health_max` = 53724 AND `mana_min` = 2434 AND `mana_max` = 2434 AND `armor` = 3075 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 1 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 958.1) < 0.01 AND ABS(`dmg_max` - 1268.3) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 0 AND `type_flags` = 0 AND `loot_id` = 16143 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8405524 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_shadow_of_doom';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16141 AND `display_id1` = 10627 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Ghoul Berserker' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 59 AND `level_max` = 60 AND `health_min` = 4397 AND `health_max` = 4532 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3791 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 112.2) < 0.01 AND ABS(`dmg_max` - 151.8) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 16141 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8388624 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_ghoul_berserker';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16298 AND `display_id1` = 16169 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Spectral Soldier' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 59 AND `level_max` = 60 AND `health_min` = 4397 AND `health_max` = 4532 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3640 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 114.4) < 0.01 AND ABS(`dmg_max` - 143) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 16298 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8405008 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_spectral_soldier';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16299 AND `display_id1` = 12074 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Skeletal Shocktrooper' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 59 AND `level_max` = 60 AND `health_min` = 4397 AND `health_max` = 4532 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3791 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 111.1) < 0.01 AND ABS(`dmg_max` - 150.7) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 16299 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 17014 AND `spell_id2` = 28265 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8602129 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_skeletal_shocktrooper';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16438 AND `display_id1` = 12074 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Skeletal Trooper' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 9 AND `level_max` = 10 AND `health_min` = 194 AND `health_max` = 217 AND `mana_min` = 178 AND `mana_max` = 191 AND `armor` = 426 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 1) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 12.8357) < 0.01 AND ABS(`dmg_max` - 18.6701) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 62 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 8.886258) < 0.01 AND ABS(`ranged_dmg_max` - 14.277133) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 2000155 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 589 AND `spell_id2` = 28265 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 1 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8602131 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_skeletal_trooper';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16437 AND `display_id1` = 16169 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Spectral Spirit' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 9 AND `level_max` = 10 AND `health_min` = 206 AND `health_max` = 231 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 463 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 1) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 15.1694) < 0.01 AND ABS(`dmg_max` - 19.837) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 62 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 10.501893) < 0.01 AND ABS(`ranged_dmg_max` - 15.169466) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 2000155 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8405008 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_spectral_spirit';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16423 AND `display_id1` = 16169 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Spectral Apparition' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 6 AND `level_max` = 7 AND `health_min` = 132 AND `health_max` = 151 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 239 AND `faction` = 1630 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 1) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 8.8) < 0.01 AND ABS(`dmg_max` - 14.3) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 56 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 5.866668) < 0.01 AND ABS(`ranged_dmg_max` - 9.533336) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 2000155 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 28265 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 8413718 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'npc_spectral_apparition';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16384 AND `display_id1` = 16235 AND `display_id2` = 16238 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Initiate' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 0 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16435 AND `display_id1` = 16236 AND `display_id2` = 16239 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Cleric' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 0 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 0 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 8 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16435 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16436 AND `display_id1` = 16237 AND `display_id2` = 16240 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Priest' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 0 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 8 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16436 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16395 AND `display_id1` = 16229 AND `display_id2` = 16230 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Paladin' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 0 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1.125) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1400 AND `ranged_attack_time` = 1900 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16395 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16433 AND `display_id1` = 16233 AND `display_id2` = 16231 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Crusader' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 0 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16433 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16434 AND `display_id1` = 16234 AND `display_id2` = 16232 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Dawn Champion' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 0 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16434 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'naxx_event_rewards_giver';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16285 AND `display_id1` = 16130 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Emissary' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503602 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 20 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 0) < 0.01 AND ABS(`dmg_min` - 2.3562) < 0.01 AND ABS(`dmg_max` - 2.3562) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = '' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16285 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 16 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'npc_argent_emissary';
UPDATE `creature_template` SET `gossip_menu_id` = 0
WHERE `entry` = 16359 AND `display_id1` = 10727 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Argent Messenger' AND `subname` = 'The Argent Dawn' AND `gossip_menu_id` = 5503602 AND `level_min` = 55 AND `level_max` = 55 AND `health_min` = 6101 AND `health_max` = 6101 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3271 AND `faction` = 814 AND `npc_flags` = 1 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 18) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 0 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 339.293) < 0.01 AND ABS(`dmg_max` - 414.691) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 0) < 0.01 AND ABS(`ranged_dmg_max` - 0) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 0 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 0 AND `gold_max` = 0 AND `ai_name` = '' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 16359 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 1 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 2 AND `phase_quest_id` = 0 AND `script_name` = 'npc_argent_emissary';
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503601 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'Use 8 necrotic runes and disrupt his ritual.' AND `option_broadcast_text` = 12112 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 0 AND `action_poi_id` = 0 AND `action_script_id` = 5503601 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 22484 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503654);
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503602 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'What\'s happening?' AND `option_broadcast_text` = 12176 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503604 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503602 AND `id` = 1 AND `option_icon` = 0 AND `option_text` = 'What can I do?' AND `option_broadcast_text` = 12207 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503605 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503602 AND `id` = 2 AND `option_icon` = 0 AND `option_text` = 'Where are we battling the Scourge?' AND `option_broadcast_text` = 12434 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503602 AND `id` = 3 AND `option_icon` = 0 AND `option_text` = 'How many battles have we won?' AND `option_broadcast_text` = 12398 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503607 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503603 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'What\'s happening?' AND `option_broadcast_text` = 12176 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503604 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503603 AND `id` = 1 AND `option_icon` = 0 AND `option_text` = 'What can I do?' AND `option_broadcast_text` = 12207 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503605 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503603 AND `id` = 2 AND `option_icon` = 0 AND `option_text` = 'Where are we battling the Scourge?' AND `option_broadcast_text` = 12434 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503603 AND `id` = 3 AND `option_icon` = 0 AND `option_text` = 'How many battles have we won?' AND `option_broadcast_text` = 12398 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503607 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503604 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503603 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503605 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503603 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503607 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503603 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503606 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'Is Azshara currently under attack?' AND `option_broadcast_text` = 12476 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503612 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503606 AND `id` = 1 AND `option_icon` = 0 AND `option_text` = 'Are the Blasted Lands currently under attack?' AND `option_broadcast_text` = 12203 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503610 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503606 AND `id` = 2 AND `option_icon` = 0 AND `option_text` = 'Are the Burning Steppes currently under attack?' AND `option_broadcast_text` = 12205 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503611 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503606 AND `id` = 3 AND `option_icon` = 0 AND `option_text` = 'Is Tanaris currently under attack?' AND `option_broadcast_text` = 12201 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503609 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503606 AND `id` = 4 AND `option_icon` = 0 AND `option_text` = 'Are the Eastern Plaguelands currently under attack?' AND `option_broadcast_text` = 12477 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503613 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503606 AND `id` = 5 AND `option_icon` = 0 AND `option_text` = 'Is Winterspring currently under attack?' AND `option_broadcast_text` = 12198 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503608 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503606 AND `id` = 6 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503603 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503608 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503609 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503610 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503611 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503612 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu_option`
WHERE `menu_id` = 5503613 AND `id` = 0 AND `option_icon` = 0 AND `option_text` = 'I have another question.' AND `option_broadcast_text` = 12478 AND `option_id` = 1 AND `npc_option_npcflag` = 1 AND `action_menu_id` = 5503606 AND `action_poi_id` = 0 AND `action_script_id` = 0 AND `box_coded` = 0 AND `box_money` = 0 AND `box_text` = '' AND `box_broadcast_text` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503601 AND `text_id` = 8436 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503602 AND `text_id` = 8434 AND `script_id` = 5503602 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503603 AND `text_id` = 8434 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503604 AND `text_id` = 8471 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503605 AND `text_id` = 8486 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503606 AND `text_id` = 8573 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503607 AND `text_id` = 8555 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503607 AND `text_id` = 8551 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503607 AND `text_id` = 8554 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503635);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503608 AND `text_id` = 8481 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503608 AND `text_id` = 8480 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 23 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503668);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503609 AND `text_id` = 8481 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503609 AND `text_id` = 8482 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 22 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503667);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503610 AND `text_id` = 8481 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503610 AND `text_id` = 8483 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 19 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503664);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503611 AND `text_id` = 8481 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503611 AND `text_id` = 8484 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 20 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503665);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503612 AND `text_id` = 8481 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503612 AND `text_id` = 8593 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 18 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503663);
DELETE FROM `gossip_menu`
WHERE `entry` = 5503613 AND `text_id` = 8481 AND `script_id` = 0 AND `condition_id` = 0;
DELETE FROM `gossip_menu`
WHERE `entry` = 5503613 AND `text_id` = 8594 AND `script_id` = 0 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 21 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 1) `c`), 5503666);
DELETE FROM `gossip_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 2 AND `value1` = 22484 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503654) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: no 8 runes: nothing';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 1 AND `command` = 40 AND `datalong` = 22484 AND `datalong2` = 8 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: 8 Necrotic Runes taken';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 2 AND `command` = 187 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: the menu closed';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 3 AND `command` = 10 AND `datalong` = 16143 AND `datalong2` = 25000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 8 AND `dataint` = 262144 AND `dataint2` = 5503615 AND `dataint3` = -1 AND `dataint4` = 7 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: a Shadow of Doom where it stands';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 4 AND `command` = 48 AND `datalong` = 100 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: then it dies';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 0 AND `command` = 111 AND `datalong` = 2219 AND `datalong2` = 14 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Emissary: world state 2219 from saved variable 14';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 1 AND `command` = 111 AND `datalong` = 2279 AND `datalong2` = 18 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Emissary: world state 2279 from saved variable 18';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 2 AND `command` = 111 AND `datalong` = 2280 AND `datalong2` = 19 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Emissary: world state 2280 from saved variable 19';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 3 AND `command` = 111 AND `datalong` = 2281 AND `datalong2` = 20 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Emissary: world state 2281 from saved variable 20';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 4 AND `command` = 111 AND `datalong` = 2282 AND `datalong2` = 21 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Emissary: world state 2282 from saved variable 21';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 5 AND `command` = 111 AND `datalong` = 2283 AND `datalong2` = 22 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Emissary: world state 2283 from saved variable 22';
DELETE FROM `gossip_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 6 AND `command` = 111 AND `datalong` = 2284 AND `datalong2` = 23 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Emissary: world state 2284 from saved variable 23';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 1: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 1 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 2: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 3: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 3 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 4: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 4 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 5: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 5 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 6: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 6 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 7: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 7 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 8: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 8 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 9: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 9 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 10: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 10 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 11: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 11 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 12: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 12 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 13: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 13 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 14: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 14 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 15: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 15 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 16: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 16 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 17: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 17 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 18: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 18 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 19: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 19 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 20: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 20 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 21: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 21 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 22: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 22 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 23: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 23 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 24: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 24 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 25: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 25 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 26: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 26 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 27: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 27 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 28: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 28 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 29: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 29 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 30: Skeletal Shocktrooper or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 1: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 1 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 2: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 3: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 3 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 4: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 4 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 5: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 5 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 6: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 6 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 7: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 7 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 8: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 8 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 9: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 9 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 10: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 10 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 11: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 11 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 12: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 12 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 13: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 13 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 14: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 14 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 15: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 15 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 16: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 16 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 17: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 17 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 18: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 18 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 19: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 19 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 20: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 20 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 21: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 21 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 22: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 22 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 23: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 23 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 24: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 24 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 25: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 25 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 26: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 26 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 27: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 27 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 28: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 28 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 29: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 29 AND `command` = 39 AND `datalong` = 5503606 AND `datalong2` = 5503605 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 30: Spectral Soldier or Ghoul Berserker';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 1: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 1 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 2: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 3: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 3 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 4: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 4 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 5: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 5 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 6: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 6 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 7: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 7 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 8: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 8 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 9: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 9 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 10: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 10 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 11: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 11 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 12: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 12 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 13: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 13 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 14: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 14 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 15: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 15 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 16: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 16 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 17: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 17 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 18: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 18 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 19: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 19 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 20: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 20 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 21: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 21 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 22: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 22 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 23: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 23 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 24: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 24 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 25: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 25 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 26: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 26 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 27: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 27 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 28: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 28 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 29: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 29 AND `command` = 39 AND `datalong` = 5503604 AND `datalong2` = 5503606 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: soldier 30: Skeletal Shocktrooper or Spectral Soldier';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the distance pick: 10 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634) AND `comments` = 'Necrotic Shard: the distance pick: 11 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503635) AND `comments` = 'Necrotic Shard: the distance pick: 12 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503636) AND `comments` = 'Necrotic Shard: the distance pick: 13 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503637) AND `comments` = 'Necrotic Shard: the distance pick: 14 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503638) AND `comments` = 'Necrotic Shard: the distance pick: 15 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503639) AND `comments` = 'Necrotic Shard: the distance pick: 16 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 8 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503640) AND `comments` = 'Necrotic Shard: the distance pick: 17 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 9 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503641) AND `comments` = 'Necrotic Shard: the distance pick: 18 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503642) AND `comments` = 'Necrotic Shard: the distance pick: 19 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 11 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503643) AND `comments` = 'Necrotic Shard: the distance pick: 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 12 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503644) AND `comments` = 'Necrotic Shard: the distance pick: 21 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 13 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503645) AND `comments` = 'Necrotic Shard: the distance pick: 22 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 14 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503646) AND `comments` = 'Necrotic Shard: the distance pick: 23 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503647) AND `comments` = 'Necrotic Shard: the distance pick: 24 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 16 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503648) AND `comments` = 'Necrotic Shard: the distance pick: 25 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 17 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503649) AND `comments` = 'Necrotic Shard: the distance pick: 26 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 18 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503650) AND `comments` = 'Necrotic Shard: the distance pick: 27 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 18 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 19 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503651) AND `comments` = 'Necrotic Shard: the distance pick: 28 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 20 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503652) AND `comments` = 'Necrotic Shard: the distance pick: 29 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 21 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503653) AND `comments` = 'Necrotic Shard: the distance pick: 30 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 21 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 10) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503612) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 10 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 22 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 11) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503613) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 11 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 23 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 12) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503614) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 12 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 24 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 13) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503615) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 13 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 25 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 14) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503616) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 14 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 26 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 15) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503617) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 15 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 27 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 16) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503618) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 16 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 28 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 17) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503619) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 17 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 29 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 18) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503620) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 18 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 30 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 19) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503621) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 19 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 31 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 20) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503622) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 20 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 32 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 21) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503623) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 21 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 33 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 22) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503624) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 22 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 34 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 23) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503625) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 23 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 35 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 24) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503626) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 24 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 36 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503627) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 25 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 37 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 26) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503628) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 26 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 38 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 27) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503629) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 27 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 39 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 28) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503630) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 28 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 40 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 29) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503631) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 29 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 41 AND `command` = 10 AND `datalong` = 16299 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503610 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 30) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503632) AND `comments` = 'Necrotic Shard: Skeletal Shocktrooper 30 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the distance pick: 10 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634) AND `comments` = 'Necrotic Shard: the distance pick: 11 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503635) AND `comments` = 'Necrotic Shard: the distance pick: 12 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503636) AND `comments` = 'Necrotic Shard: the distance pick: 13 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503637) AND `comments` = 'Necrotic Shard: the distance pick: 14 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503638) AND `comments` = 'Necrotic Shard: the distance pick: 15 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503639) AND `comments` = 'Necrotic Shard: the distance pick: 16 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 8 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503640) AND `comments` = 'Necrotic Shard: the distance pick: 17 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 9 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503641) AND `comments` = 'Necrotic Shard: the distance pick: 18 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503642) AND `comments` = 'Necrotic Shard: the distance pick: 19 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 11 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503643) AND `comments` = 'Necrotic Shard: the distance pick: 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 12 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503644) AND `comments` = 'Necrotic Shard: the distance pick: 21 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 13 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503645) AND `comments` = 'Necrotic Shard: the distance pick: 22 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 14 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503646) AND `comments` = 'Necrotic Shard: the distance pick: 23 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503647) AND `comments` = 'Necrotic Shard: the distance pick: 24 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 16 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503648) AND `comments` = 'Necrotic Shard: the distance pick: 25 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 17 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503649) AND `comments` = 'Necrotic Shard: the distance pick: 26 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 18 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503650) AND `comments` = 'Necrotic Shard: the distance pick: 27 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 18 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 19 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503651) AND `comments` = 'Necrotic Shard: the distance pick: 28 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 20 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503652) AND `comments` = 'Necrotic Shard: the distance pick: 29 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 21 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503653) AND `comments` = 'Necrotic Shard: the distance pick: 30 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 21 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 10) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503612) AND `comments` = 'Necrotic Shard: Ghoul Berserker 10 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 22 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 11) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503613) AND `comments` = 'Necrotic Shard: Ghoul Berserker 11 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 23 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 12) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503614) AND `comments` = 'Necrotic Shard: Ghoul Berserker 12 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 24 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 13) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503615) AND `comments` = 'Necrotic Shard: Ghoul Berserker 13 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 25 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 14) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503616) AND `comments` = 'Necrotic Shard: Ghoul Berserker 14 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 26 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 15) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503617) AND `comments` = 'Necrotic Shard: Ghoul Berserker 15 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 27 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 16) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503618) AND `comments` = 'Necrotic Shard: Ghoul Berserker 16 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 28 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 17) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503619) AND `comments` = 'Necrotic Shard: Ghoul Berserker 17 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 29 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 18) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503620) AND `comments` = 'Necrotic Shard: Ghoul Berserker 18 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 30 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 19) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503621) AND `comments` = 'Necrotic Shard: Ghoul Berserker 19 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 31 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 20) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503622) AND `comments` = 'Necrotic Shard: Ghoul Berserker 20 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 32 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 21) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503623) AND `comments` = 'Necrotic Shard: Ghoul Berserker 21 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 33 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 22) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503624) AND `comments` = 'Necrotic Shard: Ghoul Berserker 22 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 34 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 23) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503625) AND `comments` = 'Necrotic Shard: Ghoul Berserker 23 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 35 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 24) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503626) AND `comments` = 'Necrotic Shard: Ghoul Berserker 24 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 36 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503627) AND `comments` = 'Necrotic Shard: Ghoul Berserker 25 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 37 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 26) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503628) AND `comments` = 'Necrotic Shard: Ghoul Berserker 26 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 38 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 27) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503629) AND `comments` = 'Necrotic Shard: Ghoul Berserker 27 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 39 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 28) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503630) AND `comments` = 'Necrotic Shard: Ghoul Berserker 28 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 40 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 29) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503631) AND `comments` = 'Necrotic Shard: Ghoul Berserker 29 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 41 AND `command` = 10 AND `datalong` = 16141 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503611 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 30) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503632) AND `comments` = 'Necrotic Shard: Ghoul Berserker 30 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the distance pick: 10 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634) AND `comments` = 'Necrotic Shard: the distance pick: 11 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503635) AND `comments` = 'Necrotic Shard: the distance pick: 12 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503636) AND `comments` = 'Necrotic Shard: the distance pick: 13 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503637) AND `comments` = 'Necrotic Shard: the distance pick: 14 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503638) AND `comments` = 'Necrotic Shard: the distance pick: 15 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503639) AND `comments` = 'Necrotic Shard: the distance pick: 16 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 8 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503640) AND `comments` = 'Necrotic Shard: the distance pick: 17 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 9 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503641) AND `comments` = 'Necrotic Shard: the distance pick: 18 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503642) AND `comments` = 'Necrotic Shard: the distance pick: 19 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 11 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503643) AND `comments` = 'Necrotic Shard: the distance pick: 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 12 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503644) AND `comments` = 'Necrotic Shard: the distance pick: 21 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 13 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503645) AND `comments` = 'Necrotic Shard: the distance pick: 22 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 14 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503646) AND `comments` = 'Necrotic Shard: the distance pick: 23 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503647) AND `comments` = 'Necrotic Shard: the distance pick: 24 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 16 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503648) AND `comments` = 'Necrotic Shard: the distance pick: 25 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 17 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503649) AND `comments` = 'Necrotic Shard: the distance pick: 26 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 18 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503650) AND `comments` = 'Necrotic Shard: the distance pick: 27 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 18 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 19 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503651) AND `comments` = 'Necrotic Shard: the distance pick: 28 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 20 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503652) AND `comments` = 'Necrotic Shard: the distance pick: 29 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 21 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503653) AND `comments` = 'Necrotic Shard: the distance pick: 30 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 21 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 10) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503612) AND `comments` = 'Necrotic Shard: Spectral Soldier 10 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 22 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 11) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503613) AND `comments` = 'Necrotic Shard: Spectral Soldier 11 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 23 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 12) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503614) AND `comments` = 'Necrotic Shard: Spectral Soldier 12 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 24 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 13) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503615) AND `comments` = 'Necrotic Shard: Spectral Soldier 13 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 25 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 14) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503616) AND `comments` = 'Necrotic Shard: Spectral Soldier 14 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 26 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 15) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503617) AND `comments` = 'Necrotic Shard: Spectral Soldier 15 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 27 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 16) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503618) AND `comments` = 'Necrotic Shard: Spectral Soldier 16 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 28 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 17) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503619) AND `comments` = 'Necrotic Shard: Spectral Soldier 17 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 29 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 18) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503620) AND `comments` = 'Necrotic Shard: Spectral Soldier 18 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 30 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 19) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503621) AND `comments` = 'Necrotic Shard: Spectral Soldier 19 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 31 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 20) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503622) AND `comments` = 'Necrotic Shard: Spectral Soldier 20 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 32 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 21) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503623) AND `comments` = 'Necrotic Shard: Spectral Soldier 21 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 33 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 22) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503624) AND `comments` = 'Necrotic Shard: Spectral Soldier 22 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 34 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 23) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503625) AND `comments` = 'Necrotic Shard: Spectral Soldier 23 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 35 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 24) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503626) AND `comments` = 'Necrotic Shard: Spectral Soldier 24 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 36 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503627) AND `comments` = 'Necrotic Shard: Spectral Soldier 25 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 37 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 26) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503628) AND `comments` = 'Necrotic Shard: Spectral Soldier 26 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 38 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 27) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503629) AND `comments` = 'Necrotic Shard: Spectral Soldier 27 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 39 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 28) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503630) AND `comments` = 'Necrotic Shard: Spectral Soldier 28 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 40 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 29) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503631) AND `comments` = 'Necrotic Shard: Spectral Soldier 29 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 41 AND `command` = 10 AND `datalong` = 16298 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503612 AND `dataint3` = -1 AND `dataint4` = 8 AND ABS(`x` - 30) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503632) AND `comments` = 'Necrotic Shard: Spectral Soldier 30 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the distance pick: 10 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634) AND `comments` = 'Necrotic Shard: the distance pick: 11 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503635) AND `comments` = 'Necrotic Shard: the distance pick: 12 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503636) AND `comments` = 'Necrotic Shard: the distance pick: 13 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503637) AND `comments` = 'Necrotic Shard: the distance pick: 14 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503638) AND `comments` = 'Necrotic Shard: the distance pick: 15 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503639) AND `comments` = 'Necrotic Shard: the distance pick: 16 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 8 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503640) AND `comments` = 'Necrotic Shard: the distance pick: 17 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 9 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503641) AND `comments` = 'Necrotic Shard: the distance pick: 18 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503642) AND `comments` = 'Necrotic Shard: the distance pick: 19 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 11 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503643) AND `comments` = 'Necrotic Shard: the distance pick: 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 12 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503644) AND `comments` = 'Necrotic Shard: the distance pick: 21 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 13 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503645) AND `comments` = 'Necrotic Shard: the distance pick: 22 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 14 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503646) AND `comments` = 'Necrotic Shard: the distance pick: 23 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503647) AND `comments` = 'Necrotic Shard: the distance pick: 24 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 16 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503648) AND `comments` = 'Necrotic Shard: the distance pick: 25 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 17 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503649) AND `comments` = 'Necrotic Shard: the distance pick: 26 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 18 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503650) AND `comments` = 'Necrotic Shard: the distance pick: 27 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 18 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 19 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503651) AND `comments` = 'Necrotic Shard: the distance pick: 28 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 20 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503652) AND `comments` = 'Necrotic Shard: the distance pick: 29 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 21 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503653) AND `comments` = 'Necrotic Shard: the distance pick: 30 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 21 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 10) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503612) AND `comments` = 'Necrotic Shard: Spirit of the Damned 10 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 22 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 11) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503613) AND `comments` = 'Necrotic Shard: Spirit of the Damned 11 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 23 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 12) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503614) AND `comments` = 'Necrotic Shard: Spirit of the Damned 12 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 24 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 13) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503615) AND `comments` = 'Necrotic Shard: Spirit of the Damned 13 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 25 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 14) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503616) AND `comments` = 'Necrotic Shard: Spirit of the Damned 14 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 26 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 15) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503617) AND `comments` = 'Necrotic Shard: Spirit of the Damned 15 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 27 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 16) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503618) AND `comments` = 'Necrotic Shard: Spirit of the Damned 16 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 28 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 17) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503619) AND `comments` = 'Necrotic Shard: Spirit of the Damned 17 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 29 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 18) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503620) AND `comments` = 'Necrotic Shard: Spirit of the Damned 18 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 30 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 19) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503621) AND `comments` = 'Necrotic Shard: Spirit of the Damned 19 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 31 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 20) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503622) AND `comments` = 'Necrotic Shard: Spirit of the Damned 20 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 32 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 21) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503623) AND `comments` = 'Necrotic Shard: Spirit of the Damned 21 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 33 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 22) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503624) AND `comments` = 'Necrotic Shard: Spirit of the Damned 22 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 34 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 23) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503625) AND `comments` = 'Necrotic Shard: Spirit of the Damned 23 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 35 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 24) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503626) AND `comments` = 'Necrotic Shard: Spirit of the Damned 24 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 36 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503627) AND `comments` = 'Necrotic Shard: Spirit of the Damned 25 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 37 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 26) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503628) AND `comments` = 'Necrotic Shard: Spirit of the Damned 26 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 38 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 27) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503629) AND `comments` = 'Necrotic Shard: Spirit of the Damned 27 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 39 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 28) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503630) AND `comments` = 'Necrotic Shard: Spirit of the Damned 28 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 40 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 29) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503631) AND `comments` = 'Necrotic Shard: Spirit of the Damned 29 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 41 AND `command` = 10 AND `datalong` = 16379 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 30) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503632) AND `comments` = 'Necrotic Shard: Spirit of the Damned 30 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the distance pick: 10 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634) AND `comments` = 'Necrotic Shard: the distance pick: 11 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503635) AND `comments` = 'Necrotic Shard: the distance pick: 12 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503636) AND `comments` = 'Necrotic Shard: the distance pick: 13 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503637) AND `comments` = 'Necrotic Shard: the distance pick: 14 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503638) AND `comments` = 'Necrotic Shard: the distance pick: 15 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503639) AND `comments` = 'Necrotic Shard: the distance pick: 16 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 8 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503640) AND `comments` = 'Necrotic Shard: the distance pick: 17 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 9 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503641) AND `comments` = 'Necrotic Shard: the distance pick: 18 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503642) AND `comments` = 'Necrotic Shard: the distance pick: 19 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 11 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503643) AND `comments` = 'Necrotic Shard: the distance pick: 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 12 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503644) AND `comments` = 'Necrotic Shard: the distance pick: 21 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 13 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503645) AND `comments` = 'Necrotic Shard: the distance pick: 22 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 14 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503646) AND `comments` = 'Necrotic Shard: the distance pick: 23 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503647) AND `comments` = 'Necrotic Shard: the distance pick: 24 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 16 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503648) AND `comments` = 'Necrotic Shard: the distance pick: 25 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 17 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503649) AND `comments` = 'Necrotic Shard: the distance pick: 26 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 18 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503650) AND `comments` = 'Necrotic Shard: the distance pick: 27 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 18 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 19 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503651) AND `comments` = 'Necrotic Shard: the distance pick: 28 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 20 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503652) AND `comments` = 'Necrotic Shard: the distance pick: 29 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 21 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503653) AND `comments` = 'Necrotic Shard: the distance pick: 30 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 21 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 10) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503612) AND `comments` = 'Necrotic Shard: Bone Witch 10 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 22 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 11) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503613) AND `comments` = 'Necrotic Shard: Bone Witch 11 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 23 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 12) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503614) AND `comments` = 'Necrotic Shard: Bone Witch 12 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 24 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 13) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503615) AND `comments` = 'Necrotic Shard: Bone Witch 13 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 25 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 14) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503616) AND `comments` = 'Necrotic Shard: Bone Witch 14 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 26 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 15) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503617) AND `comments` = 'Necrotic Shard: Bone Witch 15 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 27 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 16) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503618) AND `comments` = 'Necrotic Shard: Bone Witch 16 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 28 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 17) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503619) AND `comments` = 'Necrotic Shard: Bone Witch 17 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 29 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 18) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503620) AND `comments` = 'Necrotic Shard: Bone Witch 18 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 30 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 19) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503621) AND `comments` = 'Necrotic Shard: Bone Witch 19 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 31 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 20) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503622) AND `comments` = 'Necrotic Shard: Bone Witch 20 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 32 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 21) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503623) AND `comments` = 'Necrotic Shard: Bone Witch 21 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 33 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 22) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503624) AND `comments` = 'Necrotic Shard: Bone Witch 22 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 34 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 23) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503625) AND `comments` = 'Necrotic Shard: Bone Witch 23 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 35 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 24) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503626) AND `comments` = 'Necrotic Shard: Bone Witch 24 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 36 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503627) AND `comments` = 'Necrotic Shard: Bone Witch 25 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 37 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 26) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503628) AND `comments` = 'Necrotic Shard: Bone Witch 26 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 38 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 27) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503629) AND `comments` = 'Necrotic Shard: Bone Witch 27 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 39 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 28) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503630) AND `comments` = 'Necrotic Shard: Bone Witch 28 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 40 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 29) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503631) AND `comments` = 'Necrotic Shard: Bone Witch 29 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 41 AND `command` = 10 AND `datalong` = 16380 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 30) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503632) AND `comments` = 'Necrotic Shard: Bone Witch 30 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the distance pick: 10 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503634) AND `comments` = 'Necrotic Shard: the distance pick: 11 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503635) AND `comments` = 'Necrotic Shard: the distance pick: 12 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503636) AND `comments` = 'Necrotic Shard: the distance pick: 13 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 5 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503637) AND `comments` = 'Necrotic Shard: the distance pick: 14 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503638) AND `comments` = 'Necrotic Shard: the distance pick: 15 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 6 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 7 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503639) AND `comments` = 'Necrotic Shard: the distance pick: 16 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 7 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 8 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503640) AND `comments` = 'Necrotic Shard: the distance pick: 17 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 8 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 9 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503641) AND `comments` = 'Necrotic Shard: the distance pick: 18 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 9 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 10 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503642) AND `comments` = 'Necrotic Shard: the distance pick: 19 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 10 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 11 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503643) AND `comments` = 'Necrotic Shard: the distance pick: 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 11 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 12 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503644) AND `comments` = 'Necrotic Shard: the distance pick: 21 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 12 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 13 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503645) AND `comments` = 'Necrotic Shard: the distance pick: 22 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 13 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 14 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503646) AND `comments` = 'Necrotic Shard: the distance pick: 23 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 14 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 15 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503647) AND `comments` = 'Necrotic Shard: the distance pick: 24 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 15 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 16 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503648) AND `comments` = 'Necrotic Shard: the distance pick: 25 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 16 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 17 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503649) AND `comments` = 'Necrotic Shard: the distance pick: 26 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 17 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 18 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503650) AND `comments` = 'Necrotic Shard: the distance pick: 27 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 18 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 19 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503651) AND `comments` = 'Necrotic Shard: the distance pick: 28 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 19 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 20 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503652) AND `comments` = 'Necrotic Shard: the distance pick: 29 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 20 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 21 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 108 AND `value1` = 1 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503653) AND `comments` = 'Necrotic Shard: the distance pick: 30 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 21 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 10) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503612) AND `comments` = 'Necrotic Shard: Lumbering Horror 10 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 22 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 11) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503613) AND `comments` = 'Necrotic Shard: Lumbering Horror 11 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 23 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 12) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503614) AND `comments` = 'Necrotic Shard: Lumbering Horror 12 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 24 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 13) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503615) AND `comments` = 'Necrotic Shard: Lumbering Horror 13 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 25 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 14) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503616) AND `comments` = 'Necrotic Shard: Lumbering Horror 14 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 26 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 15) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503617) AND `comments` = 'Necrotic Shard: Lumbering Horror 15 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 27 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 16) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 7 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503618) AND `comments` = 'Necrotic Shard: Lumbering Horror 16 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 28 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 17) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 8 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503619) AND `comments` = 'Necrotic Shard: Lumbering Horror 17 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 29 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 18) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 9 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503620) AND `comments` = 'Necrotic Shard: Lumbering Horror 18 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 30 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 19) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 10 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503621) AND `comments` = 'Necrotic Shard: Lumbering Horror 19 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 31 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 20) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 11 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503622) AND `comments` = 'Necrotic Shard: Lumbering Horror 20 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 32 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 21) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 12 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503623) AND `comments` = 'Necrotic Shard: Lumbering Horror 21 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 33 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 22) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 13 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503624) AND `comments` = 'Necrotic Shard: Lumbering Horror 22 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 34 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 23) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 14 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503625) AND `comments` = 'Necrotic Shard: Lumbering Horror 23 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 35 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 24) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 15 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503626) AND `comments` = 'Necrotic Shard: Lumbering Horror 24 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 36 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 25) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 16 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503627) AND `comments` = 'Necrotic Shard: Lumbering Horror 25 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 37 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 26) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 17 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503628) AND `comments` = 'Necrotic Shard: Lumbering Horror 26 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 38 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 27) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 18 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503629) AND `comments` = 'Necrotic Shard: Lumbering Horror 27 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 39 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 28) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503630) AND `comments` = 'Necrotic Shard: Lumbering Horror 28 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 40 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 29) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 20 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503631) AND `comments` = 'Necrotic Shard: Lumbering Horror 29 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 41 AND `command` = 10 AND `datalong` = 14697 AND `datalong2` = 900000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 983040 AND `dataint2` = 5503613 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 30) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 21 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503632) AND `comments` = 'Necrotic Shard: Lumbering Horror 30 yd out at a random angle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 0 AND `command` = 6 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 19 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: onto the ground where it stands, facing 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 1 AND `command` = 34 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: home here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 2 AND `command` = 100 AND `datalong` = 30 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: respawns 30 s after its corpse goes';
DELETE FROM `generic_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 3 AND `command` = 67 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 20 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: wanders 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 4 AND `command` = 115 AND `datalong` = 5503635 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: the shard check, at once';
DELETE FROM `generic_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 0 AND `command` = 6 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 19 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: onto the ground where it stands, facing 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 1 AND `command` = 34 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: home here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 2 AND `command` = 100 AND `datalong` = 30 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: respawns 30 s after its corpse goes';
DELETE FROM `generic_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 3 AND `command` = 67 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 20 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: wanders 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 4 AND `command` = 115 AND `datalong` = 5503623 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: the shard check, at once';
DELETE FROM `generic_scripts`
WHERE `id` = 5503612 AND `delay` = 0 AND `priority` = 0 AND `command` = 6 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 19 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: onto the ground where it stands, facing 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5503612 AND `delay` = 0 AND `priority` = 1 AND `command` = 34 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: home here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503612 AND `delay` = 0 AND `priority` = 2 AND `command` = 100 AND `datalong` = 30 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: respawns 30 s after its corpse goes';
DELETE FROM `generic_scripts`
WHERE `id` = 5503612 AND `delay` = 0 AND `priority` = 3 AND `command` = 67 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 20 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: wanders 20 yd';
DELETE FROM `generic_scripts`
WHERE `id` = 5503612 AND `delay` = 0 AND `priority` = 4 AND `command` = 115 AND `datalong` = 5503629 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: the shard check, at once';
DELETE FROM `generic_scripts`
WHERE `id` = 5503613 AND `delay` = 0 AND `priority` = 0 AND `command` = 6 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 19 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rare elite: onto the ground where it stands, facing 0';
DELETE FROM `generic_scripts`
WHERE `id` = 5503613 AND `delay` = 0 AND `priority` = 1 AND `command` = 34 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Rare elite: home here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 0 AND `command` = 6 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 4 AND `datalong4` = 1 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 5) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: 5 yd up';
DELETE FROM `generic_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 1 AND `command` = 6 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 19 AND `datalong4` = 1 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: down onto the ground';
DELETE FROM `generic_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 2 AND `command` = 35 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: facing the circle';
DELETE FROM `generic_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 3 AND `command` = 34 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: home here';
DELETE FROM `generic_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 4 AND `command` = 2 AND `datalong` = 144 AND `datalong2` = 28078 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: channels Buttress Channel 28078';
DELETE FROM `generic_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 5 AND `command` = 2 AND `datalong` = 20 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: its channel object: the shard';
DELETE FROM `generic_scripts`
WHERE `id` = 5503615 AND `delay` = 0 AND `priority` = 0 AND `command` = 26 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shadow of Doom: attacks the player, who gets its loot';
DELETE FROM `generic_scripts`
WHERE `id` = 5503616 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503657) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shard soldier: not summoned, or its shard lives: stay';
DELETE FROM `generic_scripts`
WHERE `id` = 5503616 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shard soldier: its shard is dead: gone, a corpse too';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 0 AND `command` = 21 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: active';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 1 AND `command` = 94 AND `datalong` = 100 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: full health';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 2 AND `command` = 39 AND `datalong` = 5503601 AND `datalong2` = 5503602 AND `datalong3` = 5503603 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: one of the three pairs, each as likely';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 3 AND `command` = 115 AND `datalong` = 5503609 AND `datalong2` = 720001 AND `datalong3` = 0 AND `datalong4` = 1080001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the first elite in 12-18 min';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503601 AND `delay` = 0 AND `priority` = 4 AND `command` = 115 AND `datalong` = 5503610 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the tick, at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 0 AND `command` = 43 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: no combat movement';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503602 AND `delay` = 0 AND `priority` = 1 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503603 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 16136 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: back to the undamaged entry';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503604 AND `delay` = 0 AND `priority` = 0 AND `command` = 106 AND `datalong` = 1 AND `datalong2` = 4 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: held: no swing, no chase, no self-evade';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503605 AND `delay` = 0 AND `priority` = 1 AND `command` = 43 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: no combat movement';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503606 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28449 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: Camp Receives Communique';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503607 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28449 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: Camp Receives Communique';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16136 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503601) AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the damaged shard only absorbs';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 1 AND `command` = 74 AND `datalong` = 28350 AND `datalong2` = 12 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: Veil of Darkness, passive and permanent';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 2 AND `command` = 10 AND `datalong` = 16230 AND `datalong2` = 223800 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 181227 AND `target_param2` = 50 AND `target_type` = 11 AND `data_flags` = 16 AND `dataint` = 1376256 AND `dataint2` = 5503614 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 7) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: engineer 1, 7 yd from the nearest circle within 50 yd at its facing plus 0 quarter turns';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 3 AND `command` = 10 AND `datalong` = 16230 AND `datalong2` = 223800 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 181227 AND `target_param2` = 50 AND `target_type` = 11 AND `data_flags` = 16 AND `dataint` = 1376256 AND `dataint2` = 5503614 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 7) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 1.570796) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: engineer 2, 7 yd from the nearest circle within 50 yd at its facing plus 1 quarter turns';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 4 AND `command` = 10 AND `datalong` = 16230 AND `datalong2` = 223800 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 181227 AND `target_param2` = 50 AND `target_type` = 11 AND `data_flags` = 16 AND `dataint` = 1376256 AND `dataint2` = 5503614 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 7) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 3.141593) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: engineer 3, 7 yd from the nearest circle within 50 yd at its facing plus 2 quarter turns';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 5 AND `command` = 10 AND `datalong` = 16230 AND `datalong2` = 223800 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 181227 AND `target_param2` = 50 AND `target_type` = 11 AND `data_flags` = 16 AND `dataint` = 1376256 AND `dataint2` = 5503614 AND `dataint3` = -1 AND `dataint4` = 1 AND ABS(`x` - 7) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 4.712389) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: engineer 4, 7 yd from the nearest circle within 50 yd at its facing plus 3 quarter turns';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503608 AND `delay` = 0 AND `priority` = 6 AND `command` = 27 AND `datalong` = 16172 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: becomes the Damaged Necrotic Shard';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503609 AND `delay` = 0 AND `priority` = 0 AND `command` = 39 AND `datalong` = 5503607 AND `datalong2` = 5503608 AND `datalong3` = 5503609 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 1028 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: one of the three elites, each as likely';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503602) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 100 AND `value2` = 1 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503604) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503606) AND `comments` = 'Necrotic Shard: damaged and full: mark it';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 16136 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503633) AND `comments` = 'Necrotic Shard: marked: back to 16136';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 2 AND `command` = 14 AND `datalong` = 28350 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503633) AND `comments` = 'Necrotic Shard: marked: Veil of Darkness off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the mark cleared';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 4 AND `command` = 15 AND `datalong` = 28681 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503602) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16230 AND `value2` = 100 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503607) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16143 AND `value2` = 100 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503608) AND `value4` = 0) `c`), 5503609) AND `comments` = 'Necrotic Shard: damaged with no living engineer or Shadow in 100 yd: Soul Revival';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503610 AND `delay` = 0 AND `priority` = 5 AND `command` = 48 AND `datalong` = 100 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503602) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16230 AND `value2` = 100 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503607) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16143 AND `value2` = 100 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503608) AND `value4` = 0) `c`), 5503609) AND `comments` = 'Necrotic Shard: then it dies: its whole current health as a hit';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28681 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: Soul Revival';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 28351 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: the communique to the relay';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 2 AND `command` = 68 AND `datalong` = 5503616 AND `datalong2` = 2 AND `datalong3` = 16299 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: every Skeletal Shocktrooper of the map, alive or a corpse, runs its end';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 3 AND `command` = 68 AND `datalong` = 5503616 AND `datalong2` = 2 AND `datalong3` = 16141 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: every Ghoul Berserker of the map, alive or a corpse, runs its end';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503611 AND `delay` = 0 AND `priority` = 4 AND `command` = 68 AND `datalong` = 5503616 AND `datalong2` = 2 AND `datalong3` = 16298 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Necrotic Shard: every Spectral Soldier of the map, alive or a corpse, runs its end';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503612 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5503613 AND `datalong2` = 1001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: the heal in 1 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503613 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: no repair yet';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503613 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503603) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 100 AND `value2` = 2 AND `flags` = 0 AND `value3` = 3 AND `value4` = 0) `c`), 5503605) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503610) AND `comments` = 'Cultist Engineer: its shard there, damaged, below full: repair';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503613 AND `delay` = 0 AND `priority` = 2 AND `command` = 94 AND `datalong` = 15 AND `datalong2` = 2 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503612) AND `comments` = 'Cultist Engineer: repair: 15 health to the shard';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503613 AND `delay` = 0 AND `priority` = 3 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503611) AND `comments` = 'Cultist Engineer: no repair: it goes';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 0 AND `command` = 2 AND `datalong` = 144 AND `datalong2` = 28078 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: channels Buttress Channel 28078';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503614 AND `delay` = 0 AND `priority` = 1 AND `command` = 2 AND `datalong` = 20 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Cultist Engineer: its channel object: the shard';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503615 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 12542 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shadow of Doom: Fear';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503616 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 16568 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shadow of Doom: Mind Flay';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503617 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28265 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Shadow of Doom: Scourge Strike';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503618 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503619 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503620 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 7102 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: Contagion of Rot';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503621 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 8599 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: Enrage below 20 percent';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503622 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28032 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16136 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503655) AND `comments` = 'Ghoul Berserker: Zap Crystal 28032';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503623 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503657) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: its shard lives: stay';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503623 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Ghoul Berserker: gone';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503624 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503625 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503626 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 11971 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: the shout: Sunder Armor on itself';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503627 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 11971 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: Sunder Armor';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503628 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28032 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16136 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503655) AND `comments` = 'Spectral Soldier: Zap Crystal 28032';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503629 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503657) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: its shard lives: stay';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503629 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Soldier: gone';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503630 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503631 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503632 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 17014 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 12 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: Bone Shards on itself';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503633 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 15496 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: Cleave';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503634 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28032 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16136 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503655) AND `comments` = 'Skeletal Shocktrooper: Zap Crystal 28032';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503635 AND `delay` = 0 AND `priority` = 0 AND `command` = 32 AND `datalong` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503657) AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 32 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: its shard lives: stay';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503635 AND `delay` = 0 AND `priority` = 1 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Shocktrooper: gone';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503636 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Trooper: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503637 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Trooper: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503638 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 589 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Trooper: Shadow Word: Pain';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503639 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28265 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Skeletal Trooper: Scourge Strike';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503640 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28032 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16136 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503655) AND `comments` = 'Skeletal Trooper: Zap Crystal 28032';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503641 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Spirit: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503642 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Spirit: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503643 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28032 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16136 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503655) AND `comments` = 'Spectral Spirit: Zap Crystal 28032';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503644 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Apparition: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503645 AND `delay` = 0 AND `priority` = 0 AND `command` = 74 AND `datalong` = 28126 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Apparition: Spirit Particles 28126';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503646 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28265 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Spectral Apparition: Scourge Strike';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503647 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28032 AND `datalong2` = 16386 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16136 AND `value2` = 100 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503655) AND `comments` = 'Spectral Apparition: Zap Crystal 28032';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503648 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Initiate: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503648 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503650 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Initiate: the tier, at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503649 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Initiate: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503650 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 16384 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 50) `c`), 5503660) AND `comments` = 'Argent Dawn Initiate: tier 1: Argent Dawn Initiate';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503650 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 16435 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 50) `c`), 5503658) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 100) `c`), 5503661) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503662) AND `comments` = 'Argent Dawn Initiate: tier 2: Argent Dawn Cleric';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503650 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 16436 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 100) `c`), 5503659) AND `comments` = 'Argent Dawn Initiate: tier 3: Argent Dawn Priest';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503651 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Cleric: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503651 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503653 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Cleric: the tier, at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503652 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Cleric: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503653 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 16384 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 50) `c`), 5503660) AND `comments` = 'Argent Dawn Cleric: tier 1: Argent Dawn Initiate';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503653 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 16435 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 50) `c`), 5503658) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 100) `c`), 5503661) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503662) AND `comments` = 'Argent Dawn Cleric: tier 2: Argent Dawn Cleric';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503653 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 16436 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 100) `c`), 5503659) AND `comments` = 'Argent Dawn Cleric: tier 3: Argent Dawn Priest';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503654 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Priest: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503654 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503656 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Priest: the tier, at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503655 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Priest: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503656 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 16384 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 50) `c`), 5503660) AND `comments` = 'Argent Dawn Priest: tier 1: Argent Dawn Initiate';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503656 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 16435 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 50) `c`), 5503658) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 100) `c`), 5503661) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503662) AND `comments` = 'Argent Dawn Priest: tier 2: Argent Dawn Cleric';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503656 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 16436 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 100) `c`), 5503659) AND `comments` = 'Argent Dawn Priest: tier 3: Argent Dawn Priest';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503657 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Paladin: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503657 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503659 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Paladin: the tier, at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503658 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Paladin: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503659 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 16395 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 50) `c`), 5503660) AND `comments` = 'Argent Dawn Paladin: tier 1: Argent Dawn Paladin';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503659 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 16433 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 50) `c`), 5503658) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 100) `c`), 5503661) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503662) AND `comments` = 'Argent Dawn Paladin: tier 2: Argent Dawn Crusader';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503659 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 16434 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 100) `c`), 5503659) AND `comments` = 'Argent Dawn Paladin: tier 3: Argent Dawn Champion';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503660 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Crusader: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503660 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503662 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Crusader: the tier, at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503661 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Crusader: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503662 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 16395 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 50) `c`), 5503660) AND `comments` = 'Argent Dawn Crusader: tier 1: Argent Dawn Paladin';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503662 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 16433 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 50) `c`), 5503658) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 100) `c`), 5503661) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503662) AND `comments` = 'Argent Dawn Crusader: tier 2: Argent Dawn Crusader';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503662 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 16434 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 100) `c`), 5503659) AND `comments` = 'Argent Dawn Crusader: tier 3: Argent Dawn Champion';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503663 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Champion: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503663 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5503665 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Champion: the tier, at once';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503664 AND `delay` = 0 AND `priority` = 0 AND `command` = 42 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Argent Dawn Champion: no melee';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503665 AND `delay` = 0 AND `priority` = 0 AND `command` = 27 AND `datalong` = 16395 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 50) `c`), 5503660) AND `comments` = 'Argent Dawn Champion: tier 1: Argent Dawn Paladin';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503665 AND `delay` = 0 AND `priority` = 1 AND `command` = 27 AND `datalong` = 16433 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 50) `c`), 5503658) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 100) `c`), 5503661) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503662) AND `comments` = 'Argent Dawn Champion: tier 2: Argent Dawn Crusader';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5503665 AND `delay` = 0 AND `priority` = 2 AND `command` = 27 AND `datalong` = 16434 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 100) `c`), 5503659) AND `comments` = 'Argent Dawn Champion: tier 3: Argent Dawn Champion';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503601 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 1 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503601 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: at its creation: active, full health, one pair of soldiers, the elite clock, the tick';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503602 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503602 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: at its creation and a respawn: no combat movement, no melee';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503603 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 2 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503603 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: at a respawn: back to 16136';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503604 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503604 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: its attack start does nothing: held, never self-evading';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503605 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 30 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503605 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: after a fight: no melee, no combat movement again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503606 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 8 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 28373 AND `event_param2` = -1 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503606 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: hit by 28373: casts 28449';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503607 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 8 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 28032 AND `event_param2` = -1 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503607 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: hit by Zap Crystal 28032: casts 28449';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503608 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 37 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 258 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503608 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: a lethal hit is absorbed; the undamaged shard calls four engineers and becomes 16172';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503609 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1620001 AND `event_param4` = 1980001 AND `action1_script` = 5503609 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: a rare elite, then again 27-33 min later';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503610 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503610 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: every update: healed back, or alone and dies';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503611 AND `creature_id` = 16136 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503611 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Necrotic Shard: at death: Soul Revival, the relay communique, its soldiers gone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503612 AND `creature_id` = 16230 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503612 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Cultist Engineer: the heal clock, 1 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503613 AND `creature_id` = 16230 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1001 AND `event_param4` = 1001 AND `action1_script` = 5503613 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Cultist Engineer: every second: 15 health to its damaged shard, or it goes';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503614 AND `creature_id` = 16230 AND `condition_id` = 0 AND `event_type` = 21 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503614 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Cultist Engineer: home again: the channel on its shard';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503615 AND `creature_id` = 16143 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 10001 AND `event_param4` = 10001 AND `action1_script` = 5503615 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Shadow of Doom: Fear on its victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503616 AND `creature_id` = 16143 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 6001 AND `event_param2` = 6001 AND `event_param3` = 10001 AND `event_param4` = 10001 AND `action1_script` = 5503616 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Shadow of Doom: Mind Flay on its victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503617 AND `creature_id` = 16143 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 120001 AND `event_param2` = 120001 AND `event_param3` = 120001 AND `event_param4` = 120001 AND `action1_script` = 5503617 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Shadow of Doom: Scourge Strike on its victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503618 AND `creature_id` = 16141 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503618 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ghoul Berserker: Spirit Particles';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503619 AND `creature_id` = 16141 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503619 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ghoul Berserker: every evade: Spirit Particles again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503620 AND `creature_id` = 16141 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 8001 AND `event_param4` = 8001 AND `action1_script` = 5503620 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ghoul Berserker: Contagion of Rot';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503621 AND `creature_id` = 16141 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 20 AND `value2` = 2 AND `flags` = 2 AND `value3` = 3 AND `value4` = 0) `c`), 5503656) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 49289 AND `event_param1` = 1 AND `event_param2` = 1 AND `event_param3` = 60001 AND `event_param4` = 60001 AND `action1_script` = 5503621 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ghoul Berserker: Enrage below 20 percent';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503622 AND `creature_id` = 16141 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503622 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ghoul Berserker: at death: Zap Crystal if a shard lives within 100 yd';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503623 AND `creature_id` = 16141 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503623 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Ghoul Berserker: a shard soldier goes when its shard is dead or gone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503624 AND `creature_id` = 16298 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503624 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Soldier: Spirit Particles';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503625 AND `creature_id` = 16298 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503625 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Soldier: every evade: Spirit Particles again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503626 AND `creature_id` = 16298 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 15001 AND `event_param2` = 15001 AND `event_param3` = 30001 AND `event_param4` = 30001 AND `action1_script` = 5503626 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Soldier: the shout: Sunder Armor on itself';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503627 AND `creature_id` = 16298 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 8001 AND `event_param4` = 8001 AND `action1_script` = 5503627 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Soldier: Sunder Armor';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503628 AND `creature_id` = 16298 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503628 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Soldier: at death: Zap Crystal if a shard lives within 100 yd';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503629 AND `creature_id` = 16298 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503629 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Soldier: a shard soldier goes when its shard is dead or gone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503630 AND `creature_id` = 16299 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503630 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Shocktrooper: Spirit Particles';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503631 AND `creature_id` = 16299 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503631 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Shocktrooper: every evade: Spirit Particles again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503632 AND `creature_id` = 16299 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 12001 AND `event_param4` = 12001 AND `action1_script` = 5503632 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Shocktrooper: Bone Shards on itself';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503633 AND `creature_id` = 16299 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 8001 AND `event_param2` = 8001 AND `event_param3` = 10001 AND `event_param4` = 10001 AND `action1_script` = 5503633 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Shocktrooper: Cleave';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503634 AND `creature_id` = 16299 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503634 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Shocktrooper: at death: Zap Crystal if a shard lives within 100 yd';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503635 AND `creature_id` = 16299 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503635 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Shocktrooper: a shard soldier goes when its shard is dead or gone';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503636 AND `creature_id` = 16438 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503636 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Trooper: Spirit Particles';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503637 AND `creature_id` = 16438 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503637 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Trooper: every evade: Spirit Particles again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503638 AND `creature_id` = 16438 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 15001 AND `event_param2` = 15001 AND `event_param3` = 30001 AND `event_param4` = 30001 AND `action1_script` = 5503638 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Trooper: Shadow Word: Pain';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503639 AND `creature_id` = 16438 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 120001 AND `event_param2` = 120001 AND `event_param3` = 120001 AND `event_param4` = 120001 AND `action1_script` = 5503639 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Trooper: Scourge Strike';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503640 AND `creature_id` = 16438 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503640 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Skeletal Trooper: at death: Zap Crystal if a shard lives within 100 yd';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503641 AND `creature_id` = 16437 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503641 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Spirit: Spirit Particles';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503642 AND `creature_id` = 16437 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503642 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Spirit: every evade: Spirit Particles again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503643 AND `creature_id` = 16437 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503643 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Spirit: at death: Zap Crystal if a shard lives within 100 yd';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503644 AND `creature_id` = 16423 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503644 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Apparition: Spirit Particles';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503645 AND `creature_id` = 16423 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503645 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Apparition: every evade: Spirit Particles again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503646 AND `creature_id` = 16423 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 120001 AND `event_param2` = 120001 AND `event_param3` = 120001 AND `event_param4` = 120001 AND `action1_script` = 5503646 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Apparition: Scourge Strike';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503647 AND `creature_id` = 16423 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503647 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Spectral Apparition: at death: Zap Crystal if a shard lives within 100 yd';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503648 AND `creature_id` = 16384 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503648 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Initiate: no melee, the tier clock';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503649 AND `creature_id` = 16384 AND `condition_id` = 0 AND `event_type` = 30 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503649 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Initiate: after a fight: no melee again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503650 AND `creature_id` = 16384 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503650 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Initiate: every update: its tier by the victories';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503651 AND `creature_id` = 16435 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503651 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Cleric: no melee, the tier clock';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503652 AND `creature_id` = 16435 AND `condition_id` = 0 AND `event_type` = 30 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503652 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Cleric: after a fight: no melee again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503653 AND `creature_id` = 16435 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503653 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Cleric: every update: its tier by the victories';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503654 AND `creature_id` = 16436 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503654 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Priest: no melee, the tier clock';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503655 AND `creature_id` = 16436 AND `condition_id` = 0 AND `event_type` = 30 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503655 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Priest: after a fight: no melee again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503656 AND `creature_id` = 16436 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503656 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Priest: every update: its tier by the victories';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503657 AND `creature_id` = 16395 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503657 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Paladin: no melee, the tier clock';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503658 AND `creature_id` = 16395 AND `condition_id` = 0 AND `event_type` = 30 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503658 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Paladin: after a fight: no melee again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503659 AND `creature_id` = 16395 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503659 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Paladin: every update: its tier by the victories';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503660 AND `creature_id` = 16433 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503660 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Crusader: no melee, the tier clock';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503661 AND `creature_id` = 16433 AND `condition_id` = 0 AND `event_type` = 30 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503661 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Crusader: after a fight: no melee again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503662 AND `creature_id` = 16433 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503662 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Crusader: every update: its tier by the victories';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503663 AND `creature_id` = 16434 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503663 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Champion: no melee, the tier clock';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503664 AND `creature_id` = 16434 AND `condition_id` = 0 AND `event_type` = 30 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5503664 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Champion: after a fight: no melee again';
DELETE FROM `creature_ai_events`
WHERE `id` = 5503665 AND `creature_id` = 16434 AND `condition_id` = 0 AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5503665 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Argent Dawn Champion: every update: its tier by the victories';
DELETE FROM `conditions`
WHERE `condition_entry` = 5503668 AND `type` = 70 AND `value1` = 23 AND `value2` = 0 AND `value3` = 0 AND `value4` = 1 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503668)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503668) OR (`command` IN (61, 63, 69) AND 5503668 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503668) OR (`command` IN (68, 151) AND `dataint` = 5503668))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503668 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503668) OR (c.`type` = 80 AND c.`value1` = 5503668));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503667 AND `type` = 70 AND `value1` = 22 AND `value2` = 0 AND `value3` = 0 AND `value4` = 1 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503667)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503667) OR (`command` IN (61, 63, 69) AND 5503667 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503667) OR (`command` IN (68, 151) AND `dataint` = 5503667))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503667 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503667) OR (c.`type` = 80 AND c.`value1` = 5503667));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503666 AND `type` = 70 AND `value1` = 21 AND `value2` = 0 AND `value3` = 0 AND `value4` = 1 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503666)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503666) OR (`command` IN (61, 63, 69) AND 5503666 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503666) OR (`command` IN (68, 151) AND `dataint` = 5503666))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503666 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503666) OR (c.`type` = 80 AND c.`value1` = 5503666));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503665 AND `type` = 70 AND `value1` = 20 AND `value2` = 0 AND `value3` = 0 AND `value4` = 1 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503665)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503665) OR (`command` IN (61, 63, 69) AND 5503665 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503665) OR (`command` IN (68, 151) AND `dataint` = 5503665))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503665 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503665) OR (c.`type` = 80 AND c.`value1` = 5503665));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503664 AND `type` = 70 AND `value1` = 19 AND `value2` = 0 AND `value3` = 0 AND `value4` = 1 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503664)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503664) OR (`command` IN (61, 63, 69) AND 5503664 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503664) OR (`command` IN (68, 151) AND `dataint` = 5503664))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503664 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503664) OR (c.`type` = 80 AND c.`value1` = 5503664));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503663 AND `type` = 70 AND `value1` = 18 AND `value2` = 0 AND `value3` = 0 AND `value4` = 1 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503663)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503663) OR (`command` IN (61, 63, 69) AND 5503663 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503663) OR (`command` IN (68, 151) AND `dataint` = 5503663))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503663 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503663) OR (c.`type` = 80 AND c.`value1` = 5503663));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503662 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 50) `c`), 5503658) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 100) `c`), 5503661) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503662)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503662) OR (`command` IN (61, 63, 69) AND 5503662 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503662) OR (`command` IN (68, 151) AND `dataint` = 5503662))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503662 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503662) OR (c.`type` = 80 AND c.`value1` = 5503662));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503661 AND `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `value3` = 0 AND `value4` = 100 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503661)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503661) OR (`command` IN (61, 63, 69) AND 5503661 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503661) OR (`command` IN (68, 151) AND `dataint` = 5503661))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503661 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503661) OR (c.`type` = 80 AND c.`value1` = 5503661));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503660 AND `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `value3` = 0 AND `value4` = 50 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503660)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503660) OR (`command` IN (61, 63, 69) AND 5503660 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503660) OR (`command` IN (68, 151) AND `dataint` = 5503660))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503660 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503660) OR (c.`type` = 80 AND c.`value1` = 5503660));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503659 AND `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `value3` = 0 AND `value4` = 100 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503659)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503659) OR (`command` IN (61, 63, 69) AND 5503659 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503659) OR (`command` IN (68, 151) AND `dataint` = 5503659))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503659 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503659) OR (c.`type` = 80 AND c.`value1` = 5503659));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503658 AND `type` = 70 AND `value1` = 14 AND `value2` = 0 AND `value3` = 0 AND `value4` = 50 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503658)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503658) OR (`command` IN (61, 63, 69) AND 5503658 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503658) OR (`command` IN (68, 151) AND `dataint` = 5503658))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503658 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503658) OR (c.`type` = 80 AND c.`value1` = 5503658));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503657 AND `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503657)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503657) OR (`command` IN (61, 63, 69) AND 5503657 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503657) OR (`command` IN (68, 151) AND `dataint` = 5503657))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503657 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503657) OR (c.`type` = 80 AND c.`value1` = 5503657));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503656 AND `type` = 41 AND `value1` = 20 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503656)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503656) OR (`command` IN (61, 63, 69) AND 5503656 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503656) OR (`command` IN (68, 151) AND `dataint` = 5503656))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503656 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503656) OR (c.`type` = 80 AND c.`value1` = 5503656));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503655 AND `type` = 20 AND `value1` = 16136 AND `value2` = 100 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503655)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503655) OR (`command` IN (61, 63, 69) AND 5503655 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503655) OR (`command` IN (68, 151) AND `dataint` = 5503655))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503655 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503655) OR (c.`type` = 80 AND c.`value1` = 5503655));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503654 AND `type` = 2 AND `value1` = 22484 AND `value2` = 8 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503654)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503654) OR (`command` IN (61, 63, 69) AND 5503654 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503654) OR (`command` IN (68, 151) AND `dataint` = 5503654))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503654 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503654) OR (c.`type` = 80 AND c.`value1` = 5503654));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503653 AND `type` = 108 AND `value1` = 1 AND `value2` = 21 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503653)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503653) OR (`command` IN (61, 63, 69) AND 5503653 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503653) OR (`command` IN (68, 151) AND `dataint` = 5503653))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503653 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503653) OR (c.`type` = 80 AND c.`value1` = 5503653));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503652 AND `type` = 108 AND `value1` = 1 AND `value2` = 20 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503652)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503652) OR (`command` IN (61, 63, 69) AND 5503652 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503652) OR (`command` IN (68, 151) AND `dataint` = 5503652))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503652 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503652) OR (c.`type` = 80 AND c.`value1` = 5503652));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503651 AND `type` = 108 AND `value1` = 1 AND `value2` = 19 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503651)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503651) OR (`command` IN (61, 63, 69) AND 5503651 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503651) OR (`command` IN (68, 151) AND `dataint` = 5503651))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503651 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503651) OR (c.`type` = 80 AND c.`value1` = 5503651));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503650 AND `type` = 108 AND `value1` = 1 AND `value2` = 18 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503650)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503650) OR (`command` IN (61, 63, 69) AND 5503650 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503650) OR (`command` IN (68, 151) AND `dataint` = 5503650))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503650 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503650) OR (c.`type` = 80 AND c.`value1` = 5503650));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503649 AND `type` = 108 AND `value1` = 1 AND `value2` = 17 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503649)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503649) OR (`command` IN (61, 63, 69) AND 5503649 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503649) OR (`command` IN (68, 151) AND `dataint` = 5503649))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503649 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503649) OR (c.`type` = 80 AND c.`value1` = 5503649));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503648 AND `type` = 108 AND `value1` = 1 AND `value2` = 16 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503648)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503648) OR (`command` IN (61, 63, 69) AND 5503648 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503648) OR (`command` IN (68, 151) AND `dataint` = 5503648))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503648 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503648) OR (c.`type` = 80 AND c.`value1` = 5503648));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503647 AND `type` = 108 AND `value1` = 1 AND `value2` = 15 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503647)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503647) OR (`command` IN (61, 63, 69) AND 5503647 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503647) OR (`command` IN (68, 151) AND `dataint` = 5503647))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503647 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503647) OR (c.`type` = 80 AND c.`value1` = 5503647));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503646 AND `type` = 108 AND `value1` = 1 AND `value2` = 14 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503646)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503646) OR (`command` IN (61, 63, 69) AND 5503646 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503646) OR (`command` IN (68, 151) AND `dataint` = 5503646))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503646 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503646) OR (c.`type` = 80 AND c.`value1` = 5503646));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503645 AND `type` = 108 AND `value1` = 1 AND `value2` = 13 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503645)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503645) OR (`command` IN (61, 63, 69) AND 5503645 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503645) OR (`command` IN (68, 151) AND `dataint` = 5503645))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503645 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503645) OR (c.`type` = 80 AND c.`value1` = 5503645));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503644 AND `type` = 108 AND `value1` = 1 AND `value2` = 12 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503644)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503644) OR (`command` IN (61, 63, 69) AND 5503644 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503644) OR (`command` IN (68, 151) AND `dataint` = 5503644))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503644 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503644) OR (c.`type` = 80 AND c.`value1` = 5503644));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503643 AND `type` = 108 AND `value1` = 1 AND `value2` = 11 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503643)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503643) OR (`command` IN (61, 63, 69) AND 5503643 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503643) OR (`command` IN (68, 151) AND `dataint` = 5503643))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503643 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503643) OR (c.`type` = 80 AND c.`value1` = 5503643));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503642 AND `type` = 108 AND `value1` = 1 AND `value2` = 10 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503642)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503642) OR (`command` IN (61, 63, 69) AND 5503642 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503642) OR (`command` IN (68, 151) AND `dataint` = 5503642))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503642 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503642) OR (c.`type` = 80 AND c.`value1` = 5503642));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503641 AND `type` = 108 AND `value1` = 1 AND `value2` = 9 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503641)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503641) OR (`command` IN (61, 63, 69) AND 5503641 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503641) OR (`command` IN (68, 151) AND `dataint` = 5503641))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503641 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503641) OR (c.`type` = 80 AND c.`value1` = 5503641));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503640 AND `type` = 108 AND `value1` = 1 AND `value2` = 8 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503640)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503640) OR (`command` IN (61, 63, 69) AND 5503640 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503640) OR (`command` IN (68, 151) AND `dataint` = 5503640))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503640 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503640) OR (c.`type` = 80 AND c.`value1` = 5503640));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503639 AND `type` = 108 AND `value1` = 1 AND `value2` = 7 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503639)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503639) OR (`command` IN (61, 63, 69) AND 5503639 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503639) OR (`command` IN (68, 151) AND `dataint` = 5503639))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503639 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503639) OR (c.`type` = 80 AND c.`value1` = 5503639));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503638 AND `type` = 108 AND `value1` = 1 AND `value2` = 6 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503638)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503638) OR (`command` IN (61, 63, 69) AND 5503638 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503638) OR (`command` IN (68, 151) AND `dataint` = 5503638))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503638 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503638) OR (c.`type` = 80 AND c.`value1` = 5503638));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503637 AND `type` = 108 AND `value1` = 1 AND `value2` = 5 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503637)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503637) OR (`command` IN (61, 63, 69) AND 5503637 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503637) OR (`command` IN (68, 151) AND `dataint` = 5503637))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503637 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503637) OR (c.`type` = 80 AND c.`value1` = 5503637));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503636 AND `type` = 108 AND `value1` = 1 AND `value2` = 4 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503636)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503636) OR (`command` IN (61, 63, 69) AND 5503636 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503636) OR (`command` IN (68, 151) AND `dataint` = 5503636))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503636 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503636) OR (c.`type` = 80 AND c.`value1` = 5503636));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503635 AND `type` = 108 AND `value1` = 1 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503635)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503635) OR (`command` IN (61, 63, 69) AND 5503635 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503635) OR (`command` IN (68, 151) AND `dataint` = 5503635))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503635 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503635) OR (c.`type` = 80 AND c.`value1` = 5503635));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503634 AND `type` = 108 AND `value1` = 1 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503634)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503634) OR (`command` IN (61, 63, 69) AND 5503634 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503634) OR (`command` IN (68, 151) AND `dataint` = 5503634))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503634 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503634) OR (c.`type` = 80 AND c.`value1` = 5503634));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503633 AND `type` = 71 AND `value1` = 1 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503633)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503633) OR (`command` IN (61, 63, 69) AND 5503633 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503633) OR (`command` IN (68, 151) AND `dataint` = 5503633))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503633 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503633) OR (c.`type` = 80 AND c.`value1` = 5503633));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503632 AND `type` = 71 AND `value1` = 0 AND `value2` = 21 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503632)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503632) OR (`command` IN (61, 63, 69) AND 5503632 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503632) OR (`command` IN (68, 151) AND `dataint` = 5503632))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503632 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503632) OR (c.`type` = 80 AND c.`value1` = 5503632));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503631 AND `type` = 71 AND `value1` = 0 AND `value2` = 20 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503631)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503631) OR (`command` IN (61, 63, 69) AND 5503631 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503631) OR (`command` IN (68, 151) AND `dataint` = 5503631))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503631 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503631) OR (c.`type` = 80 AND c.`value1` = 5503631));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503630 AND `type` = 71 AND `value1` = 0 AND `value2` = 19 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503630)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503630) OR (`command` IN (61, 63, 69) AND 5503630 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503630) OR (`command` IN (68, 151) AND `dataint` = 5503630))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503630 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503630) OR (c.`type` = 80 AND c.`value1` = 5503630));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503629 AND `type` = 71 AND `value1` = 0 AND `value2` = 18 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503629)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503629) OR (`command` IN (61, 63, 69) AND 5503629 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503629) OR (`command` IN (68, 151) AND `dataint` = 5503629))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503629 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503629) OR (c.`type` = 80 AND c.`value1` = 5503629));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503628 AND `type` = 71 AND `value1` = 0 AND `value2` = 17 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503628)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503628) OR (`command` IN (61, 63, 69) AND 5503628 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503628) OR (`command` IN (68, 151) AND `dataint` = 5503628))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503628 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503628) OR (c.`type` = 80 AND c.`value1` = 5503628));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503627 AND `type` = 71 AND `value1` = 0 AND `value2` = 16 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503627)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503627) OR (`command` IN (61, 63, 69) AND 5503627 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503627) OR (`command` IN (68, 151) AND `dataint` = 5503627))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503627 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503627) OR (c.`type` = 80 AND c.`value1` = 5503627));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503626 AND `type` = 71 AND `value1` = 0 AND `value2` = 15 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503626)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503626) OR (`command` IN (61, 63, 69) AND 5503626 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503626) OR (`command` IN (68, 151) AND `dataint` = 5503626))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503626 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503626) OR (c.`type` = 80 AND c.`value1` = 5503626));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503625 AND `type` = 71 AND `value1` = 0 AND `value2` = 14 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503625)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503625) OR (`command` IN (61, 63, 69) AND 5503625 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503625) OR (`command` IN (68, 151) AND `dataint` = 5503625))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503625 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503625) OR (c.`type` = 80 AND c.`value1` = 5503625));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503624 AND `type` = 71 AND `value1` = 0 AND `value2` = 13 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503624)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503624) OR (`command` IN (61, 63, 69) AND 5503624 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503624) OR (`command` IN (68, 151) AND `dataint` = 5503624))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503624 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503624) OR (c.`type` = 80 AND c.`value1` = 5503624));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503623 AND `type` = 71 AND `value1` = 0 AND `value2` = 12 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503623)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503623) OR (`command` IN (61, 63, 69) AND 5503623 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503623) OR (`command` IN (68, 151) AND `dataint` = 5503623))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503623 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503623) OR (c.`type` = 80 AND c.`value1` = 5503623));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503622 AND `type` = 71 AND `value1` = 0 AND `value2` = 11 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503622)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503622) OR (`command` IN (61, 63, 69) AND 5503622 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503622) OR (`command` IN (68, 151) AND `dataint` = 5503622))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503622 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503622) OR (c.`type` = 80 AND c.`value1` = 5503622));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503621 AND `type` = 71 AND `value1` = 0 AND `value2` = 10 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503621)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503621) OR (`command` IN (61, 63, 69) AND 5503621 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503621) OR (`command` IN (68, 151) AND `dataint` = 5503621))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503621 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503621) OR (c.`type` = 80 AND c.`value1` = 5503621));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503620 AND `type` = 71 AND `value1` = 0 AND `value2` = 9 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503620)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503620) OR (`command` IN (61, 63, 69) AND 5503620 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503620) OR (`command` IN (68, 151) AND `dataint` = 5503620))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503620 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503620) OR (c.`type` = 80 AND c.`value1` = 5503620));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503619 AND `type` = 71 AND `value1` = 0 AND `value2` = 8 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503619)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503619) OR (`command` IN (61, 63, 69) AND 5503619 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503619) OR (`command` IN (68, 151) AND `dataint` = 5503619))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503619 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503619) OR (c.`type` = 80 AND c.`value1` = 5503619));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503618 AND `type` = 71 AND `value1` = 0 AND `value2` = 7 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503618)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503618) OR (`command` IN (61, 63, 69) AND 5503618 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503618) OR (`command` IN (68, 151) AND `dataint` = 5503618))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503618 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503618) OR (c.`type` = 80 AND c.`value1` = 5503618));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503617 AND `type` = 71 AND `value1` = 0 AND `value2` = 6 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503617)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503617) OR (`command` IN (61, 63, 69) AND 5503617 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503617) OR (`command` IN (68, 151) AND `dataint` = 5503617))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503617 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503617) OR (c.`type` = 80 AND c.`value1` = 5503617));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503616 AND `type` = 71 AND `value1` = 0 AND `value2` = 5 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503616)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503616) OR (`command` IN (61, 63, 69) AND 5503616 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503616) OR (`command` IN (68, 151) AND `dataint` = 5503616))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503616 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503616) OR (c.`type` = 80 AND c.`value1` = 5503616));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503615 AND `type` = 71 AND `value1` = 0 AND `value2` = 4 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503615)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503615) OR (`command` IN (61, 63, 69) AND 5503615 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503615) OR (`command` IN (68, 151) AND `dataint` = 5503615))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503615 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503615) OR (c.`type` = 80 AND c.`value1` = 5503615));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503614 AND `type` = 71 AND `value1` = 0 AND `value2` = 3 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503614)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503614) OR (`command` IN (61, 63, 69) AND 5503614 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503614) OR (`command` IN (68, 151) AND `dataint` = 5503614))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503614 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503614) OR (c.`type` = 80 AND c.`value1` = 5503614));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503613 AND `type` = 71 AND `value1` = 0 AND `value2` = 2 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503613)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503613) OR (`command` IN (61, 63, 69) AND 5503613 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503613) OR (`command` IN (68, 151) AND `dataint` = 5503613))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503613 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503613) OR (c.`type` = 80 AND c.`value1` = 5503613));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503612 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503612)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503612) OR (`command` IN (61, 63, 69) AND 5503612 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503612) OR (`command` IN (68, 151) AND `dataint` = 5503612))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503612 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503612) OR (c.`type` = 80 AND c.`value1` = 5503612));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503611 AND `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503611)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503611) OR (`command` IN (61, 63, 69) AND 5503611 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503611) OR (`command` IN (68, 151) AND `dataint` = 5503611))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503611 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503611) OR (c.`type` = 80 AND c.`value1` = 5503611));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503610 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5503603) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 100 AND `value2` = 2 AND `flags` = 0 AND `value3` = 3 AND `value4` = 0) `c`), 5503605) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503610)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503610) OR (`command` IN (61, 63, 69) AND 5503610 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503610) OR (`command` IN (68, 151) AND `dataint` = 5503610))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503610 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503610) OR (c.`type` = 80 AND c.`value1` = 5503610));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503609 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503602) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16230 AND `value2` = 100 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503607) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 20 AND `value1` = 16143 AND `value2` = 100 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5503608) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503609)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503609) OR (`command` IN (61, 63, 69) AND 5503609 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503609) OR (`command` IN (68, 151) AND `dataint` = 5503609))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503609 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503609) OR (c.`type` = 80 AND c.`value1` = 5503609));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503608 AND `type` = 20 AND `value1` = 16143 AND `value2` = 100 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503608)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503608) OR (`command` IN (61, 63, 69) AND 5503608 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503608) OR (`command` IN (68, 151) AND `dataint` = 5503608))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503608 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503608) OR (c.`type` = 80 AND c.`value1` = 5503608));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503607 AND `type` = 20 AND `value1` = 16230 AND `value2` = 100 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503607)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503607) OR (`command` IN (61, 63, 69) AND 5503607 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503607) OR (`command` IN (68, 151) AND `dataint` = 5503607))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503607 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503607) OR (c.`type` = 80 AND c.`value1` = 5503607));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503606 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503602) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 100 AND `value2` = 1 AND `flags` = 0 AND `value3` = 1 AND `value4` = 0) `c`), 5503604) AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503606)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503606) OR (`command` IN (61, 63, 69) AND 5503606 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503606) OR (`command` IN (68, 151) AND `dataint` = 5503606))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503606 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503606) OR (c.`type` = 80 AND c.`value1` = 5503606));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503605 AND `type` = 41 AND `value1` = 100 AND `value2` = 2 AND `value3` = 3 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503605)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503605) OR (`command` IN (61, 63, 69) AND 5503605 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503605) OR (`command` IN (68, 151) AND `dataint` = 5503605))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503605 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503605) OR (c.`type` = 80 AND c.`value1` = 5503605));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503604 AND `type` = 41 AND `value1` = 100 AND `value2` = 1 AND `value3` = 1 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503604)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503604) OR (`command` IN (61, 63, 69) AND 5503604 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503604) OR (`command` IN (68, 151) AND `dataint` = 5503604))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503604 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503604) OR (c.`type` = 80 AND c.`value1` = 5503604));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503603 AND `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503603)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503603) OR (`command` IN (61, 63, 69) AND 5503603 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503603) OR (`command` IN (68, 151) AND `dataint` = 5503603))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503603 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503603) OR (c.`type` = 80 AND c.`value1` = 5503603));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503602 AND `type` = 16 AND `value1` = 16172 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503602)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503602) OR (`command` IN (61, 63, 69) AND 5503602 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503602) OR (`command` IN (68, 151) AND `dataint` = 5503602))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503602 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503602) OR (c.`type` = 80 AND c.`value1` = 5503602));
DELETE FROM `conditions`
WHERE `condition_entry` = 5503601 AND `type` = 16 AND `value1` = 16136 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503601)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503601) OR (`command` IN (61, 63, 69) AND 5503601 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503601) OR (`command` IN (68, 151) AND `dataint` = 5503601))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503601 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503601) OR (c.`type` = 80 AND c.`value1` = 5503601));
