-- Uldaman (map 70), Ironaya, the Jadespine Basilisk, Annora and the Lore Keeper: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/uldaman.py from d6_world; uldaman_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-uldaman is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-uldaman`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Ironaya wakes 27 s after the keystone and goes for the one who used it, in one tick, as the C++.
-- Ironaya's first Arcing Smash comes 3 s in: the C++ never set its first timer.
-- The Lore Keeper's greeting now lists his quests too; the C++ sent the menu without them.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 2748;
UPDATE `creature_template` SET `ai_name` = 'EventAI', `spell_list_id` = 0 WHERE `entry` = 4863;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7076;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7077;
UPDATE `creature_template` SET `gossip_menu_id` = 717200 WHERE `entry` = 7172;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7228;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 7309;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 10120;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 11073;

DELETE FROM `conditions` WHERE `condition_entry` IN (70048, 70049, 70050, 70051, 10070046);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(10070046, -1, 43001, 116, 309321, 0, 0),
(70048, 66, 10434, 27231, 38, 0, 1),
(70049, 66, 10434, 27231, 38, 0, 3),
(70050, -2, 70049, 70048, 0, 0, 0),
(70051, 56, 1, 20, 0, 0, 3);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(70003, 20, 7078, 30, 0, 0, 3),
(70005, 9, 2278, 1, 0, 0, 0),
(70017, 34, 1, 1, 0, 0, 1),
(10070020, -1, 43001, 349002, 0, 0, 0),
(10070021, -1, 43001, 70017, 349003, 0, 0),
(10070022, -1, 43001, 349003, 0, 0, 0),
(10070023, -1, 43001, 309311, 230090, 0, 0),
(10070025, -1, 43001, 532001, 0, 0, 0),
(70026, -1, 43001, 3704, 0, 0, 0),
(70028, 31, 35, 33, 0, 0, 2),
(70030, 31, 35, 33, 0, 0, 1),
(70031, -1, 1000, 70030, 0, 0, 0),
(10070032, -1, 10070021, 116, 70028, 0, 0),
(10070033, -1, 10070022, 116, 70028, 0, 0),
(10070034, -1, 10070023, 116, 70028, 0, 0),
(10070035, -1, 309310, 116, 70028, 0, 0),
(70036, 56, 1, 80, 0, 0, 3),
(70037, 20, 4857, 60, 0, 1, 3),
(10070038, -1, 10070022, 70037, 0, 0, 0),
(70039, 54, 104, 272, -52, 35, 2),
(10070040, -1, 230090, 70039, 0, 0, 0),
(70041, 54, 104, 272, -52, 38, 3),
(70042, 54, 104, 272, -52, 38, 1),
(70043, 41, 49, 2, 0, 0, 0),
(70044, 0, 0, 0, 0, 0, 1),
(309321, 44, 0, 0, 0, 0, 0),
(10189024, -1, 43001, 309310, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (274801, 274802, 274803, 274804, 274805, 274806, 274807, 274808, 274809, 274810, 274811, 485703, 486301, 707605, 707606, 707704, 707705, 722801, 722802, 722803, 722804, 722805, 730904, 730905, 730906, 1012003, 1012004, 1012005, 1107301, 1107302);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(722801, 7228, 0, 4, 0, 100, 0, 0, 0, 0, 0, 722801, 0, 0, 'Ironaya - aggro'),
(722802, 7228, 0, 2, 0, 100, 0, 49, 0, 0, 0, 722802, 0, 0, 'Ironaya - Knock Away once, under half health'),
(722803, 7228, 0, 0, 0, 100, 9, 3000, 3000, 13000, 13000, 722803, 0, 0, 'Ironaya - Arcing Smash'),
(722804, 7228, 0, 2, 0, 100, 0, 24, 0, 0, 0, 722804, 0, 0, 'Ironaya - War Stomp once, under a quarter'),
(486301, 4863, 0, 0, 0, 100, 1, 2000, 2000, 28000, 28000, 486301, 0, 0, 'Jadespine Basilisk - Crystalline Slumber'),
(1107301, 11073, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1107301, 0, 0, 'Annora - hidden in her hiding place'),
(1107302, 11073, 70003, 1, 2, 100, 1, 1000, 1000, 1000, 1000, 1107302, 0, 0, 'Annora - no scorpid by her alive: out from her hiding place'),
(485703, 4857, 10070022, 11, 0, 100, 1, 0, 0, 0, 0, 485703, 0, 0, 'Stone Keeper - stone as it spawns, until the keepers are done'),
(722805, 7228, 349002, 11, 0, 100, 1, 0, 0, 0, 0, 722805, 0, 0, 'Ironaya - stone as she spawns, until the keystone is used'),
(274801, 2748, 230090, 11, 0, 100, 1, 0, 0, 0, 0, 274801, 0, 0, 'Archaedas - stone as he spawns, until he is dead; not started'),
(274802, 2748, 0, 8, 0, 100, 0, 10347, 127, 0, 0, 274802, 0, 0, 'Archaedas - Archaedas Awaken (10347) hit him: his yell, 4 s to attack'),
(274803, 2748, 309310, 0, 0, 100, 1, 10000, 10000, 10000, 10000, 274803, 0, 0, 'Archaedas - a wall minion awakes every 10 s'),
(274804, 2748, 309310, 2, 0, 100, 0, 65, 0, 0, 0, 274804, 0, 0, 'Archaedas - the guardians awake under two thirds'),
(274805, 2748, 309310, 2, 0, 100, 0, 32, 0, 0, 0, 274805, 0, 0, 'Archaedas - the vault warders awake under a third'),
(274806, 2748, 309310, 0, 0, 100, 1, 60000, 60000, 45000, 45000, 274806, 0, 0, 'Archaedas - Ground Tremor at 60 s, then every 45 s'),
(274807, 2748, 0, 5, 0, 100, 1, 0, 0, 0, 0, 274807, 0, 0, 'Archaedas - the kill yell'),
(274808, 2748, 309310, 0, 0, 100, 1, 500, 500, 500, 500, 274808, 0, 0, 'Archaedas - the room: him or his victim out, he evades unless the nearest hostile is inside'),
(274809, 2748, 0, 7, 0, 100, 0, 0, 0, 0, 0, 274809, 0, 0, 'Archaedas - failed (2 = 2): his door open and usable'),
(274810, 2748, 0, 21, 0, 100, 0, 0, 0, 0, 0, 274810, 0, 0, 'Archaedas - home: not started, stone, the room reset'),
(274811, 2748, 0, 6, 0, 100, 0, 0, 0, 0, 0, 274811, 0, 0, 'Archaedas - dead (2 = 3): the room cleared, the vault and his door open'),
(707605, 7076, 309310, 8, 0, 100, 1, 10252, 127, 0, 0, 707605, 0, 0, 'Earthen Guardian - awakened by spell 10252: 10254 after 1 s, in the fight at 4 s'),
(707606, 7076, 309310, 7, 0, 100, 0, 0, 0, 0, 0, 707606, 0, 0, 'Earthen Guardian - evade: Archaedas''s victim and threat taken'),
(707704, 7077, 309310, 8, 0, 100, 1, 10259, 127, 0, 0, 707704, 0, 0, 'Earthen Hallshaper - awakened by spell 10259: 10254 after 1 s, in the fight at 4 s'),
(707705, 7077, 309310, 7, 0, 100, 0, 0, 0, 0, 0, 707705, 0, 0, 'Earthen Hallshaper - evade: Archaedas''s victim and threat taken'),
(730904, 7309, 309310, 8, 0, 100, 1, 10259, 127, 0, 0, 730904, 0, 0, 'Earthen Custodian - awakened by spell 10259: 10254 after 1 s, in the fight at 4 s'),
(730905, 7309, 309310, 7, 0, 100, 0, 0, 0, 0, 0, 730905, 0, 0, 'Earthen Custodian - evade: Archaedas''s victim and threat taken'),
(730906, 7309, 309310, 0, 0, 100, 1, 4000, 10000, 10000, 10000, 730906, 0, 0, 'Earthen Custodian - Reconstruct (10260) on Archaedas under half health'),
(1012003, 10120, 309310, 8, 0, 100, 1, 10258, 127, 0, 0, 1012003, 0, 0, 'Vault Warder - Awaken Vault Warder (10258): in the fight at once'),
(1012004, 10120, 309310, 7, 0, 100, 0, 0, 0, 0, 0, 1012004, 0, 0, 'Vault Warder - evade: Archaedas''s victim and threat taken'),
(1012005, 10120, 10070040, 11, 0, 100, 1, 0, 0, 0, 0, 1012005, 0, 0, 'Vault Warder - the two by Archaedas are stone as they spawn');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (274801, 274802, 274803, 274804, 274805, 274806, 274807, 274808, 274809, 274810, 274811, 485703, 486301, 707605, 707606, 707704, 707705, 722801, 722802, 722803, 722804, 722805, 730904, 730905, 730906, 1012003, 1012004, 1012005, 1107301, 1107302);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(722801, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 3261, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - aggro yell'),
(722801, 0, 1, 49, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - SetInCombatWithZone'),
(722802, 0, 0, 15, 10101, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - Knock Away'),
(722802, 0, 1, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Ironaya - her victim''s threat gone'),
(722803, 0, 0, 15, 8374, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - Arcing Smash'),
(722804, 0, 0, 15, 11876, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - War Stomp'),
(486301, 0, 0, 15, 3636, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Jadespine Basilisk - Crystalline Slumber'),
(486301, 0, 1, 29, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -100, 0, 0, 0, 0, 'Jadespine Basilisk - the sleeper''s threat gone'),
(1107301, 0, 0, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Annora - unseen (SetVisibility(VISIBILITY_OFF), uld-rows D6)'),
(1107302, 0, 0, 103, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Annora - seen (SetVisibility(VISIBILITY_ON))'),
(1107302, 0, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -164.3657, 210.7687, -49.572, 0, 0, 'Annora - out from her hiding place'),
(1107302, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Annora - out (phase 1)'),
(485703, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper - stone (faction 35)'),
(485703, 0, 1, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper - every aura gone'),
(485703, 0, 3, 15, 10255, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper - Stoned'),
(722805, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - stone (faction 35)'),
(722805, 0, 1, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - every aura gone'),
(722805, 0, 2, 4, 46, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - spawning (not attackable)'),
(722805, 0, 3, 15, 10255, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ironaya - Stoned'),
(274801, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - stone (faction 35)'),
(274801, 0, 1, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - every aura gone'),
(274801, 0, 2, 4, 46, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - spawning (not attackable)'),
(274801, 0, 3, 15, 10255, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Stoned'),
(274801, 0, 4, 37, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - not started (2 = 0)'),
(274802, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 3400, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - "Who dares awaken Archaedas?..."'),
(274802, 0, 1, 39, 7000107, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - at the nearest player, 4 s on'),
(274803, 0, 0, 39, 7000104, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - wake one wall minion'),
(274804, 0, 0, 15, 10252, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Awaken Earthen Guardian (10252) on himself'),
(274804, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6536, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - the guardians'),
(274805, 0, 0, 18, 0, 0, 0, 0, 33504, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas - furniture Vault Warder 33504 despawns'),
(274805, 0, 1, 18, 0, 0, 0, 0, 33535, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas - furniture Vault Warder 33535 despawns'),
(274805, 0, 2, 22, 14, 0, 0, 0, 33544, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder 33544 - faction 14'),
(274805, 0, 3, 4, 46, 2, 2, 0, 33544, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder 33544 - not spawning'),
(274805, 0, 4, 15, 10254, 0, 0, 0, 33544, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder 33544 - Stone Dwarf Awaken (10254) on itself'),
(274805, 0, 6, 22, 14, 0, 0, 0, 33549, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder 33549 - faction 14'),
(274805, 0, 7, 4, 46, 2, 2, 0, 33549, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder 33549 - not spawning'),
(274805, 0, 8, 15, 10254, 0, 0, 0, 33549, 0, 9, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder 33549 - Stone Dwarf Awaken (10254) on itself'),
(274805, 0, 20, 15, 10258, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Awaken Vault Warder (10258) on himself'),
(274805, 0, 21, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6537, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - the warders'),
(274806, 0, 0, 15, 6524, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Ground Tremor'),
(274807, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6215, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - "Awaken, my children!..."'),
(274808, 0, 0, 32, 70050, 0, 1, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - he and his victim inside the room: nothing to do'),
(274808, 0, 2, 33, 0, 0, 0, 0, 20, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 70049, 'Archaedas - the nearest hostile player within 20 yd is out too: evades'),
(274808, 0, 3, 33, 0, 0, 0, 0, 0, 0, 1, 16, 0, 0, 0, 0, 0, 0, 0, 0, 70051, 'Archaedas - no hostile player within 20 yd: evades'),
(274809, 0, 0, 37, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - failed (2 = 2)'),
(274809, 0, 1, 80, 0, 0, 0, 0, 14441, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas failed - his Temple Door opens'),
(274809, 0, 2, 4, 9, 16, 2, 0, 14441, 0, 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas failed - his Temple Door usable'),
(274810, 0, 0, 37, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - not started (2 = 0)'),
(274810, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - stone (faction 35)'),
(274810, 0, 2, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - every aura gone'),
(274810, 0, 3, 4, 46, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - spawning (not attackable)'),
(274810, 0, 4, 15, 10255, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Stoned'),
(274810, 0, 5, 39, 7000108, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - the wall, guardians and warders reset'),
(274811, 0, 0, 37, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - dead (2 = 3)'),
(274811, 0, 1, 39, 7000109, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - the room cleared, the doors open'),
(707605, 0, 0, 39, 7000106, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Guardian - wakes'),
(707606, 0, 0, 26, 0, 0, 0, 0, 20, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Guardian - the nearest hostile player within 20 yd attacked'),
(707606, 0, 1, 99, 1, 0, 0, 0, 33537, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70051, 'Earthen Guardian - Archaedas''s threat list, his top attacked'),
(707704, 0, 0, 39, 7000106, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Hallshaper - wakes'),
(707705, 0, 0, 26, 0, 0, 0, 0, 20, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Hallshaper - the nearest hostile player within 20 yd attacked'),
(707705, 0, 1, 99, 1, 0, 0, 0, 33537, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70051, 'Earthen Hallshaper - Archaedas''s threat list, his top attacked'),
(730904, 0, 0, 39, 7000106, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Custodian - wakes'),
(730905, 0, 0, 26, 0, 0, 0, 0, 20, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Custodian - the nearest hostile player within 20 yd attacked'),
(730905, 0, 1, 99, 1, 0, 0, 0, 33537, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70051, 'Earthen Custodian - Archaedas''s threat list, his top attacked'),
(730906, 0, 0, 15, 10260, 0, 0, 0, 33537, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70043, 'Earthen Custodian - Reconstruct (10260) on Archaedas'),
(1012003, 0, 0, 22, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder - awake (faction 14)'),
(1012003, 0, 1, 14, 10255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder - Stoned gone'),
(1012003, 0, 2, 4, 46, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder - not spawning'),
(1012003, 0, 3, 26, 0, 0, 0, 0, 80, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder - at the nearest player within 80 yd'),
(1012004, 0, 0, 26, 0, 0, 0, 0, 20, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder - the nearest hostile player within 20 yd attacked'),
(1012004, 0, 1, 99, 1, 0, 0, 0, 33537, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70051, 'Vault Warder - Archaedas''s threat list, his top attacked'),
(1012005, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder - stone (faction 35)'),
(1012005, 0, 1, 15, 10255, 32, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Vault Warder - Stoned');

DELETE FROM `generic_scripts` WHERE `id` IN (7000101, 7000102, 7000103, 7000104, 7000105, 7000106, 7000107, 7000108, 7000109, 7000110, 7000111);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(7000101, 0, 0, 22, 14, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper - awake (faction 14)'),
(7000101, 0, 1, 14, 10255, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper - Stoned gone'),
(7000101, 0, 2, 4, 46, 2, 2, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper - not spawning'),
(7000101, 0, 3, 26, 0, 0, 0, 0, 80, 0, 24, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper - at the nearest player within 80 yd'),
(7000101, 0, 4, 39, 7000102, 0, 0, 0, 0, 0, 0, 17, 100, 0, 0, 0, 0, 0, 0, 0, 70036, 'Stone Keeper - nobody within 80 yd: the keepers fail (1 = 2)'),
(7000102, 0, 0, 71, 1, 0, 0, 0, 27554, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Stone Keeper 27554 - awake: respawned'),
(7000102, 0, 1, 71, 0, 0, 0, 0, 27554, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper 27554 - dead: back'),
(7000102, 0, 2, 4, 46, 2, 1, 0, 27554, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 738, 'Stone Keeper 27554 respawned - spawning (not attackable)'),
(7000102, 0, 3, 71, 1, 0, 0, 0, 27555, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Stone Keeper 27555 - awake: respawned'),
(7000102, 0, 4, 71, 0, 0, 0, 0, 27555, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper 27555 - dead: back'),
(7000102, 0, 5, 4, 46, 2, 1, 0, 27555, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 738, 'Stone Keeper 27555 respawned - spawning (not attackable)'),
(7000102, 0, 6, 71, 1, 0, 0, 0, 27794, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Stone Keeper 27794 - awake: respawned'),
(7000102, 0, 7, 71, 0, 0, 0, 0, 27794, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper 27794 - dead: back'),
(7000102, 0, 8, 4, 46, 2, 1, 0, 27794, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 738, 'Stone Keeper 27794 respawned - spawning (not attackable)'),
(7000102, 0, 9, 71, 1, 0, 0, 0, 28368, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Stone Keeper 28368 - awake: respawned'),
(7000102, 0, 10, 71, 0, 0, 0, 0, 28368, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keeper 28368 - dead: back'),
(7000102, 0, 11, 4, 46, 2, 1, 0, 28368, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 738, 'Stone Keeper 28368 respawned - spawning (not attackable)'),
(7000102, 0, 12, 37, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Stone Keepers - failed (1 = 2)'),
(7000111, 0, 0, 39, 7000101, 0, 0, 0, 27555, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 27555 wakes, if it is the first still stone'),
(7000111, 0, 1, 32, 116, 0, 0, 0, 27555, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 27555 was the one: no other'),
(7000111, 0, 2, 39, 7000101, 0, 0, 0, 28368, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 28368 wakes, if it is the first still stone'),
(7000111, 0, 3, 32, 116, 0, 0, 0, 28368, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 28368 was the one: no other'),
(7000111, 0, 4, 39, 7000101, 0, 0, 0, 27554, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 27554 wakes, if it is the first still stone'),
(7000111, 0, 5, 32, 116, 0, 0, 0, 27554, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 27554 was the one: no other'),
(7000111, 0, 6, 39, 7000101, 0, 0, 0, 27794, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 27794 wakes, if it is the first still stone'),
(7000111, 0, 7, 32, 116, 0, 0, 0, 27794, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070033, 'Stone Keepers - keeper 27794 was the one: no other'),
(7000103, 0, 0, 15, 10347, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Archaedas Awaken (10347) on himself'),
(7000103, 0, 1, 22, 14, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - awake (faction 14)'),
(7000103, 0, 2, 14, 10255, 0, 0, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Stoned gone'),
(7000103, 0, 3, 4, 46, 2, 2, 0, 0, 0, 0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - not spawning'),
(7000107, 4, 0, 26, 0, 0, 0, 0, 80, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309310, 'Archaedas - at the nearest player within 80 yd'),
(7000104, 0, 0, 39, 7000105, 0, 0, 0, 33543, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33543 woken, if it is the first still stone'),
(7000104, 0, 1, 32, 116, 0, 0, 0, 33543, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33543 was the one: no other'),
(7000104, 0, 2, 39, 7000105, 0, 0, 0, 33545, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33545 woken, if it is the first still stone'),
(7000104, 0, 3, 32, 116, 0, 0, 0, 33545, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33545 was the one: no other'),
(7000104, 0, 4, 39, 7000105, 0, 0, 0, 33546, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33546 woken, if it is the first still stone'),
(7000104, 0, 5, 32, 116, 0, 0, 0, 33546, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33546 was the one: no other'),
(7000104, 0, 6, 39, 7000105, 0, 0, 0, 33558, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33558 woken, if it is the first still stone'),
(7000104, 0, 7, 32, 116, 0, 0, 0, 33558, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33558 was the one: no other'),
(7000104, 0, 8, 39, 7000105, 0, 0, 0, 33559, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33559 woken, if it is the first still stone'),
(7000104, 0, 9, 32, 116, 0, 0, 0, 33559, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33559 was the one: no other'),
(7000104, 0, 10, 39, 7000105, 0, 0, 0, 33578, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33578 woken, if it is the first still stone'),
(7000104, 0, 11, 32, 116, 0, 0, 0, 33578, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33578 was the one: no other'),
(7000104, 0, 12, 39, 7000105, 0, 0, 0, 33579, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33579 woken, if it is the first still stone'),
(7000104, 0, 13, 32, 116, 0, 0, 0, 33579, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33579 was the one: no other'),
(7000104, 0, 14, 39, 7000105, 0, 0, 0, 48034, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 48034 woken, if it is the first still stone'),
(7000104, 0, 15, 32, 116, 0, 0, 0, 48034, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 48034 was the one: no other'),
(7000104, 0, 16, 39, 7000105, 0, 0, 0, 33538, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33538 woken, if it is the first still stone'),
(7000104, 0, 17, 32, 116, 0, 0, 0, 33538, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33538 was the one: no other'),
(7000104, 0, 18, 39, 7000105, 0, 0, 0, 33561, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33561 woken, if it is the first still stone'),
(7000104, 0, 19, 32, 116, 0, 0, 0, 33561, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33561 was the one: no other'),
(7000104, 0, 20, 39, 7000105, 0, 0, 0, 33562, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33562 woken, if it is the first still stone'),
(7000104, 0, 21, 32, 116, 0, 0, 0, 33562, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33562 was the one: no other'),
(7000104, 0, 22, 39, 7000105, 0, 0, 0, 33580, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33580 woken, if it is the first still stone'),
(7000104, 0, 23, 32, 116, 0, 0, 0, 33580, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33580 was the one: no other'),
(7000104, 0, 24, 39, 7000105, 0, 0, 0, 33588, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33588 woken, if it is the first still stone'),
(7000104, 0, 25, 32, 116, 0, 0, 0, 33588, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33588 was the one: no other'),
(7000104, 0, 26, 39, 7000105, 0, 0, 0, 33594, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33594 woken, if it is the first still stone'),
(7000104, 0, 27, 32, 116, 0, 0, 0, 33594, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33594 was the one: no other'),
(7000104, 0, 28, 39, 7000105, 0, 0, 0, 35238, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 35238 woken, if it is the first still stone'),
(7000104, 0, 29, 32, 116, 0, 0, 0, 35238, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 35238 was the one: no other'),
(7000104, 0, 30, 39, 7000105, 0, 0, 0, 44158, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 44158 woken, if it is the first still stone'),
(7000104, 0, 31, 32, 116, 0, 0, 0, 44158, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 44158 was the one: no other'),
(7000104, 0, 32, 39, 7000105, 0, 0, 0, 33581, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33581 woken, if it is the first still stone'),
(7000104, 0, 33, 32, 116, 0, 0, 0, 33581, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33581 was the one: no other'),
(7000104, 0, 34, 39, 7000105, 0, 0, 0, 33589, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33589 woken, if it is the first still stone'),
(7000104, 0, 35, 32, 116, 0, 0, 0, 33589, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33589 was the one: no other'),
(7000104, 0, 36, 39, 7000105, 0, 0, 0, 33539, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33539 woken, if it is the first still stone'),
(7000104, 0, 37, 32, 116, 0, 0, 0, 33539, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33539 was the one: no other'),
(7000104, 0, 38, 39, 7000105, 0, 0, 0, 33541, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33541 woken, if it is the first still stone'),
(7000104, 0, 39, 32, 116, 0, 0, 0, 33541, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33541 was the one: no other'),
(7000104, 0, 40, 39, 7000105, 0, 0, 0, 33552, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33552 woken, if it is the first still stone'),
(7000104, 0, 41, 32, 116, 0, 0, 0, 33552, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33552 was the one: no other'),
(7000104, 0, 42, 39, 7000105, 0, 0, 0, 33553, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33553 woken, if it is the first still stone'),
(7000104, 0, 43, 32, 116, 0, 0, 0, 33553, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33553 was the one: no other'),
(7000104, 0, 44, 39, 7000105, 0, 0, 0, 33554, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33554 woken, if it is the first still stone'),
(7000104, 0, 45, 32, 116, 0, 0, 0, 33554, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33554 was the one: no other'),
(7000104, 0, 46, 39, 7000105, 0, 0, 0, 33555, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33555 woken, if it is the first still stone'),
(7000104, 0, 47, 32, 116, 0, 0, 0, 33555, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33555 was the one: no other'),
(7000104, 0, 48, 39, 7000105, 0, 0, 0, 33556, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33556 woken, if it is the first still stone'),
(7000104, 0, 49, 32, 116, 0, 0, 0, 33556, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33556 was the one: no other'),
(7000104, 0, 50, 39, 7000105, 0, 0, 0, 33557, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33557 woken, if it is the first still stone'),
(7000104, 0, 51, 32, 116, 0, 0, 0, 33557, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33557 was the one: no other'),
(7000104, 0, 52, 39, 7000105, 0, 0, 0, 33593, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33593 woken, if it is the first still stone'),
(7000104, 0, 53, 32, 116, 0, 0, 0, 33593, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33593 was the one: no other'),
(7000104, 0, 54, 39, 7000105, 0, 0, 0, 44159, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 44159 woken, if it is the first still stone'),
(7000104, 0, 55, 32, 116, 0, 0, 0, 44159, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 44159 was the one: no other'),
(7000104, 0, 56, 39, 7000105, 0, 0, 0, 44391, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 44391 woken, if it is the first still stone'),
(7000104, 0, 57, 32, 116, 0, 0, 0, 44391, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 44391 was the one: no other'),
(7000104, 0, 58, 39, 7000105, 0, 0, 0, 33540, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33540 woken, if it is the first still stone'),
(7000104, 0, 59, 32, 116, 0, 0, 0, 33540, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33540 was the one: no other'),
(7000104, 0, 60, 39, 7000105, 0, 0, 0, 33550, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33550 woken, if it is the first still stone'),
(7000104, 0, 61, 32, 116, 0, 0, 0, 33550, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33550 was the one: no other'),
(7000104, 0, 62, 39, 7000105, 0, 0, 0, 33585, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33585 woken, if it is the first still stone'),
(7000104, 0, 63, 32, 116, 0, 0, 0, 33585, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33585 was the one: no other'),
(7000104, 0, 64, 39, 7000105, 0, 0, 0, 33595, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33595 woken, if it is the first still stone'),
(7000104, 0, 65, 32, 116, 0, 0, 0, 33595, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33595 was the one: no other'),
(7000104, 0, 66, 39, 7000105, 0, 0, 0, 33582, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33582 woken, if it is the first still stone'),
(7000104, 0, 67, 32, 116, 0, 0, 0, 33582, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33582 was the one: no other'),
(7000104, 0, 68, 39, 7000105, 0, 0, 0, 33583, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33583 woken, if it is the first still stone'),
(7000104, 0, 69, 32, 116, 0, 0, 0, 33583, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33583 was the one: no other'),
(7000104, 0, 70, 39, 7000105, 0, 0, 0, 33584, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33584 woken, if it is the first still stone'),
(7000104, 0, 71, 32, 116, 0, 0, 0, 33584, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33584 was the one: no other'),
(7000104, 0, 72, 39, 7000105, 0, 0, 0, 47579, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 47579 woken, if it is the first still stone'),
(7000104, 0, 73, 32, 116, 0, 0, 0, 47579, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 47579 was the one: no other'),
(7000104, 0, 74, 39, 7000105, 0, 0, 0, 33547, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33547 woken, if it is the first still stone'),
(7000104, 0, 75, 32, 116, 0, 0, 0, 33547, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33547 was the one: no other'),
(7000104, 0, 76, 39, 7000105, 0, 0, 0, 33548, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33548 woken, if it is the first still stone'),
(7000104, 0, 77, 32, 116, 0, 0, 0, 33548, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33548 was the one: no other'),
(7000104, 0, 78, 39, 7000105, 0, 0, 0, 33563, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33563 woken, if it is the first still stone'),
(7000104, 0, 79, 32, 116, 0, 0, 0, 33563, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33563 was the one: no other'),
(7000104, 0, 80, 39, 7000105, 0, 0, 0, 33577, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33577 woken, if it is the first still stone'),
(7000104, 0, 81, 32, 116, 0, 0, 0, 33577, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33577 was the one: no other'),
(7000104, 0, 82, 39, 7000105, 0, 0, 0, 33587, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33587 woken, if it is the first still stone'),
(7000104, 0, 83, 32, 116, 0, 0, 0, 33587, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33587 was the one: no other'),
(7000104, 0, 84, 39, 7000105, 0, 0, 0, 33596, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33596 woken, if it is the first still stone'),
(7000104, 0, 85, 32, 116, 0, 0, 0, 33596, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33596 was the one: no other'),
(7000104, 0, 86, 39, 7000105, 0, 0, 0, 33597, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33597 woken, if it is the first still stone'),
(7000104, 0, 87, 32, 116, 0, 0, 0, 33597, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10070035, 'Archaedas - wall minion 33597 was the one: no other'),
(7000105, 0, 0, 15, 10259, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas - Awaken Earthen Dwarf (10259) at the minion'),
(7000105, 0, 1, 22, 14, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen minion - faction 14 at once'),
(7000106, 1, 0, 15, 10254, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 309310, 'Earthen minion - Stone Dwarf Awaken (10254) on itself, 1 s on'),
(7000106, 4, 1, 22, 14, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309310, 'Earthen minion - awake (faction 14)'),
(7000106, 4, 2, 14, 10255, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309310, 'Earthen minion - Stoned gone'),
(7000106, 4, 3, 4, 46, 2, 2, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309310, 'Earthen minion - not spawning'),
(7000106, 4, 4, 26, 0, 0, 0, 0, 80, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 309310, 'Earthen minion - at the nearest player within 80 yd'),
(7000108, 0, 0, 71, 1, 0, 0, 0, 33538, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33538 awake: respawned'),
(7000108, 0, 1, 71, 0, 0, 0, 0, 33538, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33538 dead: back'),
(7000108, 0, 2, 71, 1, 0, 0, 0, 33539, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33539 awake: respawned'),
(7000108, 0, 3, 71, 0, 0, 0, 0, 33539, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33539 dead: back'),
(7000108, 0, 4, 71, 1, 0, 0, 0, 33540, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33540 awake: respawned'),
(7000108, 0, 5, 71, 0, 0, 0, 0, 33540, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33540 dead: back'),
(7000108, 0, 6, 71, 1, 0, 0, 0, 33541, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33541 awake: respawned'),
(7000108, 0, 7, 71, 0, 0, 0, 0, 33541, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33541 dead: back'),
(7000108, 0, 8, 71, 1, 0, 0, 0, 33542, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33542 awake: respawned'),
(7000108, 0, 9, 71, 0, 0, 0, 0, 33542, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33542 dead: back'),
(7000108, 0, 10, 71, 1, 0, 0, 0, 33543, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33543 awake: respawned'),
(7000108, 0, 11, 71, 0, 0, 0, 0, 33543, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33543 dead: back'),
(7000108, 0, 12, 71, 1, 0, 0, 0, 33545, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33545 awake: respawned'),
(7000108, 0, 13, 71, 0, 0, 0, 0, 33545, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33545 dead: back'),
(7000108, 0, 14, 71, 1, 0, 0, 0, 33546, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33546 awake: respawned'),
(7000108, 0, 15, 71, 0, 0, 0, 0, 33546, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33546 dead: back'),
(7000108, 0, 16, 71, 1, 0, 0, 0, 33547, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33547 awake: respawned'),
(7000108, 0, 17, 71, 0, 0, 0, 0, 33547, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33547 dead: back'),
(7000108, 0, 18, 71, 1, 0, 0, 0, 33548, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33548 awake: respawned'),
(7000108, 0, 19, 71, 0, 0, 0, 0, 33548, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33548 dead: back'),
(7000108, 0, 20, 71, 1, 0, 0, 0, 33550, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33550 awake: respawned'),
(7000108, 0, 21, 71, 0, 0, 0, 0, 33550, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33550 dead: back'),
(7000108, 0, 22, 71, 1, 0, 0, 0, 33551, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33551 awake: respawned'),
(7000108, 0, 23, 71, 0, 0, 0, 0, 33551, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33551 dead: back'),
(7000108, 0, 24, 71, 1, 0, 0, 0, 33552, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33552 awake: respawned'),
(7000108, 0, 25, 71, 0, 0, 0, 0, 33552, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33552 dead: back'),
(7000108, 0, 26, 71, 1, 0, 0, 0, 33553, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33553 awake: respawned'),
(7000108, 0, 27, 71, 0, 0, 0, 0, 33553, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33553 dead: back'),
(7000108, 0, 28, 71, 1, 0, 0, 0, 33554, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33554 awake: respawned'),
(7000108, 0, 29, 71, 0, 0, 0, 0, 33554, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33554 dead: back'),
(7000108, 0, 30, 71, 1, 0, 0, 0, 33555, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33555 awake: respawned'),
(7000108, 0, 31, 71, 0, 0, 0, 0, 33555, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33555 dead: back'),
(7000108, 0, 32, 71, 1, 0, 0, 0, 33556, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33556 awake: respawned'),
(7000108, 0, 33, 71, 0, 0, 0, 0, 33556, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33556 dead: back'),
(7000108, 0, 34, 71, 1, 0, 0, 0, 33557, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33557 awake: respawned'),
(7000108, 0, 35, 71, 0, 0, 0, 0, 33557, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33557 dead: back'),
(7000108, 0, 36, 71, 1, 0, 0, 0, 33558, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33558 awake: respawned'),
(7000108, 0, 37, 71, 0, 0, 0, 0, 33558, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33558 dead: back'),
(7000108, 0, 38, 71, 1, 0, 0, 0, 33559, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33559 awake: respawned'),
(7000108, 0, 39, 71, 0, 0, 0, 0, 33559, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33559 dead: back'),
(7000108, 0, 40, 71, 1, 0, 0, 0, 33560, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33560 awake: respawned'),
(7000108, 0, 41, 71, 0, 0, 0, 0, 33560, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33560 dead: back'),
(7000108, 0, 42, 71, 1, 0, 0, 0, 33561, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33561 awake: respawned'),
(7000108, 0, 43, 71, 0, 0, 0, 0, 33561, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33561 dead: back'),
(7000108, 0, 44, 71, 1, 0, 0, 0, 33562, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33562 awake: respawned'),
(7000108, 0, 45, 71, 0, 0, 0, 0, 33562, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33562 dead: back'),
(7000108, 0, 46, 71, 1, 0, 0, 0, 33563, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33563 awake: respawned'),
(7000108, 0, 47, 71, 0, 0, 0, 0, 33563, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33563 dead: back'),
(7000108, 0, 48, 71, 1, 0, 0, 0, 33577, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33577 awake: respawned'),
(7000108, 0, 49, 71, 0, 0, 0, 0, 33577, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33577 dead: back'),
(7000108, 0, 50, 71, 1, 0, 0, 0, 33578, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33578 awake: respawned'),
(7000108, 0, 51, 71, 0, 0, 0, 0, 33578, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33578 dead: back'),
(7000108, 0, 52, 71, 1, 0, 0, 0, 33579, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33579 awake: respawned'),
(7000108, 0, 53, 71, 0, 0, 0, 0, 33579, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33579 dead: back'),
(7000108, 0, 54, 71, 1, 0, 0, 0, 33580, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33580 awake: respawned'),
(7000108, 0, 55, 71, 0, 0, 0, 0, 33580, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33580 dead: back'),
(7000108, 0, 56, 71, 1, 0, 0, 0, 33581, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33581 awake: respawned'),
(7000108, 0, 57, 71, 0, 0, 0, 0, 33581, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33581 dead: back'),
(7000108, 0, 58, 71, 1, 0, 0, 0, 33582, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33582 awake: respawned'),
(7000108, 0, 59, 71, 0, 0, 0, 0, 33582, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33582 dead: back'),
(7000108, 0, 60, 71, 1, 0, 0, 0, 33583, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33583 awake: respawned'),
(7000108, 0, 61, 71, 0, 0, 0, 0, 33583, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33583 dead: back'),
(7000108, 0, 62, 71, 1, 0, 0, 0, 33584, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33584 awake: respawned'),
(7000108, 0, 63, 71, 0, 0, 0, 0, 33584, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33584 dead: back'),
(7000108, 0, 64, 71, 1, 0, 0, 0, 33585, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33585 awake: respawned'),
(7000108, 0, 65, 71, 0, 0, 0, 0, 33585, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33585 dead: back'),
(7000108, 0, 66, 71, 1, 0, 0, 0, 33586, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33586 awake: respawned'),
(7000108, 0, 67, 71, 0, 0, 0, 0, 33586, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33586 dead: back'),
(7000108, 0, 68, 71, 1, 0, 0, 0, 33587, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33587 awake: respawned'),
(7000108, 0, 69, 71, 0, 0, 0, 0, 33587, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33587 dead: back'),
(7000108, 0, 70, 71, 1, 0, 0, 0, 33588, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33588 awake: respawned'),
(7000108, 0, 71, 71, 0, 0, 0, 0, 33588, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33588 dead: back'),
(7000108, 0, 72, 71, 1, 0, 0, 0, 33589, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33589 awake: respawned'),
(7000108, 0, 73, 71, 0, 0, 0, 0, 33589, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33589 dead: back'),
(7000108, 0, 74, 71, 1, 0, 0, 0, 33593, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33593 awake: respawned'),
(7000108, 0, 75, 71, 0, 0, 0, 0, 33593, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33593 dead: back'),
(7000108, 0, 76, 71, 1, 0, 0, 0, 33594, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33594 awake: respawned'),
(7000108, 0, 77, 71, 0, 0, 0, 0, 33594, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33594 dead: back'),
(7000108, 0, 78, 71, 1, 0, 0, 0, 33595, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33595 awake: respawned'),
(7000108, 0, 79, 71, 0, 0, 0, 0, 33595, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33595 dead: back'),
(7000108, 0, 80, 71, 1, 0, 0, 0, 33596, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33596 awake: respawned'),
(7000108, 0, 81, 71, 0, 0, 0, 0, 33596, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33596 dead: back'),
(7000108, 0, 82, 71, 1, 0, 0, 0, 33597, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33597 awake: respawned'),
(7000108, 0, 83, 71, 0, 0, 0, 0, 33597, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33597 dead: back'),
(7000108, 0, 84, 71, 1, 0, 0, 0, 35238, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 35238 awake: respawned'),
(7000108, 0, 85, 71, 0, 0, 0, 0, 35238, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 35238 dead: back'),
(7000108, 0, 86, 71, 1, 0, 0, 0, 44158, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 44158 awake: respawned'),
(7000108, 0, 87, 71, 0, 0, 0, 0, 44158, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 44158 dead: back'),
(7000108, 0, 88, 71, 1, 0, 0, 0, 44159, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 44159 awake: respawned'),
(7000108, 0, 89, 71, 0, 0, 0, 0, 44159, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 44159 dead: back'),
(7000108, 0, 90, 71, 1, 0, 0, 0, 44391, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 44391 awake: respawned'),
(7000108, 0, 91, 71, 0, 0, 0, 0, 44391, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 44391 dead: back'),
(7000108, 0, 92, 71, 1, 0, 0, 0, 46995, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 46995 awake: respawned'),
(7000108, 0, 93, 71, 0, 0, 0, 0, 46995, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 46995 dead: back'),
(7000108, 0, 94, 71, 1, 0, 0, 0, 47441, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 47441 awake: respawned'),
(7000108, 0, 95, 71, 0, 0, 0, 0, 47441, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 47441 dead: back'),
(7000108, 0, 96, 71, 1, 0, 0, 0, 47579, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 47579 awake: respawned'),
(7000108, 0, 97, 71, 0, 0, 0, 0, 47579, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 47579 dead: back'),
(7000108, 0, 98, 71, 1, 0, 0, 0, 48034, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 48034 awake: respawned'),
(7000108, 0, 99, 71, 0, 0, 0, 0, 48034, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 48034 dead: back'),
(7000108, 0, 100, 71, 1, 0, 0, 0, 33544, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33544 awake: respawned'),
(7000108, 0, 101, 71, 0, 0, 0, 0, 33544, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33544 dead: back'),
(7000108, 0, 102, 71, 1, 0, 0, 0, 33549, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 70031, 'Archaedas reset - 33549 awake: respawned'),
(7000108, 0, 103, 71, 0, 0, 0, 0, 33549, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - 33549 dead: back'),
(7000108, 0, 104, 71, 0, 0, 0, 0, 33504, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - Vault Warder 33504 back if gone'),
(7000108, 0, 105, 71, 0, 0, 0, 0, 33535, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas reset - Vault Warder 33535 back if gone'),
(7000109, 0, 0, 18, 0, 0, 0, 0, 33538, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33538 despawned if alive'),
(7000109, 0, 1, 18, 0, 0, 0, 0, 33539, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33539 despawned if alive'),
(7000109, 0, 2, 18, 0, 0, 0, 0, 33540, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33540 despawned if alive'),
(7000109, 0, 3, 18, 0, 0, 0, 0, 33541, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33541 despawned if alive'),
(7000109, 0, 4, 18, 0, 0, 0, 0, 33542, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33542 despawned if alive'),
(7000109, 0, 5, 18, 0, 0, 0, 0, 33543, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33543 despawned if alive'),
(7000109, 0, 6, 18, 0, 0, 0, 0, 33545, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33545 despawned if alive'),
(7000109, 0, 7, 18, 0, 0, 0, 0, 33546, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33546 despawned if alive'),
(7000109, 0, 8, 18, 0, 0, 0, 0, 33547, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33547 despawned if alive'),
(7000109, 0, 9, 18, 0, 0, 0, 0, 33548, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33548 despawned if alive'),
(7000109, 0, 10, 18, 0, 0, 0, 0, 33550, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33550 despawned if alive'),
(7000109, 0, 11, 18, 0, 0, 0, 0, 33551, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33551 despawned if alive'),
(7000109, 0, 12, 18, 0, 0, 0, 0, 33552, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33552 despawned if alive'),
(7000109, 0, 13, 18, 0, 0, 0, 0, 33553, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33553 despawned if alive'),
(7000109, 0, 14, 18, 0, 0, 0, 0, 33554, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33554 despawned if alive'),
(7000109, 0, 15, 18, 0, 0, 0, 0, 33555, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33555 despawned if alive'),
(7000109, 0, 16, 18, 0, 0, 0, 0, 33556, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33556 despawned if alive'),
(7000109, 0, 17, 18, 0, 0, 0, 0, 33557, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33557 despawned if alive'),
(7000109, 0, 18, 18, 0, 0, 0, 0, 33558, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33558 despawned if alive'),
(7000109, 0, 19, 18, 0, 0, 0, 0, 33559, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33559 despawned if alive'),
(7000109, 0, 20, 18, 0, 0, 0, 0, 33560, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33560 despawned if alive'),
(7000109, 0, 21, 18, 0, 0, 0, 0, 33561, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33561 despawned if alive'),
(7000109, 0, 22, 18, 0, 0, 0, 0, 33562, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33562 despawned if alive'),
(7000109, 0, 23, 18, 0, 0, 0, 0, 33563, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33563 despawned if alive'),
(7000109, 0, 24, 18, 0, 0, 0, 0, 33577, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33577 despawned if alive'),
(7000109, 0, 25, 18, 0, 0, 0, 0, 33578, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33578 despawned if alive'),
(7000109, 0, 26, 18, 0, 0, 0, 0, 33579, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33579 despawned if alive'),
(7000109, 0, 27, 18, 0, 0, 0, 0, 33580, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33580 despawned if alive'),
(7000109, 0, 28, 18, 0, 0, 0, 0, 33581, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33581 despawned if alive'),
(7000109, 0, 29, 18, 0, 0, 0, 0, 33582, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33582 despawned if alive'),
(7000109, 0, 30, 18, 0, 0, 0, 0, 33583, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33583 despawned if alive'),
(7000109, 0, 31, 18, 0, 0, 0, 0, 33584, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33584 despawned if alive'),
(7000109, 0, 32, 18, 0, 0, 0, 0, 33585, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33585 despawned if alive'),
(7000109, 0, 33, 18, 0, 0, 0, 0, 33586, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33586 despawned if alive'),
(7000109, 0, 34, 18, 0, 0, 0, 0, 33587, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33587 despawned if alive'),
(7000109, 0, 35, 18, 0, 0, 0, 0, 33588, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33588 despawned if alive'),
(7000109, 0, 36, 18, 0, 0, 0, 0, 33589, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33589 despawned if alive'),
(7000109, 0, 37, 18, 0, 0, 0, 0, 33593, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33593 despawned if alive'),
(7000109, 0, 38, 18, 0, 0, 0, 0, 33594, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33594 despawned if alive'),
(7000109, 0, 39, 18, 0, 0, 0, 0, 33595, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33595 despawned if alive'),
(7000109, 0, 40, 18, 0, 0, 0, 0, 33596, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33596 despawned if alive'),
(7000109, 0, 41, 18, 0, 0, 0, 0, 33597, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33597 despawned if alive'),
(7000109, 0, 42, 18, 0, 0, 0, 0, 35238, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 35238 despawned if alive'),
(7000109, 0, 43, 18, 0, 0, 0, 0, 44158, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 44158 despawned if alive'),
(7000109, 0, 44, 18, 0, 0, 0, 0, 44159, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 44159 despawned if alive'),
(7000109, 0, 45, 18, 0, 0, 0, 0, 44391, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 44391 despawned if alive'),
(7000109, 0, 46, 18, 0, 0, 0, 0, 46995, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 46995 despawned if alive'),
(7000109, 0, 47, 18, 0, 0, 0, 0, 47441, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 47441 despawned if alive'),
(7000109, 0, 48, 18, 0, 0, 0, 0, 47579, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 47579 despawned if alive'),
(7000109, 0, 49, 18, 0, 0, 0, 0, 48034, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 48034 despawned if alive'),
(7000109, 0, 50, 18, 0, 0, 0, 0, 33544, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33544 despawned if alive'),
(7000109, 0, 51, 18, 0, 0, 0, 0, 33549, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Archaedas dead - 33549 despawned if alive'),
(7000109, 0, 52, 71, 0, 0, 0, 0, 33504, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas dead - Vault Warder 33504 back'),
(7000109, 0, 53, 71, 0, 0, 0, 0, 33535, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas dead - Vault Warder 33535 back'),
(7000109, 0, 54, 11, 14422, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas dead - the Ancient Vault opens'),
(7000109, 0, 55, 80, 0, 0, 0, 0, 14441, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Archaedas dead - his Temple Door opens'),
(7000110, 27, 3, 11, 14394, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ironaya - the Seal of Khaz''Mul opens');

DELETE FROM `gameobject_scripts` WHERE `id` IN (14393);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(14393, 0, 0, 4, 9, 4, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 10070020, 'Keystone - not usable again'),
(14393, 0, 1, 39, 7000110, 0, 0, 0, 0, 0, 0, 5, 100, 0, 0, 0, 0, 0, 0, 0, 10070020, 'Keystone - the seal opens 27 s on'),
(14393, 0, 2, 37, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10070020, 'Keystone - used (0 = 3)'),
(14393, 27, 3, 22, 14, 0, 0, 0, 54080, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ironaya - awake (faction 14)'),
(14393, 27, 4, 14, 10255, 0, 0, 0, 54080, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ironaya - Stoned gone'),
(14393, 27, 5, 4, 46, 2, 2, 0, 54080, 0, 9, 2, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Ironaya - not spawning'),
(14393, 27, 6, 26, 0, 0, 0, 0, 54080, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 10070046, 'Keystone - Ironaya at the one who used it, 27 s on');

DELETE FROM `gossip_scripts` WHERE `id` IN (717215);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(717215, 0, 0, 7, 2278, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Lore Keeper of Norgannon - The Earthen Discs explored');

DELETE FROM `event_scripts` WHERE `id` IN (2228, 2268);
INSERT INTO `event_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(2228, 0, 0, 39, 7000111, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 10070021, 'Altar of the Keepers - the first stone keeper in the C++''s order wakes'),
(2228, 0, 1, 37, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10070021, 'Altar of the Keepers - the keepers under way (1 = 1)'),
(2268, 0, 0, 39, 7000104, 0, 0, 0, 33537, 0, 9, 18, 100, 0, 0, 0, 0, 0, 0, 0, 10189024, 'Altar of Archaedas - used again in the fight: one more wall minion'),
(2268, 0, 1, 80, 1, 0, 0, 0, 14441, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10070023, 'Altar of Archaedas - his Temple Door shuts'),
(2268, 0, 2, 4, 9, 16, 1, 0, 14441, 0, 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 10070023, 'Altar of Archaedas - his Temple Door not usable'),
(2268, 0, 3, 39, 7000103, 0, 0, 0, 33537, 0, 9, 16, 100, 0, 0, 0, 0, 0, 0, 0, 10070034, 'Altar of Archaedas - Archaedas wakes, if stone'),
(2268, 0, 4, 37, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10070023, 'Altar of Archaedas - Archaedas under way (2 = 1)');

