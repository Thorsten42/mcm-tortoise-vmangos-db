-- Stranglethorn Vale (map 0): the scripts of mod-zone-stranglethorn-vale as rows -- Yenniku 2530 after Yenniku's Release,
-- the Transpolyporter pads 142172 and 142176, Molthor 14875 and the Heart of Hakkar 15069 (quest 8183), Pat's Hellfire Guy
-- 15073, Witch Doctor Unbagwa 1449 and his gorilla waves (quest 349). From fork/1181dev b3a0eb938.
--
-- The C++ keeps its script names (mob_yenniku, go_transpolyporter, npc_molthor, npc_heart_of_hakkar, npc_servant_of_the_hand,
-- npc_pats_hellfire_guy, npc_witch_doctor_unbagwa): mod-zone-stranglethorn-vale is the switch, read once as the world starts
-- (mod_zone_stranglethorn_vale_loader.cpp:15). Loaded, a script found by name comes first (CreatureAISelector.cpp:45), so the
-- ai_name and the creature_ai_* rows of the units are never read, and both quest hooks return true, so the end scripts never
-- start (Player.cpp:15313-15321). The pads' target condition acts on both worlds: under the C++ only a holder of 9173 reaches
-- the cast, so it lets him through. Not loaded, the units run EventAI and the rows run. Nothing here touches script_name or
-- script_waypoint.
--
-- The C++ (stranglethorn_vale.cpp): Yenniku held 60 s after Yenniku's Release, an evade or respawn in the hold ends it at
-- once. A pad teleports only a player holding 9173. Molthor at the reward of 8183 says 10473 and, out of combat and not
-- running, starts the escort over the 13 points of script_waypoint 14875 (run, flags 0, 2.5 s first). At point 7 he kneels,
-- says 10474 and summons the Heart (30 s), which casts the rift and the banning, puts its object and four Servants of the Hand
-- (30 s, no gossip, their circle and ritual, the spawn-out at 25.5 or 26.5 s), and 13 s on explodes, implodes and goes. 20 s
-- after point 7 Molthor shouts 10537 to the zone and summons the five Spirit of Zandalar emitters used by the player, 25 s
-- after it he stands and runs on. At the last point he vanishes and is back at once. Lost (the player dead or past 100 yd
-- out of combat) or dead, the run ends at his spawn. Pat's Hellfire Guy casts his visual 2 s after his spawn. Unbagwa at
-- the reward of 349 yells, drops the quest flag, takes faction 113 and sends three waves 10 s apart once the last ape of a
-- wave is dead (3 gorillas, 4 and Konda, 5 and Mokk, 3 min each), then resets, at once when an ape despawns alive.
-- As rows:
--   the pads: spell_target_condition on 11362 and 11409, condition 4900002, and a gate row of each pad
--   (gameobject_use_generic_script, script 0, flags 0x4) under the same condition: no use, no trap, for anyone else.
--   Yenniku: the freeing of 20261020150500 starts 4900030 (held, a 60 s timer) in place of its delayed reset, the timer and an
--   evade or respawn in the hold end it.
--   quest end script 8183: on 230121, 10473, then out of combat and no run on, START_MAP_EVENT 4900022 (the player marked, Molthor
--   his escort, failure condition 230130 his death, failure script 4900033), the flags, run, START_WAYPOINTS on the
--   template path 14875, the lost check 4900067 (1 s, then every 5 s out of a fight).
--   point 7 (key 6): kneel, 10474, the Heart, idle, 4900031 (20 s the yell and the five emitters, 25 s stand, run, 4900032
--   the path on from point 8 once he is out of a fight and standing). The
--   last point (key 12): the flag, the run over, DESPAWN then RESPAWN.
--   the Heart, Pat and the servants: EventAI on their spawn, timers armed by SET_EVENT_TIMER, an evade starts them again.
--   quest end script 349: on 230121, the yell 4900001, the flag, faction 113, the event state in object data, a map timer to
--   4900037, which sends the waves. The summon, death and despawn events count them and reset him (4900063).
-- Known differences from the C++ are in the README.
--
-- Ids: 4900001-4900099 (map event 4900022, text 4900001): free in the line's sql/, modules/ and src/. Quest end scripts 349 and 8183
-- are the quests' numbers.
-- Load: run into the world database, then restart the world server (the templates, the quests and the rule tables are read
-- at start, and a standing creature keeps the AI it was made with until a respawn). Each id is deleted before it is
-- inserted, so it is safe to run twice. stranglethorn_vale_restore.sql puts back what it changes.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 1449 AND `ai_name` = '' AND `script_name` = 'npc_witch_doctor_unbagwa';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14875 AND `ai_name` = '' AND `script_name` = 'npc_molthor';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15069 AND `ai_name` = '' AND `script_name` = 'npc_heart_of_hakkar';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15073 AND `ai_name` = '' AND `script_name` = 'npc_pats_hellfire_guy';
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15080 AND `ai_name` = '' AND `script_name` = 'npc_servant_of_the_hand';

