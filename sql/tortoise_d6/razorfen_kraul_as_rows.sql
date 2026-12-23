-- Razorfen Kraul (map 47): razorfen_defender and instance_razorfen_kraul as rows -- rfk-rows ( wave 1;
-- the C++ is the reference, the per-D reading is Claude outputs/d6-wip/rfk-rows/README.md: D1-D7).
-- Written by the trt repo's scripts/d6_razorfen_kraul_rows.py from d6_world; razorfen_kraul_restore.sql puts back what this
-- replaces. R8: a person applies it, the server stopped (instance_hook_script, instance_data_slot and
-- gameobject_spawn_state load at boot). Safe to run twice; it also replaces the earlier version of these rows.
--
-- The C++ keeps its script names: mod-razorfen-kraul is the switch (AM1, the port notes). Loaded, the C++
-- runs (a script found by name comes first; the map runs instance_razorfen_kraul). Unloaded
-- (`module unload mod-razorfen-kraul`), the names find nothing and these rows run, the map on GenericInstanceData.
-- The keeper's death rule 462501 runs in both modes (the keeper has no C++): every step added to it stands down on
-- CONDITION_INSTANCE_SCRIPTED (63); the hooks run only on GenericInstanceData.

-- The conditions, first: each one's variable names the entry the world holds it under (its own if it has none like it), every row below names it through that
DELETE FROM `conditions` WHERE `condition_entry` IN (10047101, 10047102, 10047103, 10047104, 10047139, 10047140);
SET @rfk_c10047101 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 63 AND `value1` = 0 AND `value2` = 0 AND `flags` = 1 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047101, 63, 0, 0, 0, 0, 1 FROM DUAL WHERE @rfk_c10047101 IS NULL;
SET @rfk_c10047101 = IFNULL(@rfk_c10047101, 10047101);
SET @rfk_c10047102 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 2 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047102, 34, 2, 0, 0, 0, 0 FROM DUAL WHERE @rfk_c10047102 IS NULL;
SET @rfk_c10047102 = IFNULL(@rfk_c10047102, 10047102);
SET @rfk_c10047103 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 4 AND `value2` = 0 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047103, 34, 4, 0, 0, 0, 0 FROM DUAL WHERE @rfk_c10047103 IS NULL;
SET @rfk_c10047103 = IFNULL(@rfk_c10047103, 10047103);
SET @rfk_c10047104 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = 34 AND `value1` = 3 AND `value2` = 3 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047104, 34, 3, 3, 0, 0, 0 FROM DUAL WHERE @rfk_c10047104 IS NULL;
SET @rfk_c10047104 = IFNULL(@rfk_c10047104, 10047104);
SET @rfk_c10047139 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @rfk_c10047101 AND `value2` = @rfk_c10047102 AND `flags` = 0 AND `value3` = 0 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047139 IS NULL AND (@rfk_c10047101 >= 10047139 OR @rfk_c10047102 >= 10047139));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047139, -1, @rfk_c10047101, @rfk_c10047102, 0, 0, 0 FROM DUAL WHERE @rfk_c10047139 IS NULL;
SET @rfk_c10047139 = IFNULL(@rfk_c10047139, 10047139);
SET @rfk_c10047140 = (SELECT `condition_entry` FROM `conditions` WHERE `type` = -1 AND `value1` = @rfk_c10047101 AND `value2` = @rfk_c10047102 AND `flags` = 0 AND `value3` = @rfk_c10047103 AND `value4` = 0);
SET @rfk_stop = (SELECT 1 FROM DUAL UNION ALL SELECT 2 FROM DUAL WHERE @rfk_c10047140 IS NULL AND (@rfk_c10047101 >= 10047140 OR @rfk_c10047102 >= 10047140 OR @rfk_c10047103 >= 10047140));
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
  SELECT 10047140, -1, @rfk_c10047101, @rfk_c10047102, @rfk_c10047103, 0, 0 FROM DUAL WHERE @rfk_c10047140 IS NULL;
SET @rfk_c10047140 = IFNULL(@rfk_c10047140, 10047140);