DELETE FROM `gossip_menu` WHERE `entry` = 717200 AND `text_id` = 1079;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717200, 1079, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717200 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717200, 0, 0, 'Who are the Earthen?', 0, 1, 1, 717201, 0, 0, 0, 0, NULL, 0, 70005);

DELETE FROM `gossip_menu` WHERE `entry` = 717201 AND `text_id` = 1080;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717201, 1080, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717201 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717201, 0, 0, 'What is a "subterranean being matrix"?', 0, 1, 1, 717202, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717202 AND `text_id` = 1081;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717202, 1081, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717202 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717202, 0, 0, 'What are the anomalies you speak of?', 0, 1, 1, 717203, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717203 AND `text_id` = 1082;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717203, 1082, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717203 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717203, 0, 0, 'What is a resilient foundation of construction?', 0, 1, 1, 717204, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717204 AND `text_id` = 1083;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717204, 1083, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717204 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717204, 0, 0, 'So... the Earthen were made out of stone?', 0, 1, 1, 717205, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717205 AND `text_id` = 1084;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717205, 1084, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717205 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717205, 0, 0, 'Anything else I should know about the Earthen?', 0, 1, 1, 717206, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717206 AND `text_id` = 1085;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717206, 1085, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717206 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717206, 0, 0, 'I think I understand the Creators'' design intent for the Earthen now. What are the Earthen''s anomalies that you spoke of earlier?', 0, 1, 1, 717207, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717207 AND `text_id` = 1086;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717207, 1086, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717207 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717207, 0, 0, 'What high-stress environments would cause the Earthen to destabilize?', 0, 1, 1, 717208, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717208 AND `text_id` = 1087;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717208, 1087, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717208 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717208, 0, 0, 'What happens when the Earthen destabilize?', 0, 1, 1, 717209, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717209 AND `text_id` = 1088;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717209, 1088, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717209 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717209, 0, 0, 'Troggs?! Are the troggs you mention the same as the ones in the world today?', 0, 1, 1, 717210, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717210 AND `text_id` = 1089;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717210, 1089, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717210 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717210, 0, 0, 'You mentioned two results when the Earthen destabilize. What is the second?', 0, 1, 1, 717211, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717211 AND `text_id` = 1090;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717211, 1090, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717211 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717211, 0, 0, 'Dwarves!!! Now you''re telling me that dwarves originally came from the Earthen?!', 0, 1, 1, 717212, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717212 AND `text_id` = 1091;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717212, 1091, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717212 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717212, 0, 0, 'These dwarves are the same ones today, yes? Do the dwarves maintain any other links to the Earthen?', 0, 1, 1, 717213, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717213 AND `text_id` = 1092;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717213, 1092, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717213 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717213, 0, 0, 'Who are the Creators?', 0, 1, 1, 717214, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717214 AND `text_id` = 1093;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717214, 1093, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717214 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717214, 0, 0, 'This is a lot to think about.', 0, 1, 1, 717215, 0, 0, 0, 0, NULL, 0, 0);

