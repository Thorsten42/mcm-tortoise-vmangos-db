-- Puts back what nerubian_overseer_as_rows.sql changed: undo/no_rows_b6_undo.sql, undo/no_rows_c5_undo.sql and then
-- undo/no_rows_undo.sql (the undos of the three updates, in that order), its rows deleted by the values the later
-- updates write. 2026-11-18 Nerubian Overseer, undo of the rows of mod-wboss-nerubian-overseer: the boss's ai_name
-- back to empty (only where its row is the one the rows set), its events and their scripts deleted by their full
-- values, the Enveloping Web event and script back as the line has them, then the text (only where no step names it)
-- and each condition by its id and values, only once nothing names it. Every world that took the update; restart the
-- world server after it. Safe to run twice.
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 16184 AND `display_id1` = 14698 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Nerubian Overseer' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 1284162 AND `health_max` = 1284162 AND `mana_min` = 0 AND `mana_max` = 0 AND `armor` = 3761 AND `faction` = 21 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 2.28) < 0.01 AND ABS(`scale` - 2.2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 2646) < 0.01 AND ABS(`dmg_max` - 3840) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 300 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2000 AND `ranged_attack_time` = 2000 AND `unit_class` = 1 AND `unit_flags` = 64 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 740) < 0.01 AND ABS(`ranged_dmg_max` - 1012) < 0.01 AND `ranged_attack_power` = 0 AND `type` = 6 AND `type_flags` = 0 AND `loot_id` = 2000153 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 45 AND `frost_res` = 0 AND `shadow_res` = 45 AND `arcane_res` = 0 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 1603240 AND `gold_max` = 1624230 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2798337883 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'boss_nerubian_overseer';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502019 AND `delay` = 0 AND `priority` = 0 AND `command` = 18 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - off the map, no respawn and no corpse (back when its grid loads again)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 3 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 26 AND `dataint` = 5502001 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 29484 AND `value2` = -1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502012) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502013) AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502014) AND `comments` = 'Nerubian Overseer - the webbed player emotes that he explodes; not on the map, dead or no longer webbed: nothing more';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 24840 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Poison Cloud at the webbed player';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - the spot of the webbed player kept on the boss: x';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 3 AND `command` = 114 AND `datalong` = 1 AND `datalong2` = 2 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - the spot of the webbed player kept on the boss: y';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 4 AND `command` = 114 AND `datalong` = 2 AND `datalong2` = 3 AND `datalong3` = 3 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - the spot of the webbed player kept on the boss: z';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 5 AND `command` = 48 AND `datalong` = 100 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - the webbed player is killed (his whole health)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 6 AND `command` = 10 AND `datalong` = 51539 AND `datalong2` = 30000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 30 AND `target_param2` = 4 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 918016 AND `dataint2` = 0 AND `dataint3` = 30 AND `dataint4` = 2 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - a Nerubling on the spot kept, attacking the nearest player of the threat list within 30 yd';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 7 AND `command` = 10 AND `datalong` = 51539 AND `datalong2` = 30000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 30 AND `target_param2` = 4 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 918016 AND `dataint2` = 0 AND `dataint3` = 30 AND `dataint4` = 2 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - a Nerubling on the spot kept, attacking the nearest player of the threat list within 30 yd';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 8 AND `command` = 10 AND `datalong` = 51539 AND `datalong2` = 30000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 30 AND `target_param2` = 4 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 918016 AND `dataint2` = 0 AND `dataint3` = 30 AND `dataint4` = 2 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - a Nerubling on the spot kept, attacking the nearest player of the threat list within 30 yd';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 9 AND `command` = 10 AND `datalong` = 51539 AND `datalong2` = 30000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 30 AND `target_param2` = 4 AND `target_type` = 0 AND `data_flags` = 16 AND `dataint` = 918016 AND `dataint2` = 0 AND `dataint3` = 30 AND `dataint4` = 2 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - a Nerubling on the spot kept, attacking the nearest player of the threat list within 30 yd';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502021 AND `delay` = 0 AND `priority` = 10 AND `command` = 107 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - the webbed player is forgotten';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502023 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 25053 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Venom Spit';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502024 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 20603 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Shadow Shock';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502026 AND `delay` = 0 AND `priority` = 0 AND `command` = 107 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Web Spray: the last target is forgotten';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502026 AND `delay` = 0 AND `priority` = 1 AND `command` = 107 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 16386 AND `target_param2` = 45 AND `target_type` = 35 AND `data_flags` = 16 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 78 AND `value1` = 1 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502011) AND `comments` = 'Nerubian Overseer - Web Spray: the farthest player of the threat list within 45 yd by plain distance, if not immune';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502026 AND `delay` = 0 AND `priority` = 2 AND `command` = 74 AND `datalong` = 29484 AND `datalong2` = 0 AND `datalong3` = 1 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 31 AND `data_flags` = 18 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Web Spray: the web on him, the boss its caster';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502026 AND `delay` = 0 AND `priority` = 3 AND `command` = 115 AND `datalong` = 5502025 AND `datalong2` = 24001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Web Spray: the next one in 24 s';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502027 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 24111 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Corrosive Poison';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502028 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 28407 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - Shadow Bolt Volley at death';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502028 AND `delay` = 0 AND `priority` = 1 AND `command` = 100 AND `datalong` = 432000 AND `datalong2` = 1 AND `datalong3` = 604800 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Nerubian Overseer - respawn in 5 to 7 days (any second)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502019 AND `creature_id` = 16184 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 24 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502015) AND `event_type` = 1 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1000 AND `event_param4` = 1000 AND `action1_script` = 5502019 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - below the second content phase: off the map (out of combat)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502020 AND `creature_id` = 16184 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 24 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502015) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1000 AND `event_param4` = 1000 AND `action1_script` = 5502019 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - below the second content phase: off the map (in combat)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502021 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 9001 AND `event_param2` = 9001 AND `event_param3` = 5502026 AND `event_param4` = 0 AND `action1_script` = 5502021 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - the web explodes 9 s after the first spray';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502022 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 8001 AND `event_param2` = 8001 AND `event_param3` = 5502025 AND `event_param4` = 0 AND `action1_script` = 5502021 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - the web explodes 8 s after a later spray';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502023 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 5001 AND `event_param2` = 5001 AND `event_param3` = 30001 AND `event_param4` = 30001 AND `action1_script` = 5502023 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - Venom Spit';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502024 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 15001 AND `event_param2` = 15001 AND `event_param3` = 8001 AND `event_param4` = 12001 AND `action1_script` = 5502024 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - Shadow Shock';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502025 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 24001 AND `event_param2` = 24001 AND `event_param3` = 5502026 AND `event_param4` = 0 AND `action1_script` = 5502026 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - Web Spray 24 s after the one before (set again by each spray)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502026 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 20001 AND `event_param2` = 20001 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502026 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - the first Web Spray';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502027 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 30001 AND `event_param2` = 30001 AND `event_param3` = 30001 AND `event_param4` = 30001 AND `action1_script` = 5502027 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - Corrosive Poison on the victim';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502028 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502028 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - death: Shadow Bolt Volley and a respawn of 5 to 7 days';
INSERT INTO `creature_ai_events` (`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
SELECT 1618401, 16184, 0, 9, 0, 100, 13, 0, 20, 10000, 13000, 1618401, 0, 0, 'Nerubian Overseer - Cast Enveloping Web' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 1618401)
AND 1 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE `entry` = 16184 AND `script_name` = 'boss_nerubian_overseer') `g`);
INSERT INTO `creature_ai_scripts` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
SELECT 1618401, 0, 0, 15, 15471, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nerubian Overseer - Cast Spell Enveloping Web' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 1618401)
AND EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 1618401 AND `creature_id` = 16184 AND `condition_id` = 0 AND `event_type` = 9 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 13 AND `event_param1` = 0 AND `event_param2` = 20 AND `event_param3` = 10000 AND `event_param4` = 13000 AND `action1_script` = 1618401 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Nerubian Overseer - Cast Enveloping Web')
AND 1 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE `entry` = 16184 AND `script_name` = 'boss_nerubian_overseer') `g`);
DELETE FROM `broadcast_text`
WHERE `entry` = 5502001 AND `male_text` = '|cffff8040%s explodes.|r' AND `female_text` = '|cffff8040%s explodes.|r' AND `chat_type` = 3 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND `dataint` = 5502001);
DELETE FROM `conditions`
WHERE `condition_entry` = 5502014 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 1 AND `value1` = 29484 AND `value2` = -1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502012) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502013) AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502014)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502014) OR (`command` IN (61, 63, 69) AND 5502014 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502014) OR (`command` IN (68, 151) AND `dataint` = 5502014))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502014 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502014) OR (c.`type` = 80 AND c.`value1` = 5502014));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502015 AND `type` = 24 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502015)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502015) OR (`command` IN (61, 63, 69) AND 5502015 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502015) OR (`command` IN (68, 151) AND `dataint` = 5502015))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502015 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502015) OR (c.`type` = 80 AND c.`value1` = 5502015));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502013 AND `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502013)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502013) OR (`command` IN (61, 63, 69) AND 5502013 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502013) OR (`command` IN (68, 151) AND `dataint` = 5502013))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502013 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502013) OR (c.`type` = 80 AND c.`value1` = 5502013));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502012 AND `type` = 1 AND `value1` = 29484 AND `value2` = -1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502012)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502012) OR (`command` IN (61, 63, 69) AND 5502012 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502012) OR (`command` IN (68, 151) AND `dataint` = 5502012))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502012 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502012) OR (c.`type` = 80 AND c.`value1` = 5502012));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502011 AND `type` = 78 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502011)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502011) OR (`command` IN (61, 63, 69) AND 5502011 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502011) OR (`command` IN (68, 151) AND `dataint` = 5502011))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502011 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502011) OR (c.`type` = 80 AND c.`value1` = 5502011));