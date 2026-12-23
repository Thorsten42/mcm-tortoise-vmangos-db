-- Blasted Lands (map 0): the quest 2681 "The Stones That Bind Us" of mod-zone-blasted-lands as rows -- the four Stones of Binding
-- (141812, 141857, 141858, 141859) and the Servants of Razelikh, Grol, Allistarj and Sevine (7668-7671). From fork/1181dev 82608a173.
--
-- The C++ keeps its script names (go_stone_of_binding, npc_servant): mod-zone-blasted-lands is the switch, read once as the world
-- starts (mod_zone_blasted_lands_loader.cpp:15, mod-zone-blasted-lands.Enable). Loaded, a script found by name comes first
-- (CreatureAISelector.cpp:45), so the servants' creature_ai_* rows are never read, and the stones' use rows wait on condition
-- 230121 (SCRIPT_LOADED reversed, on the stone: true only while no script holds its name). Not loaded, the names find no script
-- and the rows run. Nothing here touches a script_name or an ai_name.
--
-- The C++ (blasted_lands.cpp:44-122): using a stone makes the nearest live servant within 30 yd cast Fel Curse (12938) on itself.
-- A servant never drops below 10 percent health (the hit is zeroed, :106-108), and at 14 percent and under it casts Spirit Shock
-- (10794) on itself every second (:93-96). A Fel Curse hit while the Spirit Shock is up kills it when its victim is a player (:117-120).
-- As rows:
--   stone use (generic script entry*100+1): Fel Curse on the nearest live servant of its entry within 30 yd, triggered, on itself.
--   the floor: event entry*100+6 (DAMAGE_TAKEN at 10 percent, in combat, not in phase 1) zeroes the hit; event
--   entry*100+5 (DAMAGE_TAKEN at the killing blow) sets phase 1 first, so a hit larger than the health lands as in the
--   C++. The spawn and evade scripts set the invincibility threshold at 0 (off), they set 1 percent before.
--   event entry*100+4 (in combat, on every update, health 14 percent or less): Spirit Shock on itself, up or not.
--   event entry*100+2 (hit by Fel Curse, condition 766810: the Spirit Shock is up on the servant): over unless the victim is a player,
--   the floor off, the player deals the servant its whole health. Today this event removed the floor on any Fel Curse hit.
-- Open differences from the C++ (none accepted): the rows act in combat where the C++ needs a victim; a hit that
-- leaves exactly 10 percent is zeroed and one exactly equal to the health lands (the C++ does the reverse); and the
-- stone's Fel Curse comes at the next map update (a started script waits for it). The servants' steps run at once
-- inside the AI hook (CreatureEventAI.cpp:1083), as the C++ does.
--
-- Ids: events entry*100+2, +4, +5, +6 and scripts +2, +4, +5 for each entry (766802 ... 767106), condition 766810
-- (and the shared 509001 and 2800026), generic scripts
-- 14181201 / 14185701 / 14185801 / 14185901: free in the line's sql/, modules/ and src/.
-- Load: run into the world database, then restart the world server (the rule tables are read at start). Each id is deleted before it
-- is inserted, so it is safe to run twice. blasted_lands_restore.sql puts back what it changes.

DELETE FROM `conditions` WHERE `condition_entry` = 766810;
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(766810, 1, 10794, 0, 0, 0, 2);
-- the shared condition other rows migrations write under the same entry: whichever comes first
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3);
-- the shared in-combat and health conditions, written by other rows sets under the same entries
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(509001, 43, 0, 0, 0, 0, 2),
(2800026, 41, 14, 2, 0, 0, 2);

