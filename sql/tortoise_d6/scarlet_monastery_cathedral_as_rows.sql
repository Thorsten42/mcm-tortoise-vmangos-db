-- Scarlet Monastery (map 189), the Cathedral stages: the High Inquisitor's Door, Whitemane's run to Mograine, the zone pull, the reset's respawn and the assist pull: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/scarlet_cathedral.py from d6_world; scarlet_monastery_cathedral_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-scarlet-monastery is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-scarlet-monastery`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Map 189 keeps instance_scarlet_monastery (AM1): loaded, the C++ instance runs beside these rows, which are gated by
-- the map's data being the generic store (CONDITION_INSTANCE_SCRIPTED, reversed) and add nothing; unloaded, the map
-- gets the generic store and these rows are the door and Whitemane's run. The 50 % run's target (397702) is changed for
-- both: Mograine by his spawn, the same creature the instance data named.
-- The door is shut again at every reset and pull, as the C++ shut it, and opened only at Mograine's fall.
-- B242: the zone pull at REVIVED (generic script 9232, after the revival's own steps, only for one out of combat), the
-- respawn of a dead partner at a reset (Whitemane in Mograine's aggro and evade, Mograine in Whitemane's evade; the C++
-- respawned both, but the creature whose rule runs is alive) and the assist pull (six entries, 82 yd, generic script
-- 397610) are rows too, gated like the rest. The assist attacks the provided target of the aggro event, where the C++
-- took Mograine's victim: the same unit at aggro.
-- Whitemane's run at Mograine's fall ends on his own spot, as the C++ MovePoint did (B285 I22); the 50 % run (397702)
-- keeps the 3 yd it has. Mograine's charmer at the Ashbringer event is a39's.
-- SM1 box 3 (D17): the stage slot reads DONE (4) once both are dead -- each one's DEATH rule writes it when the
-- partner is dead too, gated like the rest.


DELETE FROM `conditions` WHERE `condition_entry` IN (43002, 189015);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43002, -1, 43001, 999, 0, 0, 0),
(189015, -1, 43001, 121, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43001, 63, 0, 0, 0, 0, 1);

DELETE FROM `creature_ai_events` WHERE `id` IN (397611, 397707);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(397611, 3976, 0, 6, 0, 100, 0, 0, 0, 0, 0, 397611, 0, 0, 'Scarlet Commander Mograine - dead: the stage DONE if Whitemane is dead too (trt SM1)'),
(397707, 3977, 0, 6, 0, 100, 0, 0, 0, 0, 0, 397707, 0, 0, 'High Inquisitor Whitemane - dead: the stage DONE if Mograine is dead too (trt SM1)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (397611, 397707);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397611, 0, 0, 37, 1, 4, 0, 0, 39946, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 189015, 'Scarlet Commander Mograine - the stage DONE, Whitemane dead too (trt SM1)'),
(397707, 0, 0, 37, 1, 4, 0, 0, 40029, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 189015, 'High Inquisitor Whitemane - the stage DONE, Mograine dead too (trt SM1)');

DELETE FROM `generic_scripts` WHERE `id` IN (397610);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397610, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet of the Cathedral - at the unit Mograine fights (trt B242)');

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 80 AND `comments` = 'High Inquisitor''s Door - shut as the fight starts (trt B241)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 9, 80, 1, 0, 0, 0, 11877, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor''s Door - shut as the fight starts (trt B241)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397602 AND `command` = 80 AND `comments` = 'High Inquisitor''s Door - shut as Mograine resets (trt B241)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397602, 0, 9, 80, 1, 0, 0, 0, 11877, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor''s Door - shut as Mograine resets (trt B241)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397705 AND `command` = 80 AND `comments` = 'High Inquisitor''s Door - shut as Whitemane resets (trt B241)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397705, 0, 9, 80, 1, 0, 0, 0, 11877, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor''s Door - shut as Whitemane resets (trt B241)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397605 AND `command` = 80 AND `comments` = 'High Inquisitor''s Door - open as Mograine falls (trt B241)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397605, 0, 9, 80, 0, 0, 0, 0, 11877, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor''s Door - open as Mograine falls (trt B241)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397605 AND `command` = 0 AND `comments` = 'High Inquisitor Whitemane - yells as she comes for Mograine (trt B241)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397605, 0, 10, 0, 1, 0, 0, 0, 39946, 0, 9, 18, 2973, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor Whitemane - yells as she comes for Mograine (trt B241)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397605 AND `command` = 3 AND `comments` = 'High Inquisitor Whitemane - runs to Mograine (trt B241)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397605, 0, 11, 3, 1, 0, 69, 2, 39946, 0, 9, 18, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor Whitemane - runs to Mograine (trt B241)');

DELETE FROM `generic_scripts` WHERE `id` = 9232 AND `command` = 49 AND `comments` = 'Scarlet Commander Mograine - into the zone if out of combat (trt B242)';
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9232, 4, 7, 49, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43002, 'Scarlet Commander Mograine - into the zone if out of combat (trt B242)');

