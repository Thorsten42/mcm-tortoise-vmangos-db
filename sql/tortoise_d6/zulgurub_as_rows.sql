-- Zul'Gurub (map 309), the gong, Gahz'ranka, Venoxis and the trash: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/zulgurub.py from d6_world; zulgurub_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-zulgurub is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-zulgurub`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Second pass: Jeklik, her bomb bats, the Shade of Jin'do, the brazier's lightning and the tablets. Jeklik's
-- Charge goes at a random player out of melee (the C++: the nearest at 10-40 yd); her bats from the cave come
-- at random points of it, facing as she does; her casts keep no global cooldown of their own. The bomb bats
-- take the zone into their own sight and throw at their own random attacker (the C++: Jeklik's); the Inferno
-- lies 15 s. The Shade's hexed victim loses its threat within half a second. The brazier's lightning strikes
-- on the half-second. The tablets' recipe is learned as their text shows (the C++: before it, even with none).
-- Third pass: Ohgan. A player it kills reaches Mandokir's KilledUnit by a script event, a seam in his C++ (the
-- C++ asked the Mandokir nearest that player; the rows, the one within 100 yd of Ohgan, edge to edge). Its
-- Execute waits for its victim at 19 % or under (the C++: under 20). Out of a fight it asks him for his victim
-- every second (the C++: every update).
-- First pass, now: the gong's event runs and is stopped at once while Arlokk is up or done (the C++ kept the gong
-- from being struck). Venoxis keeps his size in the snake form (the fifth pass gives him the height leash); his parasitic serpents go
-- at a random attacker. The doctor aims at a player out of melee (the C++: the farthest within 10-20 yd); the bat
-- rider is not made fear-immune at 40 %. The berserkers' and bat riders' own EventAI rules, dead under the C++ and
-- different from it, are taken away.
-- Fourth pass (module off only; docs/a25-zg-module-off-rows-spec.md). Where the spec and the C++ or the rows part:
-- the forcefield is a door spawned open (state 0), so CLOSE_DOOR puts it up (OPEN_DOOR stops at a door not closed) and
-- RESET_DOOR_OR_BUTTON takes it down, by gameobject guid (target type 12, not 9). CONDITION_LEVEL refuses a level above
-- 60 as it loads, so the level up reads UNIT_FIELD_LEVEL's bits (HAS_FLAG, conditions 309420-309439, not 309420-309429)
-- and stops at level 73. Mandokir's level is set back to 63 when he evades (the C++ Reset does). The Shade attacks the
-- deluded player first and has the players put on its threat list a second later (ADD_THREAT does nothing for a
-- creature not in a fight). Every step that tests a condition on Mandokir or Hakkar has TARGET_SELF, so the condition
-- reads him and not the invoker. The Mudskunk Lure's terminate condition 309041 moves to 10309041 (it names 429055).
-- Fifth pass (B291, docs/b291-zulgurub-rows-spec.md): the rest of the module-off C++ as rows -- Thekal and the zealots,
-- Jin'do's totem, ward, Hex and Banish, the brainwash totem, Mandokir's Chained Spirits, Watch, Charge, Whirlwind and Mortal
-- Strike, the spirit's rez, the 17 Jinxed Hoodoo Piles, Venoxis' height leash. Every generic reached from a hook, an aura
-- event or a gameobject starts with the INSTANCE_SCRIPTED gate; the rules sleep behind ai_name EventAI. Core ids the rows
-- wait for (stage 2): command 110 SET_LOOT_BLOCK, condition 69 THREAT_ABOVE_STORED. Not mirrored: the madness disable
-- (Q2), the pile's GM check and one-use flag. The Speaker's row
-- 1139104 writes 5 = 4 (SPECIAL), which the C++ counts as an encounter in progress; slot 5 has the generic store's
-- 0x8 for it (B225).

CREATE TABLE IF NOT EXISTS `instance_hook_script` (
  `map` int unsigned NOT NULL COMMENT 'map_template.entry, a dungeon or raid',
  `event` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '0 creature create (source and target the creature), 1 creature death (source the creature, target its killer), 2 custom spell cast (source the caster, target the target)',
  `entry` int unsigned NOT NULL COMMENT 'creature_template.entry (events 0 and 1) or spell_template.entry (event 2)',
  `script_id` int unsigned NOT NULL COMMENT 'generic_scripts.id',
  `condition_id` int unsigned NOT NULL DEFAULT 0 COMMENT 'conditions.condition_entry, of the target, the map and the source; 0 always',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`map`, `event`, `entry`, `script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Generic script rows started by an instance hook, where no instance script is loaded for the map';