DELETE FROM `generic_scripts` WHERE `id` = 14181201;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(14181201, 0, 0, 15, 12938, 2, 0, 0, 7668, 30, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone of Binding - the nearest live Servant of Razelikh within 30 yd casts Fel Curse on itself (blasted_lands.cpp:52 and :65)');
DELETE FROM `generic_scripts` WHERE `id` = 14185701;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(14185701, 0, 0, 15, 12938, 2, 0, 0, 7669, 30, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone of Binding - the nearest live Servant of Grol within 30 yd casts Fel Curse on itself (blasted_lands.cpp:52 and :65)');
DELETE FROM `generic_scripts` WHERE `id` = 14185801;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(14185801, 0, 0, 15, 12938, 2, 0, 0, 7670, 30, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone of Binding - the nearest live Servant of Allistarj within 30 yd casts Fel Curse on itself (blasted_lands.cpp:52 and :65)');
DELETE FROM `generic_scripts` WHERE `id` = 14185901;
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(14185901, 0, 0, 15, 12938, 2, 0, 0, 7671, 30, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone of Binding - the nearest live Servant of Sevine within 30 yd casts Fel Curse on itself (blasted_lands.cpp:52 and :65)');

DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141812 AND `script_id` = 14181201;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(141812, 14181201, 230121, 0, 'Stone of Binding for Razelikh: Fel Curse on the servant while no script holds the stone, the goober use goes on');
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141857 AND `script_id` = 14185701;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(141857, 14185701, 230121, 0, 'Stone of Binding for Grol: Fel Curse on the servant while no script holds the stone, the goober use goes on');
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141858 AND `script_id` = 14185801;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(141858, 14185801, 230121, 0, 'Stone of Binding for Allistarj: Fel Curse on the servant while no script holds the stone, the goober use goes on');
DELETE FROM `gameobject_use_generic_script` WHERE `entry` = 141859 AND `script_id` = 14185901;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(141859, 14185901, 230121, 0, 'Stone of Binding for Sevine: Fel Curse on the servant while no script holds the stone, the goober use goes on');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (766802, 766804, 766805);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(766802, 0, 0, 32, 85, 0, 1, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless the victim is a player, a pet kills nothing (blasted_lands.cpp:119)'),
(766802, 0, 1, 52, 0, 1, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the floor off, the kill below is not clamped (blasted_lands.cpp:120)'),
(766802, 0, 2, 48, 100, 1, 0, 0, 0, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the victim player deals the servant its whole health, the kill credit is the player (DoKillUnit, blasted_lands.cpp:120)'),
(766804, 0, 0, 15, 10794, 4, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spirit Shock on itself, up or not, the checks of DoCastSpellIfCan only (blasted_lands.cpp:93-96)'),
(766805, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Razelikh - phase 1: the hit that leaves no health lands (blasted_lands.cpp:106 lets it through)');
UPDATE `creature_ai_scripts` SET `datalong` = 0 WHERE `id` IN (766801, 766803) AND `command` = 52 AND `datalong` IN (1, 10) AND `datalong2` = 1;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (766902, 766904, 766905);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(766902, 0, 0, 32, 85, 0, 1, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless the victim is a player, a pet kills nothing (blasted_lands.cpp:119)'),
(766902, 0, 1, 52, 0, 1, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the floor off, the kill below is not clamped (blasted_lands.cpp:120)'),
(766902, 0, 2, 48, 100, 1, 0, 0, 0, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the victim player deals the servant its whole health, the kill credit is the player (DoKillUnit, blasted_lands.cpp:120)'),
(766904, 0, 0, 15, 10794, 4, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spirit Shock on itself, up or not, the checks of DoCastSpellIfCan only (blasted_lands.cpp:93-96)'),
(766905, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Grol - phase 1: the hit that leaves no health lands (blasted_lands.cpp:106 lets it through)');
UPDATE `creature_ai_scripts` SET `datalong` = 0 WHERE `id` IN (766901, 766903) AND `command` = 52 AND `datalong` IN (1, 10) AND `datalong2` = 1;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (767002, 767004, 767005);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(767002, 0, 0, 32, 85, 0, 1, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless the victim is a player, a pet kills nothing (blasted_lands.cpp:119)'),
(767002, 0, 1, 52, 0, 1, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the floor off, the kill below is not clamped (blasted_lands.cpp:120)'),
(767002, 0, 2, 48, 100, 1, 0, 0, 0, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the victim player deals the servant its whole health, the kill credit is the player (DoKillUnit, blasted_lands.cpp:120)'),
(767004, 0, 0, 15, 10794, 4, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spirit Shock on itself, up or not, the checks of DoCastSpellIfCan only (blasted_lands.cpp:93-96)'),
(767005, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Allistarj - phase 1: the hit that leaves no health lands (blasted_lands.cpp:106 lets it through)');
UPDATE `creature_ai_scripts` SET `datalong` = 0 WHERE `id` IN (767001, 767003) AND `command` = 52 AND `datalong` IN (1, 10) AND `datalong2` = 1;
DELETE FROM `creature_ai_scripts` WHERE `id` IN (767102, 767104, 767105);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(767102, 0, 0, 32, 85, 0, 1, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over unless the victim is a player, a pet kills nothing (blasted_lands.cpp:119)'),
(767102, 0, 1, 52, 0, 1, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the floor off, the kill below is not clamped (blasted_lands.cpp:120)'),
(767102, 0, 2, 48, 100, 1, 0, 0, 0, 0, 1, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the victim player deals the servant its whole health, the kill credit is the player (DoKillUnit, blasted_lands.cpp:120)'),
(767104, 0, 0, 15, 10794, 4, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spirit Shock on itself, up or not, the checks of DoCastSpellIfCan only (blasted_lands.cpp:93-96)'),
(767105, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Servant of Sevine - phase 1: the hit that leaves no health lands (blasted_lands.cpp:106 lets it through)');
UPDATE `creature_ai_scripts` SET `datalong` = 0 WHERE `id` IN (767101, 767103) AND `command` = 52 AND `datalong` IN (1, 10) AND `datalong2` = 1;

DELETE FROM `creature_ai_events` WHERE `id` IN (766802, 766804, 766805, 766806);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(766802, 7668, 766810, 8, 0, 100, 1, 12938, -1, 0, 0, 766802, 0, 0, 'Servant of Razelikh - Fel Curse while the Spirit Shock is up: the victim player kills it'),
(766804, 7668, 2800026, 0, 0, 100, 129, 0, 0, 0, 0, 766804, 0, 0, 'Servant of Razelikh - Spirit Shock on every update in combat at 14 percent health or less'),
(766805, 7668, 0, 37, 0, 100, 1, 0, 256, 0, 0, 766805, 0, 0, 'Servant of Razelikh - a hit that leaves no health: phase 1, the floor below lets it land'),
(766806, 7668, 509001, 37, 2, 100, 1, 10, 258, 0, 0, 0, 0, 0, 'Servant of Razelikh - in combat a hit that would leave it under 10 percent is zeroed');
DELETE FROM `creature_ai_events` WHERE `id` IN (766902, 766904, 766905, 766906);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(766902, 7669, 766810, 8, 0, 100, 1, 12938, -1, 0, 0, 766902, 0, 0, 'Servant of Grol - Fel Curse while the Spirit Shock is up: the victim player kills it'),
(766904, 7669, 2800026, 0, 0, 100, 129, 0, 0, 0, 0, 766904, 0, 0, 'Servant of Grol - Spirit Shock on every update in combat at 14 percent health or less'),
(766905, 7669, 0, 37, 0, 100, 1, 0, 256, 0, 0, 766905, 0, 0, 'Servant of Grol - a hit that leaves no health: phase 1, the floor below lets it land'),
(766906, 7669, 509001, 37, 2, 100, 1, 10, 258, 0, 0, 0, 0, 0, 'Servant of Grol - in combat a hit that would leave it under 10 percent is zeroed');
DELETE FROM `creature_ai_events` WHERE `id` IN (767002, 767004, 767005, 767006);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(767002, 7670, 766810, 8, 0, 100, 1, 12938, -1, 0, 0, 767002, 0, 0, 'Servant of Allistarj - Fel Curse while the Spirit Shock is up: the victim player kills it'),
(767004, 7670, 2800026, 0, 0, 100, 129, 0, 0, 0, 0, 767004, 0, 0, 'Servant of Allistarj - Spirit Shock on every update in combat at 14 percent health or less'),
(767005, 7670, 0, 37, 0, 100, 1, 0, 256, 0, 0, 767005, 0, 0, 'Servant of Allistarj - a hit that leaves no health: phase 1, the floor below lets it land'),
(767006, 7670, 509001, 37, 2, 100, 1, 10, 258, 0, 0, 0, 0, 0, 'Servant of Allistarj - in combat a hit that would leave it under 10 percent is zeroed');
DELETE FROM `creature_ai_events` WHERE `id` IN (767102, 767104, 767105, 767106);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(767102, 7671, 766810, 8, 0, 100, 1, 12938, -1, 0, 0, 767102, 0, 0, 'Servant of Sevine - Fel Curse while the Spirit Shock is up: the victim player kills it'),
(767104, 7671, 2800026, 0, 0, 100, 129, 0, 0, 0, 0, 767104, 0, 0, 'Servant of Sevine - Spirit Shock on every update in combat at 14 percent health or less'),
(767105, 7671, 0, 37, 0, 100, 1, 0, 256, 0, 0, 767105, 0, 0, 'Servant of Sevine - a hit that leaves no health: phase 1, the floor below lets it land'),
(767106, 7671, 509001, 37, 2, 100, 1, 10, 258, 0, 0, 0, 0, 0, 'Servant of Sevine - in combat a hit that would leave it under 10 percent is zeroed');
