-- Puts back what mulgore_as_rows.sql added: the two template values and every row of its ids.
-- Safe to run twice. Restart the world server after it.

UPDATE `creature_template` SET `ai_name` = '' WHERE `entry` = 2983 AND `ai_name` = 'EventAI';
UPDATE `creature_template` SET `gossip_menu_id` = 0 WHERE `entry` = 3052 AND `gossip_menu_id` = 305201;
DELETE FROM `conditions` WHERE `condition_entry` = 305201;
DELETE FROM `gossip_menu` WHERE `entry` IN (305201, 305202);
DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (305201, 305202);
DELETE FROM `creature_ai_events` WHERE `id` = 298301;
DELETE FROM `creature_ai_scripts` WHERE `id` = 298301;
DELETE FROM `creature_movement_scripts` WHERE `id` = 298301;
DELETE FROM `creature_movement_template` WHERE `entry` = 2983;
