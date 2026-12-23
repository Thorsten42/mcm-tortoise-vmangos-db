-- Alah'Thalas (map 1): the scripts of mod-zone-alahthalas as rows -- the Bowl of Sacred Water 2010815 (quest 40382) and
-- the Corrupted Felstone 2010883 (quest 40377). From fork/1181dev 5322affa8, the module as fixed at b2a566b74.
--
-- The C++ keeps its script names (go_sacred_water, go_felstone, npc_dralox_felstar, npc_triggerQuest40377):
-- mod-zone-alahthalas is the switch, read once as the world starts (mod_zone_alahthalas_loader.cpp:15). Loaded, the
-- objects' gossip hellos return true (GameObject.cpp:1648), so the menus of the rows are never built, and a script found by
-- name comes first (CreatureAISelector.cpp:45), so Dra'lox's EventAI rows are never read. Both gossip scripts stop on
-- 230121 (the object's script loaded) besides. Not loaded, the rows run. Nothing here touches script_name.
--
-- The C++ (alahthalas.cpp): the bowl's option while 40382 is open and no controller 10 stands within 40 yd of the player.
-- The use: the controller at the bowl (110 s, active), Vestia 60666 (180 s), who walks 5 s on, channels 23017 and speaks at
-- 13, 31 and 46 s and casts 1449 at 100 s, three Furious Ogres 60430 at 15, 30 and 45 s and Tu'whak 60431 (his yell) at
-- 60 s, each on the nearest hostile player within 50 yd, and at 103 s, the player in the map, Vestia within 30 yd kneels
-- and says the last line, and the player and his group get the credit 60318. The Felstone's option while 40377 is open,
-- nothing while the event runs: the trigger 604250 sends two guardians 60426 and 60427 on the starter, then two more, then
-- Dra'lox 60425 (his line on the starter), 600 s a phase, a reset when no living player with the quest is within 100 yd.
-- Below 75 % Dra'lox calls the three helpers 60429 once per event (the first one's line), his death line, the event's end
-- despawns the guardians and Dra'lox, the nearest helper's line, the helpers gone 5 s on.
-- As rows:
--   the objects' data3 opens menu 5500190 and 5500191 under 5500103 and 5500104 (page 100304 as the C++, no npc text row: the core's
--   fallback text), the options start gossip scripts 5500122 and 5500123. 5500122: 230121, close, 5500103, 5500124. 5500124: the summons, Vestia's script 5500125 on her own clock (ms), the
--   bowl's at 15, 30, 45, 60 and 103 s (5500128). 5500123: 230121, the event on stops it with the frame open, close, 5500129 on
--   the trigger.
--   5500129, 5500130, 5500131: one map event 5500195 per phase (600 s, failure condition 5500107 every second, failure script 5500137,
--   success to the next phase), data 0 the phase, the guardians and Dra'lox targets of it. Dra'lox's EventAI 5500180 under
--   5500120 sets data 1 and summons the helpers from the trigger, 5500181 his death line.
-- Known differences from the C++ are in the README.
--
-- Ids: 5500101-5500199 (map event 5500195): free in the line's sql/, modules/ and src/.
-- Load: run into the world database, then restart the world server (the templates, the gossip and the rule tables are
-- read at start). Each id is deleted before it is inserted, so it is safe to run twice. alahthalas_restore.sql puts back
-- what it changes.

