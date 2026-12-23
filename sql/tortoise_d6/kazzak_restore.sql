-- Puts back what kazzak_as_rows.sql changed: undo/kz_rows_2_undo.sql (the undo of the creature victims and the cast
-- retries), then undo/kz_rows_undo.sql (the undo of the rows).
UPDATE `creature_ai_events` SET `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502521) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502522) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502523) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 79 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502524)) `c`), 5502525), `comment` = 'Lord Kazzak - a creature of a player, level 50 or more, not charmed, killed: Capture Soul and the yell'
WHERE `id` = 5502541 AND `creature_id` = 12397 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502521) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503201) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503202) AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 257 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502540 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - a pet, guardian or totem of level 50 or more, whoever owns it, killed: Capture Soul and the yell'
AND EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502521) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502522) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502523) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 79 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502524));
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Lord Kazzak - Cleave (tried again on the next update while it cannot cast)'
WHERE `id` = 5502534 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 3001 AND `event_param2` = 3001 AND `event_param3` = 7001 AND `event_param4` = 10001 AND `action1_script` = 5502534 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Cleave (a refused cast waits out what was left of its timer, as the C++)';
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Lord Kazzak - Thunderclap (tried again on the next update while it cannot cast)'
WHERE `id` = 5502535 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 4001 AND `event_param2` = 8001 AND `event_param3` = 7501 AND `event_param4` = 12001 AND `action1_script` = 5502535 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Thunderclap (a refused cast waits out what was left of its timer, as the C++)';
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Lord Kazzak - Void Bolt (tried again on the next update while it cannot cast)'
WHERE `id` = 5502536 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 9001 AND `event_param4` = 12001 AND `action1_script` = 5502536 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Void Bolt (a refused cast waits out what was left of its timer, as the C++)';
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Lord Kazzak - Mark of Kazzak (tried again on the next update while it cannot cast)'
WHERE `id` = 5502537 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 10001 AND `event_param4` = 10001 AND `action1_script` = 5502537 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Mark of Kazzak (a refused cast waits out what was left of its timer, as the C++)';
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Lord Kazzak - Twisted Reflection (tried again on the next update while it cannot cast)'
WHERE `id` = 5502538 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 12001 AND `event_param2` = 12001 AND `event_param3` = 15001 AND `event_param4` = 15001 AND `action1_script` = 5502538 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Twisted Reflection (a refused cast waits out what was left of its timer, as the C++)';
DELETE FROM `conditions`
WHERE `condition_entry` IN (5503202) AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502521) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503201) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503202)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503202) OR (`command` IN (61, 63, 69) AND 5503202 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503202) OR (`command` IN (68, 151) AND `dataint` = 5503202))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503202 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503202) OR (c.`type` = 80 AND c.`value1` = 5503202))
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503222)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503222) OR (`command` IN (61, 63, 69) AND 5503222 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503222) OR (`command` IN (68, 151) AND `dataint` = 5503222))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503222 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503222) OR (c.`type` = 80 AND c.`value1` = 5503222));
DELETE FROM `conditions`
WHERE `condition_entry` IN (5503201) AND `type` = 28 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503201)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503201) OR (`command` IN (61, 63, 69) AND 5503201 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503201) OR (`command` IN (68, 151) AND `dataint` = 5503201))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503201 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503201) OR (c.`type` = 80 AND c.`value1` = 5503201))
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5503221)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5503221) OR (`command` IN (61, 63, 69) AND 5503221 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5503221) OR (`command` IN (68, 151) AND `dataint` = 5503221))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503221 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503221) OR (c.`type` = 80 AND c.`value1` = 5503221));

UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 12397 AND `display_id1` = 12449 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Lord Kazzak' AND `subname` = '' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 486610 AND `health_max` = 486610 AND `mana_min` = 113480 AND `mana_max` = 113480 AND `armor` = 4211 AND `faction` = 90 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 2.2) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 2617) < 0.01 AND ABS(`dmg_max` - 2818) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 290 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1800 AND `ranged_attack_time` = 1000 AND `unit_class` = 1 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 400) < 0.01 AND ABS(`ranged_dmg_max` - 550) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 3 AND `type_flags` = 44 AND `loot_id` = 12397 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 15 AND `nature_res` = 15 AND `frost_res` = 15 AND `shadow_res` = 15 AND `arcane_res` = 15 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 1300000 AND `gold_max` = 1820000 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 12397 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2798337883 AND `school_immune_mask` = 0 AND `immunity_flags` = 4 AND `flags_extra` = 2129920 AND `phase_quest_id` = 0 AND `script_name` = 'boss_lord_kazzak';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502531 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5502501 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - the intro yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502532 AND `delay` = 0 AND `priority` = 0 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - not enraged: its number 0 set to 0';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502532 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5502502 AND `dataint2` = 5502503 AND `dataint3` = 5502504 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - one of the three aggro yells at random';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502533 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 21341 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - Shadow Bolt Volley on itself (plain cast; a refused cast is lost, the event has rolled its timer already)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502533 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5502533 AND `datalong2` = 1001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502526) AND `comments` = 'Lord Kazzak - enraged: the next volley in 1 s, over the roll the event made';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502534 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 16044 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - Cleave on the victim as the AI casts; a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502535 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 8078 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - Thunderclap on the victim as the AI casts; a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502536 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 22709 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 1 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - Void Bolt on the victim as the AI casts; a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502537 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 21056 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 6 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - Mark of Kazzak on a random attacking player with mana as the AI casts; none or a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502538 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 21063 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 256 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - Twisted Reflection on a random attacker, no totem as the AI casts; none or a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502539 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 2 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 1191 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - the frenzy emote';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502539 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5502505 AND `dataint2` = 5502506 AND `dataint3` = 5502507 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502527) AND `comments` = 'Lord Kazzak - not enraged yet: one of the three supreme yells at random';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502539 AND `delay` = 0 AND `priority` = 2 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - enraged: its number 0 set to 1';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502540 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 21054 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - Capture Soul on itself as the AI casts (fails while it casts; the yell comes anyway)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502540 AND `delay` = 0 AND `priority` = 1 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5502508 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - the kill yell';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502542 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 5502509 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Lord Kazzak - the death yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502531 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 2 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502531 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - respawned: the intro yell (repeatable, so at every respawn)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502532 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502532 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - aggro: not enraged, one of three yells (at every pull)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502533 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 8001 AND `event_param2` = 12001 AND `event_param3` = 4001 AND `event_param4` = 6001 AND `action1_script` = 5502533 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Shadow Bolt Volley (dropped while the boss casts, its timer rolled again; 1 s once enraged)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502534 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 3001 AND `event_param2` = 3001 AND `event_param3` = 7001 AND `event_param4` = 10001 AND `action1_script` = 5502534 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Cleave (tried again on the next update while it cannot cast)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502535 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 4001 AND `event_param2` = 8001 AND `event_param3` = 7501 AND `event_param4` = 12001 AND `action1_script` = 5502535 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Thunderclap (tried again on the next update while it cannot cast)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502536 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 9001 AND `event_param4` = 12001 AND `action1_script` = 5502536 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Void Bolt (tried again on the next update while it cannot cast)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502537 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 10001 AND `event_param2` = 10001 AND `event_param3` = 10001 AND `event_param4` = 10001 AND `action1_script` = 5502537 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Mark of Kazzak (tried again on the next update while it cannot cast)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502538 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 12001 AND `event_param2` = 12001 AND `event_param3` = 15001 AND `event_param4` = 15001 AND `action1_script` = 5502538 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - Twisted Reflection (tried again on the next update while it cannot cast)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502539 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 180001 AND `event_param2` = 180001 AND `event_param3` = 600001 AND `event_param4` = 600001 AND `action1_script` = 5502539 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - the enrage: the frenzy emote, the first time a yell and the 1 s volley';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502540 AND `creature_id` = 12397 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502521) AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502540 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - a player of level 50 or more killed: Capture Soul and the yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502541 AND `creature_id` = 12397 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502521) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502522) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502523) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 79 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502524)) `c`), 5502525) AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 257 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502540 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - a creature of a player, level 50 or more, not charmed, killed: Capture Soul and the yell';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502542 AND `creature_id` = 12397 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502542 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Lord Kazzak - death: the death yell';
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502501 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Je me rappelle bien le goÃ»t amer de la dÃ©faite Ã  la fin de la TroisiÃ¨me guerre. J\'ai attendu bien trop longtemps l\'occasion de me venger. Maintenant, l\'ombre de la LÃ©gion tombe sur cette terre. Votre crÃ©ation ratÃ©e sera bientÃ´tâ€¦ dÃ©faite. Ce n\'est qu\'une question de temps.' AND `male_text_loc3` = '' AND `male_text_loc4` = '我清楚地记得第三次战争结束时失败的刺痛。我为复仇已经等待太久了。现在军团的阴影笼罩了这个世界。你所有失败的创造...都被撤销只是时间问题。' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502501 OR `dataint2` = 5502501 OR `dataint3` = 5502501 OR `dataint4` = 5502501));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502502 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'La LÃ©gion envahira l\'universÂ !' AND `male_text_loc3` = '' AND `male_text_loc4` = '军团将征服一切！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502502 OR `dataint2` = 5502502 OR `dataint3` = 5502502 OR `dataint4` = 5502502));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502503 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Que les mortels pÃ©rissent tousÂ !' AND `male_text_loc3` = '' AND `male_text_loc4` = '所有凡人都会灭亡！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502503 OR `dataint2` = 5502503 OR `dataint3` = 5502503 OR `dataint4` = 5502503));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502504 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Pour la Legion! Pour Kil\'Jaeden!' AND `male_text_loc3` = '' AND `male_text_loc4` = '为了军团！为了基尔加丹！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502504 OR `dataint2` = 5502504 OR `dataint3` = 5502504 OR `dataint4` = 5502504));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502505 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Toute vie doit Ãªtre Ã©radiquÃ©eÂ !' AND `male_text_loc3` = '' AND `male_text_loc4` = '所有的生命都必须被消灭！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502505 OR `dataint2` = 5502505 OR `dataint3` = 5502505 OR `dataint4` = 5502505));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502506 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'J\'arracherai la chair de vos osÂ !' AND `male_text_loc3` = '' AND `male_text_loc4` = '我要把你身上的肉从骨头上撕下来！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502506 OR `dataint2` = 5502506 OR `dataint3` = 5502506 OR `dataint4` = 5502506));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502507 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Kazzak est Immortel!' AND `male_text_loc3` = '' AND `male_text_loc4` = '卡扎克是至高无上的！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502507 OR `dataint2` = 5502507 OR `dataint3` = 5502507 OR `dataint4` = 5502507));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502508 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'Votre propre force me nourrie!' AND `male_text_loc3` = '' AND `male_text_loc4` = '你自己的力量养活了我！' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502508 OR `dataint2` = 5502508 OR `dataint3` = 5502508 OR `dataint4` = 5502508));
DELETE FROM `locales_broadcast_text`
WHERE `entry` = 5502509 AND `male_text_loc0` = '' AND `male_text_loc1` = '' AND `male_text_loc2` = 'La LÃ©gionâ€¦ ne tomberaâ€¦ jamais.' AND `male_text_loc3` = '' AND `male_text_loc4` = '军团……永远……不会倒下。' AND `male_text_loc5` = '' AND `male_text_loc6` = '' AND `male_text_loc7` = '' AND `male_text_loc8` = '' AND `female_text_loc0` = '' AND `female_text_loc1` = '' AND `female_text_loc2` = '' AND `female_text_loc3` = '' AND `female_text_loc4` = '' AND `female_text_loc5` = '' AND `female_text_loc6` = '' AND `female_text_loc7` = '' AND `female_text_loc8` = ''
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502509 OR `dataint2` = 5502509 OR `dataint3` = 5502509 OR `dataint4` = 5502509));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502501 AND `male_text` = 'I remember well the sting of defeat at the conclusion of the Third War. I have waited far too long for my revenge. Now the shadow of the Legion falls over this world. It is only a matter of time until all of your failed creation... is undone.' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502501 OR `dataint2` = 5502501 OR `dataint3` = 5502501 OR `dataint4` = 5502501));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502502 AND `male_text` = 'The Legion will conquer all!' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502502 OR `dataint2` = 5502502 OR `dataint3` = 5502502 OR `dataint4` = 5502502));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502503 AND `male_text` = 'All mortals will perish!' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502503 OR `dataint2` = 5502503 OR `dataint3` = 5502503 OR `dataint4` = 5502503));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502504 AND `male_text` = 'For the Legion! For Kil\'Jaeden!' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502504 OR `dataint2` = 5502504 OR `dataint3` = 5502504 OR `dataint4` = 5502504));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502505 AND `male_text` = 'All life must be eradicated!' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502505 OR `dataint2` = 5502505 OR `dataint3` = 5502505 OR `dataint4` = 5502505));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502506 AND `male_text` = 'I\'ll rip the flesh from your bones!' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502506 OR `dataint2` = 5502506 OR `dataint3` = 5502506 OR `dataint4` = 5502506));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502507 AND `male_text` = 'Kazzak is Supreme!' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502507 OR `dataint2` = 5502507 OR `dataint3` = 5502507 OR `dataint4` = 5502507));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502508 AND `male_text` = 'Your own strength feeds me!' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502508 OR `dataint2` = 5502508 OR `dataint3` = 5502508 OR `dataint4` = 5502508));
DELETE FROM `broadcast_text`
WHERE `entry` = 5502509 AND `male_text` = 'The Legion... will never... fall.' AND `female_text` = '' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND (`dataint` = 5502509 OR `dataint2` = 5502509 OR `dataint3` = 5502509 OR `dataint4` = 5502509));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502527 AND `type` = 71 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502527)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502527) OR (`command` IN (61, 63, 69) AND 5502527 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502527) OR (`command` IN (68, 151) AND `dataint` = 5502527))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502527 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502527) OR (c.`type` = 80 AND c.`value1` = 5502527));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502526 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502526)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502526) OR (`command` IN (61, 63, 69) AND 5502526 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502526) OR (`command` IN (68, 151) AND `dataint` = 5502526))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502526 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502526) OR (c.`type` = 80 AND c.`value1` = 5502526));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502525 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502521) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502522) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502523) AND `value4` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 79 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502524) AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502525)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502525) OR (`command` IN (61, 63, 69) AND 5502525 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502525) OR (`command` IN (68, 151) AND `dataint` = 5502525))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502525 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502525) OR (c.`type` = 80 AND c.`value1` = 5502525));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502524 AND `type` = 79 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502524)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502524) OR (`command` IN (61, 63, 69) AND 5502524 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502524) OR (`command` IN (68, 151) AND `dataint` = 5502524))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502524 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502524) OR (c.`type` = 80 AND c.`value1` = 5502524));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502523 AND `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502523)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502523) OR (`command` IN (61, 63, 69) AND 5502523 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502523) OR (`command` IN (68, 151) AND `dataint` = 5502523))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502523 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502523) OR (c.`type` = 80 AND c.`value1` = 5502523));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502522 AND `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502522)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502522) OR (`command` IN (61, 63, 69) AND 5502522 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502522) OR (`command` IN (68, 151) AND `dataint` = 5502522))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502522 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502522) OR (c.`type` = 80 AND c.`value1` = 5502522));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502521 AND `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502521)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502521) OR (`command` IN (61, 63, 69) AND 5502521 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502521) OR (`command` IN (68, 151) AND `dataint` = 5502521))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502521 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502521) OR (c.`type` = 80 AND c.`value1` = 5502521));
