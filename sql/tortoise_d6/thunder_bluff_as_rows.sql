-- Thunder Bluff (map 1, zone 1638): the scripts of mod-zone-thunder-bluff as rows -- Cairne Bloodhoof 3057 (his combat
-- spells, the hoofprint of quest 925 "Cairne's Hoofprint") and Saern Priderunner 8664 (his dialog by quest 3581
-- "Plainsrunning"). From fork/1181dev 0005e6066.
--
-- The C++ keeps its script names (npc_cairne_bloodhoof, npc_saern_priderunner): mod-zone-thunder-bluff is the switch, read
-- once as the world starts (mod_zone_thunder_bluff_loader.cpp:15). Loaded, the script's AI comes first
-- (CreatureAISelector.cpp:45) and its UpdateAI never runs a spell list, and both gossip hooks answer the hello and the select
-- themselves (NPCHandler.cpp:401, :446, QuestHandler.cpp:109), so the spell list, the menus, the option and the scripts are
-- never read. The added npc flag 1 (gossip) makes the client send a gossip hello, which reaches the same hook. Not loaded,
-- Cairne is an AggressorAI that runs the spell list and both units answer from their menus.
--
-- The C++ (thunder_bluff.cpp:45-173): Cairne casts Uppercut 22916 at 5 s and every 20 s, Cleave 15284 at 10 s and every 10 s,
-- Mortal Strike 16856 at 15 s and every 15 s at his victim, Charge 22911 at a random attacker other than the top one from 20 s
-- on and then every 15-25 s, and War Stomp 16727 half a second after the Charge hits. His hello: text 7013, his quests, and
-- the hoofprint option while 925 is incomplete. The option: the player casts 23123 (the item 18643) at himself, text 7014.
-- Saern's hello: 3581 complete (rewarded too), text 90151 and his quests. 3581 failed, text 90150. Otherwise nothing.
-- As rows:
--   EventAI on 3057 (ai_name EventAI, spell_list_id 0): events 305701-305704, the four casts as precise in-combat
--   timers that try a failed cast again on the next update; 305705 the Charge's hit, and 305706 a one-shot precise
--   timer 500 ms after it: War Stomp at himself while condition 3057038 holds (he is not casting, stunned, confused,
--   feared, possessed, feigning death or silenced). creature_spells 3057001, 3057020 and 3057021 stay, unused.
--   gossip_menu 3057001 on 3057: text 7013, one option under condition 3057001 (925 incomplete) to menu 3057002 (text 7014) and
--   gossip script 3057001 (the player casts 23123 at himself, triggered).
--   gossip_menu 3057010 on 8664: text 90151 under 3057006 (3581 complete or rewarded), text 90150 under 3057007 (3581 neither
--   current nor rewarded, and he cannot take it: failed).
-- Known differences from the C++ are in the README.
--
-- Ids: 3057001-3057099, free in the line's sql/, modules/ and src/.
--
-- Load: run into the world database, then restart the world server (the templates, the spell lists, the menus and the
-- rule tables are read at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted
-- before it is inserted, so it is safe to run twice. thunder_bluff_restore.sql puts back what it changes.

UPDATE `creature_template` SET `npc_flags` = 3, `gossip_menu_id` = 3057001, `spell_list_id` = 3057001 WHERE `entry` = 3057 AND `script_name` = 'npc_cairne_bloodhoof' AND `npc_flags` IN (2, 3) AND `gossip_menu_id` IN (0, 3057001) AND `spell_list_id` IN (0, 3057001);
UPDATE `creature_template` SET `npc_flags` = 3, `gossip_menu_id` = 3057010 WHERE `entry` = 8664 AND `script_name` = 'npc_saern_priderunner' AND `npc_flags` IN (2, 3) AND `gossip_menu_id` IN (0, 3057010);

DELETE FROM `conditions` WHERE `condition_entry` IN (3057001, 3057002, 3057003, 3057004, 3057005, 3057006, 3057007);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(3057001, 9, 925, 1, 0, 0, 0),
(3057002, 9, 3581, 2, 0, 0, 0),
(3057003, 22, 3581, 0, 0, 0, 0),
(3057004, 19, 3581, 0, 0, 0, 1),
(3057005, 8, 3581, 0, 0, 0, 0),
(3057006, -2, 3057002, 3057005, 0, 0, 0),
(3057007, -1, 3057003, 3057004, 0, 0, 0);

DELETE FROM `creature_spells` WHERE `entry` = 3057001;
INSERT INTO `creature_spells`
(`entry`, `name`, `spellId_1`, `probability_1`, `castTarget_1`, `targetParam1_1`, `targetParam2_1`, `castFlags_1`, `delayInitialMin_1`, `delayInitialMax_1`, `delayRepeatMin_1`, `delayRepeatMax_1`, `scriptId_1`, `spellId_2`, `probability_2`, `castTarget_2`, `targetParam1_2`, `targetParam2_2`, `castFlags_2`, `delayInitialMin_2`, `delayInitialMax_2`, `delayRepeatMin_2`, `delayRepeatMax_2`, `scriptId_2`, `spellId_3`, `probability_3`, `castTarget_3`, `targetParam1_3`, `targetParam2_3`, `castFlags_3`, `delayInitialMin_3`, `delayInitialMax_3`, `delayRepeatMin_3`, `delayRepeatMax_3`, `scriptId_3`, `spellId_4`, `probability_4`, `castTarget_4`, `targetParam1_4`, `targetParam2_4`, `castFlags_4`, `delayInitialMin_4`, `delayInitialMax_4`, `delayRepeatMin_4`, `delayRepeatMax_4`, `scriptId_4`)
VALUES
(3057001, 'Cairne Bloodhoof', 22911, 100, 5, 0, 0, 0, 20, 20, 15, 25, 3057020, 22916, 100, 1, 0, 0, 0, 5, 5, 20, 20, 0, 15284, 100, 1, 0, 0, 0, 10, 10, 10, 10, 0, 16856, 100, 1, 0, 0, 0, 15, 15, 15, 15, 0);

DELETE FROM `creature_spells_scripts` WHERE `id` = 3057020;
INSERT INTO `creature_spells_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3057020, 0, 0, 113, 3057021, 1000, 1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 1 at 1000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 1, 113, 3057021, 2000, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 2 at 2000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 2, 113, 3057021, 3000, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 3 at 3000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 3, 113, 3057021, 4000, 4000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 4 at 4000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 4, 113, 3057021, 5000, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 5 at 5000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 5, 113, 3057021, 6000, 6000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 6 at 6000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 6, 113, 3057021, 7000, 7000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 7 at 7000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 7, 113, 3057021, 8000, 8000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 8 at 8000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 8, 113, 3057021, 9000, 9000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 9 at 9000 ms (thunder_bluff.cpp:62-66, :108-117)'),
(3057020, 0, 9, 113, 3057021, 10000, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - the Charge went off: War Stomp try 10 at 10000 ms (thunder_bluff.cpp:62-66, :108-117)');

DELETE FROM `generic_scripts` WHERE `id` = 3057021;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3057021, 0, 0, 15, 16727, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 119, 'Cairne Bloodhoof - War Stomp 16727 at himself while in combat (thunder_bluff.cpp:112)');

DELETE FROM `gossip_scripts` WHERE `id` = 3057001;
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3057001, 0, 0, 15, 23123, 2, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the player - Cairne''s Hoofprint 23123 at himself, triggered (thunder_bluff.cpp:153)');

DELETE FROM `gossip_menu` WHERE `entry` IN (3057001, 3057002, 3057010);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(3057001, 7013, 0, 0),
(3057002, 7014, 0, 0),
(3057010, 90151, 0, 3057006),
(3057010, 90150, 0, 3057007);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 3057001;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(3057001, 0, 0, 'I know this is rather silly but a young ward who is a bit shy would like your hoofprint.', 0, 1, 1, 3057002, 0, 3057001, 0, 0, '', 0, 3057001);

DELETE FROM `conditions` WHERE `condition_entry` IN (3057030, 3057031, 3057032, 3057033, 3057034, 3057035, 3057036, 3057037, 3057038);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(3057030, 104, 0, 0, 0, 0, 2),
(3057031, 77, 12, 0, 0, 0, 2),
(3057032, 77, 5, 0, 0, 0, 2),
(3057033, 77, 7, 0, 0, 0, 2),
(3057034, 77, 2, 0, 0, 0, 2),
(3057035, 77, 66, 0, 0, 0, 2),
(3057036, 77, 27, 0, 0, 0, 2),
(3057037, -2, 3057030, 3057031, 3057032, 3057033, 0),
(3057038, -2, 3057034, 3057035, 3057036, 3057037, 1);

DELETE FROM `creature_ai_scripts` WHERE `id` IN (305701, 305702, 305703, 305704, 305706);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(305701, 0, 0, 15, 15284, 4, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - Cleave 15284 at his victim, the step fails while it cannot cast (thunder_bluff.cpp:75)'),
(305702, 0, 0, 15, 16856, 4, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - Mortal Strike 16856 at his victim, the step fails while it cannot cast (thunder_bluff.cpp:83)'),
(305703, 0, 0, 15, 22916, 4, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - Uppercut 22916 at his victim, the step fails while it cannot cast (thunder_bluff.cpp:91)'),
(305704, 0, 0, 15, 22911, 4, 0, 0, 0, 0, 5, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - Charge 22911 at a random attacker but the top one, the step fails while none or no cast (thunder_bluff.cpp:99-101)'),
(305706, 0, 0, 15, 16727, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - War Stomp 16727 at himself (thunder_bluff.cpp:112)');

DELETE FROM `creature_ai_events` WHERE `id` IN (305701, 305702, 305703, 305704, 305705, 305706);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(305701, 3057, 0, 0, 0, 100, 137, 10000, 10000, 10000, 10000, 305701, 0, 0, 'Cairne Bloodhoof - Cleave at 10 s, then every 10 s, each due try again on the next update until it casts'),
(305702, 3057, 0, 0, 0, 100, 137, 15000, 15000, 15000, 15000, 305702, 0, 0, 'Cairne Bloodhoof - Mortal Strike at 15 s, then every 15 s, each due try again on the next update until it casts'),
(305703, 3057, 0, 0, 0, 100, 137, 5000, 5000, 20000, 20000, 305703, 0, 0, 'Cairne Bloodhoof - Uppercut at 5 s, then every 20 s, each due try again on the next update until it casts'),
(305704, 3057, 0, 0, 0, 100, 137, 20000, 20000, 15000, 25000, 305704, 0, 0, 'Cairne Bloodhoof - Charge from 20 s, then every 15-25 s, each due try again on the next update until it casts'),
(305705, 3057, 0, 36, 0, 100, 1, 22911, 0, 0, 0, 0, 0, 0, 'Cairne Bloodhoof - his Charge 22911 hit (thunder_bluff.cpp:62-66), the War Stomp timer follows it'),
(305706, 3057, 3057038, 0, 0, 100, 128, 500, 500, 305705, 0, 305706, 0, 0, 'Cairne Bloodhoof - War Stomp 500 ms after the Charge hit, then on every update until he is free to cast it');

UPDATE `creature_template` SET `ai_name` = 'EventAI', `spell_list_id` = 0 WHERE `entry` = 3057 AND `script_name` = 'npc_cairne_bloodhoof' AND `ai_name` IN ('', 'EventAI') AND `spell_list_id` IN (0, 3057001);