-- The Razorfen Defender on EventAI (D1-D3)
UPDATE `creature_template` SET `ai_name` = 'EventAI', `spell_list_id` = 0 WHERE `entry` = 4442;
DELETE FROM `creature_ai_events` WHERE `id` IN (444201, 444203, 444205, 444206);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(444201, 4442, 0, 11, 0, 100, 1, 0, 0, 0, 0, 444201, 0, 0, 'Razorfen Defender - Defensive Stance, at spawn'),
(444206, 4442, 0, 7, 0, 100, 0, 0, 0, 0, 0, 444206, 0, 0, 'Razorfen Defender - Defensive Stance, at evade'),
(444203, 4442, 0, 4, 0, 100, 0, 0, 0, 0, 0, 444203, 0, 0, 'Razorfen Defender - the zone pulled as it aggroes'),
(444205, 4442, 0, 0, 0, 100, 137, 1000, 1000, 6000, 9000, 444205, 0, 0, 'Razorfen Defender - Improved Blocking: 1 s from the aggro, then 6-9 s, counted per update (rfk-rows D2)');
UPDATE `creature_ai_events` SET `event_type` = 0, `event_flags` = 141, `event_param1` = 6600, `event_param2` = 6600, `event_param3` = 8100, `event_param4` = 8100 WHERE `id` = 444202;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (444201, 444203, 444205, 444206);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(444201, 0, 0, 15, 7164, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorfen Defender - Defensive Stance (interrupt previous, not triggered: rfk-rows D1)'),
(444206, 0, 0, 15, 7164, 1, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorfen Defender - Defensive Stance (interrupt previous, not triggered: rfk-rows D1)'),
(444203, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorfen Defender - SetInCombatWithZone'),
(444205, 0, 0, 15, 3248, 1, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razorfen Defender - Improved Blocking (interrupt previous, not triggered: rfk-rows D1)');
UPDATE `creature_ai_scripts` SET `datalong2` = 4 WHERE `id` = 444202 AND `command` = 15 AND `datalong` = 11972;
-- The keeper's death rule: the steps added to a rule the migration does not own, each found by id, command, comments
-- (the earlier rows' A8 steps among them).
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 37 AND `comments` = 'Death''s Head Ward Keeper - one more dead, slot 2 (A8)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 11 AND `comments` = 'Death''s Head Ward Keeper - the second opens Agathelos''s ward (A8)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 25 AND `comments` = 'Agathelos the Raging - running, the ward open (A8)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 20 AND `comments` = 'Agathelos the Raging - off along his path, the ward open (A8)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 37 AND `comments` = 'Death''s Head Ward Keeper - a death with no keeper counted: the C++ count wraps, slot 4 = 1 (rfk-rows D5)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 37 AND `comments` = 'Death''s Head Ward Keeper - one keeper fewer, slot 2 (rfk-rows D5)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 87 AND `comments` = 'Agathelos''s ward - the last keeper: an activated ward reset (DoUseDoorOrButton; rfk-rows D5)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 11 AND `comments` = 'Agathelos''s ward - the last keeper: a ready shut ward opened (DoUseDoorOrButton; rfk-rows D5)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 12 AND `comments` = 'Agathelos''s ward - the last keeper: a ready open ward shut (DoUseDoorOrButton; rfk-rows D5)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 37 AND `comments` = 'Agathelos''s ward - the last keeper: slot 3 = 3, saved (m_auiEncounter[0]; rfk-rows D5, D6)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 25 AND `comments` = 'Agathelos the Raging - the last keeper: runs (SetWalk(false); rfk-rows D5, D7)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462501 AND `command` = 20 AND `comments` = 'Agathelos the Raging - the last keeper: his path, repeated (MoveWaypoint(); rfk-rows D5, D7)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(462501, 0, 1, 37, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047139, 'Death''s Head Ward Keeper - a death with no keeper counted: the C++ count wraps, slot 4 = 1 (rfk-rows D5)'),
(462501, 0, 2, 37, 2, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047101, 'Death''s Head Ward Keeper - one keeper fewer, slot 2 (rfk-rows D5)'),
(462501, 0, 3, 87, 0, 0, 0, 0, 35698, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047140, 'Agathelos''s ward - the last keeper: an activated ward reset (DoUseDoorOrButton; rfk-rows D5)'),
(462501, 0, 4, 11, 35698, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047140, 'Agathelos''s ward - the last keeper: a ready shut ward opened (DoUseDoorOrButton; rfk-rows D5)'),
(462501, 0, 5, 12, 35698, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047140, 'Agathelos''s ward - the last keeper: a ready open ward shut (DoUseDoorOrButton; rfk-rows D5)'),
(462501, 0, 6, 37, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047140, 'Agathelos''s ward - the last keeper: slot 3 = 3, saved (m_auiEncounter[0]; rfk-rows D5, D6)'),
(462501, 0, 7, 25, 1, 0, 0, 0, 87486, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047140, 'Agathelos the Raging - the last keeper: runs (SetWalk(false); rfk-rows D5, D7)'),
(462501, 0, 8, 20, 2, 1, 0, 0, 87486, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, @rfk_c10047140, 'Agathelos the Raging - the last keeper: his path, repeated (MoveWaypoint(); rfk-rows D5, D7)');

-- The ward's keepers counted as created and killed, the ward used as DoUseDoorOrButton, Agathelos's start (D5-D7)
DELETE FROM `generic_scripts` WHERE `id` = 4700101;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4700101, 0, 0, 37, 2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Death''s Head Ward Keeper - created: one more keeper, slot 2 (OnCreatureCreate; rfk-rows D5)');
DELETE FROM `instance_data_slot` WHERE `map` = 47 AND `slot` IN (2, 3, 4);
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(47, 2, 4, 'keepers created minus killed (m_uiWardKeepersRemaining, not saved)'),
(47, 3, 0, 'Agathelos''s ward: 3 = opened by the last keeper (m_auiEncounter[0], saved)'),
(47, 4, 4, '1 = a keeper died with none counted: the C++ uint8 count wrapped below 0, the ward stays');
DELETE FROM `instance_hook_script` WHERE `map` = 47 AND `event` = 0 AND `entry` = 4625 AND `script_id` = 4700101;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(47, 0, 4625, 4700101, 0, 'Death''s Head Ward Keeper - created: counted, as OnCreatureCreate (rfk-rows D5)');
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 35698 AND `ord` = 0;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(35698, 0, @rfk_c10047104, 0, 0, 0, 0, 0, 'Agathelos''s ward: open where the last keeper opened it (slot 3 = 3; rfk-rows D6)');

-- The earlier rows' 47001 (the old ward condition): deleted only while no row names it
DELETE FROM `conditions` WHERE `condition_entry` = 47001
  AND 47001 NOT IN (@rfk_c10047101, @rfk_c10047102, @rfk_c10047103, @rfk_c10047104, @rfk_c10047139, @rfk_c10047140)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_generic_script` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_teleport` WHERE `required_condition` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_events` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `creature_movement_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `creature_spells_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `custom_merchant` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `disenchant_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `event_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `gameobject_spawn_state` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_use_generic_script` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `generic_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `gossip_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `instance_hook_script` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `mail_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `map_player_script` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `quest_end_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `quest_start_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `RequiredCondition` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `reference_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `spell_script_target` WHERE `conditionId` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `spell_scripts` WHERE `condition_id` = 47001 OR (`command` = 32 AND `datalong` = 47001) OR (`command` IN (61, 63, 69) AND 47001 IN (`dataint`, `dataint3`)) OR (`command` IN (68, 151) AND `dataint` = 47001) OR (`command` = 64 AND `datalong2` = 47001))
  AND NOT EXISTS (SELECT 1 FROM `spell_target_condition` WHERE `condition_id` = 47001)
  AND NOT EXISTS (SELECT 1 FROM `spell_target_mod` WHERE `zero_condition` = 47001)
  AND NOT EXISTS (SELECT 1 FROM (SELECT * FROM `conditions`) c WHERE (c.`type` < 0 AND 47001 IN (c.`value1`, c.`value2`, c.`value3`, c.`value4`)) OR (c.`type` IN (47, 50) AND c.`value2` = 47001) OR (c.`type` = 80 AND c.`value1` = 47001));
