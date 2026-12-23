-- Shadowfang Keep (map 33), instance_shadowfang_keep: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/shadowfang_keep.py from d6_world; shadowfang_keep_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-shadowfang-keep is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-shadowfang-keep`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Map 33 keeps instance_shadowfang_keep: with mod-shadowfang-keep unloaded the map gets the generic
-- store (AC7), and the rows that set the C++ types 1-6 write it under the same numbers.
-- Needs the core of trt/module-structure with gameobject_spawn_state (AC3) and its SQL applied.


-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(532003, 34, 3, 3, 0, 0, 0),
(33003, 34, 4, 3, 0, 0, 0),
(33004, 34, 5, 3, 0, 0, 0),
(329125, 34, 7, 4, 0, 0, 0);

DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 11 AND `comments` = 'Sorcerer Ashcrombe - open the Courtyard Door (A32)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 11 AND `comments` = 'Deathstalker Adamant - open the Courtyard Door (A32)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 11 AND `comments` = 'Wolf Master Nandos - open Arugal''s Door (A32)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 37 AND `comments` = 'Arugal''s Voidwalker - one more dead, slot 7 (A32)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 11 AND `comments` = 'Arugal''s Voidwalker - the fourth opens the Sorcerer''s Door (A32)';
DELETE FROM `creature_ai_events` WHERE `id` IN (444408, 1000001);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1000001, 10000, 33004, 11, 0, 100, 1, 1, 0, 0, 0, 1000001, 0, 0, 'Arugal - hidden once the intro is done'),
(444408, 4444, 33004, 11, 0, 100, 1, 1, 0, 0, 0, 444408, 0, 0, 'Deathstalker Vincent - lies dead once the intro is done');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (444408, 1000001);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1000001, 0, 0, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Arugal - hidden: the intro is done (SetVisibility(VISIBILITY_OFF); sfk-rows D5)'),
(444408, 0, 0, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Deathstalker Vincent - dead');

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 87 AND `comments` = 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(385012, 5, 1, 87, 0, 0, 0, 0, 20835, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 11 AND `comments` = 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(385012, 5, 2, 11, 0, 0, 0, 0, 20835, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 12 AND `comments` = 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(385012, 5, 3, 12, 0, 0, 0, 0, 20835, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 87 AND `comments` = 'Courtyard Door - Adamant frees the prisoners (1 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(384911, 6, 1, 87, 0, 0, 0, 0, 20835, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Courtyard Door - Adamant frees the prisoners (1 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 11 AND `comments` = 'Courtyard Door - Adamant frees the prisoners (1 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(384911, 6, 2, 11, 0, 0, 0, 0, 20835, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Courtyard Door - Adamant frees the prisoners (1 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 12 AND `comments` = 'Courtyard Door - Adamant frees the prisoners (1 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(384911, 6, 3, 12, 0, 0, 0, 0, 20835, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Courtyard Door - Adamant frees the prisoners (1 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 87 AND `comments` = 'Arugal''s Door - Nandos dead (4 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(392705, 0, 1, 87, 0, 0, 0, 0, 33241, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Arugal''s Door - Nandos dead (4 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 11 AND `comments` = 'Arugal''s Door - Nandos dead (4 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(392705, 0, 2, 11, 0, 0, 0, 0, 33241, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Arugal''s Door - Nandos dead (4 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 12 AND `comments` = 'Arugal''s Door - Nandos dead (4 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(392705, 0, 3, 12, 0, 0, 0, 0, 33241, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Arugal''s Door - Nandos dead (4 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 37 AND `comments` = 'Arugal''s Voidwalker - one more dead, slot 7 (m_uiVoidWalkerKillCount; sfk-rows D2)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(462704, 0, 1, 37, 7, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Arugal''s Voidwalker - one more dead, slot 7 (m_uiVoidWalkerKillCount; sfk-rows D2)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 87 AND `comments` = 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(462704, 0, 2, 87, 0, 0, 0, 0, 33785, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329125, 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): an activated door reset (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 11 AND `comments` = 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(462704, 0, 3, 11, 0, 0, 0, 0, 33785, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329125, 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 12 AND `comments` = 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(462704, 0, 4, 12, 0, 0, 0, 0, 33785, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 329125, 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 37 AND `comments` = 'Arugal''s Voidwalker - the fourth dead: the count back to 0 (sfk-rows D2)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(462704, 0, 5, 37, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 329125, 'Arugal''s Voidwalker - the fourth dead: the count back to 0 (sfk-rows D2)');

-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 20835 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 33785 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 33241 AND `ord` = 0;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(20835, 0, 532001, 0, 0, 0, 0, 0, 'Courtyard Door: open once the prisoners are freed (1 = 3)'),
(33785, 0, 532003, 0, 0, 0, 0, 0, 'Sorcerer''s Door: open once Fenrus is dead (3 = 3)'),
(33241, 0, 33003, 0, 0, 0, 0, 0, 'Arugal''s Door: open once Nandos is dead (4 = 3)');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 7;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(33, 1, 16, 'the prisoners freed (3)'),
(33, 2, 16, 'Rethilgore (3 dead)'),
(33, 3, 16, 'Fenrus the Devourer (3 dead)'),
(33, 4, 16, 'Wolf Master Nandos (3 dead)'),
(33, 5, 16, 'Arugal''s intro (3 done)'),
(33, 6, 20, 'Arugal''s voidwalkers (3 one dead; 0 after a load)'),
(33, 7, 4, 'Arugal''s voidwalkers dead, counted to 4 (0 after a load)');