UPDATE `quest_template` SET `CompleteScript` = 349 WHERE `entry` = 349 AND `CompleteScript` IN (0, 349);
UPDATE `quest_template` SET `CompleteScript` = 8183 WHERE `entry` = 8183 AND `CompleteScript` IN (0, 8183);

DELETE FROM `broadcast_text` WHERE `entry` = 4900001;
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(4900001, 'Get ready everyone! Here come de apes!', '', 1, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `conditions` WHERE `condition_entry` IN (4900002, 4900003, 4900004, 4900005, 4900006, 4900007, 4900008, 4900009, 4900010, 4900011, 4900012, 4900013, 4900014, 4900015, 4900016, 4900017, 4900018, 4900019, 4900020, 4900021, 4900023, 4900024);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(4900002, -1, 85, 36, 0, 0, 0),
(4900003, 71, 0, 592, 0, 0, 2),
(4900004, 71, 0, 349, 0, 0, 2),
(4900005, 71, 2, 49000, 0, 0, 2),
(4900006, 71, 2, 49001, 1, 0, 2),
(4900007, 71, 1, 49001, 0, 0, 2),
(4900008, 71, 1, 49002, 0, 0, 2),
(4900009, 71, 1, 49003, 0, 0, 2),
(4900010, 71, 1, 49003, 2, 0, 2),
(4900011, 71, 1, 49004, 1, 0, 2),
(4900012, 71, 3, 49000, 0, 0, 2),
(4900013, 71, 3, 49001, 0, 0, 2),
(4900014, -1, 4900010, 4900012, 0, 0, 0),
(4900015, -2, 4900013, 4900011, 0, 0, 0),
(4900016, -1, 4900004, 116, 0, 0, 0),
(4900017, 36, 4900022, 0, 0, 0, 0),
(4900018, 71, 0, 8183, 0, 0, 3),
(4900019, 25, 4, 100, 0, 0, 0),
(4900020, -1, 4900019, 999, 4900017, 0, 0),
(4900021, -2, 230130, 4900020, 0, 0, 0),
(4900023, 71, 0, 15080, 0, 0, 2),
(4900024, -1, 999, 268, 0, 0, 1);
-- the shared conditions other rows migrations write under the same entries: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0);

