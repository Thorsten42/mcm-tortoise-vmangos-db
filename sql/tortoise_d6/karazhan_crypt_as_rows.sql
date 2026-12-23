-- Karazhan Crypt (map 800), its instance, runes, the Crypt Watcher and the remains: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/karazhan_crypt.py from d6_world; karazhan_crypt_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-karazhan-crypt is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-karazhan-crypt`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Map 800 keeps instance_karazhan_crypt (AM1): loaded, the C++ instance runs beside these rows; unloaded, the
-- name finds no script and the map gets the generic store, which keeps nothing, as the C++ saved nothing. The
-- bosses' rules run only without the C++ instance (43001). The trigger objects' AIs are carrier creatures
-- 800001/800002, inert with the module loaded. The six runes' autoclose (data2) is 3 h under the rows, the restore
-- puts the 3 s back; a rune used in combat, and a keyless (lockpicked) use of the Karazhan Crypt Gate, are
-- refused before the use, as the C++ refuses them (gate rows). The 96 Skeletal Remains spawns respawn in 1800 s,
-- the C++'s time.
-- Every creature of the map pulls the zone as it enters combat (KC2 item 1): rules entry*100+90 under
-- AND(43001, map 800) on:
--   91912 Possessed Axe
--   91913 Forlorn Shrieker
--   91916 Archlich Enkhraz
--   91917 Corpsemuncher
--   91918 Shadowblade Spectre
--   91919 Commander Andreon
--   91920 Marrowspike
--   91923 Unseen Stalker
--   91924 Skeletal Remains
--   91925 Risen Crypt Guard
--   91926 Rotten Zombie
--   91927 Midnight
--   91928 Alarus
--   91929 Hivaxxis
--   91930 Tomb Creeper
--   91932 Drowned Sinner
--   92935 Guard Captain Gort
-- Left out, not reached by these rows:
--   14881 Spider (its own C++, generic_spell_ai)
--   91910 Ravenous Strigoi (its own C++, generic_spell_ai)
--   91911 Forgotten Soul (its own C++, generic_spell_ai)
--   91915 Cursed Blades (its own C++, generic_spell_ai)
--   91922 Crypt Fearfeaster (its own C++, generic_spell_ai)
--   91931 Crypt Watcher (a trigger: faction 35, never in combat)
-- The deaths of Marrowspike and Alarus save their door open in slots 0 / 1 (KC2 item 6); after a load the door
-- is created open (gameobject_spawn_state under 43001).

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91912;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91913;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91916;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91917;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91918;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91919;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91920;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91921;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91923;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91924;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91925;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91926;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91927;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91928;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91929;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91930;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91931;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 91932;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 92935;

DELETE FROM `conditions` WHERE `condition_entry` IN (800002, 800004, 800005, 800006, 800007, 800008, 800011, 800012, 800013, 800014, 800015, 800016, 800020, 800021, 800022, 800023, 800024, 800030, 800031, 800032, 800034, 800035, 800036, 800037, 800038);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(800002, -1, 230000, 999, 0, 0, 0),
(800004, -1, 230000, 509001, 0, 0, 0),
(800011, 50, 4013143, 800010, 0, 0, 0),
(800012, 50, 4013144, 800010, 0, 0, 0),
(800013, 50, 4013145, 800010, 0, 0, 0),
(800014, 50, 4013147, 800010, 0, 0, 0),
(800015, 50, 4013148, 800010, 0, 0, 0),
(800016, 50, 4013149, 800010, 0, 0, 0),
(800020, -1, 800011, 800012, 800013, 0, 0),
(800021, -1, 800014, 800015, 800016, 0, 0),
(800022, 21, 177304, 20, 0, 0, 3),
(800023, 20, 91928, 100, 0, 0, 3),
(800024, -1, 800022, 800020, 800021, 800023, 0),
(800030, 21, 177311, 30, 0, 0, 2),
(800031, 21, 177301, 30, 0, 0, 2),
(800007, 33, 800, 0, 0, 0, 0),
(800008, -1, 43001, 800007, 0, 0, 0),
(800005, 2, 51356, 1, 0, 0, 2),
(800006, 2, 51356, 1, 0, 0, 3),
(800032, 21, 177311, 10, 0, 0, 3),
(800034, -1, 1000, 800033, 0, 0, 0),
(800035, 21, 177301, 10, 0, 0, 3),
(800036, 38, 19, 2, 0, 0, 0),
(800037, -1, 1000, 800036, 0, 0, 0),
(800038, 20, 91922, 20, 0, 0, 2);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(800033, 38, 14, 2, 0, 0, 0),
(230121, 62, 0, 0, 0, 0, 3);

DELETE FROM `broadcast_text` WHERE `entry` IN (800101, 800102, 800103, 800104);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(800101, 'Those runes hold the remains of heroes of many good deeds, much better than you adventurer types will ever be.', 'Those runes hold the remains of heroes of many good deeds, much better than you adventurer types will ever be.', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(800102, 'Do my words fall on deaf ears? Or are you just doing this out of spite?', 'Do my words fall on deaf ears? Or are you just doing this out of spite?', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(800103, 'Is this why you''ve come here, to defile sacred graves in search of precious baubles?', 'Is this why you''ve come here, to defile sacred graves in search of precious baubles?', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(800104, 'It seems words alone aren''t enough to deter you. Find me, and meet your untimely end!', 'It seems words alone aren''t enough to deter you. Find me, and meet your untimely end!', 1, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (8000101, 8000201, 9191290, 9191390, 9191690, 9191790, 9191890, 9191990, 9192001, 9192090, 9192101, 9192102, 9192103, 9192390, 9192401, 9192402, 9192403, 9192490, 9192590, 9192690, 9192790, 9192801, 9192890, 9192990, 9193090, 9193101, 9193290, 9293501, 9293502, 9293590);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(9192001, 91920, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 9192001, 0, 0, 'Marrowspike - dead: the Tomb of the Unrepentant open for 3 h, his emote, the door-creak sound'),
(9192801, 91928, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 9192801, 0, 0, 'Alarus - dead: Pauper''s Walk open for 3 h, his line, the door-creak sound'),
(9293501, 92935, 43001, 4, 0, 100, 0, 0, 0, 0, 0, 9293501, 0, 0, 'Guard Captain Gort - aggro: "You have come farther than most..."'),
(9293502, 92935, 43001, 6, 0, 100, 0, 0, 0, 0, 0, 9293502, 0, 0, 'Guard Captain Gort - dead: "His grips holds me no longer...", the door-creak sound'),
(9193101, 91931, 800024, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 9193101, 0, 0, 'Crypt Watcher - the six runes open: Alarus'),
(9192401, 91924, 0, 11, 0, 100, 1, 0, 0, 0, 0, 9192401, 0, 0, 'Skeletal Remains - spawned: lying dead'),
(9192402, 91924, 0, 7, 0, 100, 0, 0, 0, 0, 0, 9192402, 0, 0, 'Skeletal Remains - evading: lying dead again'),
(9192403, 91924, 800030, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 9192403, 0, 0, 'Skeletal Remains - its trigger''s sign near: up'),
(9192101, 91921, 0, 11, 0, 100, 1, 0, 0, 0, 0, 9192101, 0, 0, 'Tomb Bat - spawned: lying dead'),
(9192102, 91921, 0, 7, 0, 100, 0, 0, 0, 0, 0, 9192102, 0, 0, 'Tomb Bat - evading: lying dead again'),
(9192103, 91921, 800031, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 9192103, 0, 0, 'Tomb Bat - its trigger''s sign near: up'),
(9191290, 91912, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9191290, 0, 0, 'Karazhan Crypt - Possessed Axe - pull the zone on aggro'),
(9191390, 91913, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9191390, 0, 0, 'Karazhan Crypt - Forlorn Shrieker - pull the zone on aggro'),
(9191690, 91916, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9191690, 0, 0, 'Karazhan Crypt - Archlich Enkhraz - pull the zone on aggro'),
(9191790, 91917, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9191790, 0, 0, 'Karazhan Crypt - Corpsemuncher - pull the zone on aggro'),
(9191890, 91918, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9191890, 0, 0, 'Karazhan Crypt - Shadowblade Spectre - pull the zone on aggro'),
(9191990, 91919, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9191990, 0, 0, 'Karazhan Crypt - Commander Andreon - pull the zone on aggro'),
(9192090, 91920, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192090, 0, 0, 'Karazhan Crypt - Marrowspike - pull the zone on aggro'),
(9192390, 91923, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192390, 0, 0, 'Karazhan Crypt - Unseen Stalker - pull the zone on aggro'),
(9192490, 91924, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192490, 0, 0, 'Karazhan Crypt - Skeletal Remains - pull the zone on aggro'),
(9192590, 91925, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192590, 0, 0, 'Karazhan Crypt - Risen Crypt Guard - pull the zone on aggro'),
(9192690, 91926, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192690, 0, 0, 'Karazhan Crypt - Rotten Zombie - pull the zone on aggro'),
(9192790, 91927, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192790, 0, 0, 'Karazhan Crypt - Midnight - pull the zone on aggro'),
(9192890, 91928, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192890, 0, 0, 'Karazhan Crypt - Alarus - pull the zone on aggro'),
(9192990, 91929, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9192990, 0, 0, 'Karazhan Crypt - Hivaxxis - pull the zone on aggro'),
(9193090, 91930, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9193090, 0, 0, 'Karazhan Crypt - Tomb Creeper - pull the zone on aggro'),
(9193290, 91932, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9193290, 0, 0, 'Karazhan Crypt - Drowned Sinner - pull the zone on aggro'),
(9293590, 92935, 800008, 4, 0, 100, 0, 0, 0, 0, 0, 9293590, 0, 0, 'Karazhan Crypt - Guard Captain Gort - pull the zone on aggro'),
(8000101, 800001, 800032, 1, 0, 100, 1, 1000, 1000, 2500, 2500, 8000101, 0, 0, 'Remains Trigger carrier - no sign near: each player in range'),
(8000201, 800002, 800035, 1, 0, 100, 1, 1000, 1000, 2500, 2500, 8000201, 0, 0, 'Tomb Bats Waiting carrier - no sign near: each player in range');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (8000101, 8000201, 9191290, 9191390, 9191690, 9191790, 9191890, 9191990, 9192001, 9192090, 9192101, 9192102, 9192103, 9192390, 9192401, 9192402, 9192403, 9192490, 9192590, 9192690, 9192790, 9192801, 9192890, 9192990, 9193090, 9193101, 9193290, 9293501, 9293502, 9293590);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(9192001, 0, 0, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marrowspike - the Tomb of the Unrepentant saved open (slot 0 = 3)'),
(9192001, 0, 1, 11, 4013011, 10800, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marrowspike - the Tomb of the Unrepentant (3 h), unless open'),
(9192001, 0, 2, 0, 2, 0, 0, 0, 0, 0, 0, 0, 66108, 0, 0, 0, 0, 0, 0, 0, 0, 'Marrowspike - "A loud creaking echoes across the crypt..."'),
(9192001, 0, 3, 16, 6762, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Marrowspike - the door-creak sound (6762, as music)'),
(9192801, 0, 0, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarus - Pauper''s Walk saved open (slot 1 = 3)'),
(9192801, 0, 1, 11, 4013110, 10800, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarus - Pauper''s Walk (3 h), unless open'),
(9192801, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66106, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarus - "Another... corpse... to the pile."'),
(9192801, 0, 3, 16, 6762, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarus - the door-creak sound (6762, as music)'),
(9293501, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66105, 0, 0, 0, 0, 0, 0, 0, 0, 'Guard Captain Gort - "You have come farther than most..."'),
(9293502, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66107, 0, 0, 0, 0, 0, 0, 0, 0, 'Guard Captain Gort - "His grips holds me no longer..."'),
(9293502, 0, 1, 16, 6762, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Guard Captain Gort - the door-creak sound (6762, as music)'),
(9193101, 0, 0, 10, 91928, 0, 0, 0, 0, 0, 0, 0, 262144, 8000001, -1, 7, 0, 0, 0, 0, 0, 'Crypt Watcher - Alarus at the watcher'),
(9193101, 0, 1, 76, 177304, 3600, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Crypt Watcher - the sign of Alarus summoned (1 h)'),
(9192401, 0, 0, 4, 143, 36, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - lying dead'),
(9192401, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - not selectable'),
(9192401, 0, 2, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - down'),
(9192402, 0, 0, 4, 143, 36, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - lying dead'),
(9192402, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - not selectable'),
(9192402, 0, 2, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - down'),
(9192403, 0, 0, 4, 143, 36, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - alive'),
(9192403, 0, 1, 4, 46, 33554432, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - selectable'),
(9192403, 0, 2, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Skeletal Remains - up'),
(9192101, 0, 0, 4, 143, 36, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - lying dead'),
(9192101, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - not selectable'),
(9192101, 0, 2, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - down'),
(9192102, 0, 0, 4, 143, 36, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - lying dead'),
(9192102, 0, 1, 4, 46, 33554432, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - not selectable'),
(9192102, 0, 2, 28, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - down'),
(9192103, 0, 0, 4, 143, 36, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - alive'),
(9192103, 0, 1, 4, 46, 33554432, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - selectable'),
(9192103, 0, 2, 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bat - up'),
(9191290, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Possessed Axe - pull the zone'),
(9191390, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Forlorn Shrieker - pull the zone'),
(9191690, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Archlich Enkhraz - pull the zone'),
(9191790, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Corpsemuncher - pull the zone'),
(9191890, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Shadowblade Spectre - pull the zone'),
(9191990, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Commander Andreon - pull the zone'),
(9192090, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Marrowspike - pull the zone'),
(9192390, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Unseen Stalker - pull the zone'),
(9192490, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Skeletal Remains - pull the zone'),
(9192590, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Risen Crypt Guard - pull the zone'),
(9192690, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Rotten Zombie - pull the zone'),
(9192790, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Midnight - pull the zone'),
(9192890, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Alarus - pull the zone'),
(9192990, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Hivaxxis - pull the zone'),
(9193090, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Tomb Creeper - pull the zone'),
(9193290, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Drowned Sinner - pull the zone'),
(9293590, 0, 0, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Karazhan Crypt - Guard Captain Gort - pull the zone'),
(8000101, 0, 0, 32, 230000, 0, 1, 0, 177310, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Remains Trigger carrier - nothing while the trigger''s C++ runs'),
(8000101, 0, 1, 68, 8000002, 3, 0, 15, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Remains Trigger carrier - each player within 15 yd'),
(8000201, 0, 0, 32, 230000, 0, 1, 0, 177300, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bats Waiting carrier - nothing while the trigger''s C++ runs'),
(8000201, 0, 1, 68, 8000003, 3, 0, 20, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bats Waiting carrier - each player within 20 yd');

DELETE FROM `generic_scripts` WHERE `id` IN (8000001, 8000002, 8000003);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(8000001, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 800104, 0, 0, 0, 0, 0, 0, 0, 0, 'Alarus - "It seems words alone aren''t enough to deter you..."'),
(8000002, 0, 0, 32, 800034, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Remains Trigger - not unless the player is alive within 15 yd (3D)'),
(8000002, 0, 1, 76, 177311, 1800, 4, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Remains Trigger - Remains Active (30 min)'),
(8000002, 0, 2, 16, 335, 9, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Remains Trigger - music 335 to the player'),
(8000003, 0, 0, 32, 800037, 0, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bats Waiting - not unless the player is alive within 20 yd (3D)'),
(8000003, 0, 1, 76, 177301, 1800, 4, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bats Waiting - Tomb Bats Active (30 min)'),
(8000003, 0, 2, 16, 1171, 9, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bats Waiting - music 1171 to the player'),
(8000003, 7, 3, 32, 800038, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tomb Bats Waiting - no Fearfeaster if one is within 20 yd of the player'),
(8000003, 7, 4, 10, 91922, 150000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 2, -11063.4, -1795.69, 56.65, 3.1, 0, 'Tomb Bats Waiting - a Crypt Fearfeaster (150 s)');

DELETE FROM `gameobject_scripts` WHERE `id` IN (4013143, 4013144, 4013145, 4013147, 4013148, 4013149);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(4013143, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 800002, 'Necrotic Rune 177302 - the user kneels'),
(4013143, 0, 2, 32, 800002, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Necrotic Rune 177302 - no words unless used out of combat with the C++ gone'),
(4013143, 0, 3, 0, 1, 0, 0, 0, 91931, 300, 8, 2, 800101, 0, 0, 0, 0, 0, 0, 0, 0, 'Crypt Watcher - "Those runes hold the remains of heroes o..."'),
(4013144, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 800002, 'Necrotic Rune 177305 - the user kneels'),
(4013145, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 800002, 'Necrotic Rune 177306 - the user kneels'),
(4013145, 0, 2, 32, 800002, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Necrotic Rune 177306 - no words unless used out of combat with the C++ gone'),
(4013145, 0, 3, 0, 1, 0, 0, 0, 91931, 300, 8, 2, 800102, 0, 0, 0, 0, 0, 0, 0, 0, 'Crypt Watcher - "Do my words fall on deaf ears? Or are yo..."'),
(4013147, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 800002, 'Necrotic Rune 177307 - the user kneels'),
(4013148, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 800002, 'Necrotic Rune 177308 - the user kneels'),
(4013148, 0, 2, 32, 800002, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Necrotic Rune 177308 - no words unless used out of combat with the C++ gone'),
(4013148, 0, 3, 0, 1, 0, 0, 0, 91931, 300, 8, 2, 800103, 0, 0, 0, 0, 0, 0, 0, 0, 'Crypt Watcher - "Is this why you''ve come here, to defile ..."'),
(4013149, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 800002, 'Necrotic Rune 177309 - the user kneels');

DELETE FROM `creature_template` WHERE `entry` = 800001;
INSERT INTO `creature_template`
(`entry`, `name`, `display_id1`, `level_min`, `level_max`, `health_min`, `health_max`, `faction`, `speed_walk`, `speed_run`, `scale`, `unit_class`, `unit_flags`, `type`, `inhabit_type`, `regeneration`, `flags_extra`, `ai_name`, `script_name`, `subname`)
VALUES
(800001, 'Remains Trigger (rows)', 11686, 60, 60, 4532, 4532, 35, 1, 1.14286, 1, 1, 33555200, 10, 1, 3, 133250, 'EventAI', '', 'trt B239');

DELETE FROM `creature_template` WHERE `entry` = 800002;
INSERT INTO `creature_template`
(`entry`, `name`, `display_id1`, `level_min`, `level_max`, `health_min`, `health_max`, `faction`, `speed_walk`, `speed_run`, `scale`, `unit_class`, `unit_flags`, `type`, `inhabit_type`, `regeneration`, `flags_extra`, `ai_name`, `script_name`, `subname`)
VALUES
(800002, 'Tomb Bats Waiting (rows)', 11686, 60, 60, 4532, 4532, 35, 1, 1.14286, 1, 1, 33555200, 10, 1, 3, 133250, 'EventAI', '', 'trt B239');

DELETE FROM `creature` WHERE `guid` = 8000100;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000100, 800002, 0, 0, 0, 800, -11104.3, -1797.51, 52.5842, 6.17665, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000101;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000101, 800001, 0, 0, 0, 800, -11117.2, -1773.85, -28.5127, 1.60446, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000102;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000102, 800001, 0, 0, 0, 800, -11137.2, -1805.43, -28.505, 4.81281, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000103;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000103, 800001, 0, 0, 0, 800, -11135.7, -1784.84, -29.7371, 0.834766, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000104;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000104, 800001, 0, 0, 0, 800, -11247.3, -1617.5, 3.77166, 2.43777, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000105;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000105, 800001, 0, 0, 0, 800, -11246, -1641.76, 3.9007, 4.76256, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000106;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000106, 800001, 0, 0, 0, 800, -11244.5, -1684.07, 3.80132, 4.739, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000107;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000107, 800001, 0, 0, 0, 800, -11211.9, -1687.18, 3.7323, 0.0344577, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000108;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000108, 800001, 0, 0, 0, 800, -11165.6, -1686.41, 3.8016, 0.0148227, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000109;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000109, 800001, 0, 0, 0, 800, -11112.5, -1685.62, 3.7344, 0.0148227, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000110;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000110, 800001, 0, 0, 0, 800, -11100.1, -1644.1, 3.79543, 1.76626, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000111;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000111, 800001, 0, 0, 0, 800, -11141.6, -1615.71, 3.63976, 3.1682, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000112;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000112, 800001, 0, 0, 0, 800, -11204.6, -1616.39, 3.79284, 3.12893, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000113;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000113, 800001, 0, 0, 0, 800, -11173.6, -1651.99, 1.35864, 5.54403, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000114;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000114, 800001, 0, 0, 0, 800, -11238.9, -1798.41, 4.34115, 3.16033, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000115;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000115, 800001, 0, 0, 0, 800, -11098.8, -1741.09, 13.5472, 5.93279, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000116;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000116, 800001, 0, 0, 0, 800, -11022.9, -1718.48, 26.8706, 5.28484, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000117;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000117, 800001, 0, 0, 0, 800, -11029.6, -1742.18, 30.7324, 3.31743, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000118;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000118, 800001, 0, 0, 0, 800, -11064.6, -1737.08, 34.02, 2.63806, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000119;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000119, 800001, 0, 0, 0, 800, -11098, -1722.7, 36.835, 3.0661, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000120;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000120, 800001, 0, 0, 0, 800, -11092.4, -1694.71, 30.8734, 0.91411, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000121;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000121, 800001, 0, 0, 0, 800, -11045.3, -1685.01, 27.2894, 4.7272, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000122;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000122, 800001, 0, 0, 0, 800, -11021.9, -1730.26, 29.1877, 4.60546, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000123;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000123, 800001, 0, 0, 0, 800, -11032.5, -1539.86, 31.2427, 1.46386, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000124;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000124, 800001, 0, 0, 0, 800, -11042.5, -1567.94, 26.7291, 3.0268, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000125;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000125, 800001, 0, 0, 0, 800, -11087.1, -1568.37, 29.0908, 3.10534, 300, 300, 0, 100, 100, 0, 0);

DELETE FROM `creature` WHERE `guid` = 8000126;
INSERT INTO `creature`
(`guid`, `id`, `id2`, `id3`, `id4`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `health_percent`, `mana_percent`, `movement_type`, `spawn_flags`)
VALUES
(8000126, 800001, 0, 0, 0, 800, -11070.7, -1486.95, 30.4286, 0.281824, 300, 300, 0, 100, 100, 0, 0);

-- A step once added to a script the migration does not own, found by id, command, comments: gone, the gate row
-- refuses the keyless use.
DELETE FROM `gameobject_scripts` WHERE `id` = 14032 AND `command` = 87 AND `comments` = 'Karazhan Crypt Gate - shut again: no Karazhan Crypt Key (a lockpick; the C++ refuses, KC1 D3)';

UPDATE `gameobject_template` SET `data2` = 707788800 WHERE `entry` = 177302;
UPDATE `gameobject_template` SET `data2` = 707788800 WHERE `entry` = 177305;
UPDATE `gameobject_template` SET `data2` = 707788800 WHERE `entry` = 177306;
UPDATE `gameobject_template` SET `data2` = 707788800 WHERE `entry` = 177307;
UPDATE `gameobject_template` SET `data2` = 707788800 WHERE `entry` = 177308;
UPDATE `gameobject_template` SET `data2` = 707788800 WHERE `entry` = 177309;
UPDATE `creature` SET `spawntimesecsmin` = 1800, `spawntimesecsmax` = 1800 WHERE `id` = 91924 AND `map` = 800;
UPDATE `gameobject_scripts` SET `condition_id` = 800005 WHERE `id` = 14032 AND `command` = 1;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 4013011 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 4013110 AND `ord` = 0;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(4013011, 0, 10070024, 0, 0, 0, 0, 0, 'the Tomb of the Unrepentant: open as it is created once Marrowspike is dead'),
(4013110, 0, 10070025, 0, 0, 0, 0, 0, 'Pauper''s Walk: open as it is created once Alarus is dead');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 800 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 800 AND `slot` = 1;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(800, 0, 0, 'Marrowspike dead: the Tomb of the Unrepentant open (3)'),
(800, 1, 0, 'Alarus dead: Pauper''s Walk open (3)');


-- 800040-800042: the conditions of the gate rows of the Karazhan Crypt Gate and the Necrotic Runes, of the object
-- (source) and its user (target).
DELETE FROM `conditions` WHERE `condition_entry` IN (800040, 800041, 800042);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(800040, 2, 51356, 1, 0, 0, 1),
(800041, -1, 230121, 800040, 85, 0, 1),
(800042, -1, 230121, 119, 85, 0, 1);

-- The Karazhan Crypt Gate and the Necrotic Runes refuse what their C++ refuses, before the use: the gate without the
-- Karazhan Crypt Key, a rune in combat (flag 0x4, script 0: a gate row). With the C++ loaded the rows pass and the C++
-- answers the use.
DELETE FROM `gameobject_use_generic_script` WHERE `entry` IN (177203, 177302, 177305, 177306, 177307, 177308, 177309) AND `script_id` = 0;
INSERT INTO `gameobject_use_generic_script`
(`entry`, `script_id`, `condition_id`, `flags`, `comment`)
VALUES
(177203, 0, 800041, 4, 'Karazhan Crypt Gate - refused without the Karazhan Crypt Key while its C++ is gone: nothing runs, the gate stays shut (karazhan_crypt_triggers.cpp:20, :26)'),
(177302, 0, 800042, 4, 'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177305, 0, 800042, 4, 'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177306, 0, 800042, 4, 'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177307, 0, 800042, 4, 'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177308, 0, 800042, 4, 'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)'),
(177309, 0, 800042, 4, 'Necrotic Rune - refused in combat while its C++ is gone: nothing runs, the rune stays shut (instance_karazhan_crypt.cpp:190, :209)');