DELETE FROM `generic_scripts` WHERE `id` = 9232 AND `command` = 49 AND `comments` = 'High Inquisitor Whitemane - into the zone if out of combat (trt B242)';
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9232, 4, 8, 49, 1, 0, 0, 0, 39946, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 43002, 'High Inquisitor Whitemane - into the zone if out of combat (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 71 AND `comments` = 'High Inquisitor Whitemane - back if dead as the fight starts (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 10, 71, 0, 0, 0, 0, 39946, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor Whitemane - back if dead as the fight starts (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397602 AND `command` = 71 AND `comments` = 'High Inquisitor Whitemane - back if dead as Mograine resets (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397602, 0, 10, 71, 0, 0, 0, 0, 39946, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'High Inquisitor Whitemane - back if dead as Mograine resets (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397705 AND `command` = 71 AND `comments` = 'Scarlet Commander Mograine - back if dead as Whitemane resets (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397705, 0, 10, 71, 0, 0, 0, 0, 40029, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Scarlet Commander Mograine - back if dead as Whitemane resets (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 68 AND `comments` = 'Scarlet Chaplain (4299) within 82 yd - at the unit Mograine fights (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 11, 68, 397610, 2, 4299, 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Scarlet Chaplain (4299) within 82 yd - at the unit Mograine fights (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 68 AND `comments` = 'Scarlet Wizard (4300) within 82 yd - at the unit Mograine fights (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 12, 68, 397610, 2, 4300, 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Scarlet Wizard (4300) within 82 yd - at the unit Mograine fights (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 68 AND `comments` = 'Scarlet Centurion (4301) within 82 yd - at the unit Mograine fights (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 13, 68, 397610, 2, 4301, 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Scarlet Centurion (4301) within 82 yd - at the unit Mograine fights (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 68 AND `comments` = 'Scarlet Champion (4302) within 82 yd - at the unit Mograine fights (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 14, 68, 397610, 2, 4302, 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Scarlet Champion (4302) within 82 yd - at the unit Mograine fights (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 68 AND `comments` = 'Scarlet Abbot (4303) within 82 yd - at the unit Mograine fights (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 15, 68, 397610, 2, 4303, 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Scarlet Abbot (4303) within 82 yd - at the unit Mograine fights (trt B242)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 397601 AND `command` = 68 AND `comments` = 'Scarlet Monk (4540) within 82 yd - at the unit Mograine fights (trt B242)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397601, 0, 16, 68, 397610, 2, 4540, 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Scarlet Monk (4540) within 82 yd - at the unit Mograine fights (trt B242)');

UPDATE `creature_ai_scripts` SET `target_type` = 9, `target_param1` = 40029 WHERE `id` = 397702 AND `command` = 3;
-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 189 AND `slot` = 1;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(189, 1, 4, 'mograine_whitemane_stage');