DELETE FROM `broadcast_text` WHERE `entry` IN (5500141, 5500142, 5500143, 5500144, 5500145, 5500146, 5500147, 5500148, 5500149, 5500150, 5500151);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(5500141, 'Use Bowl of Sacred Water.', 'Use Bowl of Sacred Water.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500142, 'This is it, keep me safe!', 'This is it, keep me safe!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500143, 'Mother moon, I call upon you to restore this sacred water, our negligence caused this defilement to happen and we humbly beg your forgiveness.', 'Mother moon, I call upon you to restore this sacred water, our negligence caused this defilement to happen and we humbly beg your forgiveness.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500144, 'Bless us with the light of the moon and restore these waters to their former glory so that your love can be shared even to our wayward kin!', 'Bless us with the light of the moon and restore these waters to their former glory so that your love can be shared even to our wayward kin!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500145, 'It is done. Please go back to Feathermoon Stronghold. I shall meet you there.', 'It is done. Please go back to Feathermoon Stronghold. I shall meet you there.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500146, 'Tu''whak smack tiny people! Leave Tu''whak toilet alone!', 'Tu''whak smack tiny people! Leave Tu''whak toilet alone!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(5500147, 'Inspect Felstone.', 'Inspect Felstone.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500148, 'Get away from that Felstone! It is crucial to my plans!', 'Get away from that Felstone! It is crucial to my plans!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500149, 'You do not stand alone friend! Let''s take this creature down!', 'You do not stand alone friend! Let''s take this creature down!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500150, 'We will warn the Sentinels about the Felstone, go now!', 'We will warn the Sentinels about the Felstone, go now!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5500151, 'NO! Thousands of years of planning!', 'NO! Thousands of years of planning!', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `conditions` WHERE `condition_entry` IN (5500101, 5500102, 5500103, 5500104, 5500105, 5500106, 5500107, 5500108, 5500109, 5500110, 5500111, 5500112, 5500113, 5500115, 5500116, 5500117, 5500118, 5500119, 5500120, 5500121);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(5500101, 9, 40382, 1, 0, 0, 0),
(5500102, 20, 10, 40, 0, 0, 1),
(5500103, -1, 5500101, 5500102, 0, 0, 0),
(5500104, 9, 40377, 1, 0, 0, 0),
(5500105, 9, 40377, 0, 0, 0, 0),
(5500106, -1, 5500105, 116, 0, 0, 0),
(5500107, 80, 5500106, 100, 1, 1, 1),
(5500108, 36, 5500195, 0, 0, 0, 0),
(5500109, 47, 5500195, 121, 0, 0, 0),
(5500110, 16, 60425, 0, 0, 0, 3),
(5500111, 47, 5500195, 5500110, 0, 0, 0),
(5500112, 25, 0, 100002, 0, 0, 1),
(5500113, -1, 5500104, 116, 5500112, 0, 0),
(5500115, -1, 5500113, 469181, 0, 0, 0),
(5500116, 35, 5500195, 0, 3, 0, 0),
(5500117, 35, 5500195, 1, 0, 0, 0),
(5500118, 20, 604250, 100, 0, 0, 2),
(5500119, 41, 74, 2, 0, 0, 2),
(5500120, -1, 5500119, 5500116, 5500117, 5500118, 0),
(5500121, 20, 60425, 30, 0, 0, 3);
-- the shared condition other rows migrations write under the same entry: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(469181, 90, 0, 0, 0, 0, 1);

DELETE FROM `gossip_scripts` WHERE `id` IN (5500122, 5500123);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500122, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500122, 0, 1, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500122, 0, 2, 32, 5500103, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500122, 0, 3, 39, 5500124, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500123, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500123, 0, 1, 32, 5500108, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500123, 0, 2, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500123, 0, 3, 39, 5500129, 0, 0, 0, 604250, 100, 8, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, '');

DELETE FROM `generic_scripts` WHERE `id` IN (5500124, 5500125, 5500126, 5500127, 5500128, 5500129, 5500130, 5500131, 5500132, 5500133, 5500134, 5500135, 5500136, 5500137, 5500138, 5500139, 5500140);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500124, 0, 0, 10, 10, 110000, 0, 0, 0, 0, 0, 0, 262146, 0, -1, 10, 0, 0, 0, 0, 0, ''),
(5500124, 0, 1, 10, 60666, 180000, 0, 0, 0, 0, 0, 12, 0, 5500125, -1, 3, -4496.34, 1281.63, 127.91, 4.25, 0, ''),
(5500124, 15000, 0, 10, 60430, 120000, 0, 0, 0, 0, 0, 516, 0, 5500126, -1, 2, -4496.34, 1281.63, 127.91, 4.25, 0, ''),
(5500124, 30000, 0, 10, 60430, 120000, 0, 0, 0, 0, 0, 516, 0, 5500126, -1, 2, -4496.34, 1281.63, 127.91, 4.25, 0, ''),
(5500124, 45000, 0, 10, 60430, 120000, 0, 0, 0, 0, 0, 516, 0, 5500126, -1, 2, -4496.34, 1281.63, 127.91, 4.25, 0, ''),
(5500124, 60000, 0, 10, 60431, 120000, 0, 0, 0, 0, 0, 516, 0, 5500127, -1, 2, -4496.34, 1281.63, 127.91, 4.25, 0, ''),
(5500124, 103000, 0, 39, 5500128, 0, 0, 0, 0, 0, 0, 528, 100, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 5000, 0, 25, 0, 0, 0, 0, 0, 0, 0, 528, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 5000, 1, 3, 0, 0, 0, 3, 0, 0, 0, 528, 0, 0, 0, 0, -4505.66, 1265.37, 127.57, 0, 0, ''),
(5500125, 13000, 0, 15, 23017, 5, 0, 0, 0, 0, 0, 532, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 13000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 528, 5500142, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 31000, 0, 15, 23017, 5, 0, 0, 0, 0, 0, 532, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 31000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 528, 5500143, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 46000, 0, 15, 23017, 5, 0, 0, 0, 0, 0, 532, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 46000, 1, 0, 0, 0, 0, 0, 0, 0, 0, 528, 5500144, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500125, 100000, 0, 15, 1449, 5, 0, 0, 0, 0, 0, 532, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500126, 0, 0, 26, 0, 0, 0, 0, 50, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500127, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500146, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500127, 0, 1, 26, 0, 0, 0, 0, 50, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500128, 0, 0, 32, 5500112, 0, 1, 0, 10, 5, 8, 259, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500128, 0, 1, 1, 16, 0, 0, 0, 60666, 30, 8, 274, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500128, 0, 2, 0, 0, 0, 0, 0, 60666, 30, 8, 274, 5500145, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500128, 0, 3, 8, 60318, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500129, 0, 0, 61, 5500195, 600, 1, 0, 0, 0, 0, 8, 5500109, 5500130, 5500107, 5500137, 0, 0, 0, 0, 0, ''),
(5500129, 0, 1, 65, 5500195, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500129, 0, 2, 10, 60426, 0, 0, 0, 0, 0, 0, 0, 2, 5500132, -1, 5, 3549.72, -1560.13, 169.8, 3.85, 0, ''),
(5500129, 0, 3, 10, 60427, 0, 0, 0, 0, 0, 0, 0, 2, 5500132, -1, 5, 3558.34, -1567.86, 172, 3.37, 0, ''),
(5500130, 0, 0, 61, 5500195, 600, 1, 0, 0, 0, 0, 8, 5500109, 5500131, 5500107, 5500137, 0, 0, 0, 0, 0, ''),
(5500130, 0, 1, 65, 5500195, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500130, 0, 2, 10, 60426, 0, 0, 0, 0, 0, 0, 0, 2, 5500132, -1, 5, 3558.34, -1567.86, 172, 3.37, 0, ''),
(5500130, 0, 3, 10, 60427, 0, 0, 0, 0, 0, 0, 0, 2, 5500132, -1, 5, 3549.72, -1560.13, 169.8, 3.85, 0, ''),
(5500131, 0, 0, 61, 5500195, 600, 1, 0, 0, 0, 0, 8, 5500111, 5500137, 5500107, 5500137, 0, 0, 0, 0, 0, ''),
(5500131, 0, 1, 65, 5500195, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500131, 0, 2, 65, 5500195, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500131, 0, 3, 10, 60425, 9000, 0, 0, 0, 0, 0, 0, 2, 5500133, -1, 6, 3553.8, -1561.09, 170.19, 4.09, 0, ''),
(5500131, 0, 4, 62, 5500195, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 5500121, ''),
(5500132, 0, 0, 63, 5500195, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500139, 0, 0, 0, 0, 0, ''),
(5500132, 0, 1, 26, 0, 0, 0, 0, 5500195, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 5500115, ''),
(5500133, 0, 0, 63, 5500195, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5500139, 0, 0, 0, 0, 0, ''),
(5500133, 0, 1, 39, 5500134, 0, 0, 0, 5500195, 0, 21, 16, 100, 0, 0, 0, 0, 0, 0, 0, 5500113, ''),
(5500134, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469181, ''),
(5500134, 0, 1, 0, 0, 0, 0, 0, 2010883, 150, 11, 16, 5500148, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500135, 0, 0, 63, 5500195, 0, 0, 0, 0, 0, 0, 0, 0, 5500140, 0, 5500140, 0, 0, 0, 0, 0, ''),
(5500135, 0, 1, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500135, 0, 2, 0, 0, 0, 0, 0, 2010883, 150, 11, 16, 5500149, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500136, 0, 0, 63, 5500195, 0, 0, 0, 0, 0, 0, 0, 0, 5500140, 0, 5500140, 0, 0, 0, 0, 0, ''),
(5500136, 0, 1, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500137, 0, 0, 39, 5500138, 0, 0, 0, 2010883, 20, 11, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500138, 0, 0, 0, 0, 0, 0, 0, 60429, 200, 8, 274, 5500150, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500139, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500140, 0, 0, 18, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '');