CREATE TABLE IF NOT EXISTS `aura_event_script` (
  `spell_id` int unsigned NOT NULL COMMENT 'spell_template.entry',
  `eff_index` tinyint unsigned NOT NULL DEFAULT 0 COMMENT 'the aura effect (0-2) the event runs for; a spell hook runs once per effect',
  `event` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '0 apply, 1 remove (any mode), 2 expire (removed by its duration), 3 periodic tick (end of the tick), 4 dispel (once per aura, eff_index 0; before it is removed)',
  `script_id` int unsigned NOT NULL COMMENT 'generic_scripts.id; the aura target is its source, the aura caster its target',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`, `eff_index`, `event`, `script_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci COMMENT='Generic script rows started on an aura event, where no aura script is bound to the spell';

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11347;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11348;
UPDATE `creature_template` SET `spell_list_id` = 0 WHERE `entry` = 11352;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11380;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11382;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11831;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14507;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14510;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14515;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14517;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14599;
UPDATE `creature_template` SET `spell_list_id` = 0 WHERE `entry` = 14750;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14834;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14965;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14986;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14988;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15009;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15041;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15084;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15101;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15112;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15114;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 15117;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 987800;

DELETE FROM `conditions` WHERE `condition_entry` IN (309011, 309040, 309312, 309320, 309321, 309322, 309330, 309331, 309332, 309350, 309352, 309354, 309356, 309357, 309410, 309411, 309412, 309413, 309414, 309415, 309420, 309421, 309422, 309423, 309424, 309425, 309426, 309427, 309430, 309431, 309432, 309433, 309434, 309435, 309436, 309437, 309438, 309439, 309605, 309606, 309620, 309621, 309622, 309628, 309629, 309630, 309631, 309634, 309636, 309637, 309638, 309639, 309640, 309641, 309642, 309643, 309644, 309653, 309654, 309655, 309656, 309658, 309659, 309660, 309662, 309665, 309666, 309667, 309669, 309671, 309672, 309673, 309674, 309675, 309676, 309678, 309681, 309682, 309685, 309700, 309701, 309704, 309706, 309707, 309708, 309714, 309715, 309720, 309721, 309722, 309723, 309724, 309725, 309726, 309727, 309728, 309729, 309730, 309731, 309732, 309733, 309734, 309735, 309736, 309737, 309738, 309739, 309740, 309741, 309742, 309743, 309744, 309745, 309746, 309747, 309748, 309749, 309750, 309751, 309752, 309753, 309754, 309755, 309756, 309757, 309758, 309759, 309760, 309761, 309762, 309763, 309764, 309765, 309766, 309767, 309771, 10309001, 10309004, 10309041, 10309351, 10309353, 10309355, 10309649, 10309651, 10309652);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(10309001, -2, 129001, 532001, 0, 0, 0),
(10309004, -1, 230000, 10309001, 0, 0, 0),
(309011, 34, 12, 1, 0, 0, 1),
(309312, 1, 24306, 0, 0, 0, 1),
(309330, 12, 29, 0, 0, 0, 1),
(309331, 12, 30, 0, 0, 0, 1),
(309332, 12, 31, 0, 0, 0, 1),
(309350, 12, 29, 0, 0, 0, 0),
(309352, 12, 30, 0, 0, 0, 0),
(10309351, -1, 309352, 309330, 0, 0, 0),
(309354, 12, 31, 0, 0, 0, 0),
(10309353, -1, 309354, 309330, 309331, 0, 0),
(309356, 12, 32, 0, 0, 0, 0),
(10309355, -1, 309356, 309330, 309331, 309332, 0),
(309357, -1, 351, 352, 0, 0, 2),
(309040, 34, 12, 0, 0, 0, 1),
(10309041, -2, 429055, 309040, 0, 0, 0),
(309320, 1, 24306, 0, 0, 0, 0),
(309321, 44, 0, 0, 0, 0, 0),
(309322, -1, 309320, 309321, 0, 0, 0),
(309410, 20, 11391, 100, 0, 0, 0),
(309411, 20, 11391, 100, 0, 0, 1),
(309412, 31, 46, 256, 0, 0, 0),
(309413, 31, 46, 33554432, 0, 0, 1),
(309414, -1, 309411, 309412, 0, 0, 0),
(309415, -1, 309410, 309413, 0, 0, 0),
(309420, 31, 34, 1, 0, 0, 0),
(309421, 31, 34, 2, 0, 0, 0),
(309422, 31, 34, 4, 0, 0, 0),
(309423, 31, 34, 8, 0, 0, 0),
(309424, 31, 34, 1, 0, 0, 1),
(309425, 31, 34, 2, 0, 0, 1),
(309426, 31, 34, 4, 0, 0, 1),
(309427, 31, 34, 8, 0, 0, 1),
(309430, 31, 34, 64, 0, 0, 1),
(309431, -1, 309424, 309425, 309426, 309427, 0),
(309432, -1, 309420, 309425, 309426, 309427, 0),
(309433, -1, 309424, 309421, 309426, 309427, 0),
(309434, -1, 309420, 309421, 309426, 309427, 0),
(309435, -1, 309424, 309425, 309422, 309427, 0),
(309436, -1, 309420, 309425, 309422, 309427, 0),
(309437, -1, 309424, 309421, 309422, 309427, 0),
(309438, -1, 309420, 309421, 309422, 309427, 0),
(309439, -1, 309424, 309425, 309426, 309423, 0),
(309605, 12, 32, 0, 0, 0, 1),
(309606, -1, 309332, 309605, 0, 0, 0),
(309700, -1, 43001, 309330, 309331, 309606, 0),
(309701, 4, 3379, 0, 0, 0, 0),
(309704, -1, 309701, 116, 117, 0, 2),
(309621, 1, 24210, 0, 0, 0, 0),
(309620, 34, 13, 28, 2, 0, 0),
(309622, 20, 14515, 300, 0, 0, 3),
(309628, 68, 57, 0, 0, 0, 2),
(309629, 68, 46, 1, 0, 0, 2),
(309630, -2, 309628, 309629, 0, 0, 0),
(309631, -1, 85, 116, 0, 0, 0),
(309706, 31, 34, 64, 0, 0, 0),
(309707, 31, 34, 32, 0, 0, 0),
(309708, 31, 34, 16, 0, 0, 0),
(309714, 31, 34, 32, 0, 0, 1),
(309715, 31, 34, 16, 0, 0, 1),
(309720, -1, 309430, 309707, 309708, 309423, 0),
(309721, -1, 309426, 309421, 309420, 309720, 0),
(309722, -1, 309422, 309425, 309424, 309720, 0),
(309723, -1, 309422, 309425, 309420, 309720, 0),
(309724, -1, 309422, 309421, 309424, 309720, 0),
(309725, -1, 309422, 309421, 309420, 309720, 0),
(309726, -1, 309706, 309714, 309715, 309427, 0),
(309727, -1, 309426, 309425, 309424, 309726, 0),
(309728, -1, 309426, 309425, 309420, 309726, 0),
(309729, -1, 309426, 309421, 309424, 309726, 0),
(309730, -1, 309426, 309421, 309420, 309726, 0),
(309731, -1, 309422, 309425, 309424, 309726, 0),
(309732, -1, 309422, 309425, 309420, 309726, 0),
(309733, -1, 309422, 309421, 309424, 309726, 0),
(309734, -1, 309422, 309421, 309420, 309726, 0),
(309735, -1, 309706, 309714, 309715, 309423, 0),
(309736, -1, 309426, 309425, 309424, 309735, 0),
(309737, -1, 309426, 309425, 309420, 309735, 0),
(309738, -1, 309426, 309421, 309424, 309735, 0),
(309739, -1, 309426, 309421, 309420, 309735, 0),
(309740, -1, 309422, 309425, 309424, 309735, 0),
(309741, -1, 309422, 309425, 309420, 309735, 0),
(309742, -1, 309422, 309421, 309424, 309735, 0),
(309743, -1, 309422, 309421, 309420, 309735, 0),
(309744, -1, 309706, 309714, 309708, 309427, 0),
(309745, -1, 309426, 309425, 309424, 309744, 0),
(309746, -1, 309426, 309425, 309420, 309744, 0),
(309747, -1, 309426, 309421, 309424, 309744, 0),
(309748, -1, 309426, 309421, 309420, 309744, 0),
(309749, -1, 309422, 309425, 309424, 309744, 0),
(309750, -1, 309422, 309425, 309420, 309744, 0),
(309751, -1, 309422, 309421, 309424, 309744, 0),
(309752, -1, 309422, 309421, 309420, 309744, 0),
(309753, -1, 309706, 309714, 309708, 309423, 0),
(309754, -1, 309426, 309425, 309424, 309753, 0),
(309755, -1, 309426, 309425, 309420, 309753, 0),
(309756, -1, 309426, 309421, 309424, 309753, 0),
(309757, -1, 309426, 309421, 309420, 309753, 0),
(309758, -1, 309422, 309425, 309424, 309753, 0),
(309759, -1, 309422, 309425, 309420, 309753, 0),
(309760, -1, 309422, 309421, 309424, 309753, 0),
(309761, -1, 309422, 309421, 309420, 309753, 0),
(309762, -1, 309706, 309707, 309715, 309427, 0),
(309763, -1, 309426, 309425, 309424, 309762, 0),
(309764, -1, 309426, 309425, 309420, 309762, 0),
(309765, -1, 309426, 309421, 309424, 309762, 0),
(309653, 20, 11347, 100, 0, 1, 0),
(309654, 20, 11348, 100, 0, 1, 0),
(309655, 20, 14599, 100, 0, 1, 0),
(10309651, -2, 309653, 309654, 309655, 0, 0),
(309658, -2, 309653, 309654, 309655, 0, 1),
(309656, 39, 0, 0, 0, 0, 0),
(10309652, -1, 309656, 209012, 0, 0, 0),
(309659, 38, 35, 2, 0, 0, 0),
(309766, -1, 309656, 209012, 309659, 0, 0),
(309641, 38, 1, 1, 0, 0, 0),
(309685, -1, 119, 309641, 0, 0, 0),
(309767, 16, 14509, 0, 0, 0, 0),
(309771, 41, 49, 2, 0, 0, 3),
(309660, 20, 14987, 200, 0, 0, 3),
(309666, 33, 309, 0, 0, 0, 0),
(309667, 16, 11380, 0, 0, 0, 0),
(309669, -1, 309666, 309667, 0, 0, 3),
(309662, 33, 309, 0, 0, 0, 1),
(309636, 1, 17172, 0, 0, 0, 1),
(309637, 1, 24261, 0, 0, 0, 1),
(309665, -1, 85, 116, 309636, 309637, 0),
(309643, 1, 19134, 0, 0, 0, 1),
(309671, -1, 309656, 309643, 0, 0, 0),
(309672, 69, 3, 500, 0, 0, 0),
(309674, -2, 309671, 309672, 0, 0, 0),
(309644, 1, 24314, 0, 0, 0, 0),
(309676, -1, 309674, 309644, 0, 0, 0),
(309678, 38, 40, 2, 0, 0, 1),
(309673, 34, 14, 1, 0, 0, 1),
(10309649, -1, 329030, 450028, 116, 0, 0),
(309634, 31, 46, 33554432, 0, 0, 3),
(309639, 39, 0, 0, 0, 0, 1),
(309675, -1, 116, 309639, 0, 0, 0),
(309681, -1, 309641, 116, 189002, 0, 0),
(309682, -1, 116, 189002, 0, 0, 0),
(309638, 68, 43, 0, 0, 0, 2),
(309640, 68, 27, 1, 0, 0, 2),
(309642, -2, 309638, 309640, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230000, 62, 0, 0, 0, 0, 1),
(129001, 34, 1, 1, 0, 0, 0),
(532001, 34, 1, 3, 0, 0, 0),
(309010, 34, 12, 1, 0, 0, 0),
(409020, 38, 5, 2, 0, 0, 0),
(309310, 34, 2, 1, 0, 0, 0),
(309311, 34, 2, 1, 0, 0, 1),
(309401, 41, 19, 2, 0, 0, 0),
(349003, 34, 1, 3, 0, 0, 1),
(230090, 34, 2, 3, 0, 0, 1),
(229251, 34, 3, 3, 0, 0, 1),
(230064, 34, 4, 3, 0, 0, 1),
(229237, 34, 6, 3, 0, 0, 1),
(429055, 63, 0, 0, 0, 0, 0),
(43001, 63, 0, 0, 0, 0, 1),
(469110, 34, 8, 3, 0, 0, 0),
(230040, 34, 6, 3, 0, 0, 0),
(229243, 34, 9, 3, 0, 0, 0),
(532003, 34, 3, 3, 0, 0, 0),
(33003, 34, 4, 3, 0, 0, 0),
(3600101, 55, 1, 0, 0, 0, 0),
(209012, 38, 5, 1, 0, 0, 0),
(450028, 38, 40, 2, 0, 0, 0),
(70043, 41, 49, 2, 0, 0, 0),
(469000, 34, 8, 3, 0, 0, 1),
(230052, 34, 7, 3, 0, 0, 1),
(229217, 34, 15, 1, 0, 0, 0),
(329030, 38, 8, 1, 0, 0, 0),
(35017, 38, 4, 2, 0, 0, 0),
(189002, 37, 0, 0, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (309101, 309102, 309103, 309104, 309201, 309202, 309203, 309204, 309205, 309301, 309302, 309303, 309304, 309305, 309306, 309401, 309402, 309403, 309404, 309405, 309406, 309407, 309408, 309409, 309410, 309411, 309412, 309413);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(309101, 'Ssserenity..at lassst!', 'Ssserenity..at lassst!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(309102, 'Let the coils of hate unfurl!', 'Let the coils of hate unfurl!', 1, 8421, 0, 0, 0, 0, 0, 0, 0),
(309103, 'Gurubashi Bat Rider becomes fully engulfed in flames.', 'Gurubashi Bat Rider becomes fully engulfed in flames.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(309104, 'Gurubashi Bat Rider gets a crazed look in his eye.', 'Gurubashi Bat Rider gets a crazed look in his eye.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(309201, 'Lord Hir''eek, grant me wings of vengance!', 'Lord Hir''eek, grant me wings of vengance!', 1, 8417, 0, 0, 0, 0, 0, 0, 0),
(309202, 'Finally ...death. Curse you Hakkar! Curse you!', 'Finally ...death. Curse you Hakkar! Curse you!', 1, 8422, 0, 0, 0, 0, 0, 0, 0),
(309203, 'Jeklik emits a deafening shriek, calling for help.', 'Jeklik emits a deafening shriek, calling for help.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(309204, 'Jeklik begins to cast a Great Heal!', 'Jeklik begins to cast a Great Heal!', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(309205, 'I command you to rain fire down upon these invaders!', 'I command you to rain fire down upon these invaders!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(309301, 'Bethekk, your priestess calls upon your might!', 'Bethekk, your priestess calls upon your might!', 1, 8416, 0, 0, 0, 0, 0, 0, 0),
(309302, 'At last, I am free of the Soulflayer!', 'At last, I am free of the Soulflayer!', 1, 8412, 0, 0, 0, 0, 0, 0, 0),
(309303, 'I''ll feed your souls to Hakkar himself!', 'I''ll feed your souls to Hakkar himself!', 1, 8413, 0, 0, 0, 0, 0, 0, 0),
(309304, '%s goes into a rage after seeing his raptor fall in battle!', '%s goes into a rage after seeing his raptor fall in battle!', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(309305, 'DING!', 'DING!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(309306, 'GRATS!', 'GRATS!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(309401, 'Feast on $n, my pretties!', 'Feast on $n, my pretties!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(309402, 'PRIDE HERALDS THE END OF YOUR WORLD. COME, MORTALS! FACE THE WRATH OF THE SOULFLAYER!', 'PRIDE HERALDS THE END OF YOUR WORLD. COME, MORTALS! FACE THE WRATH OF THE SOULFLAYER!', 1, 8414, 0, 0, 0, 0, 0, 0, 0),
(309404, 'Aid me my brood!', 'Aid me my brood!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(309403, 'Draw me to your web mistress Shadra. Unleash your venom!', 'Draw me to your web mistress Shadra. Unleash your venom!', 1, 8418, 0, 0, 0, 0, 0, 0, 0),
(309406, 'Bless you mortal for this release. Hakkar controls me no longer...', 'Bless you mortal for this release. Hakkar controls me no longer...', 1, 8423, 0, 0, 0, 0, 0, 0, 0),
(309405, 'Shadra, make of me your avatar!', 'Shadra, make of me your avatar!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(309408, '%s is resurrected by a nearby ally!', '%s is resurrected by a nearby ally!', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(309407, '%s dies.', '%s dies.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(309409, 'Shirvallah, fill me with your RAGE!', 'Shirvallah, fill me with your RAGE!', 1, 8419, 0, 0, 0, 0, 0, 0, 0),
(309410, 'Hakkar binds me no more! Peace at last!', 'Hakkar binds me no more! Peace at last!', 1, 8424, 0, 0, 0, 0, 0, 0, 0),
(309411, '$N! I''m watching you!', '$N! I''m watching you!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(309412, 'Don''t make me angry. You won''t like it when I''m angry.', 'Don''t make me angry. You won''t like it when I''m angry.', 4, 0, 0, 0, 0, 0, 0, 0, 0),
(309413, 'I am released through you! Avenge me!', 'I am released through you! Avenge me!', 4, 0, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `creature_ai_events` WHERE `id` = 1135201;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1135201;
DELETE FROM `creature_ai_events` WHERE `id` = 1135204;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1135204;
DELETE FROM `creature_ai_events` WHERE `id` = 1475001;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1475001;
DELETE FROM `creature_ai_events` WHERE `id` = 1475003;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1475003;
DELETE FROM `creature_ai_events` WHERE `id` = 1475005;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1475005;
DELETE FROM `creature_ai_events` WHERE `id` IN (1134731, 1134732, 1134733, 1134734, 1134735, 1134736, 1134737, 1134738, 1134831, 1134832, 1134833, 1134834, 1134835, 1134836, 1134837, 1134838, 1134839, 1135211, 1135212, 1135213, 1135214, 1135215, 1138001, 1138002, 1138003, 1138004, 1138005, 1138006, 1138031, 1138032, 1138033, 1138034, 1138035, 1138036, 1138037, 1138201, 1138202, 1138203, 1138204, 1138205, 1138206, 1138207, 1138208, 1138209, 1138210, 1138231, 1138232, 1138233, 1138234, 1138235, 1138236, 1138237, 1138238, 1138239, 1138240, 1183101, 1183102, 1183103, 1183104, 1183105, 1450701, 1450702, 1450703, 1450704, 1450705, 1450706, 1450707, 1450711, 1450712, 1450713, 1450714, 1450715, 1450721, 1450722, 1450723, 1450724, 1450731, 1451001, 1451031, 1451032, 1451033, 1451034, 1451035, 1451036, 1451037, 1451038, 1451039, 1451040, 1451041, 1451042, 1451043, 1451044, 1451045, 1451501, 1451502, 1451503, 1451531, 1451532, 1451533, 1451534, 1451535, 1451536, 1451537, 1451538, 1451539, 1451540, 1451541, 1451542, 1451701, 1451702, 1451703, 1451704, 1451705, 1451706, 1451707, 1451711, 1451712, 1451713, 1451714, 1451715, 1451721, 1451722, 1451723, 1451724, 1451725, 1451726, 1459901, 1459931, 1459932, 1459933, 1459934, 1459935, 1459936, 1459937, 1459938, 1459939, 1459940, 1459941, 1459942, 1459943, 1459944, 1475011, 1475012, 1475013, 1475014, 1475015, 1483401, 1483431, 1483432, 1483433, 1483434, 1483435, 1483436, 1483437, 1483438, 1483439, 1483440, 1483441, 1483442, 1483443, 1483444, 1496501, 1496502, 1496503, 1496504, 1496505, 1498601, 1498602, 1498603, 1498604, 1498605, 1498801, 1498802, 1498803, 1498804, 1498805, 1498806, 1500901, 1500902, 1504131, 1508431, 1508432, 1508433, 1508434, 1508435, 1508436, 1508437, 1508438, 1508439, 1510131, 1510132, 1510133, 1510134, 1511231, 1511232, 1511401, 1511402, 1511403, 1511404, 1511405, 1511406, 1511411, 1511412, 1511413, 1511731, 1516331, 3099001, 3099002, 3099003, 3099004);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(1511401, 15114, 309011, 11, 0, 100, 1, 0, 0, 0, 0, 1511401, 0, 0, 'Gahz''ranka - spawned without his lure: gone for three days'),
(1511402, 15114, 309010, 11, 0, 100, 1, 0, 0, 0, 0, 1511402, 0, 0, 'Gahz''ranka - lured: to the shore'),
(1511403, 15114, 0, 29, 0, 100, 1, 8, 0, 0, 0, 1511403, 0, 0, 'Gahz''ranka - at the shore: up to his place'),
(1511404, 15114, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1511404, 0, 0, 'Gahz''ranka - aggro: in progress (12)'),
(1511405, 15114, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1511405, 0, 0, 'Gahz''ranka - evading: not started (12)'),
(1511406, 15114, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1511406, 0, 0, 'Gahz''ranka - dead: done (12)'),
(1511411, 15114, 0, 0, 0, 100, 9, 8000, 8000, 8000, 20000, 1511411, 0, 0, 'Gahz''ranka - Frost Breath'),
(1511412, 15114, 0, 0, 0, 100, 9, 25000, 25000, 16000, 24000, 1511412, 0, 0, 'Gahz''ranka - Massive Geyser at a random attacker, threat wiped'),
(1511413, 15114, 0, 0, 0, 100, 9, 17000, 17000, 12000, 20000, 1511413, 0, 0, 'Gahz''ranka - Slam'),
(1450701, 14507, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1450701, 0, 0, 'High Priest Venoxis - aggro: in progress (3)'),
(1450702, 14507, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1450702, 0, 0, 'High Priest Venoxis - evading: his cobras and serpents gone'),
(1450703, 14507, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1450703, 0, 0, 'High Priest Venoxis - home: his cobras back, not started (3)'),
(1450704, 14507, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1450704, 0, 0, 'High Priest Venoxis - dead: done (3), his line, Hakkar''s power taken'),
(1450705, 14507, 0, 2, 0, 100, 0, 49, 0, 0, 0, 1450705, 0, 0, 'High Priest Venoxis - under half health: the snake (phase 1), threat wiped'),
(1450706, 14507, 0, 2, 0, 100, 8, 19, 0, 0, 0, 1450706, 0, 0, 'High Priest Venoxis - Frenzy under 20 %'),
(1450711, 14507, 0, 0, 2, 100, 1, 7500, 7500, 14000, 16000, 1450711, 0, 0, 'High Priest Venoxis - Holy Nova'),
(1450712, 14507, 0, 0, 2, 100, 1, 35000, 35000, 16000, 18000, 1450712, 0, 0, 'High Priest Venoxis - Dispel Magic'),
(1450713, 14507, 0, 0, 2, 100, 1, 10000, 10000, 8000, 12000, 1450713, 0, 0, 'High Priest Venoxis - Holy Fire'),
(1450714, 14507, 0, 0, 2, 100, 1, 30500, 30500, 20000, 22000, 1450714, 0, 0, 'High Priest Venoxis - Renew'),
(1450715, 14507, 0, 0, 2, 100, 1, 30000, 30000, 15000, 25000, 1450715, 0, 0, 'High Priest Venoxis - Holy Wrath'),
(1450721, 14507, 0, 0, 1, 100, 9, 2000, 2000, 7000, 10000, 1450721, 0, 0, 'High Priest Venoxis - Poison Cloud'),
(1450722, 14507, 0, 0, 1, 100, 9, 5000, 5000, 10000, 20000, 1450722, 0, 0, 'High Priest Venoxis - Thrash'),
(1450723, 14507, 0, 0, 1, 100, 9, 5500, 5500, 15000, 20000, 1450723, 0, 0, 'High Priest Venoxis - Venom Spit at a random attacker'),
(1450724, 14507, 0, 0, 1, 100, 9, 10000, 10000, 10000, 10000, 1450724, 0, 0, 'High Priest Venoxis - Parasitic Serpent at a random attacker, a serpent set on the same one'),
(1135211, 11352, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1135211, 0, 0, 'Gurubashi Berserker - aggro: the zone into the fight'),
(1135212, 11352, 0, 0, 0, 100, 9, 10000, 10000, 10000, 10000, 1135212, 0, 0, 'Gurubashi Berserker - Knock Away, threat wiped'),
(1135213, 11352, 0, 0, 0, 100, 9, 5000, 5000, 14000, 16000, 1135213, 0, 0, 'Gurubashi Berserker - Thunderclap'),
(1135214, 11352, 0, 0, 0, 100, 9, 15000, 15000, 25000, 30000, 1135214, 0, 0, 'Gurubashi Berserker - Intimidating Roar, threat wiped'),
(1135215, 11352, 0, 2, 0, 100, 0, 49, 0, 0, 0, 1135215, 0, 0, 'Gurubashi Berserker - Enrage under half health'),
(1183101, 11831, 0, 0, 0, 100, 9, 5000, 5000, 20000, 40000, 1183101, 0, 0, 'Hakkari Witch Doctor - Malefice at a player out of melee'),
(1183102, 11831, 0, 0, 0, 100, 9, 4000, 4000, 5000, 20000, 1183102, 0, 0, 'Hakkari Witch Doctor - Shadow Shock at a player out of melee'),
(1183103, 11831, 0, 0, 0, 100, 9, 15000, 15000, 10000, 40000, 1183103, 0, 0, 'Hakkari Witch Doctor - four toads at a random attacker'),
(1183104, 11831, 0, 0, 0, 100, 1, 15000, 15000, 1000, 1000, 1183104, 0, 0, 'Hakkari Witch Doctor - the nearest toad freed into a voodoo spirit'),
(1183105, 11831, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1183105, 0, 0, 'Hakkari Witch Doctor - dead: a voodoo spirit at his killer'),
(1500901, 15009, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1500901, 0, 0, 'Voodoo Spirit - unselectable'),
(1500902, 15009, 409020, 0, 0, 100, 1, 500, 500, 500, 500, 1500902, 0, 0, 'Voodoo Spirit - at its victim: the victim takes it'),
(1475011, 14750, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1475011, 0, 0, 'Gurubashi Bat Rider - aggro: Demoralizing Shout'),
(1475012, 14750, 0, 2, 0, 100, 0, 39, 0, 0, 0, 1475012, 0, 0, 'Gurubashi Bat Rider - under 40 %: Unstable Concoction, one of its two emotes'),
(1475013, 14750, 0, 0, 0, 100, 9, 8000, 8000, 25000, 25000, 1475013, 0, 0, 'Gurubashi Bat Rider - Battle Command'),
(1475014, 14750, 0, 0, 0, 100, 9, 6500, 6500, 15000, 15000, 1475014, 0, 0, 'Gurubashi Bat Rider - Infected Bite'),
(1475015, 14750, 0, 0, 0, 100, 9, 6000, 6000, 6000, 6000, 1475015, 0, 0, 'Gurubashi Bat Rider - Thrash'),
(1451701, 14517, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1451701, 0, 0, 'High Priestess Jeklik - at rest: channeling, her size, failed (2)'),
(1451702, 14517, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1451702, 0, 0, 'High Priestess Jeklik - at rest: channeling, her size, failed (2)'),
(1451703, 14517, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1451703, 0, 0, 'High Priestess Jeklik - home: channeling, her own size'),
(1451704, 14517, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1451704, 0, 0, 'High Priestess Jeklik - aggro: her bat form, flying, in progress (2)'),
(1451705, 14517, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1451705, 0, 0, 'High Priestess Jeklik - dead: her line, done (2), Hakkar weakened'),
(1451706, 14517, 0, 2, 0, 100, 0, 49, 0, 0, 0, 1451706, 0, 0, 'High Priestess Jeklik - under half: her troll form, every threat wiped (phase 1)'),
(1451711, 14517, 0, 0, 2, 100, 9, 10000, 10000, 15000, 30000, 1451711, 0, 0, 'High Priestess Jeklik - Charge at a player out of melee'),
(1451712, 14517, 0, 0, 2, 100, 9, 12000, 12000, 20000, 24000, 1451712, 0, 0, 'High Priestess Jeklik - Sonic Burst'),
(1451713, 14517, 0, 0, 2, 100, 9, 8000, 8000, 12000, 15000, 1451713, 0, 0, 'High Priestess Jeklik - Swoop'),
(1451714, 14517, 0, 0, 2, 100, 9, 9000, 9000, 16000, 18000, 1451714, 0, 0, 'High Priestess Jeklik - Pierce Armor'),
(1451715, 14517, 0, 0, 2, 100, 1, 40000, 40000, 65000, 65000, 1451715, 0, 0, 'High Priestess Jeklik - every 65 s: six bats from the cave, each at a random attacker'),
(1451721, 14517, 0, 0, 1, 100, 9, 9000, 9000, 8000, 12000, 1451721, 0, 0, 'High Priestess Jeklik - Shadow Word: Pain at a random attacker'),
(1451723, 14517, 0, 0, 1, 100, 9, 2000, 2000, 25000, 30000, 1451723, 0, 0, 'High Priestess Jeklik - Mind Flay at a random attacker'),
(1451724, 14517, 0, 0, 1, 100, 9, 26000, 26000, 25000, 30000, 1451724, 0, 0, 'High Priestess Jeklik - Curse of Blood at a random attacker'),
(1451725, 14517, 0, 0, 1, 100, 9, 12000, 12000, 30000, 30000, 1451725, 0, 0, 'High Priestess Jeklik - Screech'),
(1451722, 14517, 0, 0, 1, 100, 9, 20000, 20000, 20000, 25000, 1451722, 0, 0, 'High Priestess Jeklik - Great Heal, with its emote'),
(1451726, 14517, 0, 0, 1, 100, 1, 10000, 10000, 10000, 10000, 1451726, 0, 0, 'High Priestess Jeklik - every 10 s: a bomb bat over a random attacker, her yell'),
(1496501, 14965, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1496501, 0, 0, 'Frenzied Bloodseeker Bat - over the fight: unselectable, standing, the zone'),
(1496502, 14965, 309310, 0, 0, 100, 1, 2000, 2000, 5000, 10000, 1496502, 0, 0, 'Frenzied Bloodseeker Bat - Throw Liquid Fire at a random attacker'),
(1496503, 14965, 0, 36, 0, 100, 1, 23970, 0, 0, 0, 1496503, 0, 0, 'Frenzied Bloodseeker Bat - its fire landed: Inferno there'),
(1496504, 14965, 309311, 0, 0, 100, 1, 500, 500, 500, 500, 1496504, 0, 0, 'Frenzied Bloodseeker Bat - Jeklik no longer fighting: gone'),
(1496505, 14965, 309311, 1, 0, 100, 1, 500, 500, 500, 500, 1496505, 0, 0, 'Frenzied Bloodseeker Bat - Jeklik no longer fighting: gone'),
(1498601, 14986, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1498601, 0, 0, 'Shade of Jin''do - invisible'),
(1498602, 14986, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1498602, 0, 0, 'Shade of Jin''do - invisible'),
(1498603, 14986, 309312, 37, 0, 100, 1, 100, 2, 0, 0, 1498603, 0, 0, 'Shade of Jin''do - hit by one not deluded: no damage'),
(1498604, 14986, 0, 24, 0, 100, 1, 17172, 1, 500, 500, 1498604, 0, 0, 'Shade of Jin''do - its victim hexed: its threat wiped'),
(1498605, 14986, 0, 0, 0, 100, 1, 1000, 1000, 2000, 2000, 1498605, 0, 0, 'Shade of Jin''do - Shadow Shock'),
(3099001, 987800, 0, 1, 2, 100, 1, 0, 0, 1000, 1000, 3099001, 0, 0, 'Madness Trigger - its first 4 s: twelve strikes a second (phase 0)'),
(3099002, 987800, 0, 1, 0, 100, 0, 3500, 3500, 0, 0, 3099002, 0, 0, 'Madness Trigger - 3.5 s on: four a second from then (phase 1)'),
(3099003, 987800, 0, 1, 1, 100, 1, 500, 500, 1000, 1000, 3099003, 0, 0, 'Madness Trigger - four strikes a second (phase 1)'),
(3099004, 987800, 0, 1, 0, 100, 0, 24500, 24500, 0, 0, 3099004, 0, 0, 'Madness Trigger - 24.5 s on: gone'),
(1498801, 14988, 0, 5, 0, 100, 1, 0, 0, 1, 0, 1498801, 0, 0, 'Ohgan - a player killed: Mandokir told, as if he had killed him'),
(1498802, 14988, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1498802, 0, 0, 'Ohgan - dead: done (5), Mandokir enraged by his own C++'),
(1498803, 14988, 0, 0, 0, 100, 9, 5000, 5000, 10000, 15000, 1498803, 0, 0, 'Ohgan - Sunder Armor'),
(1498804, 14988, 0, 0, 0, 100, 9, 5000, 9000, 5000, 9000, 1498804, 0, 0, 'Ohgan - Thrash'),
(1498805, 14988, 309401, 0, 0, 100, 9, 1000, 1000, 10000, 10000, 1498805, 0, 0, 'Ohgan - Execute, his victim under 20 %'),
(1498806, 14988, 0, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 1498806, 0, 0, 'Ohgan - out of a fight, every second: Mandokir''s victim, if he has one'),
(1483401, 14834, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1483401, 0, 0, 'Hakkar - spawned: Hakkar''s power counted'),
(1451001, 14510, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1451001, 0, 0, 'High Priestess Mar''li - dead: done (4), Hakkar weakened and recounted'),
(1459901, 14599, 0, 6, 1, 100, 0, 0, 0, 0, 0, 1459901, 0, 0, 'High Priest Thekal - dead: done (6), Hakkar weakened and recounted'),
(1450707, 14507, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1450707, 0, 0, 'High Priest Venoxis - dead: Hakkar''s power recounted'),
(1451707, 14517, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1451707, 0, 0, 'High Priestess Jeklik - dead: Hakkar''s power recounted'),
(1451501, 14515, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1451501, 0, 0, 'High Priestess Arlokk - aggro: her line, the forcefield up, the zone'),
(1451502, 14515, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1451502, 0, 0, 'High Priestess Arlokk - home: not started (1), the forcefield down, the gong back, gone'),
(1451503, 14515, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1451503, 0, 0, 'High Priestess Arlokk - dead: her line, done (1), the forcefield down, Hakkar weakened'),
(1138001, 11380, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1138001, 0, 0, 'Jin''do the Hexxer - aggro: his yell, in progress (11)'),
(1138002, 11380, 0, 0, 0, 100, 9, 3000, 6000, 3000, 9000, 1138002, 0, 0, 'Jin''do the Hexxer - Delusions of Jin''do at a random player'),
(1138003, 11380, 0, 0, 0, 100, 9, 6000, 8000, 7000, 8000, 1138003, 0, 0, 'Jin''do the Hexxer - Shade of Jin''do on a random player, if it has Delusions'),
(1138004, 11380, 0, 17, 0, 100, 1, 14986, 0, 0, 0, 1138004, 0, 0, 'Jin''do the Hexxer - a Shade summoned: set on the deluded player'),
(1138005, 11380, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1138005, 0, 0, 'Jin''do the Hexxer - evading: his Shades gone, not started (11)'),
(1138006, 11380, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1138006, 0, 0, 'Jin''do the Hexxer - dead: his Shades gone, done (11)'),
(1138201, 11382, 0, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 1138201, 0, 0, 'Bloodlord Mandokir - every second: unlocked once the Speaker is dead, locked while he lives'),
(1138202, 11382, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1138202, 0, 0, 'Bloodlord Mandokir - spawned: mounted'),
(1138203, 11382, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1138203, 0, 0, 'Bloodlord Mandokir - home: mounted'),
(1138204, 11382, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1138204, 0, 0, 'Bloodlord Mandokir - aggro: his line, the zone, dismounted, Ohgan at his victim'),
(1138205, 11382, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1138205, 0, 0, 'Bloodlord Mandokir - evading: Ohgan gone, not started (5), his own level again'),
(1138206, 11382, 0, 25, 0, 100, 0, 14988, 0, 0, 0, 1138206, 0, 0, 'Bloodlord Mandokir - Ohgan fell: Enrage and his emote'),
(1138207, 11382, 0, 31, 0, 100, 1, 1, 0, 0, 0, 1138207, 0, 0, 'Bloodlord Mandokir - a player killed: Level Up, his level +1, his line'),
(1138209, 11382, 0, 31, 0, 33, 1, 1, 0, 0, 0, 1138209, 0, 0, 'Bloodlord Mandokir - a player killed, 1 in 3: "GRATS!" as Jin''do'),
(1138208, 11382, 0, 5, 0, 100, 1, 0, 0, 1, 0, 1138208, 0, 0, 'Bloodlord Mandokir - a player killed: Level Up, his level +1, his line'),
(1138210, 11382, 0, 5, 0, 33, 1, 0, 0, 1, 0, 1138210, 0, 0, 'Bloodlord Mandokir - a player killed, 1 in 3: "GRATS!" as Jin''do'),
(1451031, 14510, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1451031, 0, 0, 'High Priestess Mar''li - aggro: her trash into the fight'),
(1516331, 15163, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1516331, 0, 0, 'Nightmare Illusion - dead: gone'),
(1451531, 14515, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1451531, 0, 0, 'High Priestess Arlokk - at rest: troll form, selectable, no panthers counted'),
(1451532, 14515, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1451532, 0, 0, 'High Priestess Arlokk - at rest: troll form, selectable, no panthers counted'),
(1451533, 14515, 0, 0, 6, 100, 9, 8000, 8000, 15000, 15000, 1451533, 0, 0, 'High Priestess Arlokk - Shadow Word: Pain'),
(1451534, 14515, 0, 0, 6, 100, 9, 6000, 6000, 6000, 12000, 1451534, 0, 0, 'High Priestess Arlokk - Backstab'),
(1451535, 14515, 0, 0, 6, 100, 1, 35000, 35000, 15000, 15000, 1451535, 0, 0, 'High Priestess Arlokk - the Mark of Arlokk, first at 35 s, then every 15 s'),
(1451536, 14515, 0, 0, 6, 100, 0, 35000, 35000, 0, 0, 1451536, 0, 0, 'High Priestess Arlokk - the first vanish at 35 s'),
(1451537, 14515, 309620, 0, 0, 100, 1, 5000, 5000, 5000, 5000, 1451537, 0, 0, 'High Priestess Arlokk - two panthers every 5 s while under 30 have come (slot 13)'),
(1451538, 14515, 0, 0, 3, 100, 9, 5000, 9000, 5000, 9000, 1451538, 0, 0, 'High Priestess Arlokk - Thrash'),
(1451539, 14515, 0, 0, 3, 100, 9, 15000, 15000, 16000, 16000, 1451539, 0, 0, 'High Priestess Arlokk - Ravage'),
(1451540, 14515, 0, 0, 3, 100, 9, 14000, 14000, 17000, 27000, 1451540, 0, 0, 'High Priestess Arlokk - Gouge, its victim''s threat down 80 %'),
(1451541, 14515, 0, 0, 3, 100, 9, 4000, 4000, 16000, 16000, 1451541, 0, 0, 'High Priestess Arlokk - Whirlwind'),
(1451542, 14515, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1451542, 0, 0, 'High Priestess Arlokk - dead: in sight, her own size, selectable'),
(1510131, 15101, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1510131, 0, 0, 'Zulian Prowler - spawned: Sneak'),
(1510132, 15101, 0, 0, 0, 100, 1, 2000, 2000, 2000, 2000, 1510132, 0, 0, 'Zulian Prowler - every 2 s: on the marked player, Sneak'),
(1510133, 15101, 0, 0, 0, 100, 1, 5000, 9000, 5000, 9000, 1510133, 0, 0, 'Zulian Prowler - Thrash'),
(1510134, 15101, 309622, 0, 0, 100, 1, 2000, 2000, 2000, 2000, 1510134, 0, 0, 'Zulian Prowler - Arlokk not within 300 yd: gone'),
(1508431, 15084, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1508431, 0, 0, 'Renataki - spawned: his sword, the red lightning'),
(1508439, 15084, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1508439, 0, 0, 'Renataki - home: his sword, the red lightning'),
(1508432, 15084, 0, 2, 6, 100, 0, 29, 0, 0, 0, 1508432, 0, 0, 'Renataki - under 30 %: Enrage'),
(1508433, 15084, 0, 0, 6, 100, 1, 28000, 32000, 30000, 42000, 1508433, 0, 0, 'Renataki - the vanish, first at 28-32 s, then every 30-42 s'),
(1508434, 15084, 0, 0, 6, 100, 9, 9000, 11000, 9000, 11000, 1508434, 0, 0, 'Renataki - Gouge, the zone'),
(1508435, 15084, 0, 0, 6, 100, 1, 15000, 25000, 7000, 20000, 1508435, 0, 0, 'Renataki - the victim''s threat down 50 %, a random other attacker next'),
(1508436, 15084, 0, 0, 6, 100, 9, 4000, 8000, 7000, 12000, 1508436, 0, 0, 'Renataki - Thousand Blades'),
(1508437, 15084, 0, 0, 6, 33, 1, 1500, 1500, 1500, 1500, 1508437, 0, 0, 'Renataki - Thrash on a third of his swings (his attack time is 1500)'),
(1508438, 15084, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1508438, 0, 0, 'Renataki - dead: in sight, selectable'),
(1483431, 14834, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1483431, 0, 0, 'Hakkar - spawned: not started (9 = 0)'),
(1483444, 14834, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1483444, 0, 0, 'Hakkar - evading: not started (9 = 0)'),
(1483432, 14834, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1483432, 0, 0, 'Hakkar - aggro: in progress (9 = 1), his line'),
(1483433, 14834, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1483433, 0, 0, 'Hakkar - dead: done (9 = 3)'),
(1483434, 14834, 309630, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1483434, 0, 0, 'Hakkar - off his platform (z above 57 or below 46): evade'),
(1483435, 14834, 0, 0, 0, 100, 1, 17000, 17000, 20000, 25000, 1483435, 0, 0, 'Hakkar - Cause Insanity, first at 17 s, then every 20-25 s'),
(1483436, 14834, 0, 0, 0, 100, 1, 90000, 90000, 90000, 90000, 1483436, 0, 0, 'Hakkar - Blood Siphon'),
(1483437, 14834, 0, 0, 0, 100, 9, 15000, 15000, 14000, 16000, 1483437, 0, 0, 'Hakkar - Corrupted Blood on a random attacker'),
(1483438, 14834, 0, 0, 0, 100, 9, 600000, 600000, 2000, 2000, 1483438, 0, 0, 'Hakkar - Berserk, after 10 minutes'),
(1483439, 14834, 230090, 0, 0, 100, 9, 4000, 4000, 10000, 14000, 1483439, 0, 0, 'Hakkar - Aspect of Jeklik, while the priest of slot 2 is not done'),
(1483440, 14834, 229251, 0, 0, 100, 9, 7000, 7000, 8000, 8000, 1483440, 0, 0, 'Hakkar - Aspect of Venoxis, while the priest of slot 3 is not done'),
(1483441, 14834, 230064, 0, 0, 100, 9, 12000, 12000, 10000, 10000, 1483441, 0, 0, 'Hakkar - Aspect of Mar''li, while the priest of slot 4 is not done'),
(1483442, 14834, 229237, 0, 0, 100, 9, 8000, 8000, 15000, 15000, 1483442, 0, 0, 'Hakkar - Aspect of Thekal, while the priest of slot 6 is not done'),
(1483443, 14834, 349003, 0, 0, 100, 9, 18000, 18000, 10000, 15000, 1483443, 0, 0, 'Hakkar - Aspect of Arlokk, while the priest of slot 1 is not done'),
(1451032, 14510, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1451032, 0, 0, 'High Priestess Mar''li - spawned: not started, the eggs ready, her spawn gone'),
(1451045, 14510, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1451045, 0, 0, 'High Priestess Mar''li - home: not started, the eggs ready, her spawn gone'),
(1451033, 14510, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1451033, 0, 0, 'High Priestess Mar''li - aggro: her line, in progress (4 = 1), the first four eggs'),
(1451034, 14510, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1451034, 0, 0, 'High Priestess Mar''li - dead: her line'),
(1451035, 14510, 0, 36, 0, 100, 1, 24110, 1, 0, 0, 1451035, 0, 0, 'High Priestess Mar''li - Enveloping Webs hit a player: his threat gone'),
(1451036, 14510, 0, 0, 2, 100, 9, 15000, 15000, 10000, 20000, 1451036, 0, 0, 'High Priestess Mar''li - Poison Volley'),
(1451037, 14510, 0, 0, 2, 100, 9, 30000, 30000, 20000, 50000, 1451037, 0, 0, 'High Priestess Mar''li - Drain Life'),
(1451038, 14510, 0, 0, 2, 100, 1, 0, 0, 10000, 20000, 1451038, 0, 0, 'High Priestess Mar''li - Aggrandir, if she has none'),
(1451039, 14510, 0, 0, 2, 100, 1, 20000, 20000, 20000, 30000, 1451039, 0, 0, 'High Priestess Mar''li - 1 to 4 more eggs, first at 20 s, then every 20-30 s'),
(1451040, 14510, 0, 0, 1, 100, 1, 5000, 5000, 10000, 20000, 1451040, 0, 0, 'High Priestess Mar''li - the webs and the charge, first at 5 s, then every 10-20 s'),
(1451041, 14510, 0, 0, 1, 100, 9, 1000, 1000, 25000, 35000, 1451041, 0, 0, 'High Priestess Mar''li - Corrosive Poison'),
(1451042, 14510, 0, 0, 2, 100, 1, 35000, 35000, 35000, 35000, 1451042, 0, 0, 'High Priestess Mar''li - the spider after 35 s'),
(1451043, 14510, 0, 0, 1, 100, 1, 35000, 35000, 35000, 35000, 1451043, 0, 0, 'High Priestess Mar''li - the troll again after 35 s'),
(1451044, 14510, 0, 0, 0, 100, 9, 5000, 5000, 10000, 20000, 1451044, 0, 0, 'High Priestess Mar''li - Thrash'),
(1504131, 15041, 0, 0, 0, 100, 1, 3000, 3000, 3000, 3000, 1504131, 0, 0, 'Spawn of Mar''li - every 3 s: Level Up, one level more'),
(1459931, 14599, 0, 6, 6, 100, 0, 0, 0, 0, 0, 1459931, 0, 0, 'High Priest Thekal - dead in phase 0: the fake death, raised by a living one of the three'),
(1459932, 14599, 0, 6, 6, 100, 0, 0, 0, 0, 0, 1459932, 0, 0, 'High Priest Thekal - dead in phase 0: with none left to raise him, the tiger'),
(1459933, 14599, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1459933, 0, 0, 'High Priest Thekal - aggro: in progress (6 = 1), the zone and the zealots on the same player'),
(1459934, 14599, 0, 4, 3, 100, 0, 0, 0, 0, 0, 1459934, 0, 0, 'High Priest Thekal - aggro as the tiger: his line'),
(1459935, 14599, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1459935, 0, 0, 'High Priest Thekal - home: not started, the zealots back, the troll again'),
(1459944, 14599, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1459944, 0, 0, 'High Priest Thekal - spawned: not started, the zealots back, the troll again'),
(1459936, 14599, 0, 6, 3, 100, 0, 0, 0, 0, 0, 1459936, 0, 0, 'High Priest Thekal - dead for good: his line, the zealots done too (8, 7 = 3)'),
(1459937, 14599, 0, 0, 6, 100, 9, 4000, 4000, 15000, 20000, 1459937, 0, 0, 'High Priest Thekal - Mortal Cleave'),
(1459938, 14599, 0, 0, 6, 100, 9, 9000, 9000, 20000, 25000, 1459938, 0, 0, 'High Priest Thekal - Silence on a caster within 40 yd, first at 9 s, then every 20-25 s'),
(1459939, 14599, 0, 0, 3, 100, 1, 12000, 12000, 15000, 22000, 1459939, 0, 0, 'High Priest Thekal - the charge, first at 12 s, then every 15-22 s'),
(1459940, 14599, 0, 0, 3, 100, 1, 30000, 30000, 30000, 30000, 1459940, 0, 0, 'High Priest Thekal - Frenzy'),
(1459941, 14599, 0, 0, 3, 100, 1, 4000, 4000, 16000, 21000, 1459941, 0, 0, 'High Priest Thekal - Force Punch'),
(1459942, 14599, 0, 2, 3, 100, 0, 10, 0, 0, 0, 1459942, 0, 0, 'High Priest Thekal - under 11 %: Enrage'),
(1459943, 14599, 0, 0, 3, 100, 1, 25000, 25000, 10000, 10000, 1459943, 0, 0, 'High Priest Thekal - two tigers kept up, first at 25 s, then every 10 s'),
(1134731, 11347, 0, 6, 6, 100, 0, 0, 0, 0, 0, 1134731, 0, 0, 'Zealot Lor''Khan - dead in phase 0: the fake death, raised by a living one of the three'),
(1134732, 11347, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1134732, 0, 0, 'Zealot Lor''Khan - aggro: in progress (8 = 1), the others on the same player'),
(1134733, 11347, 0, 0, 0, 100, 1, 1000, 1000, 61000, 61000, 1134733, 0, 0, 'Zealot Lor''Khan - Lightning Shield'),
(1134734, 11347, 0, 0, 0, 100, 1, 16000, 16000, 20000, 28000, 1134734, 0, 0, 'Zealot Lor''Khan - Bloodlust'),
(1134735, 11347, 0, 0, 0, 100, 1, 32000, 32000, 12000, 12000, 1134735, 0, 0, 'Zealot Lor''Khan - Greater Heal: himself under 50 %, else the friend missing most health'),
(1134736, 11347, 0, 0, 0, 100, 9, 6000, 6000, 15000, 25000, 1134736, 0, 0, 'Zealot Lor''Khan - Disarm'),
(1134831, 11348, 0, 6, 6, 100, 0, 0, 0, 0, 0, 1134831, 0, 0, 'Zealot Zath - dead in phase 0: the fake death, raised by a living one of the three'),
(1134832, 11348, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1134832, 0, 0, 'Zealot Zath - aggro: in progress (7 = 1), the others on the same player'),
(1134833, 11348, 0, 0, 0, 100, 9, 13000, 13000, 22000, 26000, 1134833, 0, 0, 'Zealot Zath - Sweeping Strikes'),
(1134834, 11348, 0, 0, 0, 100, 9, 8000, 8000, 8000, 16000, 1134834, 0, 0, 'Zealot Zath - Sinister Strike'),
(1134835, 11348, 0, 0, 0, 100, 9, 25000, 25000, 17000, 27000, 1134835, 0, 0, 'Zealot Zath - Gouge, his threat on the victim cut'),
(1134836, 11348, 0, 13, 0, 100, 9, 0, 0, 15000, 25000, 1134836, 0, 0, 'Zealot Zath - Kick on a victim that casts, then every 15-25 s'),
(1134837, 11348, 0, 0, 0, 100, 9, 5000, 5000, 10000, 20000, 1134837, 0, 0, 'Zealot Zath - Blind'),
(1134737, 11347, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1134737, 0, 0, 'Zealot Lor''Khan - home: not started (8 = 0)'),
(1134738, 11347, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1134738, 0, 0, 'Zealot Lor''Khan - spawned: not started (8 = 0)'),
(1134838, 11348, 0, 21, 0, 100, 0, 0, 0, 0, 0, 1134838, 0, 0, 'Zealot Zath - home: not started (7 = 0)'),
(1134839, 11348, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1134839, 0, 0, 'Zealot Zath - spawned: not started (7 = 0)'),
(1138031, 11380, 0, 0, 0, 100, 1, 10000, 20000, 10000, 30000, 1138031, 0, 0, 'Jin''do the Hexxer - the Brain Wash Totem, first at 10-20 s, then every 10-30 s'),
(1138032, 11380, 309660, 0, 0, 100, 1, 20000, 20000, 20000, 30000, 1138032, 0, 0, 'Jin''do the Hexxer - Powerful Healing Ward, if none stands within 200 yd'),
(1138033, 11380, 0, 0, 0, 100, 9, 20000, 50000, 20000, 60000, 1138033, 0, 0, 'Jin''do the Hexxer - Hex'),
(1138034, 11380, 0, 36, 0, 100, 1, 17172, 0, 0, 0, 1138034, 0, 0, 'Jin''do the Hexxer - Hex landed: the victim''s threat put aside (slot 1) and dropped'),
(1138035, 11380, 0, 0, 0, 100, 9, 15000, 30000, 15000, 35000, 1138035, 0, 0, 'Jin''do the Hexxer - Banish at a random player'),
(1138036, 11380, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1138036, 0, 0, 'Jin''do the Hexxer - evading: his Brain Wash Totems and Healing Wards gone'),
(1138037, 11380, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1138037, 0, 0, 'Jin''do the Hexxer - dead: his Brain Wash Totems and Healing Wards gone'),
(1511231, 15112, 309666, 0, 0, 100, 1, 1000, 1000, 2000, 2000, 1511231, 0, 0, 'Brain Wash Totem - in Zul''Gurub, every 2 s: Brain Wash on a free player'),
(1511232, 15112, 309666, 1, 0, 100, 1, 2000, 2000, 2000, 2000, 1511232, 0, 0, 'Brain Wash Totem - in Zul''Gurub and out of a fight: gone'),
(1138231, 11382, 0, 4, 0, 100, 0, 0, 0, 0, 0, 1138231, 0, 0, 'Bloodlord Mandokir - aggro: the 19 Chained Spirits'),
(1138232, 11382, 0, 7, 0, 100, 0, 0, 0, 0, 0, 1138232, 0, 0, 'Bloodlord Mandokir - evading: his Chained Spirits gone'),
(1138240, 11382, 0, 6, 0, 100, 0, 0, 0, 0, 0, 1138240, 0, 0, 'Bloodlord Mandokir - dead: his Chained Spirits gone'),
(1138233, 11382, 0, 0, 2, 100, 1, 33000, 33000, 20000, 20000, 1138233, 0, 0, 'Bloodlord Mandokir - the Watch, first at 33 s, then every 20 s'),
(1138234, 11382, 0, 0, 1, 100, 1, 250, 250, 250, 250, 1138234, 0, 0, 'Bloodlord Mandokir - the Watch: every 250 ms, did the player move or act?'),
(1138235, 11382, 0, 0, 2, 100, 1, 15000, 15000, 30000, 35000, 1138235, 0, 0, 'Bloodlord Mandokir - Charge and fear, first at 15 s, then every 30-35 s'),
(1138236, 11382, 0, 0, 2, 100, 1, 20000, 20000, 18000, 18000, 1138236, 0, 0, 'Bloodlord Mandokir - Whirlwind'),
(1138237, 11382, 70043, 0, 2, 100, 9, 1000, 1000, 15000, 15000, 1138237, 0, 0, 'Bloodlord Mandokir - Mortal Strike on a victim under 50 %'),
(1138238, 11382, 309634, 10, 0, 100, 1, 1, 40, 1000, 1000, 1138238, 0, 0, 'Bloodlord Mandokir - unlocked, a player in sight within 40 yd: attacked'),
(1138239, 11382, 85, 5, 0, 100, 1, 0, 0, 1, 0, 1138239, 0, 0, 'Bloodlord Mandokir - a player killed: the nearest ready spirit goes to him'),
(1511731, 15117, 0, 29, 0, 100, 1, 8, 1, 0, 0, 1511731, 0, 0, 'Chained Spirit - at the dead player: Revive, then gone'),
(1450731, 14507, 309642, 0, 0, 100, 1, 1000, 1000, 1000, 1000, 1450731, 0, 0, 'High Priest Venoxis - off his floor (z above 43 or below 27): evade');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (1134731, 1134732, 1134733, 1134734, 1134735, 1134736, 1134737, 1134738, 1134831, 1134832, 1134833, 1134834, 1134835, 1134836, 1134837, 1134838, 1134839, 1135211, 1135212, 1135213, 1135214, 1135215, 1138001, 1138002, 1138003, 1138004, 1138005, 1138006, 1138031, 1138032, 1138033, 1138034, 1138035, 1138036, 1138037, 1138201, 1138202, 1138203, 1138204, 1138205, 1138206, 1138207, 1138208, 1138209, 1138210, 1138231, 1138232, 1138233, 1138234, 1138235, 1138236, 1138237, 1138238, 1138239, 1138240, 1183101, 1183102, 1183103, 1183104, 1183105, 1450701, 1450702, 1450703, 1450704, 1450705, 1450706, 1450707, 1450711, 1450712, 1450713, 1450714, 1450715, 1450721, 1450722, 1450723, 1450724, 1450731, 1451001, 1451031, 1451032, 1451033, 1451034, 1451035, 1451036, 1451037, 1451038, 1451039, 1451040, 1451041, 1451042, 1451043, 1451044, 1451045, 1451501, 1451502, 1451503, 1451531, 1451532, 1451533, 1451534, 1451535, 1451536, 1451537, 1451538, 1451539, 1451540, 1451541, 1451542, 1451701, 1451702, 1451703, 1451704, 1451705, 1451706, 1451707, 1451711, 1451712, 1451713, 1451714, 1451715, 1451721, 1451722, 1451723, 1451724, 1451725, 1451726, 1459901, 1459931, 1459932, 1459933, 1459934, 1459935, 1459936, 1459937, 1459938, 1459939, 1459940, 1459941, 1459942, 1459943, 1459944, 1475011, 1475012, 1475013, 1475014, 1475015, 1483401, 1483431, 1483432, 1483433, 1483434, 1483435, 1483436, 1483437, 1483438, 1483439, 1483440, 1483441, 1483442, 1483443, 1483444, 1496501, 1496502, 1496503, 1496504, 1496505, 1498601, 1498602, 1498603, 1498604, 1498605, 1498801, 1498802, 1498803, 1498804, 1498805, 1498806, 1500901, 1500902, 1504131, 1508431, 1508432, 1508433, 1508434, 1508435, 1508436, 1508437, 1508438, 1508439, 1510131, 1510132, 1510133, 1510134, 1511231, 1511232, 1511401, 1511402, 1511403, 1511404, 1511405, 1511406, 1511411, 1511412, 1511413, 1511731, 1516331, 3099001, 3099002, 3099003, 3099004);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1511401, 0, 0, 18, 0, 259200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahz''ranka - gone'),
(1511402, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, -11709.3476, -1749.965, 8.733, 0, 0, 'Gahz''ranka - to the shore (point 0)'),
(1511402, 0, 1, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11688.95, -1777.21, 12.593, 5.81, 0, 'Gahz''ranka - home on the shore'),
(1511403, 0, 0, 3, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, -11688.95, -1777.21, 12.593, 0, 0, 'Gahz''ranka - his place (point 1)'),
(1511404, 0, 0, 37, 12, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahz''ranka - in progress'),
(1511405, 0, 0, 37, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahz''ranka - not started'),
(1511406, 0, 0, 37, 12, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahz''ranka - done'),
(1511411, 0, 0, 15, 16099, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahz''ranka - Frost Breath'),
(1511412, 0, 0, 15, 22421, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahz''ranka - Massive Geyser at a random attacker, threat wiped'),
(1511412, 0, 1, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Gahz''ranka - threat wiped'),
(1511413, 0, 0, 15, 24326, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gahz''ranka - Slam'),
(1450701, 0, 0, 37, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Venoxis - in progress'),
(1450702, 0, 0, 68, 3090001, 2, 11373, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Venoxis - his cobras gone'),
(1450702, 0, 1, 68, 3090001, 2, 14884, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Venoxis - his parasitic serpents gone'),
(1450702, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - phase 0 again'),
(1450703, 0, 0, 71, 0, 0, 0, 0, 49195, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razzashi Cobra 49195 - back'),
(1450703, 0, 1, 71, 0, 0, 0, 0, 49196, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razzashi Cobra 49196 - back'),
(1450703, 0, 2, 71, 0, 0, 0, 0, 49197, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razzashi Cobra 49197 - back'),
(1450703, 0, 3, 71, 0, 0, 0, 0, 49198, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Razzashi Cobra 49198 - back'),
(1450703, 0, 4, 37, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Venoxis - not started'),
(1450703, 0, 5, 2, 4, 1065353216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - his own size - scale 1.0'),
(1450704, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309101, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - his death line'),
(1450704, 0, 1, 15, 23861, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Poison Cloud'),
(1450704, 0, 2, 37, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Venoxis - done'),
(1450704, 0, 3, 15, 24693, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Hakkar''s power taken'),
(1450704, 0, 4, 2, 4, 1065353216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - his own size - scale 1.0'),
(1450705, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309102, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - "Let the coils of hate unfurl!"'),
(1450705, 0, 1, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - stops casting'),
(1450705, 0, 2, 15, 23849, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Venoxis Transform'),
(1450705, 0, 3, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'High Priest Venoxis - threat wiped'),
(1450705, 0, 4, 2, 4, 1073741824, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - the snake, twice his spawn size (1.0 assumed) - scale 2.0'),
(1450705, 0, 5, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - the snake'),
(1450706, 0, 0, 15, 8269, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Frenzy'),
(1450711, 0, 0, 15, 23858, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Holy Nova'),
(1450712, 0, 0, 15, 23859, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Dispel Magic'),
(1450713, 0, 0, 15, 23860, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Holy Fire'),
(1450714, 0, 0, 15, 23895, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Renew'),
(1450715, 0, 0, 15, 23979, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Holy Wrath'),
(1450721, 0, 0, 15, 23861, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Poison Cloud'),
(1450722, 0, 0, 15, 3391, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Thrash'),
(1450723, 0, 0, 15, 23862, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Venom Spit at a random attacker'),
(1450724, 0, 0, 107, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - a random attacker remembered'),
(1450724, 0, 1, 15, 23865, 0, 0, 0, 0, 0, 31, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - Parasitic Serpent'),
(1450724, 0, 2, 10, 14884, 25000, 0, 0, 0, 0, 0, 0, 262144, 0, 31, 1, 0, 0, 0, 0, 0, 'High Priest Venoxis - a parasitic serpent, set on the same attacker'),
(1135211, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Berserker - the zone'),
(1135212, 0, 0, 15, 11130, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Berserker - Knock Away, threat wiped'),
(1135212, 0, 1, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Gurubashi Berserker - threat wiped'),
(1135213, 0, 0, 15, 15588, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Berserker - Thunderclap'),
(1135214, 0, 0, 15, 16508, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Berserker - Intimidating Roar, threat wiped'),
(1135214, 0, 1, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Gurubashi Berserker - threat wiped'),
(1135215, 0, 0, 15, 8269, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Berserker - Enrage'),
(1183101, 0, 0, 15, 24053, 0, 0, 0, 130, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkari Witch Doctor - Malefice at a player out of melee'),
(1183102, 0, 0, 15, 17289, 2, 0, 0, 130, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkari Witch Doctor - Shadow Shock at a player out of melee'),
(1183103, 0, 0, 10, 15010, 25000, 0, 0, 130, 0, 4, 24, 262144, 0, 0, 1, 0, 0, 0, 0, 0, 'Hakkari Witch Doctor - a toad (1 of 4)'),
(1183103, 0, 1, 10, 15010, 25000, 0, 0, 130, 0, 4, 16, 262144, 0, 0, 1, 0, 0, 0, 0, 0, 'Hakkari Witch Doctor - a toad (2 of 4)'),
(1183103, 0, 2, 10, 15010, 25000, 0, 0, 130, 0, 4, 16, 262144, 0, 0, 1, 0, 0, 0, 0, 0, 'Hakkari Witch Doctor - a toad (3 of 4)'),
(1183103, 0, 3, 10, 15010, 25000, 0, 0, 130, 0, 4, 16, 262144, 0, 0, 1, 0, 0, 0, 0, 0, 'Hakkari Witch Doctor - a toad (4 of 4)'),
(1183104, 0, 0, 15, 24065, 2, 0, 0, 15010, 40, 8, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jungle Toad - freed'),
(1183104, 0, 1, 18, 100, 0, 0, 0, 15010, 40, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jungle Toad - gone'),
(1183105, 0, 0, 10, 15009, 25000, 0, 0, 0, 0, 0, 0, 262144, 0, 0, 1, 0, 0, 0, 0, 0, 'Hakkari Witch Doctor - a voodoo spirit'),
(1500901, 0, 0, 4, 46, 33554434, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Voodoo Spirit - unselectable'),
(1500902, 0, 0, 15, 24050, 2, 0, 0, 0, 0, 1, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Voodoo Spirit - its victim takes it'),
(1500902, 0, 1, 18, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Voodoo Spirit - gone'),
(1475011, 0, 0, 15, 23511, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Bat Rider - Demoralizing Shout'),
(1475012, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 309103, 309104, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Bat Rider - one of two emotes'),
(1475012, 0, 1, 15, 24024, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Bat Rider - Unstable Concoction'),
(1475012, 0, 2, 101, 5, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Bat Rider - immune to fear (mechanic 5)'),
(1475013, 0, 0, 15, 5115, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Bat Rider - Battle Command'),
(1475014, 0, 0, 15, 16128, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Bat Rider - Infected Bite'),
(1475015, 0, 0, 15, 3391, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi Bat Rider - Thrash'),
(1451701, 0, 0, 15, 13540, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Green Channeling'),
(1451701, 0, 1, 2, 4, 1069547520, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - scale 1.5'),
(1451701, 0, 2, 37, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - failed'),
(1451702, 0, 0, 15, 13540, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Green Channeling'),
(1451702, 0, 1, 2, 4, 1069547520, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - scale 1.5'),
(1451702, 0, 2, 37, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - failed'),
(1451702, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - phase 0 again'),
(1451702, 0, 4, 6, 309, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -12289.7, -1382.18, 144.643, 2.31604, 0, 'High Priestess Jeklik - home at once'),
(1451703, 0, 0, 15, 13540, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Green Channeling'),
(1451703, 0, 1, 2, 4, 1065353216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - scale 1.0'),
(1451704, 0, 0, 95, 1, 262144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - no pathfinding'),
(1451704, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309201, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - her aggro yell'),
(1451704, 0, 2, 74, 23966, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Bat Form'),
(1451704, 0, 3, 77, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - flying'),
(1451704, 0, 4, 2, 4, 1073741824, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - scale 2.0'),
(1451704, 0, 5, 37, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - in progress'),
(1451705, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309202, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - her death line'),
(1451705, 0, 1, 37, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - done'),
(1451705, 0, 2, 15, 24693, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Hakkar Power Down'),
(1451706, 0, 0, 14, 23966, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Bat Form off'),
(1451706, 0, 1, 77, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - landed'),
(1451706, 0, 2, 2, 4, 1069547520, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - scale 1.5'),
(1451706, 0, 3, 29, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'High Priestess Jeklik - every threat wiped'),
(1451706, 0, 4, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - phase 1'),
(1451711, 0, 0, 15, 24408, 0, 0, 0, 130, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Charge at a player out of melee'),
(1451712, 0, 0, 15, 23918, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Sonic Burst'),
(1451713, 0, 0, 15, 23919, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Swoop'),
(1451714, 0, 0, 15, 12097, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Pierce Armor'),
(1451715, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 309203, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - "calls her bats"'),
(1451715, 0, 1, 10, 11368, 15000, 0, 0, 0, 0, 0, 0, 196608, 0, 4, 4, -12291.5, -1379.5, 144.8304, 3.5, 0, 'High Priestess Jeklik - a Bloodseeker Bat (1 of 6)'),
(1451715, 0, 2, 10, 11368, 15000, 0, 0, 0, 0, 0, 0, 196608, 0, 4, 4, -12291.5, -1379.5, 144.8304, 3.5, 0, 'High Priestess Jeklik - a Bloodseeker Bat (2 of 6)'),
(1451715, 0, 3, 10, 11368, 15000, 0, 0, 0, 0, 0, 0, 196608, 0, 4, 4, -12291.5, -1379.5, 144.8304, 3.5, 0, 'High Priestess Jeklik - a Bloodseeker Bat (3 of 6)'),
(1451715, 0, 4, 10, 11368, 15000, 0, 0, 0, 0, 0, 0, 196608, 0, 4, 4, -12291.5, -1379.5, 144.8304, 3.5, 0, 'High Priestess Jeklik - a Bloodseeker Bat (4 of 6)'),
(1451715, 0, 5, 10, 11368, 15000, 0, 0, 0, 0, 0, 0, 196608, 0, 4, 4, -12291.5, -1379.5, 144.8304, 3.5, 0, 'High Priestess Jeklik - a Bloodseeker Bat (5 of 6)'),
(1451715, 0, 6, 10, 11368, 15000, 0, 0, 0, 0, 0, 0, 196608, 0, 4, 4, -12291.5, -1379.5, 144.8304, 3.5, 0, 'High Priestess Jeklik - a Bloodseeker Bat (6 of 6)'),
(1451721, 0, 0, 15, 23952, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Shadow Word: Pain at a random attacker'),
(1451723, 0, 0, 15, 23953, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Mind Flay at a random attacker'),
(1451724, 0, 0, 15, 16098, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Curse of Blood at a random attacker'),
(1451725, 0, 0, 15, 6605, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Screech'),
(1451722, 0, 0, 15, 23954, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - Great Heal, with its emote'),
(1451722, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 309204, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - "begins to cast a Great Heal!"'),
(1451726, 0, 0, 10, 14965, 1800000, 0, 0, 0, 0, 4, 8, 65536, 0, -1, 4, 0, 0, 15, 0, 0, 'High Priestess Jeklik - a Frenzied Bloodseeker Bat 15 yd over the attacker'),
(1451726, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309205, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Jeklik - her bomb bat yell'),
(1496501, 0, 0, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - not selectable'),
(1496501, 0, 1, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - no chase'),
(1496501, 0, 2, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - no melee'),
(1496501, 0, 3, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - the zone into its sight'),
(1496502, 0, 0, 15, 23970, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - Throw Liquid Fire at a random attacker'),
(1496503, 0, 0, 76, 177764, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - Inferno at the hit'),
(1496504, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - gone'),
(1496505, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frenzied Bloodseeker Bat - gone'),
(1498601, 0, 0, 74, 24307, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shade of Jin''do - Invisible'),
(1498602, 0, 0, 74, 24307, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shade of Jin''do - Invisible'),
(1498603, 0, 0, 74, 24307, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shade of Jin''do - Invisible (kept)'),
(1498604, 0, 0, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Shade of Jin''do - the hexed victim''s threat wiped'),
(1498605, 0, 0, 15, 24458, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shade of Jin''do - Shadow Shock'),
(3099001, 0, 0, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 1, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 2, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 3, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 4, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 5, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 6, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 7, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 8, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 9, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 10, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099001, 0, 11, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099002, 0, 0, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - phase 1'),
(3099003, 0, 0, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099003, 0, 1, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099003, 0, 2, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099003, 0, 3, 13, 0, 0, 0, 0, 180252, 100, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - a Troll Hero Lightning struck'),
(3099004, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Madness Trigger - gone'),
(1498801, 0, 0, 68, 3090002, 2, 11382, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - Bloodlord Mandokir within 100 yd told'),
(1498802, 0, 0, 37, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - done (5 = 3)'),
(1498803, 0, 0, 15, 24317, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - Sunder Armor'),
(1498804, 0, 0, 15, 3391, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - Thrash'),
(1498805, 0, 0, 15, 7160, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - Execute'),
(1498806, 0, 0, 68, 3090004, 2, 11382, 100, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - Bloodlord Mandokir within 100 yd asked'),
(1483401, 0, 0, 39, 3090005, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Hakkar''s power counted'),
(1451001, 0, 0, 37, 4, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - done (4 = 3)'),
(1451001, 0, 1, 15, 24693, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Hakkar Power Down'),
(1451001, 0, 2, 39, 3090006, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'A priest dead - Hakkar''s power recounted'),
(1459901, 0, 0, 37, 6, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - done (6 = 3)'),
(1459901, 0, 1, 15, 24693, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - Hakkar Power Down'),
(1459901, 0, 2, 39, 3090006, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'A priest dead - Hakkar''s power recounted'),
(1450707, 0, 0, 39, 3090006, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'A priest dead - Hakkar''s power recounted'),
(1451707, 0, 0, 39, 3090006, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'A priest dead - Hakkar''s power recounted'),
(1451501, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309301, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - her aggro yell'),
(1451501, 0, 1, 12, 28665, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the forcefield up'),
(1451501, 0, 2, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the zone'),
(1451502, 0, 0, 37, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 349003, 'High Priestess Arlokk - not started (1 = 0)'),
(1451502, 0, 1, 87, 0, 0, 0, 0, 28665, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the forcefield down'),
(1451502, 0, 2, 9, 28667, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the Gong of Bethekk back'),
(1451502, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - gone'),
(1451503, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309302, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - her death yell'),
(1451503, 0, 1, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - done (1 = 3)'),
(1451503, 0, 2, 87, 0, 0, 0, 0, 28665, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the forcefield down'),
(1451503, 0, 3, 15, 24693, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Hakkar Power Down'),
(1451503, 0, 4, 39, 3090006, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'A priest dead - Hakkar''s power recounted'),
(1138001, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 10449, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - his aggro yell'),
(1138001, 0, 1, 37, 11, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - in progress (11 = 1)'),
(1138002, 0, 0, 15, 24306, 0, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - Delusions of Jin''do at a random player'),
(1138003, 0, 0, 15, 24308, 0, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 309320, 'Jin''do the Hexxer - Shade of Jin''do'),
(1138004, 0, 0, 68, 3090007, 3, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - the players within 100 yd'),
(1138005, 0, 0, 68, 3090008, 2, 14986, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - his Shades gone'),
(1138005, 0, 1, 37, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - not started (11 = 0)'),
(1138006, 0, 0, 68, 3090008, 2, 14986, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - his Shades gone'),
(1138006, 0, 1, 37, 11, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - done (11 = 3)'),
(1138201, 0, 0, 39, 3090009, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 309414, 'Bloodlord Mandokir - the Speaker dead: unlocked'),
(1138201, 0, 1, 39, 3090010, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 309415, 'Bloodlord Mandokir - the Speaker alive: locked'),
(1138202, 0, 0, 15, 23243, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the mount'),
(1138203, 0, 0, 15, 23243, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the mount'),
(1138204, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309303, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - his aggro yell'),
(1138204, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the zone'),
(1138204, 0, 2, 14, 23243, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 309411, 'Bloodlord Mandokir - dismounted'),
(1138204, 0, 3, 10, 14988, 35000, 0, 0, 0, 0, 0, 4, 262144, 0, 1, 4, 0, 0, 0, 0, 309411, 'Bloodlord Mandokir - Ohgan, at his feet, set on his victim'),
(1138205, 0, 0, 68, 3090011, 2, 14988, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Ohgan within 100 yd gone'),
(1138205, 0, 1, 37, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Ohgan not started (5 = 0)'),
(1138205, 0, 2, 2, 34, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - level 63 again (the C++ Reset: SetLevel(63))'),
(1138206, 0, 0, 15, 24318, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Enrage'),
(1138206, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 309304, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the emote at Ohgan''s death'),
(1138207, 0, 0, 39, 3090012, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Level Up'),
(1138209, 0, 0, 0, 0, 0, 11380, 0, 0, 0, 0, 0, 309306, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - "GRATS!", a zone yell as Jin''do'),
(1138208, 0, 0, 39, 3090012, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Level Up'),
(1138210, 0, 0, 0, 0, 0, 11380, 0, 0, 0, 0, 0, 309306, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - "GRATS!", a zone yell as Jin''do'),
(1451031, 0, 0, 39, 3091003, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Mar''li - her trash pulled'),
(1516331, 0, 0, 18, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Nightmare Illusion - gone'),
(1451531, 0, 0, 39, 3091010, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - reset'),
(1451532, 0, 0, 39, 3091010, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - reset'),
(1451533, 0, 0, 15, 24212, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Shadow Word: Pain'),
(1451534, 0, 0, 15, 15582, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Backstab'),
(1451535, 0, 0, 39, 3091011, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the mark'),
(1451536, 0, 0, 39, 3091013, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - vanishes'),
(1451537, 0, 0, 39, 3091020, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the panthers'),
(1451538, 0, 0, 15, 3391, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Thrash'),
(1451539, 0, 0, 15, 24213, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Ravage'),
(1451540, 0, 0, 15, 12540, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Gouge, its victim''s threat down 80 %'),
(1451540, 0, 1, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -80, 0, 0, 0, 0, 'High Priestess Arlokk - the victim''s threat down 80 %'),
(1451541, 0, 0, 15, 15589, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Whirlwind'),
(1451542, 0, 0, 39, 3091022, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - undone'),
(1510131, 0, 0, 15, 22766, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zulian Prowler - Sneak'),
(1510132, 0, 0, 39, 3091030, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Zulian Prowler - the marked player'),
(1510133, 0, 0, 15, 3391, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zulian Prowler - Thrash'),
(1510134, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zulian Prowler - gone'),
(1508431, 0, 0, 2, 37, 31818, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - his sword (display 31818)'),
(1508431, 0, 1, 2, 40, 218171138, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - the sword: weapon, sword, material 1, one hand'),
(1508431, 0, 2, 2, 41, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - the sword: 41 = 3'),
(1508431, 0, 3, 15, 24240, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - the red lightning'),
(1508439, 0, 0, 2, 37, 31818, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - his sword (display 31818)'),
(1508439, 0, 1, 2, 40, 218171138, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - the sword: weapon, sword, material 1, one hand'),
(1508439, 0, 2, 2, 41, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - the sword: 41 = 3'),
(1508439, 0, 3, 15, 24240, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - the red lightning'),
(1508432, 0, 0, 15, 8269, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - Enrage'),
(1508433, 0, 0, 39, 3091040, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - vanishes'),
(1508434, 0, 0, 15, 24698, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - Gouge, the zone'),
(1508435, 0, 0, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -50, 0, 0, 0, 0, 'Renataki - the victim''s threat down 50 %'),
(1508435, 0, 1, 26, 0, 0, 0, 0, 0, 0, 5, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - on another attacker'),
(1508436, 0, 0, 15, 24649, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - Thousand Blades'),
(1508437, 0, 0, 15, 3391, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - Thrash'),
(1508438, 0, 0, 103, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - in sight'),
(1508438, 0, 1, 4, 46, 33554434, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - selectable'),
(1483431, 0, 0, 37, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - not started (9 = 0)'),
(1483444, 0, 0, 37, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - not started (9 = 0)'),
(1483432, 0, 0, 37, 9, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - in progress (9 = 1)'),
(1483432, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309402, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - his aggro yell'),
(1483433, 0, 0, 37, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - done (9 = 3)'),
(1483434, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - evades'),
(1483435, 0, 0, 39, 3091050, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Cause Insanity'),
(1483436, 0, 0, 15, 24324, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Blood Siphon'),
(1483437, 0, 0, 15, 24328, 0, 0, 0, 0, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Corrupted Blood on a random attacker'),
(1483438, 0, 0, 15, 27680, 32, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Berserk, after 10 minutes'),
(1483439, 0, 0, 15, 24687, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Aspect of Jeklik'),
(1483440, 0, 0, 15, 24688, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Aspect of Venoxis'),
(1483441, 0, 0, 15, 24686, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Aspect of Mar''li'),
(1483442, 0, 0, 15, 24689, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Aspect of Thekal'),
(1483443, 0, 0, 15, 24690, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Aspect of Arlokk'),
(1451032, 0, 0, 39, 3091060, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - reset'),
(1451045, 0, 0, 39, 3091060, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - reset'),
(1451033, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309403, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her aggro yell'),
(1451033, 0, 1, 37, 4, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - in progress (4 = 1)'),
(1451033, 0, 2, 39, 3091062, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - the first four eggs'),
(1451034, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309406, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her death yell'),
(1451035, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'High Priestess Mar''li - the webbed player''s threat gone'),
(1451036, 0, 0, 15, 24099, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Poison Volley'),
(1451037, 0, 0, 15, 24300, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Drain Life'),
(1451038, 0, 0, 15, 24109, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Aggrandir, if she has none'),
(1451039, 0, 0, 39, 3091071, 3091072, 3091073, 3091074, 0, 0, 0, 4, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'High Priestess Mar''li - 1, 2, 3 or 4 eggs'),
(1451040, 0, 0, 39, 3091066, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - webs'),
(1451041, 0, 0, 15, 24111, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Corrosive Poison'),
(1451042, 0, 0, 39, 3091064, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - spider'),
(1451043, 0, 0, 39, 3091065, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - troll'),
(1451044, 0, 0, 15, 3391, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Thrash'),
(1504131, 0, 0, 39, 3091070, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Spawn of Mar''li - Level Up'),
(1459931, 0, 0, 39, 3091080, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the fake death'),
(1459932, 0, 0, 39, 3091081, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the tiger, if none left'),
(1459933, 0, 0, 37, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - in progress (6 = 1)'),
(1459933, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zone into the fight'),
(1459933, 0, 2, 39, 3091085, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zealots on the same player'),
(1459934, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309409, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - "Shirvallah, fill me with your RAGE!"'),
(1459935, 0, 0, 37, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 229237, 'High Priest Thekal - not started (6 = 0)'),
(1459935, 0, 1, 68, 3091075, 2, 11347, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zealots - Lor''Khan within 100 yd'),
(1459935, 0, 2, 68, 3091075, 2, 11348, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zealots - Zath within 100 yd'),
(1459935, 0, 3, 27, 14599, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 309767, 'High Priest Thekal - the phase-0 entry again'),
(1459935, 0, 4, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the troll (phase 0)'),
(1459935, 0, 5, 2, 4, 1065353216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - scale 1.0'),
(1459935, 0, 6, 109, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1.0, 0, 0, 0, 0, 'High Priest Thekal - his damage again'),
(1459944, 0, 0, 37, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 229237, 'High Priest Thekal - not started (6 = 0)'),
(1459944, 0, 1, 68, 3091075, 2, 11347, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zealots - Lor''Khan within 100 yd'),
(1459944, 0, 2, 68, 3091075, 2, 11348, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zealots - Zath within 100 yd'),
(1459944, 0, 3, 27, 14599, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 309767, 'High Priest Thekal - the phase-0 entry again'),
(1459944, 0, 4, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the troll (phase 0)'),
(1459944, 0, 5, 2, 4, 1065353216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - scale 1.0'),
(1459944, 0, 6, 109, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1.0, 0, 0, 0, 0, 'High Priest Thekal - his damage again'),
(1459936, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 309410, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - "Hakkar binds me no more! Peace at last!"'),
(1459936, 0, 1, 37, 8, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Lor''Khan - done (8 = 3)'),
(1459936, 0, 2, 37, 7, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - done (7 = 3)'),
(1459937, 0, 0, 15, 22859, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - Mortal Cleave'),
(1459938, 0, 0, 15, 22666, 0, 0, 0, 6, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 450028, 'High Priest Thekal - Silence'),
(1459939, 0, 0, 39, 3091086, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the charge'),
(1459940, 0, 0, 15, 24185, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - Frenzy'),
(1459941, 0, 0, 15, 24189, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - Force Punch'),
(1459942, 0, 0, 15, 8269, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - Enrage'),
(1459943, 0, 0, 39, 3091087, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the tigers'),
(1134731, 0, 0, 39, 3091080, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Lor''Khan - the fake death'),
(1134732, 0, 0, 37, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Lor''Khan - in progress (8 = 1)'),
(1134732, 0, 1, 39, 3091085, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Lor''Khan - the others on the same player'),
(1134733, 0, 0, 15, 25020, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Lor''Khan - Lightning Shield'),
(1134734, 0, 0, 15, 24185, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Lor''Khan - Bloodlust'),
(1134735, 0, 0, 15, 24208, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 70043, 'Zealot Lor''Khan - Greater Heal on himself'),
(1134735, 0, 1, 15, 24208, 0, 0, 0, 100, 7, 15, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309771, 'Zealot Lor''Khan - Greater Heal on the friend missing most health'),
(1134736, 0, 0, 15, 22691, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Lor''Khan - Disarm'),
(1134831, 0, 0, 39, 3091080, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - the fake death'),
(1134832, 0, 0, 37, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - in progress (7 = 1)'),
(1134832, 0, 1, 39, 3091085, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - the others on the same player'),
(1134833, 0, 0, 15, 18765, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - Sweeping Strikes'),
(1134834, 0, 0, 15, 15667, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - Sinister Strike'),
(1134835, 0, 0, 15, 24698, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - Gouge, his threat on the victim cut'),
(1134835, 0, 1, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Zealot Zath - the victim''s threat cut'),
(1134836, 0, 0, 15, 15614, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - Kick'),
(1134837, 0, 0, 15, 21060, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zealot Zath - Blind'),
(1134737, 0, 0, 37, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Zealot Lor''Khan - not started (8 = 0)'),
(1134738, 0, 0, 37, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 469000, 'Zealot Lor''Khan - not started (8 = 0)'),
(1134838, 0, 0, 37, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230052, 'Zealot Zath - not started (7 = 0)'),
(1134839, 0, 0, 37, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230052, 'Zealot Zath - not started (7 = 0)'),
(1138031, 0, 0, 39, 3091094, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - the totem'),
(1138032, 0, 0, 15, 24309, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - Powerful Healing Ward'),
(1138033, 0, 0, 15, 17172, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - Hex'),
(1138034, 0, 0, 98, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - the hexed player''s threat put aside (slot 1)'),
(1138035, 0, 0, 15, 24466, 0, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - Banish at a random player'),
(1138036, 0, 0, 68, 3091090, 2, 15112, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - every totem within 200 yd gone'),
(1138036, 0, 1, 68, 3091090, 2, 14987, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - every ward within 200 yd gone'),
(1138037, 0, 0, 68, 3091090, 2, 15112, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - every totem within 200 yd gone'),
(1138037, 0, 1, 68, 3091090, 2, 14987, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - every ward within 200 yd gone'),
(1511231, 0, 0, 39, 3091092, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Brain Wash Totem - the brainwash'),
(1511232, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Brain Wash Totem - gone'),
(1138231, 0, 0, 39, 3091100, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the spirits'),
(1138232, 0, 0, 68, 3091096, 2, 15117, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - every Chained Spirit within 300 yd gone'),
(1138240, 0, 0, 68, 3091096, 2, 15117, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - every Chained Spirit within 300 yd gone'),
(1138233, 0, 0, 39, 3091102, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the Watch'),
(1138234, 0, 0, 39, 3091103, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the sample'),
(1138235, 0, 0, 39, 3091105, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - charge and fear'),
(1138236, 0, 0, 15, 13736, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Whirlwind'),
(1138237, 0, 0, 15, 16856, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Mortal Strike'),
(1138238, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - on the player in sight'),
(1138239, 0, 0, 39, 3091106, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the spirit'),
(1511731, 0, 0, 39, 3091107, 0, 0, 0, 0, 0, 0, 4, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Chained Spirit - the revive'),
(1450731, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Venoxis - evades');

DELETE FROM `generic_scripts` WHERE `id` IN (3090001, 3090002, 3090003, 3090004, 3090005, 3090006, 3090007, 3090008, 3090009, 3090010, 3090011, 3090012, 3091001, 3091002, 3091003, 3091004, 3091010, 3091011, 3091012, 3091013, 3091014, 3091015, 3091016, 3091017, 3091018, 3091019, 3091020, 3091021, 3091022, 3091030, 3091040, 3091050, 3091051, 3091060, 3091061, 3091062, 3091063, 3091064, 3091065, 3091066, 3091069, 3091070, 3091071, 3091072, 3091073, 3091074, 3091075, 3091076, 3091080, 3091081, 3091082, 3091083, 3091084, 3091085, 3091086, 3091087, 3091088, 3091089, 3091090, 3091091, 3091092, 3091093, 3091094, 3091095, 3091096, 3091100, 3091102, 3091103, 3091104, 3091105, 3091106, 3091107, 3091108, 3091110, 3091111, 3091112, 3091113, 3091114, 3091115);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3090001, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Venoxis''s serpent - gone'),
(3090002, 0, 0, 85, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Bloodlord Mandokir - told of the player Ohgan killed (1)'),
(3090003, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - attacks Mandokir''s victim'),
(3090004, 0, 0, 68, 3090003, 2, 14988, 100, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - his victim to Ohgan within 100 yd'),
(3090005, 0, 0, 32, 121, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - dead: no stacks to count'),
(3090005, 0, 1, 14, 24692, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Hakkar''s power cleared'),
(3090005, 0, 2, 15, 24692, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 349003, 'Hakkar - Hakkar''s power, one for the priest of slot 1'),
(3090005, 0, 3, 15, 24692, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 230090, 'Hakkar - Hakkar''s power, one for the priest of slot 2'),
(3090005, 0, 4, 15, 24692, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 229251, 'Hakkar - Hakkar''s power, one for the priest of slot 3'),
(3090005, 0, 5, 15, 24692, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 230064, 'Hakkar - Hakkar''s power, one for the priest of slot 4'),
(3090005, 0, 6, 15, 24692, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 229237, 'Hakkar - Hakkar''s power, one for the priest of slot 6'),
(3090006, 0, 0, 68, 3090005, 2, 14834, 650, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A priest dead - Hakkar within 650 yd recounts his stacks'),
(3090007, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 309322, 'Shade of Jin''do - attacks the deluded player'),
(3090007, 1, 1, 75, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shade of Jin''do - every player in range on its list'),
(3090008, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Shade of Jin''do - gone'),
(3090009, 0, 0, 4, 46, 33685762, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - unlocked: attackable, selectable'),
(3090009, 0, 1, 34, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -12195, -1948, 130, 3.14, 0, 'Bloodlord Mandokir - home down the stairs'),
(3090009, 0, 2, 3, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, -12195, -1948, 130, 0, 0, 'Bloodlord Mandokir - down the stairs'),
(3090010, 0, 0, 4, 46, 33685762, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - locked: pacified, immune, not selectable'),
(3090010, 0, 1, 34, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - his own home again'),
(3090010, 0, 2, 3, 0, 0, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, -12167.8, -1927.25, 153.73, 0, 0, 'Bloodlord Mandokir - up to his place'),
(3090011, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ohgan - gone'),
(3090012, 0, 0, 15, 24312, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Level Up'),
(3090012, 0, 1, 2, 34, 73, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309439, 'Bloodlord Mandokir - level 72 to 73'),
(3090012, 0, 2, 2, 34, 72, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309438, 'Bloodlord Mandokir - level 71 to 72'),
(3090012, 0, 3, 2, 34, 71, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309437, 'Bloodlord Mandokir - level 70 to 71'),
(3090012, 0, 4, 2, 34, 70, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309436, 'Bloodlord Mandokir - level 69 to 70'),
(3090012, 0, 5, 2, 34, 69, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309435, 'Bloodlord Mandokir - level 68 to 69'),
(3090012, 0, 6, 2, 34, 68, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309434, 'Bloodlord Mandokir - level 67 to 68'),
(3090012, 0, 7, 2, 34, 67, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309433, 'Bloodlord Mandokir - level 66 to 67'),
(3090012, 0, 8, 2, 34, 66, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309432, 'Bloodlord Mandokir - level 65 to 66'),
(3090012, 0, 9, 2, 34, 65, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309431, 'Bloodlord Mandokir - level 64 to 65'),
(3090012, 0, 10, 2, 34, 64, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309430, 'Bloodlord Mandokir - level 63 to 64'),
(3090012, 0, 11, 0, 1, 0, 0, 0, 0, 0, 0, 16, 309305, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - "DING!"'),
(3091001, 0, 0, 53, 29, 1, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Edge of Madness - the first boss''s event started'),
(3091002, 0, 0, 32, 429055, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the C++ owns the map: these rows sleep'),
(3091002, 0, 1, 18, 0, 604800, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'A boss already done - gone for a week'),
(3091004, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309704, 'Mar''li''s trash - joins the fight'),
(3091003, 0, 0, 68, 3091004, 2, 14880, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her trash within 200 yd join'),
(3091003, 0, 1, 68, 3091004, 2, 14532, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her trash within 200 yd join'),
(3091003, 0, 2, 68, 3091004, 2, 11338, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her trash within 200 yd join'),
(3091003, 0, 3, 68, 3091004, 2, 11370, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her trash within 200 yd join'),
(3091010, 0, 0, 4, 46, 33554434, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - selectable again'),
(3091010, 0, 1, 2, 4, 1065353216, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - scale 1.0'),
(3091010, 0, 2, 109, 0, 0, 0, 0, 0, 0, 0, 16, 1, 0, 0, 0, 1.0, 0, 0, 0, 0, 'High Priestess Arlokk - her damage again'),
(3091010, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - phase 0'),
(3091010, 0, 4, 37, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - no panthers summoned (13 = 0)'),
(3091012, 0, 0, 14, 24210, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mark of Arlokk - off the player'),
(3091011, 0, 0, 68, 3091012, 3, 0, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - every player within 200 yd unmarked'),
(3091011, 0, 1, 107, 0, 0, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - a random player remembered'),
(3091011, 0, 2, 15, 24210, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Mark of Arlokk'),
(3091011, 0, 3, 0, 1, 0, 0, 0, 0, 0, 31, 16, 309401, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - "Feast on $n, my pretties!"'),
(3091019, 0, 0, 14, 24190, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Panther Form off'),
(3091019, 0, 1, 2, 4, 1065353216, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - scale 1.0'),
(3091019, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - phase 0'),
(3091018, 0, 0, 107, 0, 0, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - a random player remembered'),
(3091018, 0, 1, 103, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - in sight'),
(3091018, 0, 2, 4, 46, 33554434, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - selectable'),
(3091018, 0, 3, 15, 24190, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Panther Form'),
(3091018, 0, 4, 2, 4, 1071225242, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - a panther - scale 1.7'),
(3091018, 0, 5, 109, 0, 0, 0, 0, 0, 0, 0, 16, 1, 0, 0, 0, 1.35, 0, 0, 0, 0, 'High Priestess Arlokk - her damage x1.35'),
(3091018, 0, 6, 6, 309, 4, 6, 0, 0, 0, 31, 16, 0, 0, 0, 0, 4, 0, 0, 3.14159265, 0, 'High Priestess Arlokk - 4 yd behind the player'),
(3091018, 0, 7, 35, 0, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - facing the player'),
(3091018, 0, 8, 15, 15582, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the Ambush (Backstab)'),
(3091018, 0, 9, 26, 0, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - on the player'),
(3091018, 0, 10, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the panther (phase 2)'),
(3091018, 45, 11, 39, 3091019, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - troll again after 45 s'),
(3091018, 75, 12, 39, 3091013, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - the next vanish 75 s on'),
(3091014, 35, 0, 39, 3091018, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - back after 35 s'),
(3091015, 40, 0, 39, 3091018, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - back after 40 s'),
(3091016, 45, 0, 39, 3091018, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - back after 45 s'),
(3091017, 50, 0, 39, 3091018, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - back after 50 s'),
(3091013, 0, 0, 14, 24190, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Panther Form off'),
(3091013, 0, 1, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - stops casting'),
(3091013, 0, 2, 103, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - out of sight'),
(3091013, 0, 3, 4, 46, 33554434, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - unselectable'),
(3091013, 0, 4, 29, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'High Priestess Arlokk - every threat wiped'),
(3091013, 0, 5, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - vanished (phase 1)'),
(3091013, 0, 6, 39, 3091014, 3091015, 3091016, 3091017, 0, 0, 0, 20, 25, 25, 25, 25, 0, 0, 0, 0, 0, 'High Priestess Arlokk - back after 35, 40, 45 or 50 s'),
(3091021, 0, 0, 26, 0, 0, 0, 0, 200, 0, 30, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309621, 'Zulian Prowler - the marked player'),
(3091021, 0, 1, 99, 1, 0, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 999, 'Zulian Prowler - Arlokk''s threat list, if it is not fighting yet'),
(3091020, 0, 0, 10, 15101, 15000, 0, 0, 0, 0, 0, 16, 0, 3091021, -1, 4, -11532.7998, -1649.6734, 41.48, 0, 0, 'High Priestess Arlokk - a Zulian Prowler (1 of 2)'),
(3091020, 0, 1, 10, 15101, 15000, 0, 0, 0, 0, 0, 16, 0, 3091021, -1, 4, -11532.997, -1606.484, 41.2979, 0, 0, 'High Priestess Arlokk - a Zulian Prowler (2 of 2)'),
(3091020, 0, 2, 37, 13, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - two more panthers counted (13 += 2)'),
(3091022, 0, 0, 14, 24190, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - Panther Form off'),
(3091022, 0, 1, 103, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - in sight'),
(3091022, 0, 2, 2, 4, 1065353216, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - scale 1.0'),
(3091022, 0, 3, 4, 46, 33554434, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Arlokk - selectable'),
(3091030, 0, 0, 29, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Zulian Prowler - its victim''s threat wiped'),
(3091030, 0, 1, 26, 0, 0, 0, 0, 200, 0, 30, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309621, 'Zulian Prowler - the marked player'),
(3091030, 0, 2, 15, 22766, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Zulian Prowler - Sneak'),
(3091040, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - stops casting'),
(3091040, 0, 1, 103, 0, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - out of sight'),
(3091040, 0, 2, 4, 46, 33554434, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - unselectable'),
(3091040, 0, 3, 29, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Renataki - every threat wiped'),
(3091040, 0, 4, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - vanished (phase 1)'),
(3091040, 20, 5, 107, 0, 0, 0, 0, 2, 0, 4, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - a random player remembered, 20 s on'),
(3091040, 20, 6, 103, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - in sight'),
(3091040, 20, 7, 4, 46, 33554434, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - selectable'),
(3091040, 20, 8, 6, 309, 4, 6, 0, 0, 0, 31, 16, 0, 0, 0, 0, 4, 0, 0, 3.14159265, 0, 'Renataki - 4 yd behind the player'),
(3091040, 20, 9, 35, 0, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - facing the player'),
(3091040, 20, 10, 15, 24337, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - the Ambush'),
(3091040, 20, 11, 26, 0, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - on the player'),
(3091040, 20, 12, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Renataki - visible (phase 0)'),
(3091050, 0, 0, 98, 0, 1, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - his victim''s threat put aside (slot 1)'),
(3091050, 0, 1, 15, 24327, 0, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hakkar - Cause Insanity'),
(3091051, 0, 0, 32, 429055, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the C++ owns the map: these rows sleep'),
(3091051, 0, 1, 98, 3, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 309631, 'Hakkar - the player''s old threat back (slot 1)'),
(3091061, 0, 0, 80, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spider egg - ready again'),
(3091069, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spawn of Mar''li - gone'),
(3091060, 0, 0, 37, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230064, 'High Priestess Mar''li - not started (4 = 0)'),
(3091060, 0, 1, 68, 3091061, 0, 179985, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - every egg within 200 yd ready again'),
(3091060, 0, 2, 68, 3091069, 2, 15041, 200, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her spawn within 200 yd gone'),
(3091060, 0, 3, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - troll (phase 0)'),
(3091060, 0, 4, 109, 0, 0, 0, 0, 0, 0, 0, 16, 1, 0, 0, 0, 1.0, 0, 0, 0, 0, 'High Priestess Mar''li - her damage again'),
(3091063, 0, 0, 10, 15041, 15000, 0, 0, 179985, 200, 28, 16, 65536, 0, 4, 4, 0, 0, 0, 0, 3600101, 'High Priestess Mar''li - a Spawn of Mar''li from the nearest ready egg'),
(3091063, 0, 1, 80, 0, 0, 0, 0, 179985, 200, 28, 16, 0, 0, 0, 0, 0, 0, 0, 0, 3600101, 'High Priestess Mar''li - the egg open'),
(3091062, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 309404, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - the spiders hatch'),
(3091062, 0, 1, 15, 24083, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Hatch'),
(3091062, 0, 2, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 1 of 4'),
(3091062, 0, 3, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 2 of 4'),
(3091062, 0, 4, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 3 of 4'),
(3091062, 0, 5, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 4 of 4'),
(3091071, 0, 0, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 1 of 1'),
(3091072, 0, 0, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 1 of 2'),
(3091072, 0, 1, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 2 of 2'),
(3091073, 0, 0, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 1 of 3'),
(3091073, 0, 1, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 2 of 3'),
(3091073, 0, 2, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 3 of 3'),
(3091074, 0, 0, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 1 of 4'),
(3091074, 0, 1, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 2 of 4'),
(3091074, 0, 2, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 3 of 4'),
(3091074, 0, 3, 39, 3091063, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - egg 4 of 4'),
(3091066, 0, 0, 15, 24110, 0, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Enveloping Webs'),
(3091066, 1, 1, 107, 0, 0, 0, 0, 0, 0, 1, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her top attacker remembered'),
(3091066, 1, 2, 15, 22911, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Charge'),
(3091066, 1, 3, 29, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'High Priestess Mar''li - every threat wiped'),
(3091066, 1, 4, 26, 0, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - on the charged player'),
(3091064, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - stops casting'),
(3091064, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 309405, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her transform yell'),
(3091064, 0, 2, 15, 24084, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Spider Form'),
(3091064, 0, 3, 109, 0, 0, 0, 0, 0, 0, 0, 16, 1, 0, 0, 0, 1.35, 0, 0, 0, 0, 'High Priestess Mar''li - her damage x1.35'),
(3091064, 0, 4, 29, 6, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'High Priestess Mar''li - every threat wiped'),
(3091064, 0, 5, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - the spider (phase 1)'),
(3091065, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - stops casting'),
(3091065, 0, 1, 15, 24085, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - Transform Back'),
(3091065, 0, 2, 23, 15220, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - her own model (15220)'),
(3091065, 0, 3, 109, 0, 0, 0, 0, 0, 0, 0, 16, 1, 0, 0, 0, 1.01, 0, 0, 0, 0, 'High Priestess Mar''li - her damage x1.01'),
(3091065, 0, 4, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priestess Mar''li - the troll (phase 0)'),
(3091070, 0, 0, 15, 24312, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Spawn of Mar''li - Level Up'),
(3091070, 0, 1, 2, 34, 99, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309765, 'Spawn of Mar''li - level 98 to 99'),
(3091070, 0, 2, 2, 34, 98, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309764, 'Spawn of Mar''li - level 97 to 98'),
(3091070, 0, 3, 2, 34, 97, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309763, 'Spawn of Mar''li - level 96 to 97'),
(3091070, 0, 4, 2, 34, 96, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309761, 'Spawn of Mar''li - level 95 to 96'),
(3091070, 0, 5, 2, 34, 95, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309760, 'Spawn of Mar''li - level 94 to 95'),
(3091070, 0, 6, 2, 34, 94, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309759, 'Spawn of Mar''li - level 93 to 94'),
(3091070, 0, 7, 2, 34, 93, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309758, 'Spawn of Mar''li - level 92 to 93'),
(3091070, 0, 8, 2, 34, 92, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309757, 'Spawn of Mar''li - level 91 to 92'),
(3091070, 0, 9, 2, 34, 91, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309756, 'Spawn of Mar''li - level 90 to 91'),
(3091070, 0, 10, 2, 34, 90, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309755, 'Spawn of Mar''li - level 89 to 90'),
(3091070, 0, 11, 2, 34, 89, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309754, 'Spawn of Mar''li - level 88 to 89'),
(3091070, 0, 12, 2, 34, 88, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309752, 'Spawn of Mar''li - level 87 to 88'),
(3091070, 0, 13, 2, 34, 87, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309751, 'Spawn of Mar''li - level 86 to 87'),
(3091070, 0, 14, 2, 34, 86, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309750, 'Spawn of Mar''li - level 85 to 86'),
(3091070, 0, 15, 2, 34, 85, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309749, 'Spawn of Mar''li - level 84 to 85'),
(3091070, 0, 16, 2, 34, 84, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309748, 'Spawn of Mar''li - level 83 to 84'),
(3091070, 0, 17, 2, 34, 83, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309747, 'Spawn of Mar''li - level 82 to 83'),
(3091070, 0, 18, 2, 34, 82, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309746, 'Spawn of Mar''li - level 81 to 82'),
(3091070, 0, 19, 2, 34, 81, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309745, 'Spawn of Mar''li - level 80 to 81'),
(3091070, 0, 20, 2, 34, 80, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309743, 'Spawn of Mar''li - level 79 to 80'),
(3091070, 0, 21, 2, 34, 79, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309742, 'Spawn of Mar''li - level 78 to 79'),
(3091070, 0, 22, 2, 34, 78, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309741, 'Spawn of Mar''li - level 77 to 78'),
(3091070, 0, 23, 2, 34, 77, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309740, 'Spawn of Mar''li - level 76 to 77'),
(3091070, 0, 24, 2, 34, 76, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309739, 'Spawn of Mar''li - level 75 to 76'),
(3091070, 0, 25, 2, 34, 75, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309738, 'Spawn of Mar''li - level 74 to 75'),
(3091070, 0, 26, 2, 34, 74, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309737, 'Spawn of Mar''li - level 73 to 74'),
(3091070, 0, 27, 2, 34, 73, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309736, 'Spawn of Mar''li - level 72 to 73'),
(3091070, 0, 28, 2, 34, 72, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309734, 'Spawn of Mar''li - level 71 to 72'),
(3091070, 0, 29, 2, 34, 71, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309733, 'Spawn of Mar''li - level 70 to 71'),
(3091070, 0, 30, 2, 34, 70, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309732, 'Spawn of Mar''li - level 69 to 70'),
(3091070, 0, 31, 2, 34, 69, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309731, 'Spawn of Mar''li - level 68 to 69'),
(3091070, 0, 32, 2, 34, 68, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309730, 'Spawn of Mar''li - level 67 to 68'),
(3091070, 0, 33, 2, 34, 67, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309729, 'Spawn of Mar''li - level 66 to 67'),
(3091070, 0, 34, 2, 34, 66, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309728, 'Spawn of Mar''li - level 65 to 66'),
(3091070, 0, 35, 2, 34, 65, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309727, 'Spawn of Mar''li - level 64 to 65'),
(3091070, 0, 36, 2, 34, 64, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309725, 'Spawn of Mar''li - level 63 to 64'),
(3091070, 0, 37, 2, 34, 63, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309724, 'Spawn of Mar''li - level 62 to 63'),
(3091070, 0, 38, 2, 34, 62, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309723, 'Spawn of Mar''li - level 61 to 62'),
(3091070, 0, 39, 2, 34, 61, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309722, 'Spawn of Mar''li - level 60 to 61'),
(3091070, 0, 40, 2, 34, 60, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309721, 'Spawn of Mar''li - level 59 to 60'),
(3091084, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Thekal and his zealots - the raiser stops casting'),
(3091084, 0, 1, 15, 24173, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Thekal and his zealots - Resurrection on the fallen one'),
(3091088, 0, 0, 99, 1, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 309685, 'Thekal and his zealots - the raiser''s threat list and its top'),
(3091082, 0, 0, 71, 0, 1, 0, 0, 0, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - back where he lies'),
(3091082, 1, 1, 94, 100, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - full health'),
(3091082, 1, 2, 4, 46, 33554432, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - selectable'),
(3091082, 1, 3, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - on his feet'),
(3091082, 1, 4, 0, 2, 0, 0, 0, 0, 0, 0, 16, 309408, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - "is resurrected by a nearby ally!"'),
(3091082, 1, 5, 15, 20770, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - the resurrection visual'),
(3091082, 1, 6, 110, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - lootable again'),
(3091082, 1, 7, 68, 3091088, 2, 11347, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - Zealot Lor''Khan within 100 yd'),
(3091082, 1, 8, 68, 3091088, 2, 11348, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - Zealot Zath within 100 yd'),
(3091082, 1, 9, 68, 3091088, 2, 14599, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - High Priest Thekal within 100 yd'),
(3091080, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 16, 309407, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - "dies"'),
(3091080, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - unselectable'),
(3091080, 0, 2, 110, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - no loot from the fake death'),
(3091080, 5, 3, 68, 3091084, 2, 11347, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - the raiser - Zealot Lor''Khan within 100 yd'),
(3091080, 5, 4, 68, 3091084, 2, 11348, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - the raiser - Zealot Zath within 100 yd'),
(3091080, 5, 5, 68, 3091084, 2, 14599, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - the raiser - High Priest Thekal within 100 yd'),
(3091080, 7, 6, 39, 3091082, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 10309651, 'Thekal and his zealots - raised after 7 s'),
(3091080, 15, 7, 39, 3091082, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 10309651, 'Thekal and his zealots - raised after 15 s, the first raiser fell'),
(3091089, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Thekal and his zealots - on whoever woke one of them'),
(3091076, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal''s zealot - gone'),
(3091075, 0, 0, 71, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal''s zealot - back at home'),
(3091083, 0, 0, 71, 0, 1, 0, 0, 0, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - back where he lies'),
(3091083, 1, 1, 27, 14509, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the boss entry'),
(3091083, 0, 2, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the tiger (phase 2)'),
(3091083, 1, 3, 15, 24169, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - Tiger Form'),
(3091083, 1, 4, 2, 4, 1073741824, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - scale 2.0'),
(3091083, 1, 5, 109, 0, 0, 0, 0, 0, 0, 0, 16, 1, 0, 0, 0, 1.4, 0, 0, 0, 0, 'High Priest Thekal - his damage x1.40'),
(3091083, 1, 6, 94, 100, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - full health'),
(3091083, 1, 7, 4, 46, 33554432, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - selectable'),
(3091083, 1, 8, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - on his feet'),
(3091083, 1, 9, 110, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - lootable again'),
(3091083, 1, 10, 68, 3091076, 2, 11347, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zealots - Lor''Khan within 100 yd'),
(3091083, 1, 11, 68, 3091076, 2, 11348, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - the zealots - Zath within 100 yd'),
(3091083, 1, 12, 26, 0, 0, 0, 0, 200, 0, 23, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Priest Thekal - on the nearest player'),
(3091081, 10, 0, 39, 3091083, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 309658, 'High Priest Thekal - stands up as the tiger after 10 s'),
(3091085, 0, 0, 68, 3091089, 2, 11347, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - the others on whoever woke one - Zealot Lor''Khan within 100 yd'),
(3091085, 0, 1, 68, 3091089, 2, 11348, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - the others on whoever woke one - Zealot Zath within 100 yd'),
(3091085, 0, 2, 68, 3091089, 2, 14599, 100, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thekal and his zealots - the others on whoever woke one - High Priest Thekal within 100 yd'),
(3091086, 0, 0, 107, 0, 0, 0, 0, 35, 1, 30, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309652, 'High Priest Thekal - a moving player 5-35 yd off remembered (try 1)'),
(3091086, 0, 1, 107, 0, 0, 0, 0, 35, 1, 30, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309652, 'High Priest Thekal - a moving player 5-35 yd off remembered (try 2)'),
(3091086, 0, 2, 107, 0, 0, 0, 0, 35, 1, 30, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309652, 'High Priest Thekal - a moving player 5-35 yd off remembered (try 3)'),
(3091086, 0, 3, 107, 0, 0, 0, 0, 35, 1, 30, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309652, 'High Priest Thekal - a moving player 5-35 yd off remembered (try 4)'),
(3091086, 0, 4, 29, 6, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, -100, 0, 0, 0, 309766, 'High Priest Thekal - every threat wiped'),
(3091086, 0, 5, 75, 1, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309766, 'High Priest Thekal - the charged player alone on his list'),
(3091086, 0, 6, 15, 24408, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309766, 'High Priest Thekal - Charge'),
(3091087, 0, 0, 10, 15068, 25000, 2, 100, 0, 0, 4, 16, 262148, 0, 0, 1, 0, 0, 0, 0, 0, 'High Priest Thekal - a Zulian Guardian (1 of 2) at a random attacker'),
(3091087, 0, 1, 10, 15068, 25000, 2, 100, 0, 0, 4, 16, 262148, 0, 0, 1, 0, 0, 0, 0, 0, 'High Priest Thekal - a Zulian Guardian (2 of 2) at a random attacker'),
(3091094, 0, 0, 107, 0, 0, 0, 0, 0, 0, 2, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - a second unit on his list: the totem is worth calling'),
(3091094, 0, 1, 15, 24262, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - Summon Brain Wash Totem'),
(3091090, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - his totem or ward gone'),
(3091091, 0, 0, 32, 429055, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the C++ owns the map: these rows sleep'),
(3091091, 0, 1, 32, 309669, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Hex gone - the caster is not Jin''do: nothing'),
(3091091, 0, 2, 98, 3, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Jin''do the Hexxer - the hexed player''s old threat back (slot 1)'),
(3091092, 0, 0, 32, 229217, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Brain Wash Totem - a player is brainwashed still: nothing'),
(3091092, 0, 1, 107, 0, 0, 0, 0, 100, 1, 30, 24, 0, 0, 0, 0, 0, 0, 0, 0, 309665, 'Brain Wash Totem - a random player within 100 yd, not hexed, not brainwashed'),
(3091092, 0, 2, 15, 24261, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309665, 'Brain Wash Totem - Brain Wash'),
(3091093, 0, 0, 32, 429055, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the C++ owns the map: these rows sleep'),
(3091093, 0, 1, 32, 309662, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Brain Wash - not in Zul''Gurub: nothing'),
(3091093, 0, 2, 98, 0, 2, 0, 0, 11380, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jin''do the Hexxer - the brainwashed player''s threat put aside (slot 2)'),
(3091093, 0, 3, 37, 15, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Brain Wash - a player is brainwashed (15 = 1)'),
(3091095, 0, 0, 32, 429055, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the C++ owns the map: these rows sleep'),
(3091095, 0, 1, 32, 309662, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Brain Wash - not in Zul''Gurub: nothing'),
(3091095, 0, 2, 98, 3, 2, 0, 0, 11380, 100, 8, 18, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Jin''do the Hexxer - the brainwashed player''s threat back (slot 2)'),
(3091095, 0, 3, 37, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Brain Wash - a player is not brainwashed (15 = 0)'),
(3091100, 0, 0, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12150.9, -1956.24, 133.407, 2.57835, 0, 'Bloodlord Mandokir - Chained Spirit 1 of 19'),
(3091100, 0, 1, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12157.1, -1972.78, 133.947, 2.64903, 0, 'Bloodlord Mandokir - Chained Spirit 2 of 19'),
(3091100, 0, 2, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12172.3, -1982.63, 134.061, 1.48664, 0, 'Bloodlord Mandokir - Chained Spirit 3 of 19'),
(3091100, 0, 3, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12194.0, -1979.54, 132.194, 1.45916, 0, 'Bloodlord Mandokir - Chained Spirit 4 of 19'),
(3091100, 0, 4, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12211.3, -1978.49, 133.58, 1.35705, 0, 'Bloodlord Mandokir - Chained Spirit 5 of 19'),
(3091100, 0, 5, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12228.4, -1977.1, 132.728, 1.25495, 0, 'Bloodlord Mandokir - Chained Spirit 6 of 19'),
(3091100, 0, 6, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12250.0, -1964.78, 135.066, 0.92901, 0, 'Bloodlord Mandokir - Chained Spirit 7 of 19'),
(3091100, 0, 7, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12264.0, -1953.08, 134.072, 0.62663, 0, 'Bloodlord Mandokir - Chained Spirit 8 of 19'),
(3091100, 0, 8, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12289.0, -1924.0, 132.62, 5.37829, 0, 'Bloodlord Mandokir - Chained Spirit 9 of 19'),
(3091100, 0, 9, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12267.3, -1902.26, 131.328, 5.32724, 0, 'Bloodlord Mandokir - Chained Spirit 10 of 19'),
(3091100, 0, 10, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12255.3, -1893.53, 134.026, 5.06413, 0, 'Bloodlord Mandokir - Chained Spirit 11 of 19'),
(3091100, 0, 11, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12229.9, -1891.39, 134.704, 4.40047, 0, 'Bloodlord Mandokir - Chained Spirit 12 of 19'),
(3091100, 0, 12, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12215.9, -1889.09, 137.273, 4.70285, 0, 'Bloodlord Mandokir - Chained Spirit 13 of 19'),
(3091100, 0, 13, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12200.5, -1890.69, 135.777, 4.84422, 0, 'Bloodlord Mandokir - Chained Spirit 14 of 19'),
(3091100, 0, 14, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12186.0, -1890.12, 134.261, 4.36513, 0, 'Bloodlord Mandokir - Chained Spirit 15 of 19'),
(3091100, 0, 15, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12246.3, -1890.09, 135.475, 4.73427, 0, 'Bloodlord Mandokir - Chained Spirit 16 of 19'),
(3091100, 0, 16, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12170.7, -1894.85, 133.852, 3.5169, 0, 'Bloodlord Mandokir - Chained Spirit 17 of 19'),
(3091100, 0, 17, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12279.0, -1931.92, 136.13, 0.04151, 0, 'Bloodlord Mandokir - Chained Spirit 18 of 19'),
(3091100, 0, 18, 10, 15117, 0, 0, 0, 0, 0, 0, 16, 0, 0, -1, 5, -12266.1, -1940.72, 132.606, 0.7091, 0, 'Bloodlord Mandokir - Chained Spirit 19 of 19'),
(3091096, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chained Spirit - gone'),
(3091102, 0, 0, 107, 0, 0, 0, 0, 2, 0, 5, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - a random player (not the top) watched'),
(3091102, 0, 1, 0, 1, 0, 0, 0, 0, 0, 31, 16, 309411, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - "$N! I''m watching you!"'),
(3091102, 0, 2, 0, 4, 0, 0, 0, 0, 0, 31, 16, 309412, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - his whisper to the watched player'),
(3091102, 0, 3, 15, 24314, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - Threatening Gaze'),
(3091102, 0, 4, 98, 0, 3, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the watched player''s threat noted (slot 3)'),
(3091102, 0, 5, 37, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the watched player has not acted (14 = 0)'),
(3091102, 0, 6, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the Watch (phase 1)'),
(3091102, 7, 7, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the Watch over (phase 0)'),
(3091103, 0, 0, 37, 14, 1, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309676, 'Bloodlord Mandokir - the watched player moved or acted (14 = 1)'),
(3091104, 0, 0, 32, 429055, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the C++ owns the map: these rows sleep'),
(3091104, 0, 1, 32, 309673, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Threatening Gaze gone - he stood still: nothing'),
(3091104, 0, 2, 75, 100000, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the player on top of his list'),
(3091104, 0, 3, 15, 24315, 2, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 450028, 'Bloodlord Mandokir - Decapitate, within 40 yd'),
(3091104, 0, 4, 48, 100, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 309678, 'Bloodlord Mandokir - the player further away: killed'),
(3091104, 1, 5, 48, 100, 1, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 116, 'Bloodlord Mandokir - still alive: killed'),
(3091104, 1, 6, 37, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodlord Mandokir - the Watch over (14 = 0)'),
(3091105, 0, 0, 107, 0, 0, 0, 0, 2, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309649, 'Bloodlord Mandokir - a random attacker 8-40 yd away (try 1 of 3)'),
(3091105, 0, 1, 107, 0, 0, 0, 0, 2, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309649, 'Bloodlord Mandokir - a random attacker 8-40 yd away (try 2 of 3)'),
(3091105, 0, 2, 107, 0, 0, 0, 0, 2, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309649, 'Bloodlord Mandokir - a random attacker 8-40 yd away (try 3 of 3)'),
(3091105, 0, 3, 15, 24408, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10309649, 'Bloodlord Mandokir - Charge'),
(3091105, 1, 4, 15, 19134, 0, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 35017, 'Bloodlord Mandokir - Frightening Shout, if the charge ended within 4 yd'),
(3091108, 0, 0, 107, 0, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chained Spirit - the dead player remembered'),
(3091108, 0, 1, 0, 4, 0, 0, 0, 0, 0, 0, 17, 309413, 0, 0, 0, 0, 0, 0, 0, 0, 'Chained Spirit - "I am released through you! Avenge me!"'),
(3091108, 0, 2, 3, 1, 0, 0, 2, 0, 0, 0, 17, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Chained Spirit - to the dead player (point 1)'),
(3091106, 0, 0, 39, 3091108, 0, 0, 0, 15117, 300, 29, 17, 100, 0, 0, 0, 0, 0, 0, 0, 309675, 'Bloodlord Mandokir - the nearest ready Chained Spirit goes to the dead player'),
(3091107, 3, 0, 15, 24341, 2, 0, 0, 0, 0, 31, 16, 0, 0, 0, 0, 0, 0, 0, 0, 121, 'Chained Spirit - Revive, if the player is still dead'),
(3091107, 4, 1, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chained Spirit - gone'),
(3091110, 0, 0, 32, 429055, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the C++ owns the map: these rows sleep'),
(3091110, 0, 1, 10, 15047, 20000, 0, 0, 0, 0, 0, 16, 262144, 3091111, -1, 3, 0, 0, 0, 0, 0, 'Jinxed Hoodoo Pile - a Gurubashi (15047) at the user for 20 s'),
(3091112, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 309681, 'Gurubashi - on a player near the pile'),
(3091112, 1, 1, 75, 1, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 309681, 'Gurubashi - threat on that player'),
(3091113, 0, 0, 15, 24178, 6, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - Hoodoo Pile cast at its summoner'),
(3091113, 0, 1, 4, 46, 33685506, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - hidden, pacified'),
(3091113, 0, 2, 26, 0, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - on one of its victims'),
(3091115, 0, 0, 22, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - Bloodscalp (14)'),
(3091115, 0, 1, 15, 24178, 6, 0, 0, 0, 0, 32, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - Hoodoo Pile cast at its summoner'),
(3091115, 0, 2, 4, 46, 33554434, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - hidden'),
(3091115, 0, 3, 26, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - on the mob'),
(3091114, 0, 0, 107, 0, 0, 0, 0, 11351, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11351 within 45 yd in sight remembered'),
(3091114, 0, 1, 107, 0, 0, 0, 0, 14826, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 14826 within 45 yd in sight remembered'),
(3091114, 0, 2, 107, 0, 0, 0, 0, 14882, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 14882 within 45 yd in sight remembered'),
(3091114, 0, 3, 107, 0, 0, 0, 0, 14825, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 14825 within 45 yd in sight remembered'),
(3091114, 0, 4, 107, 0, 0, 0, 0, 11360, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11360 within 45 yd in sight remembered'),
(3091114, 0, 5, 107, 0, 0, 0, 0, 11370, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11370 within 45 yd in sight remembered'),
(3091114, 0, 6, 107, 0, 0, 0, 0, 14532, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 14532 within 45 yd in sight remembered'),
(3091114, 0, 7, 107, 0, 0, 0, 0, 14821, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 14821 within 45 yd in sight remembered'),
(3091114, 0, 8, 107, 0, 0, 0, 0, 11356, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11356 within 45 yd in sight remembered'),
(3091114, 0, 9, 107, 0, 0, 0, 0, 11353, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11353 within 45 yd in sight remembered'),
(3091114, 0, 10, 107, 0, 0, 0, 0, 11365, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11365 within 45 yd in sight remembered'),
(3091114, 0, 11, 107, 0, 0, 0, 0, 11368, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11368 within 45 yd in sight remembered'),
(3091114, 0, 12, 107, 0, 0, 0, 0, 11830, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11830 within 45 yd in sight remembered'),
(3091114, 0, 13, 107, 0, 0, 0, 0, 11350, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11350 within 45 yd in sight remembered'),
(3091114, 0, 14, 107, 0, 0, 0, 0, 11831, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11831 within 45 yd in sight remembered'),
(3091114, 0, 15, 107, 0, 0, 0, 0, 11361, 45, 29, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309682, 'Gurubashi - a living mob of entry 11361 within 45 yd in sight remembered'),
(3091114, 0, 16, 39, 3091115, 0, 0, 0, 0, 0, 31, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - sent at the mob'),
(3091111, 0, 0, 74, 17507, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - rooted'),
(3091111, 0, 1, 68, 3091112, 3, 0, 60, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - every player within 60 yd'),
(3091111, 2, 2, 39, 3091113, 0, 0, 0, 0, 0, 1, 16, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Gurubashi - in a fight with another player: the group'),
(3091111, 2, 3, 39, 3091114, 0, 0, 0, 0, 0, 0, 20, 100, 0, 0, 0, 0, 0, 0, 0, 117, 'Gurubashi - alone: a mob near the pile');

DELETE FROM `gameobject_scripts` WHERE `id` IN (28673, 28675, 28677, 28679, 28681, 28684, 28686, 28688, 28690, 28692, 28731, 28733, 28735, 28737, 28739, 28741, 28743);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(28673, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28675, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28677, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28679, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28681, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28684, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28686, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28688, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28690, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28692, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28731, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28733, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28735, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28737, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28739, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28741, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi'),
(28743, 0, 0, 39, 3091110, 0, 0, 0, 0, 0, 0, 16, 66, 0, 0, 0, 0, 0, 0, 0, 409020, 'Jinxed Hoodoo Pile - used: two times in three a Gurubashi');

DELETE FROM `gossip_scripts` WHERE `id` IN (309500);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(309500, 0, 0, 15, 24267, 2, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 309357, 'Tablet of Madness - an alchemist of 300 learns Gurubashi Mojo Madness');

DELETE FROM `gossip_menu` WHERE `entry` = 309501 AND `text_id` = 7643;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309501, 7643, 309500, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 309501 AND `text_id` = 7669;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309501, 7669, 309500, 309350);

DELETE FROM `gossip_menu` WHERE `entry` = 309502 AND `text_id` = 7670;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309502, 7670, 309500, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 309502 AND `text_id` = 7675;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309502, 7675, 309500, 10309351);

DELETE FROM `gossip_menu` WHERE `entry` = 309503 AND `text_id` = 7672;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309503, 7672, 309500, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 309503 AND `text_id` = 7673;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309503, 7673, 309500, 10309353);

DELETE FROM `gossip_menu` WHERE `entry` = 309504 AND `text_id` = 7674;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309504, 7674, 309500, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 309504 AND `text_id` = 7682;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(309504, 7682, 309500, 10309355);

DELETE FROM `map_player_script` WHERE `map_id` = 309 AND `event` = 0 AND `script_id` = 3091001;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(309, 0, 3091001, 309700, 1, 'Zul''Gurub entered with none of the madness events running: the first starts (B291 R1)');

DELETE FROM `instance_hook_script` WHERE `map` = 309 AND `event` = 0 AND `entry` = 11347 AND `script_id` = 3091002;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(309, 0, 11347, 3091002, 469110, 'creature 11347 created with slot 8 done: gone for a week (B291 R1, instance_zulgurub OnCreatureCreate)');

DELETE FROM `instance_hook_script` WHERE `map` = 309 AND `event` = 0 AND `entry` = 14599 AND `script_id` = 3091002;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(309, 0, 14599, 3091002, 230040, 'creature 14599 created with slot 6 done: gone for a week (B291 R1, instance_zulgurub OnCreatureCreate)');

DELETE FROM `instance_hook_script` WHERE `map` = 309 AND `event` = 0 AND `entry` = 14834 AND `script_id` = 3091002;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(309, 0, 14834, 3091002, 229243, 'creature 14834 created with slot 9 done: gone for a week (B291 R1, instance_zulgurub OnCreatureCreate)');

DELETE FROM `instance_hook_script` WHERE `map` = 309 AND `event` = 0 AND `entry` = 14507 AND `script_id` = 3091002;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(309, 0, 14507, 3091002, 532003, 'creature 14507 created with slot 3 done: gone for a week (B291 R1, instance_zulgurub OnCreatureCreate)');

DELETE FROM `instance_hook_script` WHERE `map` = 309 AND `event` = 0 AND `entry` = 14515 AND `script_id` = 3091002;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(309, 0, 14515, 3091002, 532001, 'creature 14515 created with slot 1 done: gone for a week (B291 R1, instance_zulgurub OnCreatureCreate)');

DELETE FROM `instance_hook_script` WHERE `map` = 309 AND `event` = 0 AND `entry` = 14510 AND `script_id` = 3091002;
INSERT INTO `instance_hook_script`
(`map`, `event`, `entry`, `script_id`, `condition_id`, `comment`)
VALUES
(309, 0, 14510, 3091002, 33003, 'creature 14510 created with slot 4 done: gone for a week (B291 R1, instance_zulgurub OnCreatureCreate)');

DELETE FROM `aura_event_script` WHERE `spell_id` = 24327 AND `eff_index` = 0 AND `event` = 1 AND `script_id` = 3091051;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `comment`, `script_id`)
VALUES
(24327, 0, 1, 'Cause Insanity gone: the player''s old threat on Hakkar back (B291 R5)', 3091051);

DELETE FROM `aura_event_script` WHERE `spell_id` = 17172 AND `eff_index` = 0 AND `event` = 1 AND `script_id` = 3091091;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `comment`, `script_id`)
VALUES
(17172, 0, 1, 'Hex gone: the player''s old threat on Jin''do back (B291 R9)', 3091091);

DELETE FROM `aura_event_script` WHERE `spell_id` = 24261 AND `eff_index` = 0 AND `event` = 0 AND `script_id` = 3091093;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `comment`, `script_id`)
VALUES
(24261, 0, 0, 'Brain Wash applied: the player''s threat on Jin''do put aside (slot 2) (B291 R10)', 3091093);

DELETE FROM `aura_event_script` WHERE `spell_id` = 24261 AND `eff_index` = 0 AND `event` = 1 AND `script_id` = 3091095;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `comment`, `script_id`)
VALUES
(24261, 0, 1, 'Brain Wash gone: the player''s threat on Jin''do back (slot 2) (B291 R10)', 3091095);

DELETE FROM `aura_event_script` WHERE `spell_id` = 24314 AND `eff_index` = 0 AND `event` = 1 AND `script_id` = 3091104;
INSERT INTO `aura_event_script`
(`spell_id`, `eff_index`, `event`, `script_id`, `comment`)
VALUES
(24314, 0, 1, 3091104, 'Threatening Gaze gone: the player killed if he moved or acted (B291 R11)');

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `event_scripts` WHERE `id` = 9066 AND `command` = 32 AND `comments` = 'Gong of Bethekk - Arlokk up or done: no more';
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9066, 0, 0, 32, 10309004, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gong of Bethekk - Arlokk up or done: no more');

DELETE FROM `event_scripts` WHERE `id` = 9066 AND `command` = 37 AND `comments` = 'Gong of Bethekk - Arlokk called (1 = 1)';
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9066, 0, 1, 37, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230000, 'Gong of Bethekk - Arlokk called (1 = 1)');

DELETE FROM `event_scripts` WHERE `id` = 9104 AND `command` = 32 AND `comments` = 'Mudskunk Lure - the C++ owns the map, or the lure is spent: no more';
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9104, 0, 0, 32, 10309041, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mudskunk Lure - the C++ owns the map, or the lure is spent: no more');

DELETE FROM `event_scripts` WHERE `id` = 9104 AND `command` = 15 AND `comments` = 'Mudskunk Lure - the camera shake';
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9104, 0, 1, 15, 12816, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mudskunk Lure - the camera shake');

DELETE FROM `event_scripts` WHERE `id` = 9104 AND `command` = 37 AND `comments` = 'Mudskunk Lure - Gahz''ranka in progress (12 = 1)';
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9104, 0, 2, 37, 12, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mudskunk Lure - Gahz''ranka in progress (12 = 1)');

DELETE FROM `event_scripts` WHERE `id` = 9104 AND `command` = 71 AND `comments` = 'Mudskunk Lure - Gahz''ranka raised';
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9104, 0, 3, 71, 0, 0, 0, 0, 2530122, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Mudskunk Lure - Gahz''ranka raised');

UPDATE `gameobject_template` SET `data3` = 309501 WHERE `entry` = 180358;
UPDATE `gameobject_template` SET `data3` = 309501 WHERE `entry` = 987654;
UPDATE `gameobject_template` SET `data3` = 309502 WHERE `entry` = 180364;
UPDATE `gameobject_template` SET `data3` = 309502 WHERE `entry` = 987655;
UPDATE `gameobject_template` SET `data3` = 309503 WHERE `entry` = 180365;
UPDATE `gameobject_template` SET `data3` = 309503 WHERE `entry` = 987656;
UPDATE `gameobject_template` SET `data3` = 309504 WHERE `entry` = 180393;
UPDATE `gameobject_template` SET `data3` = 309504 WHERE `entry` = 987657;
UPDATE `creature_ai_events` SET `condition_id` = 309662 WHERE `id` = 1511202;
-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 3;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 4;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 5;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 6;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 7;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 8;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 9;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 11;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 12;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 13;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 14;
DELETE FROM `instance_data_slot` WHERE `map` = 309 AND `slot` = 15;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(309, 1, 3, 'Arlokk (1 in progress, 2 failed, 3 done)'),
(309, 2, 3, 'Jeklik (1 in progress, 2 failed, 3 done)'),
(309, 3, 3, 'Venoxis (1 in progress, 2 failed, 3 done)'),
(309, 4, 3, 'Mar''li (1 in progress, 2 failed, 3 done)'),
(309, 5, 11, 'Ohgan (1 in progress, 4 the Speaker dead, also in progress, 2 failed, 3 done)'),
(309, 6, 3, 'Thekal (1 in progress, 2 failed, 3 done)'),
(309, 7, 3, 'Zath (1 in progress, 2 failed, 3 done)'),
(309, 8, 3, 'Lor''Khan (1 in progress, 2 failed, 3 done)'),
(309, 9, 3, 'Hakkar (1 in progress, 2 failed, 3 done)'),
(309, 11, 3, 'Jin''do (1 in progress, 2 failed, 3 done)'),
(309, 12, 3, 'Gahz''ranka (1 in progress, 2 failed, 3 done)'),
(309, 13, 4, 'Arlokk''s panthers (1 once summoned) (plain data, not stored)'),
(309, 14, 4, 'Bloodlord Mandokir''s Watch (1 the player moved or acted) (plain data, not stored)'),
(309, 15, 4, 'Jin''do''s Brain Wash (1 a player is brainwashed) (plain data, not stored)');

