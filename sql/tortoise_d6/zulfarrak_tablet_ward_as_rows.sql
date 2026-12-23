-- Zul'Farrak (map 209), the Tablet of Theka and the Ward of Zum'rah: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/zulfarrak_tablet_ward.py from d6_world; zulfarrak_tablet_ward_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-zulfarrak is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-zulfarrak`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- The tablet: the menu row (1053, 1653) runs gossip script 2091501 (QUEST_EXPLORED 2936, the player alone, no distance), and
-- menu 1053 gets a QUESTGIVER option gated on the module being loaded: module off it fails and the menu lists no quest, so the
-- tablet shows the C++'s text only and the turn-in stays at Master Gadrin. The relation (142715, 2936) stays: without it the
-- server never sends the tablet's activate flag and the client cannot use it (flags 4). The condition asks for the quest
-- INCOMPLETE, as the C++ does (the spec's value2 0 also takes a finished one).
-- The ward: no spell_template change, no core change. spell_id1 stays 11088 (TotemAI casts it at the summon); the spell lists of
-- Zum'rah (72710 slot 3) and Velratha (77950 slot 2) run creature_spells script 2091502 after the cast of 11086, gated by 43001,
-- and one second on every ward within 40 yd takes 11087 (PERIODIC_TRIGGER_SPELL 11088, 5 s) unless it has it.
-- Divergence: the first tick is the summon + 1 s + 5 s where the C++'s first timed cast is at +5 s (one second late).
-- ADD_AURA carries TARGET_SELF: without it the aura's caster is the spell list's target, and the skeletons would be that unit's.


DELETE FROM `conditions` WHERE `condition_entry` IN (209080, 209081, 209082);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(209080, 9, 2936, 1, 0, 0, 0),
(209081, -1, 43001, 209080, 0, 0, 0),
(209082, 1, 11087, 0, 0, 0, 3);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43001, 63, 0, 0, 0, 0, 1),
(429055, 63, 0, 0, 0, 0, 0);

DELETE FROM `generic_scripts` WHERE `id` IN (2091510, 2091511);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2091510, 1, 0, 68, 2091511, 2, 7785, 40, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ward of Zum''rah - every ward within 40 yd takes the aura (trt B249)'),
(2091511, 0, 0, 74, 11087, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 209082, 'Ward of Zum''rah - the passive aura: 11088 every 5 s (trt B249)');

DELETE FROM `gossip_scripts` WHERE `id` IN (2091501);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2091501, 0, 0, 7, 2936, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 209081, 'Tablet of Theka - The Spider God explored for the player alone (no distance check: with one the command fails the quest out of range) (trt B249)');

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 1053 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(1053, 0, 0, 'GOSSIP_OPTION_QUESTGIVER', 0, 2, 2, 0, 0, 0, 0, 0, NULL, 0, 429055);

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_spells_scripts` WHERE `id` = 2091502 AND `command` = 39 AND `comments` = 'Ward of Zum''rah cast - the visit over the wards, once the totem stands (module off) (trt B249)';
INSERT INTO `creature_spells_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2091502, 0, 0, 39, 2091510, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ward of Zum''rah cast - the visit over the wards, once the totem stands (module off) (trt B249)');

UPDATE `gossip_menu` SET `script_id` = 2091501 WHERE `entry` = 1053 AND `text_id` = 1653;
UPDATE `creature_spells` SET `scriptId_3` = 2091502 WHERE `entry` = 72710;
UPDATE `creature_spells` SET `scriptId_2` = 2091502 WHERE `entry` = 77950;
