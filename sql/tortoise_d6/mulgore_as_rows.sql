-- Mulgore (map 1): the two scripts of mod-zone-mulgore as rows -- the Plains Vision's walk and Skorn Whitecloud's story.
-- Built from fork/1181dev bfc12d0a1: the path copies script_waypoint 2983, the texts are npc_text 522 and 523.
--
-- The C++ keeps its script names (npc_plains_vision, npc_skorn_whitecloud): mod-zone-mulgore is the switch. Loaded, a script found
-- by name comes first (CreatureAISelector.cpp:45) and Skorn's gossip hook is asked before the menu rows (NPCHandler.cpp:401-404),
-- so none of these rows is read. Not loaded, the names find no script: the vision runs its ai_name, Skorn his gossip_menu_id.
-- Nothing here touches script_name or script_waypoint, which the C++ reads.
--
-- The Plains Vision (2983, summoned by the Water of the Seers): ai_name EventAI, one SPAWNED rule 298301 -> script 298301:
-- START_WAYPOINTS from the entry's path, start point 0, after 2.5 s (the escort's first wait), no repeat.
-- creature_movement_template 2983: the 19 points of script_waypoint 2983 in order as points 1-19 (waypoint paths count from 1),
-- a wait of 10 s at the first and 5 s at the last, orientation 100 (none). Its last point runs movement script 298301:
-- DESPAWN_CREATURE, 5 s after it arrives (the wait ends then, the C++ removes it at the same moment).
-- It walks: a waypoint move walks unless the creature is set to run.
--
-- Skorn Whitecloud (3052): gossip_menu_id 305201, a new menu with the greeting text 522, and one option, "Tell me a story, Skorn.",
-- shown while quest 770 is not rewarded (condition 305201: QUESTREWARDED 770, reversed), that opens menu 305202 with the story text 523.
-- Not 523 as a menu id: that menu is a warrior trainer's. Greeting and quest menu are as before (the quest menu comes with the
-- default menu).
--
-- Ids: events, scripts and movement scripts 298301, menus 305201 and 305202, condition 305201: free in the line's sql/, modules/ and src/.
-- Load: run into the world database, then restart the world server (the template, the menus and the rule tables are read at
-- start). Each id is deleted before it is inserted, so it is safe to run twice. mulgore_restore.sql puts back what it adds.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2983;
UPDATE `creature_template` SET `gossip_menu_id` = 305201 WHERE `entry` = 3052;

DELETE FROM `conditions` WHERE `condition_entry` = 305201;
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(305201, 8, 770, 0, 0, 0, 1);

DELETE FROM `gossip_menu` WHERE `entry` IN (305201, 305202);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(305201, 522, 0, 0),
(305202, 523, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (305201, 305202);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(305201, 0, 0, 'Tell me a story, Skorn.', 2469, 1, 1, 305202, 0, 0, 0, 0, '', 0, 305201);

DELETE FROM `creature_ai_events` WHERE `id` = 298301;
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(298301, 2983, 0, 11, 0, 100, 0, 0, 0, 0, 0, 298301, 0, 0, 'The Plains Vision - spawned: walks the path to Seer Wiserunner');

DELETE FROM `creature_ai_scripts` WHERE `id` = 298301;
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(298301, 0, 0, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Plains Vision - starts its path in 2.5 s, no repeat');

DELETE FROM `creature_movement_scripts` WHERE `id` = 298301;
INSERT INTO `creature_movement_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(298301, 0, 0, 18, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Plains Vision - gone 5 s after it reaches Seer Wiserunner');

DELETE FROM `creature_movement_template` WHERE `entry` = 2983;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(2983, 1, -2237.22, -402.207, -9.42413, 100, 10000, 0, 0),
(2983, 2, -2177.19, -454.185, -5.91219, 100, 0, 0, 0),
(2983, 3, -2122.69, -446.433, -9.26146, 100, 0, 0, 0),
(2983, 4, -2102.45, -423.9, -5.37892, 100, 0, 0, 0),
(2983, 5, -2052.26, -354.836, -5.33621, 100, 0, 0, 0),
(2983, 6, -2030.62, -315.119, -9.38673, 100, 0, 0, 0),
(2983, 7, -2002.57, -247.985, -10.8341, 100, 0, 0, 0),
(2983, 8, -1946.97, -155.28, -11.3127, 100, 0, 0, 0),
(2983, 9, -1894.82, -90.1517, -11.3003, 100, 0, 0, 0),
(2983, 10, -1828.63, -30.0814, -11.9404, 100, 0, 0, 0),
(2983, 11, -1796.66, 26.3394, -3.18109, 100, 0, 0, 0),
(2983, 12, -1742.18, 113.846, -3.63277, 100, 0, 0, 0),
(2983, 13, -1641.27, 185.452, 1.49467, 100, 0, 0, 0),
(2983, 14, -1565.87, 246.907, 5.7669, 100, 0, 0, 0),
(2983, 15, -1550.53, 270.841, 16.5373, 100, 0, 0, 0),
(2983, 16, -1536.88, 315.944, 49.0035, 100, 0, 0, 0),
(2983, 17, -1528.78, 327.115, 59.4182, 100, 0, 0, 0),
(2983, 18, -1520.91, 337.194, 63.8113, 100, 0, 0, 0),
(2983, 19, -1516.17, 350.146, 62.5674, 100, 5000, 0, 298301);
