-- Puts back what turtlhu_as_rows.sql changed: undo/tu_rows_2_undo.sql (the undo of the pet branch and the cast
-- retries), then undo/tu_rows_undo.sql (the undo of the rows).
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
SELECT 5502421, -1, COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418), COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502419), COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502420), 0, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `condition_entry` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502419) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502420) AND `value4` = 0)
AND EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0)
AND EXISTS (SELECT 1 FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0)
AND EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `id` = 5502443 AND `creature_id` = 92213 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503221) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503222) AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 257 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502442 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - a pet, guardian or totem of level 50 or more, whoever owns it, killed: the yell and Shadow Volley')
AND 4 = (SELECT COUNT(*) FROM (SELECT DISTINCT `entry` FROM `creature_template` WHERE (`entry` = 92213 AND `script_name` = 'boss_concavius') OR (`entry` = 92210 AND `script_name` = 'concavius_summoner') OR (`entry` = 92211 AND `script_name` = 'concavius_summoner') OR (`entry` = 92212 AND `script_name` = 'concavius_summoner')) `g`);
UPDATE `creature_ai_events` SET `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502419) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502420) AND `value4` = 0) `c`), 5502421), `comment` = 'Concavius - a creature of a player, level 50 or more, killed: the yell and Shadow Volley'
WHERE `id` = 5502443 AND `creature_id` = 92213 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503221) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503222) AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 257 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502442 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - a pet, guardian or totem of level 50 or more, whoever owns it, killed: the yell and Shadow Volley'
AND EXISTS (SELECT 1 FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502419) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502420) AND `value4` = 0);
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Concavius - Veil of Shadow on the victim in Shadowform (tried again on the next update while refused)'
WHERE `id` = 5502434 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 12001 AND `event_param2` = 12001 AND `event_param3` = 12001 AND `event_param4` = 12001 AND `action1_script` = 5502434 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Veil of Shadow on the victim in Shadowform (a refused cast waits out what was left of its timer, as the C++)';
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Concavius - Drain Life on the victim (tried again on the next update while refused)'
WHERE `id` = 5502435 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 3001 AND `event_param2` = 6001 AND `event_param3` = 3001 AND `event_param4` = 6001 AND `action1_script` = 5502435 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Drain Life on the victim (a refused cast waits out what was left of its timer, as the C++)';
UPDATE `creature_ai_events` SET `event_flags` = 137, `comment` = 'Concavius - Void Bolt on the victim out of Shadowform (tried again on the next update while refused)'
WHERE `id` = 5502441 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 32905 AND `event_param1` = 12001 AND `event_param2` = 12001 AND `event_param3` = 9001 AND `event_param4` = 12001 AND `action1_script` = 5502441 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Void Bolt on the victim out of Shadowform (a refused cast waits out what was left of its timer, as the C++)';
DELETE FROM `conditions`
WHERE `condition_entry` IN (5503222) AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5503221) AND `flags` = 0 AND `value3` = 0 AND `value4` = 0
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
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503222 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503222) OR (c.`type` = 80 AND c.`value1` = 5503222))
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
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503202 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503202) OR (c.`type` = 80 AND c.`value1` = 5503202));
DELETE FROM `conditions`
WHERE `condition_entry` IN (5503221) AND `type` = 28 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0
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
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503221 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503221) OR (c.`type` = 80 AND c.`value1` = 5503221))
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
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5503201 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5503201) OR (c.`type` = 80 AND c.`value1` = 5503201));

UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 92213 AND `display_id1` = 18697 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Concavius' AND `subname` = 'Voidspawn' AND `gossip_menu_id` = 0 AND `level_min` = 63 AND `level_max` = 63 AND `health_min` = 364578 AND `health_max` = 364578 AND `mana_min` = 128821 AND `mana_max` = 128821 AND `armor` = 4960 AND `faction` = 14 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.8) < 0.01 AND ABS(`speed_run` - 2) < 0.01 AND ABS(`scale` - 4) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 0) < 0.01 AND `rank` = 3 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 1468) < 0.01 AND ABS(`dmg_max` - 1926) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 312 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 2400 AND `ranged_attack_time` = 2000 AND `unit_class` = 8 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 400) < 0.01 AND ABS(`ranged_dmg_max` - 550) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 3 AND `type_flags` = 4 AND `loot_id` = 2000376 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 30 AND `fire_res` = 30 AND `nature_res` = 30 AND `frost_res` = 30 AND `shadow_res` = 30 AND `arcane_res` = 30 AND `spell_id1` = 0 AND `spell_id2` = 0 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 324687 AND `gold_max` = 561234 AND `ai_name` = 'EventAI' AND `movement_type` = 1 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 0 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 2798337883 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'boss_concavius';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 92210 AND `display_id1` = 11798 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Gozzo' AND `subname` = 'Twilight\'s Hammer' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 47626 AND `health_max` = 47626 AND `mana_min` = 22434 AND `mana_max` = 22434 AND `armor` = 3075 AND `faction` = 16 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 40) < 0.01 AND `rank` = 4 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 930.6) < 0.01 AND ABS(`dmg_max` - 995.5) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1150 AND `ranged_attack_time` = 2000 AND `unit_class` = 2 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 67.9052) < 0.01 AND ABS(`ranged_dmg_max` - 93.36965) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 2000142 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 17439 AND `spell_id2` = 19816 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 120 AND `gold_max` = 162 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 14479 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'concavius_summoner';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 92211 AND `display_id1` = 11824 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Liang' AND `subname` = 'Twilight\'s Hammer' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 47626 AND `health_max` = 47626 AND `mana_min` = 22434 AND `mana_max` = 22434 AND `armor` = 3075 AND `faction` = 16 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 40) < 0.01 AND `rank` = 4 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 930.6) < 0.01 AND ABS(`dmg_max` - 995.5) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1150 AND `ranged_attack_time` = 2000 AND `unit_class` = 2 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 67.9052) < 0.01 AND ABS(`ranged_dmg_max` - 93.36965) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 2000142 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 17439 AND `spell_id2` = 19816 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 120 AND `gold_max` = 162 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 14479 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'concavius_summoner';
UPDATE `creature_template` SET `ai_name` = ''
WHERE `entry` = 92212 AND `display_id1` = 7821 AND `display_id2` = 0 AND `display_id3` = 0 AND `display_id4` = 0 AND `mount_display_id` = 0 AND `name` = 'Jabiry' AND `subname` = 'Twilight\'s Hammer' AND `gossip_menu_id` = 0 AND `level_min` = 60 AND `level_max` = 60 AND `health_min` = 47626 AND `health_max` = 47626 AND `mana_min` = 22434 AND `mana_max` = 22434 AND `armor` = 3075 AND `faction` = 16 AND `npc_flags` = 0 AND ABS(`speed_walk` - 1.1) < 0.01 AND ABS(`speed_run` - 1.14286) < 0.01 AND ABS(`scale` - 0) < 0.01 AND ABS(`detection_range` - 20) < 0.01 AND ABS(`call_for_help_range` - 5) < 0.01 AND ABS(`leash_range` - 40) < 0.01 AND `rank` = 4 AND ABS(`xp_multiplier` - 1) < 0.01 AND ABS(`dmg_min` - 930.6) < 0.01 AND ABS(`dmg_max` - 995.5) < 0.01 AND `dmg_school` = 0 AND `attack_power` = 272 AND ABS(`dmg_multiplier` - 1) < 0.01 AND `base_attack_time` = 1150 AND `ranged_attack_time` = 2000 AND `unit_class` = 2 AND `unit_flags` = 0 AND `dynamic_flags` = 0 AND `beast_family` = 0 AND `trainer_type` = 0 AND `trainer_spell` = 0 AND `trainer_class` = 0 AND `trainer_race` = 0 AND ABS(`ranged_dmg_min` - 67.9052) < 0.01 AND ABS(`ranged_dmg_max` - 93.36965) < 0.01 AND `ranged_attack_power` = 100 AND `type` = 7 AND `type_flags` = 0 AND `loot_id` = 2000142 AND `pickpocket_loot_id` = 0 AND `skinning_loot_id` = 0 AND `holy_res` = 0 AND `fire_res` = 0 AND `nature_res` = 0 AND `frost_res` = 0 AND `shadow_res` = 0 AND `arcane_res` = 0 AND `spell_id1` = 17439 AND `spell_id2` = 19816 AND `spell_id3` = 0 AND `spell_id4` = 0 AND `spell_list_id` = 0 AND `pet_spell_list_id` = 0 AND `spawn_spell_id` = 0 AND `auras` IS NULL AND `gold_min` = 120 AND `gold_max` = 162 AND `ai_name` = 'EventAI' AND `movement_type` = 0 AND `inhabit_type` = 3 AND `civilian` = 0 AND `racial_leader` = 0 AND `regeneration` = 3 AND `equipment_id` = 14479 AND `trainer_id` = 0 AND `vendor_id` = 0 AND `mechanic_immune_mask` = 0 AND `school_immune_mask` = 0 AND `immunity_flags` = 0 AND `flags_extra` = 0 AND `phase_quest_id` = 0 AND `script_name` = 'concavius_summoner';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502431 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5502401 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - yell at the pull';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502432 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5502404 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - yell at the form';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502432 AND `delay` = 0 AND `priority` = 1 AND `command` = 5 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - stop the cast it is making';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502432 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 16592 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Shadowform on itself as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502432 AND `delay` = 0 AND `priority` = 3 AND `command` = 15 AND `datalong` = 2148 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Periodic Shadow Storm on itself, triggered (Shadowform is still the current spell)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502432 AND `delay` = 0 AND `priority` = 4 AND `command` = 44 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - the form phase: Shock and Veil on, Void Bolt off';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502432 AND `delay` = 0 AND `priority` = 5 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - in the form: the faster bolts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502433 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 30138 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Shadow Shock on itself as the AI casts (skipped while it casts, the timer rolled anyway)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502434 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 22687 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Veil of Shadow on the victim as the AI casts; a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502435 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 29155 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Drain Life on the victim as the AI casts; a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502436 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502436 AND `datalong2` = 6001 AND `datalong3` = 0 AND `datalong4` = 12001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Blackout again in 6-12 s if a random target is there, else the script ends and the 1 s repeat stands';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502436 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 15269 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Blackout on a random target as the AI casts (skipped while it casts)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502437 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502437 AND `datalong2` = 3001 AND `datalong3` = 0 AND `datalong4` = 6001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Shadow Bolt again in 3-6 s if a random target is there, else the script ends and the 1 s repeat stands';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502437 AND `delay` = 0 AND `priority` = 1 AND `command` = 115 AND `datalong` = 5502437 AND `datalong2` = 1501 AND `datalong3` = 0 AND `datalong4` = 3001 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `flags` = 2 AND `value3` = 0 AND `value4` = 0) `c`), 5502416) AND `comments` = 'Concavius - in the form: again in 1.5-3 s instead';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502437 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 17483 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Shadow Bolt on a random target as the AI casts (skipped while it casts)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502438 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502438 AND `datalong2` = 12001 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 24 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Piercing Shadow again in 12 s if a random target is there, else the script ends and the 1 s repeat stands';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502438 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 16429 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 4 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Piercing Shadow on a random target as the AI casts (skipped while it casts)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502439 AND `delay` = 0 AND `priority` = 0 AND `command` = 5 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - stop the cast it is making';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502439 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 26638 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - the teleport visual on itself as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502439 AND `delay` = 0 AND `priority` = 2 AND `command` = 61 AND `datalong` = 5502461 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - a map event with the boss as its source, for the victim test of the next step';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502439 AND `delay` = 0 AND `priority` = 3 AND `command` = 68 AND `datalong` = 5502451 AND `datalong2` = 3 AND `datalong3` = 0 AND `datalong4` = 75 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502411) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 93 AND `value1` = 5502461 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502412) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 75 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`), 5502413) AND `value4` = 0) `c`), 5502414) AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - every living player within 75 yd who is not its victim: the summon script, the boss its target';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502439 AND `delay` = 0 AND `priority` = 4 AND `command` = 62 AND `datalong` = 5502461 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - the map event ends';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502439 AND `delay` = 0 AND `priority` = 5 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5502405 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - yell at the warning';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502440 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5502406 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - yell at the burn';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502440 AND `delay` = 0 AND `priority` = 1 AND `command` = 5 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - stop the cast it is making';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502440 AND `delay` = 0 AND `priority` = 2 AND `command` = 15 AND `datalong` = 26049 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Mana Burn on itself as the AI casts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502440 AND `delay` = 0 AND `priority` = 3 AND `command` = 115 AND `datalong` = 5502439 AND `datalong2` = 20000 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - the next warning in 20 s, 10 s before the next burn';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502441 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 22709 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 8 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Void Bolt on the victim as the AI casts; a refused cast ends the script, so the event tries again';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502442 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5502403 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - yell at the kill';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502442 AND `delay` = 0 AND `priority` = 1 AND `command` = 15 AND `datalong` = 21341 AND `datalong2` = 16384 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Shadow Volley on itself as the AI casts (refused while it casts)';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502444 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 66111 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - the death say';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502444 AND `delay` = 0 AND `priority` = 1 AND `command` = 100 AND `datalong` = 259200 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - respawn delay 3 days, the respawn time set and saved too';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502445 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 66111 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - the death say';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502445 AND `delay` = 0 AND `priority` = 1 AND `command` = 100 AND `datalong` = 345600 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - respawn delay 4 days, the respawn time set and saved too';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502446 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 66111 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - the death say';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502446 AND `delay` = 0 AND `priority` = 1 AND `command` = 100 AND `datalong` = 432000 AND `datalong2` = 1 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - respawn delay 5 days, the respawn time set and saved too';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502447 AND `delay` = 0 AND `priority` = 0 AND `command` = 44 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - back to the first phase';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502447 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - out of the form: the slower bolts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502448 AND `delay` = 0 AND `priority` = 0 AND `command` = 0 AND `datalong` = 1 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 5502402 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - yell at the respawn';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502448 AND `delay` = 0 AND `priority` = 1 AND `command` = 114 AND `datalong` = 0 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - out of the form: the slower bolts';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502471 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502474 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Gozzo - the channel timer due on the next update';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502472 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502475 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Liang - the channel timer due on the next update';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502473 AND `delay` = 0 AND `priority` = 0 AND `command` = 115 AND `datalong` = 5502476 AND `datalong2` = 0 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 0 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Jabiry - the channel timer due on the next update';
DELETE FROM `creature_ai_scripts`
WHERE `id` = 5502477 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 21157 AND `datalong2` = 38 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 4 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius summoner - Dark Channeling on itself, triggered, only while it is not on';
DELETE FROM `generic_scripts`
WHERE `id` = 5502451 AND `delay` = 0 AND `priority` = 0 AND `command` = 15 AND `datalong` = 21150 AND `datalong2` = 6 AND `datalong3` = 0 AND `datalong4` = 0 AND `target_param1` = 0 AND `target_param2` = 0 AND `target_type` = 0 AND `data_flags` = 2 AND `dataint` = 0 AND `dataint2` = 0 AND `dataint3` = 0 AND `dataint4` = 0 AND ABS(`x` - 0) < 0.01 AND ABS(`y` - 0) < 0.01 AND ABS(`z` - 0) < 0.01 AND ABS(`o` - 0) < 0.01 AND `condition_id` = 0 AND `comments` = 'Concavius - Summon Player on the player, triggered, the boss the caster';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502431 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 4 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 0 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502431 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - the aggro yell (at every pull)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502432 AND `creature_id` = 92213 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 41 AND `value1` = 30 AND `value2` = 2 AND `flags` = 2 AND `value3` = 1 AND `value4` = 0) `c`), 5502415) AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502432 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Shadowform at 30 % health or less, tried on every update until then, once a fight';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502433 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 6001 AND `event_param2` = 10001 AND `event_param3` = 6001 AND `event_param4` = 10001 AND `action1_script` = 5502433 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Shadow Shock in Shadowform (counted in the form only)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502434 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 1 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 12001 AND `event_param2` = 12001 AND `event_param3` = 12001 AND `event_param4` = 12001 AND `action1_script` = 5502434 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Veil of Shadow on the victim in Shadowform (tried again on the next update while refused)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502435 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 3001 AND `event_param2` = 6001 AND `event_param3` = 3001 AND `event_param4` = 6001 AND `action1_script` = 5502435 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Drain Life on the victim (tried again on the next update while refused)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502436 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 6001 AND `event_param2` = 16001 AND `event_param3` = 1001 AND `event_param4` = 1001 AND `action1_script` = 5502436 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Blackout on a random target; with none, again in 1 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502437 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 4001 AND `event_param2` = 6001 AND `event_param3` = 1001 AND `event_param4` = 1001 AND `action1_script` = 5502437 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Shadow Bolt on a random target, faster in Shadowform; with none, again in 1 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502438 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 12001 AND `event_param2` = 12001 AND `event_param3` = 1001 AND `event_param4` = 1001 AND `action1_script` = 5502438 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Piercing Shadow on a random target; with none, again in 1 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502439 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 128 AND `event_param1` = 20000 AND `event_param2` = 20000 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502439 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - the warning 10 s before Mana Burn: the visual, the summons, the yell (armed again by the burn)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502440 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 30001 AND `event_param2` = 30001 AND `event_param3` = 30001 AND `event_param4` = 30001 AND `action1_script` = 5502440 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Mana Burn every 30 s';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502441 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 0 AND `event_inverse_phase_mask` = 2 AND `event_chance` = 100 AND `event_flags` = 137 AND `event_param1` = 12001 AND `event_param2` = 12001 AND `event_param3` = 9001 AND `event_param4` = 12001 AND `action1_script` = 5502441 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - Void Bolt on the victim out of Shadowform (tried again on the next update while refused)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502442 AND `creature_id` = 92213 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502442 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - a player of level 50 or more killed: the yell and Shadow Volley';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502443 AND `creature_id` = 92213 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502419) AND `flags` = 0 AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502420) AND `value4` = 0) `c`), 5502421) AND `event_type` = 5 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 257 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502442 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - a creature of a player, level 50 or more, killed: the yell and Shadow Volley';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502444 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 6 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 2 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502444 AND `action2_script` = 5502445 AND `action3_script` = 5502446 AND `comment` = 'Concavius - death: the say and a respawn delay of 3, 4 or 5 days';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502447 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 7 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1024 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502447 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - evade: out of the form phase (the aura stays)';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502448 AND `creature_id` = 92213 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 2 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502448 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Concavius - respawn: the yell, out of the form phase';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502471 AND `creature_id` = 92210 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502471 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Gozzo - at every spawn: the channel timer armed';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502474 AND `creature_id` = 92210 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5502417) AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5502477 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Gozzo - on every update out of combat: Dark Channeling if it is off';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502472 AND `creature_id` = 92211 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502472 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Liang - at every spawn: the channel timer armed';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502475 AND `creature_id` = 92211 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5502417) AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5502477 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Liang - on every update out of combat: Dark Channeling if it is off';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502473 AND `creature_id` = 92212 AND `condition_id` = 0 AND `event_type` = 11 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 1 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 0 AND `event_param4` = 0 AND `action1_script` = 5502473 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Jabiry - at every spawn: the channel timer armed';
DELETE FROM `creature_ai_events`
WHERE `id` = 5502476 AND `creature_id` = 92212 AND `condition_id` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `flags` = 3 AND `value3` = 0 AND `value4` = 0) `c`), 5502417) AND `event_type` = 38 AND `event_inverse_phase_mask` = 0 AND `event_chance` = 100 AND `event_flags` = 129 AND `event_param1` = 0 AND `event_param2` = 0 AND `event_param3` = 1 AND `event_param4` = 1 AND `action1_script` = 5502477 AND `action2_script` = 0 AND `action3_script` = 0 AND `comment` = 'Jabiry - on every update out of combat: Dark Channeling if it is off';
DELETE FROM `broadcast_text`
WHERE `entry` = 5502401 AND `male_text` = 'Let the void claim you...' AND `female_text` = 'Let the void claim you...' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND `dataint` = 5502401)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND `dataint` = 5502401);
DELETE FROM `broadcast_text`
WHERE `entry` = 5502402 AND `male_text` = 'Make your peace mortals, void approaches!' AND `female_text` = 'Make your peace mortals, void approaches!' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND `dataint` = 5502402)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND `dataint` = 5502402);
DELETE FROM `broadcast_text`
WHERE `entry` = 5502403 AND `male_text` = 'Your struggle is futile.' AND `female_text` = 'Your struggle is futile.' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND `dataint` = 5502403)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND `dataint` = 5502403);
DELETE FROM `broadcast_text`
WHERE `entry` = 5502404 AND `male_text` = 'Bask in the power of the infinite void!' AND `female_text` = 'Bask in the power of the infinite void!' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND `dataint` = 5502404)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND `dataint` = 5502404);
DELETE FROM `broadcast_text`
WHERE `entry` = 5502405 AND `male_text` = 'Embrace the void!' AND `female_text` = 'Embrace the void!' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND `dataint` = 5502405)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND `dataint` = 5502405);
DELETE FROM `broadcast_text`
WHERE `entry` = 5502406 AND `male_text` = 'Perish.' AND `female_text` = 'Perish.' AND `chat_type` = 1 AND `sound_id` = 0 AND `language_id` = 0 AND `emote_id1` = 0 AND `emote_id2` = 0 AND `emote_id3` = 0 AND `emote_delay1` = 0 AND `emote_delay2` = 0 AND `emote_delay3` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `command` = 0 AND `dataint` = 5502406)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `command` = 0 AND `dataint` = 5502406);
DELETE FROM `conditions`
WHERE `condition_entry` = 5502421 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502418) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502419) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502420) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502421)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502421) OR (`command` IN (61, 63, 69) AND 5502421 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502421) OR (`command` IN (68, 151) AND `dataint` = 5502421))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502421 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502421) OR (c.`type` = 80 AND c.`value1` = 5502421));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502420 AND `type` = 28 AND `value1` = 1 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502420)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502420) OR (`command` IN (61, 63, 69) AND 5502420 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502420) OR (`command` IN (68, 151) AND `dataint` = 5502420))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502420 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502420) OR (c.`type` = 80 AND c.`value1` = 5502420));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502419 AND `type` = 28 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502419)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502419) OR (`command` IN (61, 63, 69) AND 5502419 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502419) OR (`command` IN (68, 151) AND `dataint` = 5502419))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502419 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502419) OR (c.`type` = 80 AND c.`value1` = 5502419));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502418 AND `type` = 15 AND `value1` = 50 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502418)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502418) OR (`command` IN (61, 63, 69) AND 5502418 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502418) OR (`command` IN (68, 151) AND `dataint` = 5502418))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502418 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502418) OR (c.`type` = 80 AND c.`value1` = 5502418));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502417 AND `type` = 43 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 3
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502417)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502417) OR (`command` IN (61, 63, 69) AND 5502417 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502417) OR (`command` IN (68, 151) AND `dataint` = 5502417))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502417 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502417) OR (c.`type` = 80 AND c.`value1` = 5502417));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502416 AND `type` = 71 AND `value1` = 0 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502416)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502416) OR (`command` IN (61, 63, 69) AND 5502416 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502416) OR (`command` IN (68, 151) AND `dataint` = 5502416))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502416 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502416) OR (c.`type` = 80 AND c.`value1` = 5502416));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502415 AND `type` = 41 AND `value1` = 30 AND `value2` = 2 AND `value3` = 1 AND `value4` = 0 AND `flags` = 2
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502415)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502415) OR (`command` IN (61, 63, 69) AND 5502415 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502415) OR (`command` IN (68, 151) AND `dataint` = 5502415))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502415 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502415) OR (c.`type` = 80 AND c.`value1` = 5502415));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502414 AND `type` = -1 AND `value1` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0) `c`), 5502411) AND `value2` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 93 AND `value1` = 5502461 AND `value2` = 1 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0) `c`), 5502412) AND `value3` = COALESCE((SELECT `c`.`condition_entry` FROM (SELECT DISTINCT `condition_entry` FROM `conditions` WHERE `type` = 38 AND `value1` = 75 AND `value2` = 2 AND `flags` = 0 AND `value3` = 12 AND `value4` = 0) `c`), 5502413) AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502414)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502414) OR (`command` IN (61, 63, 69) AND 5502414 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502414) OR (`command` IN (68, 151) AND `dataint` = 5502414))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502414 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502414) OR (c.`type` = 80 AND c.`value1` = 5502414));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502413 AND `type` = 38 AND `value1` = 75 AND `value2` = 2 AND `value3` = 12 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502413)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502413) OR (`command` IN (61, 63, 69) AND 5502413 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502413) OR (`command` IN (68, 151) AND `dataint` = 5502413))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502413 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502413) OR (c.`type` = 80 AND c.`value1` = 5502413));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502412 AND `type` = 93 AND `value1` = 5502461 AND `value2` = 1 AND `value3` = 0 AND `value4` = 0 AND `flags` = 1
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502412)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502412) OR (`command` IN (61, 63, 69) AND 5502412 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502412) OR (`command` IN (68, 151) AND `dataint` = 5502412))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502412 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502412) OR (c.`type` = 80 AND c.`value1` = 5502412));
DELETE FROM `conditions`
WHERE `condition_entry` = 5502411 AND `type` = 46 AND `value1` = 0 AND `value2` = 0 AND `value3` = 0 AND `value4` = 0 AND `flags` = 0
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 5502411)
AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE (`command` = 32 AND `datalong` = 5502411) OR (`command` IN (61, 63, 69) AND 5502411 IN (`dataint`, `dataint3`)) OR (`command` = 64 AND `datalong2` = 5502411) OR (`command` IN (68, 151) AND `dataint` = 5502411))
AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 5502411 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 5502411) OR (c.`type` = 80 AND c.`value1` = 5502411));