DELETE FROM `quest_end_scripts` WHERE `id` IN (349, 8183);
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(8183, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_molthor (its hook handles the reward, stranglethorn_vale.cpp:290-301)'),
(8183, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10473, 0, 0, 0, 0, 0, 0, 0, 0, '10473, said even when the start refuses (stranglethorn_vale.cpp:297)'),
(8183, 0, 2, 32, 999, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no start while he fights (ScriptedEscortAI.cpp:470)'),
(8183, 0, 3, 32, 4900017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no start while his run is on (ScriptedEscortAI.cpp:476)'),
(8183, 0, 4, 61, 4900022, 4294967295, 0, 3, 0, 0, 0, 0, 0, 0, 230130, 4900033, 0, 0, 0, 0, 0, 'the run, the player marked and Molthor his escort: fails when he dies, the lost check is 4900067'),
(8183, 0, 5, 4, 147, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'npc flags 0 while he runs (ScriptedEscortAI.cpp:513)'),
(8183, 0, 6, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he runs (Start(true), stranglethorn_vale.cpp:296)'),
(8183, 0, 7, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his path 14875, the first move after 2500 ms (ScriptedEscortAI.cpp:30)'),
(8183, 0, 8, 115, 4900067, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check after 1 s (ScriptedEscortAI.cpp:28, :311)'),
(349, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the module holds the name npc_witch_doctor_unbagwa (its hook starts the event, stranglethorn_vale.cpp:641-650)'),
(349, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4900001, 0, 0, 0, 0, 0, 0, 0, 0, 'the yell (stranglethorn_vale.cpp:585)'),
(349, 0, 2, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no quest giver (stranglethorn_vale.cpp:586)'),
(349, 0, 3, 22, 113, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 113 until the reset (stranglethorn_vale.cpp:587)'),
(349, 0, 4, 114, 0, 349, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the event runs (stranglethorn_vale.cpp:588)'),
(349, 0, 5, 114, 1, 49001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'wave 1 next (stranglethorn_vale.cpp:541)'),
(349, 0, 6, 114, 2, 49000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no attacker out (stranglethorn_vale.cpp:542)'),
(349, 0, 7, 114, 3, 49000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no reset asked (stranglethorn_vale.cpp:589)'),
(349, 0, 8, 113, 4900037, 10000, 10000, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first wave in 10 s (stranglethorn_vale.cpp:543, :598)');

DELETE FROM `creature_ai_events` WHERE `id` IN (4900040, 4900041, 4900042, 4900043, 4900044, 4900045, 4900046, 4900047, 4900048, 4900049, 4900064, 4900065, 4900066, 4900067, 4900050, 4900051, 4900052, 4900053, 4900054, 4900055, 4900056, 4900057, 4900058, 4900059);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(4900040, 2530, 0, 38, 0, 100, 128, 0, 0, 0, 0, 4900040, 0, 0, 'Yenniku - 60 s held: the reset (armed by 4900030)'),
(4900041, 2530, 0, 7, 0, 100, 0, 0, 0, 0, 0, 4900041, 0, 0, 'Yenniku - evade while held: the hold ends'),
(4900042, 2530, 0, 11, 0, 100, 1, 2, 0, 0, 0, 4900041, 0, 0, 'Yenniku - respawn while held: the hold ends'),
(4900043, 14875, 4900017, 29, 0, 100, 1, 2, 6, 0, 0, 4900043, 0, 0, 'Molthor - point 7: kneel, 10474, the Heart'),
(4900044, 14875, 4900017, 29, 0, 100, 1, 2, 12, 0, 0, 4900044, 0, 0, 'Molthor - the last point: vanish and back'),
(4900045, 15069, 0, 11, 0, 100, 1, 0, 0, 0, 0, 4900045, 0, 0, 'Heart of Hakkar - spawned: casts, object, servants'),
(4900046, 15069, 0, 7, 0, 100, 0, 0, 0, 0, 0, 4900045, 0, 0, 'Heart of Hakkar - evade: all again (Reset)'),
(4900047, 15069, 0, 38, 0, 100, 128, 0, 0, 0, 0, 4900047, 0, 0, 'Heart of Hakkar - 13 s: explosion, implode, despawn'),
(4900048, 15073, 0, 11, 0, 100, 1, 0, 0, 0, 0, 4900048, 0, 0, 'Pat Hellfire Guy - spawned: the cast in 2 s'),
(4900049, 15073, 0, 7, 0, 100, 0, 0, 0, 0, 0, 4900048, 0, 0, 'Pat Hellfire Guy - evade: the cast in 2 s again (Reset)'),
(4900064, 15073, 0, 38, 0, 100, 128, 0, 0, 0, 0, 4900064, 0, 0, 'Pat Hellfire Guy - 2 s: the hellfire visual'),
(4900065, 15080, 0, 38, 0, 100, 128, 0, 0, 0, 0, 4900065, 0, 0, 'Servant of the Hand - the spawn-out'),
(4900066, 15080, 4900023, 7, 0, 100, 0, 0, 0, 0, 0, 4900066, 0, 0, 'Servant of the Hand - evade of a summoned one: a new spawn-out time'),
(4900067, 14875, 4900017, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 4900067, 0, 0, 'Molthor - the lost check, held in a fight and on the way back'),
(4900050, 1449, 4900004, 17, 0, 100, 1, 1511, 0, 0, 0, 4900050, 0, 0, 'Witch Doctor Unbagwa - 1511 summoned in the event: it attacks him'),
(4900051, 1449, 4900004, 17, 0, 100, 1, 1514, 0, 0, 0, 4900050, 0, 0, 'Witch Doctor Unbagwa - 1514 summoned in the event: it attacks him'),
(4900052, 1449, 4900004, 17, 0, 100, 1, 1516, 0, 0, 0, 4900050, 0, 0, 'Witch Doctor Unbagwa - 1516 summoned in the event: it attacks him'),
(4900053, 1449, 4900004, 25, 0, 100, 1, 1511, 0, 0, 0, 4900053, 0, 0, 'Witch Doctor Unbagwa - 1511 died in the event: count, next wave or reset'),
(4900054, 1449, 4900004, 25, 0, 100, 1, 1514, 0, 0, 0, 4900053, 0, 0, 'Witch Doctor Unbagwa - 1514 died in the event: count, next wave or reset'),
(4900055, 1449, 4900004, 25, 0, 100, 1, 1516, 0, 0, 0, 4900053, 0, 0, 'Witch Doctor Unbagwa - 1516 died in the event: count, next wave or reset'),
(4900056, 1449, 4900016, 26, 0, 100, 1, 1511, 0, 0, 0, 4900056, 0, 0, 'Witch Doctor Unbagwa - 1511 despawned alive in the event: the reset'),
(4900057, 1449, 4900016, 26, 0, 100, 1, 1514, 0, 0, 0, 4900056, 0, 0, 'Witch Doctor Unbagwa - 1514 despawned alive in the event: the reset'),
(4900058, 1449, 4900016, 26, 0, 100, 1, 1516, 0, 0, 0, 4900056, 0, 0, 'Witch Doctor Unbagwa - 1516 despawned alive in the event: the reset'),
(4900059, 1449, 0, 11, 0, 100, 1, 2, 0, 0, 0, 4900059, 0, 0, 'Witch Doctor Unbagwa - respawn: the reset');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (4900040, 4900041, 4900043, 4900044, 4900045, 4900047, 4900048, 4900050, 4900053, 4900056, 4900059, 4900064, 4900065, 4900066, 4900067);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4900040, 0, 0, 32, 4900003, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'only while he is held'),
(4900040, 0, 1, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '60 s on: he evades (stranglethorn_vale.cpp:81)'),
(4900040, 0, 2, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his own faction 28 again (stranglethorn_vale.cpp:83)'),
(4900040, 0, 3, 2, 148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'emote state none (Reset, stranglethorn_vale.cpp:52)'),
(4900040, 0, 4, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0: Yenniku can be freed again'),
(4900040, 0, 5, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'not held (stranglethorn_vale.cpp:82)'),
(4900041, 0, 0, 32, 4900003, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'only while he is held'),
(4900041, 0, 1, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'an evade or respawn in the hold ends it at once: Reset clears the timer (stranglethorn_vale.cpp:51, :79-83)'),
(4900041, 0, 2, 2, 148, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'emote state none (stranglethorn_vale.cpp:52)'),
(4900041, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'phase 0'),
(4900041, 0, 4, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'not held'),
(4900043, 0, 0, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'point 7: he kneels (stranglethorn_vale.cpp:212)'),
(4900043, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10474, 0, 0, 0, 0, 0, 0, 0, 0, '10474 (stranglethorn_vale.cpp:213)'),
(4900043, 0, 2, 10, 15069, 30000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 1, -11818.55, 1344.4, 7.93, 0, 0, 'the Heart of Hakkar, 30 s or dead (stranglethorn_vale.cpp:219)'),
(4900043, 0, 3, 39, 4900031, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the yell at 20 s, the run on at 25 s (stranglethorn_vale.cpp:221-222)'),
(4900043, 0, 4, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wait without the path: a fight in it does not walk him on (stranglethorn_vale.cpp:217)'),
(4900044, 0, 0, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the last point: quest giver again (ScriptedEscortAI.cpp:274)'),
(4900044, 0, 1, 62, 4900022, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the run over'),
(4900044, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point'),
(4900044, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he vanishes (DisappearAndDie, ScriptedEscortAI.cpp:275)'),
(4900044, 0, 4, 71, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'and is back at once (Respawn, ScriptedEscortAI.cpp:280-281)'),
(4900045, 0, 0, 15, 24202, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the rift (stranglethorn_vale.cpp:368)'),
(4900045, 0, 1, 15, 24203, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the banning (stranglethorn_vale.cpp:369)'),
(4900045, 0, 2, 76, 180402, 30000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the Heart object where it stands (stranglethorn_vale.cpp:374)'),
(4900045, 0, 3, 10, 15080, 30000, 0, 0, 0, 0, 0, 0, 64, 4900034, -1, 3, -11817.5, 1325, 1.46, 1.58, 0, 'a Servant of the Hand, 30 s, no npc flags (stranglethorn_vale.cpp:360, :428-430)'),
(4900045, 0, 4, 10, 15080, 30000, 0, 0, 0, 0, 0, 0, 64, 4900034, -1, 3, -11831.3, 1331.3, 1.84, 0.75, 0, 'a Servant of the Hand, 30 s, no npc flags (stranglethorn_vale.cpp:360, :428-430)'),
(4900045, 0, 5, 10, 15080, 30000, 0, 0, 0, 0, 0, 0, 64, 4900034, -1, 3, -11834.8, 1349.4, 2.01, 6, 0, 'a Servant of the Hand, 30 s, no npc flags (stranglethorn_vale.cpp:360, :428-430)'),
(4900045, 0, 6, 10, 15080, 30000, 0, 0, 0, 0, 0, 0, 64, 4900034, -1, 3, -11800.9, 1335.2, 1.26, 2.65, 0, 'a Servant of the Hand, 30 s, no npc flags (stranglethorn_vale.cpp:360, :428-430)'),
(4900045, 0, 7, 115, 4900047, 13000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the end in 13 s (stranglethorn_vale.cpp:379)'),
(4900047, 0, 0, 15, 24215, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the explosion (stranglethorn_vale.cpp:386)'),
(4900047, 0, 1, 15, 24204, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the implode (stranglethorn_vale.cpp:387)'),
(4900047, 0, 2, 18, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'gone in 2 s (stranglethorn_vale.cpp:388)'),
(4900048, 0, 0, 115, 4900064, 2000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the cast in 2 s (stranglethorn_vale.cpp:476)'),
(4900064, 0, 0, 15, 24207, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the hellfire visual (stranglethorn_vale.cpp:485)'),
(4900065, 0, 0, 15, 24221, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the spawn-out (stranglethorn_vale.cpp:437)'),
(4900066, 0, 0, 39, 4900035, 4900036, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'an evade: a new spawn-out time (Reset, stranglethorn_vale.cpp:425)'),
(4900067, 0, 0, 62, 4900022, 0, 0, 0, 4900022, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4900020, 'the player or his whole group lost: the run fails (ScriptedEscortAI.cpp:311-320)'),
(4900067, 0, 1, 115, 4900067, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4900017, 'the next check after 5 s (ScriptedEscortAI.cpp:311, :323)'),
(4900050, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ape attacks him (stranglethorn_vale.cpp:580)'),
(4900050, 0, 1, 75, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he takes it on his threat list (stranglethorn_vale.cpp:579)'),
(4900053, 0, 0, 114, 2, 4294967295, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4900006, 'one attacker less (stranglethorn_vale.cpp:567-568)'),
(4900053, 0, 1, 32, 4900005, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'more are out: nothing more'),
(4900053, 0, 2, 113, 4900037, 10000, 10000, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 4900014, 'the last of a wave: the next in 10 s (stranglethorn_vale.cpp:598, :626)'),
(4900053, 0, 3, 39, 4900063, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4900015, 'after the third wave or a despawn: the reset (stranglethorn_vale.cpp:570-571)'),
(4900056, 0, 0, 114, 3, 49001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'an ape despawned alive: the reset asked (stranglethorn_vale.cpp:553)'),
(4900056, 0, 1, 114, 2, 4294967295, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4900006, 'one attacker less (stranglethorn_vale.cpp:555-556)'),
(4900056, 0, 2, 39, 4900063, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4900005, 'none left: the reset (stranglethorn_vale.cpp:558-559)'),
(4900059, 0, 0, 39, 4900063, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'a respawn resets him (ScriptedAI.cpp:111)');
-- Yenniku's freeing (20261020150500) starts the hold of 4900030 in place of its delayed reset
UPDATE `creature_ai_scripts` SET `datalong` = 4900030 WHERE `id` = 9026110 AND `delay` = 0 AND `priority` = 4 AND `command` = 39 AND `datalong` = 9026801;

DELETE FROM `generic_scripts` WHERE `id` IN (4900030, 4900031, 4900032, 4900033, 4900034, 4900035, 4900036, 4900037, 4900060, 4900061, 4900062, 4900063);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4900030, 0, 0, 114, 0, 592, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Yenniku held (bReset, stranglethorn_vale.cpp:67)'),
(4900030, 0, 1, 115, 4900040, 60000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the reset in 60 s (stranglethorn_vale.cpp:68)'),
(4900031, 20, 0, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4900017, '20 s on: the player not found yet'),
(4900031, 20, 1, 0, 0, 0, 0, 0, 4900022, 0, 21, 16, 10537, 0, 0, 0, 0, 0, 0, 0, 4900017, 'the zone yell to the player, with its shout (stranglethorn_vale.cpp:257-258)'),
(4900031, 20, 2, 114, 0, 8183, 0, 0, 4900022, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 4900017, 'the player found'),
(4900031, 20, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10537, 0, 0, 0, 0, 0, 0, 0, 4900018, 'no player: the yell with no target (stranglethorn_vale.cpp:258)'),
(4900031, 20, 4, 76, 180391, 5000, 0, 2, 4900022, 0, 21, 16, 0, 0, 0, 0, -11818.55, 1344.4, 7.93, 0.0001, 4900017, 'spell emitter 1 of 5, used by the player (stranglethorn_vale.cpp:184-188, :245-249)'),
(4900031, 20, 5, 76, 180391, 5000, 0, 2, 4900022, 0, 21, 16, 0, 0, 0, 0, -11771.92, 1273.8, 3.96, 0.0001, 4900017, 'spell emitter 2 of 5, used by the player (stranglethorn_vale.cpp:184-188, :245-249)'),
(4900031, 20, 6, 76, 180391, 5000, 0, 2, 4900022, 0, 21, 16, 0, 0, 0, 0, -11881.53, 1250.42, 6.72, 0.0001, 4900017, 'spell emitter 3 of 5, used by the player (stranglethorn_vale.cpp:184-188, :245-249)'),
(4900031, 20, 7, 76, 180391, 5000, 0, 2, 4900022, 0, 21, 16, 0, 0, 0, 0, -14335.85, 513.95, 8.86, 0.0001, 4900017, 'spell emitter 4 of 5, used by the player (stranglethorn_vale.cpp:184-188, :245-249)'),
(4900031, 20, 8, 76, 180391, 5000, 0, 2, 4900022, 0, 21, 16, 0, 0, 0, 0, -14421.2, 475.5, 11.54, 0.0001, 4900017, 'spell emitter 5 of 5, used by the player (stranglethorn_vale.cpp:184-188, :245-249)'),
(4900031, 25, 0, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4900017, '25 s on: he stands (stranglethorn_vale.cpp:265)'),
(4900031, 25, 1, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4900017, 'he runs (stranglethorn_vale.cpp:266)'),
(4900031, 25, 2, 39, 4900032, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4900017, 'the path on, once he is out of a fight (stranglethorn_vale.cpp:267)'),
(4900032, 0, 0, 32, 4900017, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the run is over'),
(4900032, 0, 1, 113, 4900032, 1, 1, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 4900024, 'in a fight or on his way back: again at the next update (ScriptedEscortAI.cpp:248)'),
(4900032, 0, 2, 32, 4900024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'not yet'),
(4900032, 0, 3, 60, 2, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the path from point 8 (stranglethorn_vale.cpp:272-273)'),
(4900033, 0, 0, 32, 1000, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'dead: his own respawn (ScriptedEscortAI.cpp:168)'),
(4900033, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quest giver again (ScriptedEscortAI.cpp:336)'),
(4900033, 0, 2, 34, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home back at the spawn point'),
(4900033, 0, 3, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11812.3, 1260.91, 6.08752, 4.27606, 0, 'back at his spawn (ScriptedEscortAI.cpp:343)'),
(4900033, 0, 4, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'he vanishes (ScriptedEscortAI.cpp:345)'),
(4900033, 0, 5, 71, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'and is back at once (ScriptedEscortAI.cpp:347-348)'),
(4900034, 0, 0, 4, 147, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no gossip (stranglethorn_vale.cpp:424)'),
(4900034, 0, 1, 15, 24602, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the summon circle (stranglethorn_vale.cpp:358)'),
(4900034, 0, 2, 15, 24217, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the ritual visual (stranglethorn_vale.cpp:359)'),
(4900034, 0, 3, 114, 0, 15080, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a summoned servant (IsTemporarySummon, stranglethorn_vale.cpp:422)'),
(4900034, 0, 4, 39, 4900035, 4900036, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'the spawn-out in 25.5 or 26.5 s (stranglethorn_vale.cpp:425)'),
(4900035, 0, 0, 115, 4900065, 25500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the spawn-out in 25.5 s'),
(4900036, 0, 0, 115, 4900065, 26500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the spawn-out in 26.5 s'),
(4900037, 0, 0, 32, 4900004, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when the event was reset (stranglethorn_vale.cpp:594)'),
(4900037, 0, 1, 32, 1000, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over when he is dead (no update of a dead unit)'),
(4900037, 0, 2, 32, 4900005, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'only with no attacker out (stranglethorn_vale.cpp:596)'),
(4900037, 0, 3, 39, 4900062, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4900009, 'wave 3 (stranglethorn_vale.cpp:604, :615)'),
(4900037, 0, 4, 39, 4900061, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4900008, 'wave 2 (stranglethorn_vale.cpp:603, :614)'),
(4900037, 0, 5, 39, 4900060, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 4900007, 'wave 1 (stranglethorn_vale.cpp:602)'),
(4900060, 0, 0, 114, 2, 49003, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '3 attackers out, counted before the summons (stranglethorn_vale.cpp:602-604)'),
(4900060, 0, 1, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900060, 0, 2, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900060, 0, 3, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900060, 0, 4, 114, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next wave (stranglethorn_vale.cpp:627)'),
(4900061, 0, 0, 114, 2, 49005, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '5 attackers out, counted before the summons (stranglethorn_vale.cpp:602-604)'),
(4900061, 0, 1, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900061, 0, 2, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900061, 0, 3, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900061, 0, 4, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900061, 0, 5, 10, 1516, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'Konda within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900061, 0, 6, 114, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next wave (stranglethorn_vale.cpp:627)'),
(4900062, 0, 0, 114, 2, 49006, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '6 attackers out, counted before the summons (stranglethorn_vale.cpp:602-604)'),
(4900062, 0, 1, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900062, 0, 2, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900062, 0, 3, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900062, 0, 4, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900062, 0, 5, 10, 1511, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'a gorilla within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900062, 0, 6, 10, 1514, 180000, 0, 0, 0, 0, 0, 0, 0, 0, -1, 76801, -13773.6231, -3.8856, 41.5641, 5.7, 0, 'Mokk the Savage within 3 yd of the spot, 3 min or dead (stranglethorn_vale.cpp:618-623)'),
(4900062, 0, 7, 114, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the next wave (stranglethorn_vale.cpp:627)'),
(4900063, 0, 0, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'quest giver again (stranglethorn_vale.cpp:544)'),
(4900063, 0, 1, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'his own faction again (stranglethorn_vale.cpp:545)'),
(4900063, 0, 2, 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the event over (stranglethorn_vale.cpp:539)'),
(4900063, 0, 3, 114, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the wave count cleared (stranglethorn_vale.cpp:541)'),
(4900063, 0, 4, 114, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the attackers cleared (stranglethorn_vale.cpp:542)'),
(4900063, 0, 5, 114, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the reset flag cleared (stranglethorn_vale.cpp:540)');

DELETE FROM `creature_movement_template` WHERE `entry` = 14875;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14875, 1, -11817.3, 1250.34, 2.64896, 100, 0, 0, 0),
(14875, 2, -11821.1, 1249.71, 2.58036, 100, 0, 0, 0),
(14875, 3, -11823.9, 1251.53, 2.51494, 100, 0, 0, 0),
(14875, 4, -11837.8, 1287.81, 1.77238, 100, 0, 0, 0),
(14875, 5, -11837.2, 1293.13, 0.71256, 100, 0, 0, 0),
(14875, 6, -11825.6, 1323.25, 0.32198, 100, 2000, 0, 0),
(14875, 7, -11825.6, 1323.25, 0.32198, 100, 60000, 0, 0),
(14875, 8, -11837.2, 1293.13, 0.71256, 100, 0, 0, 0),
(14875, 9, -11837.8, 1287.81, 1.77238, 100, 0, 0, 0),
(14875, 10, -11823.9, 1251.53, 2.51494, 100, 0, 0, 0),
(14875, 11, -11821.1, 1249.71, 2.58036, 100, 0, 0, 0),
(14875, 12, -11817.3, 1250.34, 2.64896, 100, 0, 0, 0),
(14875, 13, -11812.3, 1260.91, 6.08752, 100, 0, 0, 0);

DELETE FROM `spell_target_condition` WHERE `spell_id` IN (11362, 11409) AND `eff_index` = 0 AND `condition_id` = 4900002;
-- only where the effect has no condition yet
INSERT IGNORE INTO `spell_target_condition`
(`spell_id`, `eff_index`, `condition_id`, `comment`)
VALUES
(11362, 0, 4900002, 'Transpolyporter - only a player holding item 9173 (go_transpolyporter)'),
(11409, 0, 4900002, 'Transpolyporter - only a player holding item 9173 (go_transpolyporter)');

DELETE FROM `gameobject_use_generic_script` WHERE `entry` IN (142172, 142176) AND `script_id` = 0;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(142172, 0, 4900002, 4, 'Transpolyporter - only a player holding item 9173 uses it (go_transpolyporter)'),
(142176, 0, 4900002, 4, 'Transpolyporter - only a player holding item 9173 uses it (go_transpolyporter)');
