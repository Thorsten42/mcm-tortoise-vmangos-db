-- Puts back what balor_as_rows.sql changed: data3 of 2020178 / 2020179 / 2020180 back to 41954 / 41875 / 41876 (each only
-- where it still holds the menu the rows set), and every row of ids 4169801-4169830 the rows wrote (the line has none of its
-- own). Safe to run twice. Restart the world server after it.

UPDATE `gameobject_template` SET `data3` = 41954 WHERE `entry` = 2020178 AND `data3` = 4169810;
UPDATE `gameobject_template` SET `data3` = 41875 WHERE `entry` = 2020179 AND `data3` = 4169811;
UPDATE `gameobject_template` SET `data3` = 41876 WHERE `entry` = 2020180 AND `data3` = 4169812;
DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (4169810, 4169811, 4169812) AND `id` = 0 AND `action_script_id` IN (4169820, 4169821, 4169822);
DELETE FROM `gossip_menu` WHERE `entry` IN (4169810, 4169811, 4169812) AND `text_id` = 4169801;
DELETE FROM `gossip_scripts` WHERE `id` IN (4169820, 4169821, 4169822) AND `command` = 8;
DELETE FROM `conditions` WHERE `condition_entry` = 4169830 AND `type` = 9 AND `value1` = 41698;
DELETE FROM `npc_text` WHERE `ID` = 4169801 AND `BroadcastTextID0` = 4169801;
DELETE FROM `broadcast_text` WHERE `entry` IN (4169801, 4169802);
