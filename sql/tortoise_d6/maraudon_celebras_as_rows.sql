-- Maraudon (map 349), Celebras the Redeemed's escort: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/maraudon_celebras.py from d6_world; maraudon_celebras_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-maraudon is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-maraudon`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- The quest 7046 gets StartScript 7046; the rows run only with the C++ gone (condition 62 reversed on the start and the tome).
-- The escort is a map event of the starter (event 1371601), lost as the C++ group test reads it: the starter, or in a
-- group every online member, dead, beyond 100 yd or no longer on 7046 (condition 349008). Only the starter is credited,
-- as the C++ credits the player.
-- The tome is a DB spawn (guid 1371690, negative respawn: spawned by script only); the C++ summoned it.
-- Not written: the gossip menu the C++ pushes at the end (the player clicks Celebras himself); the timeout does not fail the
-- quest (the C++ ResetEscort), so a player who let it run out has the quest in the log and no Celebras to walk it again.
-- The channel emote is skipped when the tome is read before it (the C++ plays it, one second before he talks on).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 13716;

DELETE FROM `conditions` WHERE `condition_entry` IN (349006, 349008, 349010, 349011, 349013, 349014, 349015);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(349006, 36, 1371601, 0, 0, 0, 0),
(349008, 25, 4, 100, 7046, 0, 0),
(349010, -1, 999, 349008, 0, 0, 0),
(349011, -2, 230130, 349010, 0, 0, 0),
(349013, 50, 1371690, 122, 0, 0, 0),
(349014, 9, 7046, 1, 0, 0, 2),
(349015, -1, 230000, 349014, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (1371601, 1371602, 1371604, 1371605, 1371606, 1371607, 1371614);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1371601, 13716, 349006, 29, 0, 100, 1, 2, 0, 0, 0, 1371601, 0, 0, 'Celebras the Redeemed - waypoint 0 reached: faces 5.342, home on the spot (trt B247)'),
(1371602, 13716, 349006, 29, 0, 100, 1, 2, 1, 0, 0, 1371602, 0, 0, 'Celebras the Redeemed - waypoint 1 reached: says 8953, walks (trt B247)'),
(1371604, 13716, 349006, 29, 0, 100, 1, 2, 3, 0, 0, 1371604, 0, 0, 'Celebras the Redeemed - waypoint 3 reached: says 8954 to the player; the tome comes (trt B247)'),
(1371605, 13716, 349006, 29, 0, 100, 1, 2, 4, 0, 0, 1371605, 0, 0, 'Celebras the Redeemed - waypoint 4 reached: waits for the tome, facing 3.009 (trt B247)'),
(1371606, 13716, 349006, 29, 0, 100, 1, 2, 5, 0, 0, 1371606, 0, 0, 'Celebras the Redeemed - waypoint 5 reached: the aura: shown for 6 min, he says 8949 (trt B247)'),
(1371607, 13716, 349006, 29, 0, 100, 1, 2, 6, 0, 0, 1371607, 0, 0, 'Celebras the Redeemed - waypoint 6 reached: says 8955, uses the creator: the staff is whole (trt B247)'),
(1371614, 13716, 349006, 29, 0, 100, 1, 2, 13, 0, 0, 1371614, 0, 0, 'Celebras the Redeemed - waypoint 13 reached: the end of the escort (trt B247)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1371601, 1371602, 1371604, 1371605, 1371606, 1371607, 1371614);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1371601, 0, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5.342044, 0, 'Celebras the Redeemed - faces 5.342 (trt B247)'),
(1371601, 0, 1, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - home on the spot (trt B247)'),
(1371602, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8953, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - "For so long I have drifted in my cursed form. You have freed" (trt B247)'),
(1371602, 0, 1, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - walks (trt B247)'),
(1371604, 0, 0, 0, 0, 0, 0, 0, 1371601, 0, 21, 16, 8954, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - "Please do as I instruct you, $n." (trt B247)'),
(1371604, 0, 1, 39, 1371620, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - the tome sequence (the C++ phases 2-4) (trt B247)'),
(1371605, 0, 0, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - stops (trt B247)'),
(1371605, 0, 1, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3.009412, 0, 'Celebras the Redeemed - faces 3.009 (trt B247)'),
(1371605, 0, 2, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - home on the spot (an evade comes back here) (trt B247)'),
(1371606, 0, 0, 9, 1262070, 360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The DB aura (guid 1262070) - shown for 6 min (trt B247)'),
(1371606, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8949, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - "Shal myrinan ishnu daldorah..." (trt B247)'),
(1371607, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8955, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - "My scepter will once again become whole!" (trt B247)'),
(1371607, 0, 1, 13, 0, 0, 0, 0, 32917, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Doodad_MaraudonStaffCreator01 (guid 32917) - used (trt B247)'),
(1371614, 0, 0, 62, 1371601, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - the escort ends in success (trt B247)');

DELETE FROM `generic_scripts` WHERE `id` IN (1371620, 1371621, 1371622, 1371623, 1371624);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1371620, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 8950, 0, 0, 0, 0, 0, 0, 0, 349006, 'Celebras the Redeemed - "Read this tome..." (trt B247)'),
(1371620, 5, 0, 9, 1371690, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 349006, 'The tome (guid 1371690) - appears for 60 s (trt B247)'),
(1371620, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 8951, 0, 0, 0, 0, 0, 0, 0, 349013, 'Celebras the Redeemed - begins to channel (the emote; not if the tome is read already) (trt B247)'),
(1371620, 36, 0, 39, 1371621, 0, 0, 0, 0, 0, 0, 16, 100, 0, 0, 0, 0, 0, 0, 0, 349013, 'Celebras the Redeemed - nobody read it: the timeout (trt B247)'),
(1371621, 0, 0, 81, 1371690, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 349013, 'The tome (guid 1371690) - gone (trt B247)'),
(1371621, 0, 1, 69, 1371601, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, -1, 0, 0, 0, 0, 0, 'The escort - no success script (trt B247)'),
(1371621, 0, 2, 62, 1371601, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The escort - ends (with nothing to run) (trt B247)'),
(1371621, 0, 3, 4, 147, 3, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - gossip and quests again (trt B247)'),
(1371621, 0, 4, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - disappears (back at his respawn) (trt B247)'),
(1371622, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 8948, 0, 0, 0, 0, 0, 0, 0, 349006, 'Celebras the Redeemed - "Together, the two parts shall become one, once again." (trt B247)'),
(1371622, 2, 0, 60, 2, 5, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 349006, 'Celebras the Redeemed - walks on to WP5 (trt B247)'),
(1371623, 3, 0, 4, 147, 3, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - gossip and quests again (trt B247)'),
(1371623, 3, 1, 7, 7046, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Scepter of Celebras - credit for the player alone (trt B247)'),
(1371624, 0, 0, 70, 7046, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Scepter of Celebras - failed (trt B247)'),
(1371624, 0, 1, 4, 147, 3, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - gossip and quests again (trt B247)'),
(1371624, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Celebras the Redeemed - disappears if alive (back at his respawn) (trt B247)');

DELETE FROM `gameobject_scripts` WHERE `id` IN (1371690);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1371690, 0, 0, 32, 349015, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incantation of Celebras - over if his C++ runs or the quest is not open (trt B247)'),
(1371690, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8949, 0, 0, 0, 0, 0, 0, 0, 0, 'The reader - "Shal myrinan ishnu daldorah..." (trt B247)'),
(1371690, 0, 2, 81, 1371690, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Incantation of Celebras (guid 1371690) - gone (trt B247)'),
(1371690, 0, 3, 39, 1371622, 0, 0, 0, 13716, 40, 8, 22, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed (the nearest within 40 yd) - walks on (trt B247)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (7046);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(7046, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - over if his C++ runs (trt B247)'),
(7046, 0, 1, 32, 349006, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - over if he walks already (trt B247)'),
(7046, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8952, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - "You wish to learn of the stone? Follow me." (trt B247)'),
(7046, 0, 3, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - runs (trt B247)'),
(7046, 0, 4, 4, 147, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - no npc flags while he walks (trt B247)'),
(7046, 0, 5, 61, 1371601, 1800, 0, 0, 0, 0, 0, 0, 0, 1371623, 349011, 1371624, 0, 0, 0, 0, 0, 'Celebras the Redeemed - the escort: 30 min, ends at WP13, fails with him or the player (trt B247)'),
(7046, 0, 6, 60, 2, 0, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Celebras the Redeemed - walks (the template of his entry, from the start, 5 s on) (trt B247)');

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 1, 653.71, 86.35, -86.8495, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 2, 654.188, 85.7842, -86.8483, 100, 8000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 3, 657.902, 80.6139, -86.8336, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 4, 657.214, 73.26, -86.8296, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 5, 656.63, 73.2994, -86.8296, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 6, 653.727, 73.8462, -85.87, 100, 4000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 7;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 7, 656.63, 73.2994, -86.8296, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 8;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 8, 655.702, 67.1959, -86.8284, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 9;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 9, 648.527, 65.1264, -86.7631, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 10;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 10, 649.337, 65.6617, -86.7435, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 11;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 11, 655.702, 67.1959, -86.8284, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 12;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 12, 657.902, 80.6139, -86.8336, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 13;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 13, 653.71, 86.35, -86.8495, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 13716 AND `point` = 14;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(13716, 14, 654.188, 85.7842, -86.8483, 100, 0, 0, 0);

DELETE FROM `gameobject` WHERE `guid` = 1371690;
INSERT INTO `gameobject`
(`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecsmin`, `spawntimesecsmax`, `animprogress`, `state`, `spawn_flags`, `visibility_mod`)
VALUES
(1371690, 178965, 349, 652.175, 74.069, -85.334327, 5.6635, 0, 0, 0.304909, -0.952382, -60, -60, 100, 1, 0, 0);

UPDATE `quest_template` SET `StartScript` = 7046 WHERE `entry` = 7046;
