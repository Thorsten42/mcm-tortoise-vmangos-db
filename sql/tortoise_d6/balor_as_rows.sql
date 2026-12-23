-- Balor (map 0, zone 5561): the explosives of mod-zone-balor as rows -- quest 41698 "Explosives Make My Heart Go BOOM!",
-- the Unremarkable Barrel 2020178 (the forge), Crate 2020179 (the watchtower) and Box 2020180 (the outer wall). From
-- fork/1181dev ddd51c7c8.
--
-- No gate. The module is the switch, read once as the world starts (mod_zone_balor_loader.cpp:15, mod-zone-balor.Enable).
-- Loaded, its global hook gives the three objects an AI whose use returns true for every player (balor.cpp:124-136), and the
-- core asks the AI before anything else (GameObject.cpp:1549), so the menus below are never built. Not loaded, the objects are
-- plain quest givers and their data3 names the menu (GameObject.cpp:1621-1631).
--
-- The C++ (balor.cpp:59-176): a player whose quest 41698 is incomplete and whose objective for this object is below its count
-- gets the text 4169801 "<This seems to be a fitting place for Rufus' explosives.>" and one talk option "<Place the
-- explosives.>". The pick closes the gossip and credits 60075 / 60076 / 60077. Every other click shows nothing.
-- As rows: menus 4169810 / 4169811 / 4169812 (data3 of the three objects), each the text 4169801 and the option, both under
-- condition 4169830 (quest 41698 incomplete). The option closes (action_menu_id -1) and starts gossip script 4169820 /
-- 4169821 / 4169822, a KILL_CREDIT 8 of the object's credit for the player alone. Known differences from the C++ are in the
-- README.
--
-- Ids: 4169801-4169830 of the free block 4169800-4169899 (broadcast_text 4169801-4169802, npc_text 4169801, conditions
-- 4169830, gossip_menu and gossip_menu_option 4169810-4169812, gossip_scripts 4169820-4169822).
-- Load: run into the world database, then restart the world server (every table here is read at start). Each id is deleted
-- before it is inserted and data3 is set only where it holds the old number or ours, so it is safe to run twice.
-- balor_restore.sql puts back what it changes.

DELETE FROM `broadcast_text` WHERE `entry` IN (4169801, 4169802);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(4169801, '<This seems to be a fitting place for Rufus'' explosives.>', '<This seems to be a fitting place for Rufus'' explosives.>', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4169802, '<Place the explosives.>', '<Place the explosives.>', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `npc_text` WHERE `ID` = 4169801;
INSERT INTO `npc_text`
(`ID`, `BroadcastTextID0`, `Probability0`, `BroadcastTextID1`, `Probability1`, `BroadcastTextID2`, `Probability2`, `BroadcastTextID3`, `Probability3`, `BroadcastTextID4`, `Probability4`, `BroadcastTextID5`, `Probability5`, `BroadcastTextID6`, `Probability6`, `BroadcastTextID7`, `Probability7`)
VALUES
(4169801, 4169801, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `conditions` WHERE `condition_entry` = 4169830;
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(4169830, 9, 41698, 1, 0, 0, 0);

DELETE FROM `gossip_scripts` WHERE `id` IN (4169820, 4169821, 4169822);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4169820, 0, 0, 8, 60075, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Unremarkable Barrel - Place the explosives: kill credit 60075 for the player, quest 41698 (explosive placed at the forge)'),
(4169821, 0, 0, 8, 60076, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Unremarkable Crate - Place the explosives: kill credit 60076 for the player, quest 41698 (explosive placed at the watchtower)'),
(4169822, 0, 0, 8, 60077, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Unremarkable Box - Place the explosives: kill credit 60077 for the player, quest 41698 (explosive placed at the outer wall)');

DELETE FROM `gossip_menu` WHERE `entry` IN (4169810, 4169811, 4169812);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(4169810, 4169801, 0, 4169830),
(4169811, 4169801, 0, 4169830),
(4169812, 4169801, 0, 4169830);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (4169810, 4169811, 4169812);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(4169810, 0, 7, '<Place the explosives.>', 4169802, 1, 1, -1, 0, 4169820, 0, 0, '', 0, 4169830),
(4169811, 0, 7, '<Place the explosives.>', 4169802, 1, 1, -1, 0, 4169821, 0, 0, '', 0, 4169830),
(4169812, 0, 7, '<Place the explosives.>', 4169802, 1, 1, -1, 0, 4169822, 0, 0, '', 0, 4169830);

UPDATE `gameobject_template` SET `data3` = 4169810 WHERE `entry` = 2020178 AND `type` = 2 AND `data3` IN (41954, 4169810);
UPDATE `gameobject_template` SET `data3` = 4169811 WHERE `entry` = 2020179 AND `type` = 2 AND `data3` IN (41875, 4169811);
UPDATE `gameobject_template` SET `data3` = 4169812 WHERE `entry` = 2020180 AND `type` = 2 AND `data3` IN (41876, 4169812);
