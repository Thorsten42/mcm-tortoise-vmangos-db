-- Hillsbrad Foothills (map 0): the two quest end events of mod-zone-hillsbrad-foothills as rows -- the Dusty Rug (quest 524)
-- and Helcular's Grave (quest 553). From fork/1181dev 2b428be83.
--
-- No gate. The module is the switch, read once as the world starts (mod_zone_hillsbrad_foothills_loader.cpp:15,
-- mod-zone-hillsbrad-foothills.Enable). Loaded, its two hooks handle the reward of every quest the two objects end and return true
-- (hillsbrad_foothills.cpp:51 and :160), and the core starts a quest's complete script only when no hook handled the reward
-- (Player.cpp:15320-15321), so these rows are never read. Not loaded, the names find no script and the complete scripts run.
-- Nothing here touches script_name.
--
-- The C++ (hillsbrad_foothills.cpp:41-161): quest 524 at the rug shows the hidden keg 30031 for 120 s, 2 s later every living
-- Captured Farmer 2284 within 30 yd walks to the keg, 4.5 s later the first of them kneels, 2 s later the smoke 1730 rises 1 yd
-- over the keg for 120 s, he stands and all of them die by their own hand. The rug is busy for 28.5 s. Quest 553 at the grave
-- summons Helcular's Remains 2433 by the grave, none while the one it summoned still exists.
-- As rows, the source is the object the quest is turned in at, the target the player:
--   quest end script 524: over while the farmer 15891 is dead (condition 121), the keg 30031 shown for 120 s (already shown: the
--   step fails and ends the script, the lock), then map timers in ms, the rug their source and target: 2001 ms on (generic
--   script 1728001) the three farmers 15891, 15892, 15893 walk to the keg, 4501 ms later (1728002) 15891 kneels, 2001 ms
--   later (1728003) the smoke, 15891 stands, the three die.
--   quest end script 553: 2433 summoned, unless a living 2433 stands within 200 yd, despawned only when its corpse goes.
-- Known differences from the C++ are in the README.
--
-- Ids: quest end scripts 524 and 553, the quests' own numbers, free in the line. Condition 121 is the base data's.
-- Load: run into the world database, then restart the world server (the quests and the script tables are read at start).
-- Each script id is deleted before it is inserted, so it is safe to run twice. hillsbrad_foothills_restore.sql puts back what it
-- changes.

UPDATE `quest_template` SET `CompleteScript` = 524 WHERE `entry` = 524 AND `CompleteScript` IN (0, 524);
UPDATE `quest_template` SET `CompleteScript` = 553 WHERE `entry` = 553 AND `CompleteScript` IN (0, 553);

DELETE FROM `quest_end_scripts` WHERE `id` IN (524, 553);
INSERT INTO `quest_end_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(524, 0, 0, 31, 0, 0, 0, 0, 15891, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 121, 'Dusty Rug - ends here while the farmer 15891 is dead (condition 121), the farmers of an earlier event wait for their respawn'),
(524, 0, 1, 9, 30031, 120, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dusty Rug - the Tainted Keg 30031 shown for 120 s (hillsbrad_foothills.cpp:145-149), already shown the step fails and ends the script'),
(524, 0, 2, 113, 1728001, 2001, 2001, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dusty Rug - the walk 2 s on, a map timer in ms, the rug its own target (hillsbrad_foothills.cpp:144, :76)'),
(553, 0, 0, 10, 2433, 0, 1, 200, 0, 0, 0, 0, 4, 0, -1, 7, -741.982, -621.186, 18.3853, 2.05043, 0, 'Helcular Grave - Helcular Remains 2433 rise, none while a living one stands within 200 yd (hillsbrad_foothills.cpp:41-52)');

-- 1728001-1728003: the Dusty Rug's event of quest 524 after the turn-in, chained by map timers in ms (2001, 4501 and
-- 2001 ms), the rug the source and the target of each.
DELETE FROM `generic_scripts` WHERE `id` IN (1728001, 1728002, 1728003);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(1728001, 0, 0, 3, 0, 0, 1, 3, 15891, 0, 9, 18, 1, 0, 0, 0, 0.4048, -943.9886, 61.9384, 0, 0, 'Captured Farmer 15891 - walks to the keg, its contact point on his side (hillsbrad_foothills.cpp:81-99)'),
(1728001, 0, 1, 3, 0, 0, 1, 3, 15892, 0, 9, 18, 1, 0, 0, 0, -0.7551, -942.8755, 61.9384, 0, 0, 'Captured Farmer 15892 - walks to the keg, its contact point on his side (hillsbrad_foothills.cpp:81-99)'),
(1728001, 0, 2, 3, 0, 0, 1, 3, 15893, 0, 9, 18, 1, 0, 0, 0, 0.0834, -941.6525, 61.9384, 0, 0, 'Captured Farmer 15893 - walks to the keg, its contact point on his side (hillsbrad_foothills.cpp:81-99)'),
(1728001, 0, 3, 113, 1728002, 4501, 4501, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dusty Rug - the kneel 4.5 s on, a map timer in ms (hillsbrad_foothills.cpp:97)'),
(1728002, 0, 0, 28, 8, 0, 0, 0, 15891, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Farmer 15891 - kneels at the keg (hillsbrad_foothills.cpp:100-105)'),
(1728002, 0, 1, 113, 1728003, 2001, 2001, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Dusty Rug - the smoke and the deaths 2 s on, a map timer in ms (hillsbrad_foothills.cpp:103)'),
(1728003, 0, 0, 76, 1730, 120, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.437117, -942.794, 62.9384, 6.283185, 0, 'Dusty Rug - the Tainted Keg Smoke 1730 at the keg 1 yd up, 120 s (hillsbrad_foothills.cpp:107-112)'),
(1728003, 0, 1, 28, 0, 0, 0, 0, 15891, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Farmer 15891 - stands (hillsbrad_foothills.cpp:113-114)'),
(1728003, 0, 2, 48, 100, 1, 0, 0, 15891, 0, 9, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Farmer 15891 - dies by his own hand, all of his health (hillsbrad_foothills.cpp:115-122)'),
(1728003, 0, 3, 48, 100, 1, 0, 0, 15892, 0, 9, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Farmer 15892 - dies by his own hand, all of his health (hillsbrad_foothills.cpp:115-122)'),
(1728003, 0, 4, 48, 100, 1, 0, 0, 15893, 0, 9, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Captured Farmer 15893 - dies by his own hand, all of his health (hillsbrad_foothills.cpp:115-122)');
