-- Puts back what shadowfang_keep_as_rows.sql replaced, as d6_world had it when the migration
-- was written (scripts/tier2/shadowfang_keep.py). The rows the migration added are removed.
-- On a lab world (t1_*) only: the conditions' guard reads tier 2's own tables, which d6_world and tw_world have not (error 1146 there).

DELETE FROM `creature_ai_events` WHERE `id` IN (444408, 1000001);
DELETE FROM `creature_ai_scripts` WHERE `id` IN (444408, 1000001);
DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 11 AND `comments` = 'Sorcerer Ashcrombe - open the Courtyard Door (A32)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 11 AND `comments` = 'Deathstalker Adamant - open the Courtyard Door (A32)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 11 AND `comments` = 'Wolf Master Nandos - open Arugal''s Door (A32)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 37 AND `comments` = 'Arugal''s Voidwalker - one more dead, slot 7 (A32)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 11 AND `comments` = 'Arugal''s Voidwalker - the fourth opens the Sorcerer''s Door (A32)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 87 AND `comments` = 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 11 AND `comments` = 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 385012 AND `command` = 12 AND `comments` = 'Courtyard Door - Ashcrombe frees the prisoners (1 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 87 AND `comments` = 'Courtyard Door - Adamant frees the prisoners (1 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 11 AND `comments` = 'Courtyard Door - Adamant frees the prisoners (1 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_movement_scripts` WHERE `id` = 384911 AND `command` = 12 AND `comments` = 'Courtyard Door - Adamant frees the prisoners (1 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 87 AND `comments` = 'Arugal''s Door - Nandos dead (4 = 3): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 11 AND `comments` = 'Arugal''s Door - Nandos dead (4 = 3): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 392705 AND `command` = 12 AND `comments` = 'Arugal''s Door - Nandos dead (4 = 3): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 37 AND `comments` = 'Arugal''s Voidwalker - one more dead, slot 7 (m_uiVoidWalkerKillCount; sfk-rows D2)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 87 AND `comments` = 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): an activated door reset (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 11 AND `comments` = 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): a ready shut door opened (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 12 AND `comments` = 'Sorcerer''s Door - the fourth voidwalker dead (7 = 4): a ready open door shut (DoUseDoorOrButton; sfk-rows D4)';
DELETE FROM `creature_ai_scripts` WHERE `id` = 462704 AND `command` = 37 AND `comments` = 'Arugal''s Voidwalker - the fourth dead: the count back to 0 (sfk-rows D2)';
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 20835 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 33785 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 33241 AND `ord` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 33 AND `slot` = 7;
-- The conditions go only once nothing names them: a migration that writes them too is then not applied either.