DELETE FROM `creature_ai_events` WHERE `id` IN (5500180, 5500181);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(5500180, 60425, 5500120, 0, 0, 100, 128, 0, 0, 0, 0, 5500180, 0, 0, 'Dra''lox Felstar - below 75 %, the helpers once per event'),
(5500181, 60425, 0, 6, 0, 100, 0, 0, 0, 0, 0, 5500181, 0, 0, 'Dra''lox Felstar - death line');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (5500180, 5500181);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(5500180, 0, 0, 65, 5500195, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ''),
(5500180, 0, 1, 10, 60429, 120000, 0, 0, 604250, 100, 8, 2, 0, 5500135, -1, 2, 3515.17, -1600.66, 169.37, 2.76, 0, ''),
(5500180, 0, 2, 10, 60429, 120000, 0, 0, 604250, 100, 8, 2, 0, 5500136, -1, 2, 3533.07, -1603.13, 172.1, 1.4, 0, ''),
(5500180, 0, 3, 10, 60429, 120000, 0, 0, 604250, 100, 8, 2, 0, 5500136, -1, 2, 3526.66, -1601.96, 170.83, 1.73, 0, ''),
(5500181, 0, 0, 0, 0, 0, 0, 0, 2010883, 150, 11, 16, 5500151, 0, 0, 0, 0, 0, 0, 0, 0, '');

DELETE FROM `gossip_menu` WHERE `entry` IN (5500190, 5500191);
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(5500190, 100304, 0, 5500103),
(5500191, 100304, 0, 5500104);

DELETE FROM `gossip_menu_option` WHERE `menu_id` IN (5500190, 5500191);
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(5500190, 0, 10, 'Use Bowl of Sacred Water.', 5500141, 1, 1, 0, 0, 5500122, 0, 0, '', 0, 5500103),
(5500191, 0, 10, 'Inspect Felstone.', 5500147, 1, 1, 0, 0, 5500123, 0, 0, '', 0, 5500104);

UPDATE `gameobject_template` SET `data3` = 5500190 WHERE `entry` = 2010815 AND `type` = 2 AND `data3` IN (0, 5500190) AND `script_name` = 'go_sacred_water';
UPDATE `gameobject_template` SET `data3` = 5500191 WHERE `entry` = 2010883 AND `type` = 2 AND `data3` IN (0, 5500191) AND `script_name` = 'go_felstone';