DELETE FROM `gossip_menu` WHERE `entry` = 717215 AND `text_id` = 1094;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(717215, 1094, 0, 0);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 717215 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(717215, 0, 0, 'I will access the discs now.', 0, 1, 1, -1, 0, 717215, 0, 0, NULL, 0, 0);

-- Steps added to scripts the migration does not own: each found by id, command, comments.
DELETE FROM `creature_ai_scripts` WHERE `id` = 485702 AND `command` = 39 AND `comments` = 'Stone Keeper - dead: the next stone keeper wakes (B283)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(485702, 0, 1, 39, 7000111, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 10070022, 'Stone Keeper - dead: the next stone keeper wakes (B283)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 485702 AND `command` = 11 AND `comments` = 'Stone Keeper - the last one dead: the keepers'' door opens (B283)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(485702, 0, 2, 11, 14411, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10070038, 'Stone Keeper - the last one dead: the keepers'' door opens (B283)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 485702 AND `command` = 37 AND `comments` = 'Stone Keeper - the last one dead: done (1 = 3) (B283)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(485702, 0, 3, 37, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10070038, 'Stone Keeper - the last one dead: done (1 = 3) (B283)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 485701 AND `command` = 39 AND `comments` = 'Stone Keeper - evade: the keepers fail (B283)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(485701, 0, 1, 39, 7000102, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 43001, 'Stone Keeper - evade: the keepers fail (B283)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 707601 AND `command` = 22 AND `comments` = 'Earthen Guardian - stone (faction 35) (B283)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(707601, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Guardian - stone (faction 35) (B283)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 707701 AND `command` = 22 AND `comments` = 'Earthen Hallshaper - stone (faction 35) (B283)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(707701, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Hallshaper - stone (faction 35) (B283)');

DELETE FROM `creature_ai_scripts` WHERE `id` = 730901 AND `command` = 22 AND `comments` = 'Earthen Custodian - stone (faction 35) (B283)';
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(730901, 0, 1, 22, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Earthen Custodian - stone (faction 35) (B283)');

UPDATE `creature_ai_events` SET `condition_id` = 230090 WHERE `id` = 707601;
UPDATE `creature_ai_events` SET `condition_id` = 230090 WHERE `id` = 707701;
UPDATE `creature_ai_events` SET `condition_id` = 230090 WHERE `id` = 730901;
UPDATE `creature_ai_events` SET `event_param3` = 10000, `event_param4` = 10000 WHERE `id` = 1012001;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 707602;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 707604;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 707703;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 730903;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 1012002;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 707603;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 707702;
UPDATE `creature_ai_events` SET `condition_id` = 70044 WHERE `id` = 730902;
-- A gameobject's state as it spawns (AC3; the table from ac3_gameobject_spawn_state_whole.sql).
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 14394 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 14393 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 14411 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 14441 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 14422 AND `ord` = 0;
DELETE FROM `gameobject_spawn_state` WHERE `guid` = 14422 AND `ord` = 1;
INSERT INTO `gameobject_spawn_state`
(`guid`, `ord`, `condition_id`, `state`, `flags_set`, `flags_clear`, `despawn`, `script_id`, `comment`)
VALUES
(14394, 0, 10070024, 0, 0, 0, 0, 0, 'Seal of Khaz''Mul: open once the keystone is used (0 = 3)'),
(14393, 0, 10070024, -1, 4, 0, 0, 0, 'Keystone: not usable again once it was used (0 = 3)'),
(14411, 0, 10070025, 0, 0, 0, 0, 0, 'Temple Door (the keepers''): open once they are dead (1 = 3)'),
(14441, 0, 70026, 0, 0, 0, 0, 0, 'Temple Door (Archaedas''s): open once he is dead (2 = 3)'),
(14422, 0, 43001, 1, 1, 2, 0, 0, 'The Ancient Vault: closed, flags 33 where the template has 34'),
(14422, 1, 70026, 0, 0, 0, 0, 0, 'The Ancient Vault: open once Archaedas is dead (2 = 3)');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 70 AND `slot` = 0;
DELETE FROM `instance_data_slot` WHERE `map` = 70 AND `slot` = 1;
DELETE FROM `instance_data_slot` WHERE `map` = 70 AND `slot` = 2;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(70, 0, 3, 'Ironaya (3 = the keystone used)'),
(70, 1, 3, 'Stone Keepers (1 under way, 2 failed, 3 all dead)'),
(70, 2, 3, 'Archaedas (1 under way, 2 failed, 3 dead)');

