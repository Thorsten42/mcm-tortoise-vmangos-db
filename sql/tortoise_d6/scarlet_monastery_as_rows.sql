-- Scarlet Monastery (map 189), seven bosses: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/scarlet_monastery.py from d6_world, then patched by Claude outputs/d6-wip/sm-rows-2/gen.py; scarlet_monastery_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-scarlet-monastery is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-scarlet-monastery`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Map 189 keeps nothing of its C++ but the switch: instance_scarlet_monastery is a38 (the Cathedral stages) and
-- a39 (the Ashbringer event). The lever has its own rows. A trainee that has fought walks no flank afterwards (Q2,
-- as the C++); a trainee whose timer ran out before it reached its first point does walk (Q1: the C++'s stuck one is
-- a race). Fairbanks' Dispel Magic is every 30 s, the first at 20 s, as the C++ meant (Q4); his Heal waits, its 30 s
-- run out, until he is under a quarter (SM2 item 2, the C++ fix). Refused casts are retried until they take (SM2
-- items 4-7: Scorn, Thalnos, Doan's bubble and detonation, Fairbanks' shield); Loksey's hound is a triggered cast
-- (SM2 item 10). Doan's cast at half health freezes nothing here (Q5). Scorn resumes his round through the default
-- movement, home first (Q6). The lever animates (Q7). Arcanist Doan's timers are held in his bubble as the C++ holds
-- them (B65), to the update.
-- SM1 sm-rows-2: Herod's myrmidons, his event over, are asked twice to go (generic 397511, at once and 2 s on): the
-- C++ asks alive and no victim (he:144), the rows alive and no combat (condition 1100), and a myrmidon that lost its
-- victim with One's death is in combat until its own evade, which can come after Herod's. Rows worlds only.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 3974;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 3975;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 3983;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 4542;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 4543;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 6487;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 6575;
UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 14693;

DELETE FROM `conditions` WHERE `condition_entry` IN (189001, 189004, 189005, 189010, 189011, 189012, 189013, 189014);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(189001, 1, 9438, 0, 0, 0, 3),
(189014, 41, 24, 2, 0, 0, 2),
(189004, 66, 196509, -43161, 32, 0, 1),
(189005, 38, 15, 1, 0, 0, 0),
(189010, 50, 32250, 3600101, 0, 0, 0),
(189011, 50, 32250, 800010, 0, 0, 0),
(189012, -1, 43001, 189010, 0, 0, 0),
(189013, -1, 43001, 189011, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43001, 63, 0, 0, 0, 0, 1),
(189002, 37, 0, 0, 0, 0, 0),
(3600101, 55, 1, 0, 0, 0, 0),
(800010, 55, 0, 0, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (397401, 397501, 397503, 397504, 397505, 397508, 397513, 398301, 398302, 398303, 398304, 398306, 454301, 454302, 454303, 648701, 648702);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(397401, 'Release the hounds!', 'Release the hounds!', 1, 5841, 0, 0, 0, 0, 0, 0, 0),
(398301, 'Tell me... tell me everything!', 'Tell me... tell me everything!', 1, 5847, 0, 0, 0, 0, 0, 0, 0),
(398302, 'Purged by pain!', 'Purged by pain!', 1, 5848, 0, 0, 0, 0, 0, 0, 0),
(398303, 'Naughty secrets!', 'Naughty secrets!', 1, 5849, 0, 0, 0, 0, 0, 0, 0),
(398304, 'I''ll rip the secrets from your flesh!', 'I''ll rip the secrets from your flesh!', 1, 5850, 0, 0, 0, 0, 0, 0, 0),
(398306, 'The monster got what he deserved.', 'The monster got what he deserved.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(454301, 'We hunger for vengeance.', 'We hunger for vengeance.', 1, 5844, 0, 0, 0, 0, 0, 0, 0),
(454302, 'More... More souls.', 'More... More souls.', 1, 5845, 0, 0, 0, 0, 0, 0, 0),
(454303, 'No rest, for the angry dead.', 'No rest, for the angry dead.', 1, 5846, 0, 0, 0, 0, 0, 0, 0),
(648701, 'You will not defile these mysteries!', 'You will not defile these mysteries!', 1, 5842, 0, 0, 0, 0, 0, 0, 0),
(648702, 'Burn in righteous fire!', 'Burn in righteous fire!', 1, 5843, 0, 0, 0, 0, 0, 0, 0),
(397501, 'Ah, I have been waiting for a real challenge!', 'Ah, I have been waiting for a real challenge!', 1, 5830, 0, 0, 0, 0, 0, 0, 0),
(397503, 'Blades of Light!', 'Blades of Light!', 1, 5832, 0, 0, 0, 0, 0, 0, 0),
(397504, '%s becomes enraged!', '%s becomes enraged!', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(397505, 'Light, give me strength!', 'Light, give me strength!', 1, 5833, 0, 0, 0, 0, 0, 0, 0),
(397508, 'Hah, is that all?', 'Hah, is that all?', 1, 5831, 0, 0, 0, 0, 0, 0, 0),
(397513, 'The master has fallen! Avenge him my brethren!', 'The master has fallen! Avenge him my brethren!', 1, 5834, 0, 0, 0, 0, 0, 0, 0);

-- Existing rows taken away: the restore puts them back.
DELETE FROM `gameobject_scripts` WHERE `id` = 32260;
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `creature_movement` WHERE `id` IN (39850);
-- Ids an earlier version of this migration wrote: gone now.
DELETE FROM `generic_scripts` WHERE `id` IN (397512, 397515, 397516, 397517, 397518, 648710);
DELETE FROM `creature_ai_events` WHERE `id` IN (397401, 397402, 397501, 397502, 397503, 397504, 397505, 397506, 397507, 397508, 397509, 397511, 398301, 398302, 398303, 398304, 398305, 398306, 429590, 454201, 454202, 454203, 454204, 454205, 454206, 454207, 454301, 454302, 454303, 454304, 454305, 454306, 454307, 648701, 648702, 648703, 648704, 648705, 648706, 648711, 657501, 657502, 657503, 1469301, 1469302, 1469303, 1469304, 1469305);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(397401, 3974, 0, 4, 0, 100, 0, 0, 0, 0, 0, 397401, 0, 0, 'Houndmaster Loksey - aggro'),
(397402, 3974, 0, 0, 0, 100, 129, 20000, 20000, 20000, 20000, 397402, 0, 0, 'Houndmaster Loksey - Bloodlust'),
(398301, 3983, 0, 4, 0, 100, 0, 0, 0, 0, 0, 398301, 0, 0, 'Interrogator Vishas - aggro line'),
(398302, 3983, 0, 5, 0, 100, 1, 0, 0, 0, 0, 398302, 0, 0, 'Interrogator Vishas - kill line'),
(398303, 3983, 0, 2, 0, 100, 0, 59, 0, 0, 0, 398303, 0, 0, 'Interrogator Vishas - 60 % line'),
(398304, 3983, 0, 2, 0, 100, 0, 29, 0, 0, 0, 398304, 0, 0, 'Interrogator Vishas - 30 % line'),
(398305, 3983, 0, 0, 0, 100, 129, 5000, 5000, 5000, 15000, 398305, 0, 0, 'Interrogator Vishas - Shadow Word: Pain'),
(398306, 3983, 0, 6, 0, 100, 0, 0, 0, 0, 0, 398306, 0, 0, 'Interrogator Vishas - dead: Vorrel''s line'),
(454301, 4543, 0, 4, 0, 100, 0, 0, 0, 0, 0, 454301, 0, 0, 'Bloodmage Thalnos - aggro line'),
(454302, 4543, 0, 5, 0, 100, 1, 0, 0, 0, 0, 454302, 0, 0, 'Bloodmage Thalnos - kill line'),
(454303, 4543, 0, 2, 0, 100, 0, 34, 0, 0, 0, 454303, 0, 0, 'Bloodmage Thalnos - 35 % line'),
(454304, 4543, 0, 0, 0, 100, 137, 10000, 10000, 10000, 15000, 454304, 0, 0, 'Bloodmage Thalnos - Flame Shock'),
(454305, 4543, 0, 0, 0, 100, 137, 8000, 8000, 30000, 30000, 454305, 0, 0, 'Bloodmage Thalnos - Flame Spike'),
(454306, 4543, 0, 0, 0, 100, 137, 40000, 40000, 40000, 40000, 454306, 0, 0, 'Bloodmage Thalnos - Fire Nova'),
(454307, 4543, 0, 0, 0, 100, 137, 2000, 2000, 2000, 2000, 454307, 0, 0, 'Bloodmage Thalnos - Shadow Bolt'),
(648701, 6487, 0, 4, 0, 100, 0, 0, 0, 0, 0, 648701, 0, 0, 'Arcanist Doan - aggro line'),
(648702, 6487, 0, 2, 0, 100, 12, 49, 0, 0, 0, 648702, 0, 0, 'Arcanist Doan - the bubble, at half health, until it takes'),
(648703, 6487, 189001, 0, 2, 100, 129, 20000, 20000, 20000, 20000, 648703, 0, 0, 'Arcanist Doan - Polymorph'),
(648704, 6487, 189001, 0, 2, 100, 129, 15000, 15000, 15000, 20000, 648704, 0, 0, 'Arcanist Doan - Silence'),
(648705, 6487, 189001, 0, 2, 100, 129, 3000, 3000, 8000, 8000, 648705, 0, 0, 'Arcanist Doan - Arcane Explosion'),
(648706, 6487, 0, 27, 1, 100, 128, 9438, 1, 0, 0, 648706, 0, 0, 'Arcanist Doan - out of the bubble: swings, timers go on'),
(648711, 6487, 0, 0, 2147483645, 100, 136, 0, 0, 0, 0, 648711, 0, 0, 'Arcanist Doan - Detonation, the update after the bubble, until it takes'),
(454201, 4542, 189014, 0, 0, 100, 133, 30000, 30000, 30000, 30000, 454201, 0, 0, 'High Inquisitor Fairbanks - Heal, the 30 s timer run out, under a quarter'),
(454202, 4542, 0, 0, 0, 100, 129, 40000, 40000, 40000, 40000, 454202, 0, 0, 'High Inquisitor Fairbanks - Fear'),
(454203, 4542, 0, 0, 0, 100, 129, 30000, 30000, 30000, 30000, 454203, 0, 0, 'High Inquisitor Fairbanks - Sleep'),
(454204, 4542, 0, 2, 0, 100, 8, 24, 0, 0, 0, 454204, 0, 0, 'High Inquisitor Fairbanks - Power Word: Shield once, under a quarter, until it takes'),
(454205, 4542, 0, 0, 0, 100, 129, 20000, 20000, 30000, 30000, 454205, 0, 0, 'High Inquisitor Fairbanks - Dispel Magic'),
(454206, 4542, 0, 0, 0, 100, 129, 10000, 10000, 25000, 25000, 454206, 0, 0, 'High Inquisitor Fairbanks - Curse of Blood'),
(454207, 4542, 189002, 8, 0, 100, 0, 28441, 127, 0, 0, 454207, 0, 0, 'High Inquisitor Fairbanks - the Ashbringer seen'),
(397501, 3975, 0, 4, 0, 100, 0, 0, 0, 0, 0, 397501, 0, 0, 'Herod - aggro: his myrmidons'),
(397502, 3975, 189004, 0, 0, 100, 129, 500, 500, 500, 500, 397502, 0, 0, 'Herod - pulled out of his room: his myrmidons join his victim'),
(429590, 4295, 999, 31, 0, 100, 1, 3975, 1, 0, 0, 429590, 0, 0, 'Scarlet Myrmidon - Herod''s call: joins his victim'),
(397503, 3975, 0, 0, 2, 100, 137, 10000, 20000, 20000, 30000, 397503, 0, 0, 'Herod - Whirlwind'),
(397505, 3975, 0, 0, 2147483645, 100, 129, 11000, 11000, 11000, 11000, 397505, 0, 0, 'Herod - the whirl over, 11 s into phase 1'),
(397504, 3975, 0, 2, 2, 100, 12, 49, 0, 0, 0, 397504, 0, 0, 'Herod - Frenzy at half health, until it takes'),
(397506, 3975, 189005, 0, 2, 100, 137, 1500, 1500, 4500, 4500, 397506, 0, 0, 'Herod - Rushing Charge at a victim 15 yd off'),
(397507, 3975, 0, 0, 2, 100, 137, 12000, 12000, 12000, 12000, 397507, 0, 0, 'Herod - Cleave'),
(397508, 3975, 0, 5, 0, 100, 1, 0, 0, 0, 0, 397508, 0, 0, 'Herod - kill line'),
(397509, 3975, 0, 7, 0, 100, 0, 0, 0, 0, 0, 397509, 0, 0, 'Herod - evading: his event over, not rooted, swinging'),
(397511, 3975, 0, 6, 0, 100, 0, 0, 0, 0, 0, 397511, 0, 0, 'Herod - dead: the trainees, his door'),
(657501, 6575, 0, 1, 2147483645, 100, 128, 1000, 6000, 0, 0, 657501, 0, 0, 'Scarlet Trainee - 1-6 s after it appeared: down flank 1'),
(657502, 6575, 0, 1, 2147483643, 100, 128, 1000, 6000, 0, 0, 657502, 0, 0, 'Scarlet Trainee - 1-6 s after it appeared: down flank 2'),
(657503, 6575, 0, 7, 0, 100, 0, 0, 0, 0, 0, 657503, 0, 0, 'Scarlet Trainee - after a fight: no flank walk any more'),
(1469301, 14693, 0, 0, 0, 100, 137, 45000, 45000, 45000, 45000, 1469301, 0, 0, 'Scorn - Lich Slap'),
(1469302, 14693, 0, 0, 0, 100, 137, 30000, 30000, 20000, 20000, 1469302, 0, 0, 'Scorn - Frostbolt Volley'),
(1469303, 14693, 0, 0, 0, 100, 137, 30000, 30000, 20000, 20000, 1469303, 0, 0, 'Scorn - Mind Flay'),
(1469304, 14693, 0, 0, 0, 100, 137, 30000, 30000, 15000, 15000, 1469304, 0, 0, 'Scorn - Frost Nova'),
(1469305, 14693, 0, 11, 0, 100, 1, 0, 0, 0, 0, 1469305, 0, 0, 'Scorn - spawned: his round (waypoint movement of his template path)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (397401, 397402, 397501, 397502, 397503, 397504, 397505, 397506, 397507, 397508, 397509, 397511, 398301, 398302, 398303, 398304, 398305, 398306, 429590, 454201, 454202, 454203, 454204, 454205, 454206, 454207, 454301, 454302, 454303, 454304, 454305, 454306, 454307, 648701, 648702, 648703, 648704, 648705, 648706, 648711, 657501, 657502, 657503, 1469301, 1469302, 1469303, 1469304, 1469305);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397401, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 397401, 0, 0, 0, 0, 0, 0, 0, 0, 'Houndmaster Loksey - "Release the hounds!"'),
(397401, 0, 1, 15, 17164, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Houndmaster Loksey - Summon Scarlet Hound, triggered: in combat'),
(397402, 0, 0, 15, 6742, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Houndmaster Loksey - Bloodlust'),
(398301, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 398301, 0, 0, 0, 0, 0, 0, 0, 0, 'Interrogator Vishas - aggro line'),
(398302, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 398302, 0, 0, 0, 0, 0, 0, 0, 0, 'Interrogator Vishas - kill line'),
(398303, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 398303, 0, 0, 0, 0, 0, 0, 0, 0, 'Interrogator Vishas - 60 % line'),
(398304, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 398304, 0, 0, 0, 0, 0, 0, 0, 0, 'Interrogator Vishas - 30 % line'),
(398305, 0, 0, 15, 2767, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Interrogator Vishas - Shadow Word: Pain'),
(398306, 0, 0, 0, 0, 0, 0, 0, 39850, 0, 9, 2, 398306, 0, 0, 0, 0, 0, 0, 0, 0, 'Vorrel Sengutz - "The monster got what he deserved."'),
(454301, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 454301, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodmage Thalnos - aggro line'),
(454302, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 454302, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodmage Thalnos - kill line'),
(454303, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 454303, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodmage Thalnos - 35 % line'),
(454304, 0, 0, 15, 8053, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodmage Thalnos - Flame Shock'),
(454305, 0, 0, 15, 8814, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodmage Thalnos - Flame Spike'),
(454306, 0, 0, 15, 16079, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodmage Thalnos - Fire Nova'),
(454307, 0, 0, 15, 1106, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Bloodmage Thalnos - Shadow Bolt'),
(648701, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 648701, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - aggro line'),
(648702, 0, 0, 15, 9438, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - Arcane Bubble'),
(648702, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 648702, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - "Burn in righteous fire!"'),
(648702, 0, 2, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - not swinging in the bubble'),
(648702, 0, 3, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - in the bubble (phase 1): timers held'),
(648703, 0, 0, 15, 13323, 0, 0, 0, 0, 0, 5, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - Polymorph'),
(648704, 0, 0, 15, 8988, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - Silence'),
(648705, 0, 0, 15, 9433, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - Arcane Explosion'),
(648706, 0, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - out of the bubble (phase 0)'),
(648706, 0, 1, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - swinging again'),
(648711, 0, 0, 15, 9435, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Arcanist Doan - Detonation'),
(454201, 0, 0, 15, 12039, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - Heal'),
(454202, 0, 0, 15, 12096, 0, 0, 0, 0, 0, 5, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - Fear'),
(454203, 0, 0, 15, 8399, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - Sleep'),
(454204, 0, 0, 15, 11647, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - Power Word: Shield'),
(454205, 0, 0, 15, 15090, 0, 0, 0, 0, 0, 4, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - Dispel Magic'),
(454206, 0, 0, 15, 8282, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - Curse of Blood'),
(454207, 0, 0, 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - unarmed'),
(454207, 0, 1, 15, 28443, 2, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - Transform Ghost'),
(454207, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - turned to the bearer'),
(454207, 0, 3, 4, 147, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'High Inquisitor Fairbanks - gossip on'),
(397501, 0, 0, 61, 3975, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - his myrmidons'' map event'),
(397501, 0, 1, 10, 4295, 20000, 0, 0, 0, 0, 0, 0, 32, 397510, -1, 76807, 1926.03, -370.61, 18.0, 0.05, 0, 'Herod - a Scarlet Myrmidon (1 of 4)'),
(397501, 0, 2, 10, 4295, 20000, 0, 0, 0, 0, 0, 0, 32, 397510, -1, 76807, 1926.03, -370.61, 18.0, 0.05, 0, 'Herod - a Scarlet Myrmidon (2 of 4)'),
(397501, 0, 3, 10, 4295, 20000, 0, 0, 0, 0, 0, 0, 32, 397510, -1, 76807, 1926.03, -370.61, 18.0, 0.05, 0, 'Herod - a Scarlet Myrmidon (3 of 4)'),
(397501, 0, 4, 10, 4295, 20000, 0, 0, 0, 0, 0, 0, 32, 397510, -1, 76807, 1926.03, -370.61, 18.0, 0.05, 0, 'Herod - a Scarlet Myrmidon (4 of 4)'),
(397501, 0, 5, 0, 1, 0, 0, 0, 0, 0, 0, 0, 397501, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - "Ah, I have been waiting for a real challenge!"'),
(397501, 0, 6, 15, 8260, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - Rushing Charge'),
(397502, 0, 0, 66, 3975, 1, 1, 0, 0, 0, 1, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - "join" to his myrmidons, with his victim'),
(429590, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Myrmidon - attacks Herod''s victim'),
(397503, 0, 0, 15, 8989, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - Whirlwind'),
(397503, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - rooted while he whirls'),
(397503, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 397503, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - "Blades of Light!"'),
(397503, 0, 3, 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - not swinging while he whirls'),
(397503, 0, 4, 44, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - whirling (phase 1)'),
(397505, 0, 0, 14, 17507, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - not rooted'),
(397505, 0, 1, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - swinging again'),
(397505, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - back to phase 0'),
(397504, 0, 0, 15, 8269, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - Frenzy'),
(397504, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 397504, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - "%s becomes enraged!"'),
(397504, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 397505, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - "Light, give me strength!"'),
(397506, 0, 0, 15, 8260, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - Rushing Charge at a victim 15 yd off'),
(397507, 0, 0, 15, 15496, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - Cleave'),
(397508, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 397508, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - kill line'),
(397509, 0, 0, 62, 3975, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - his myrmidons'' event over'),
(397509, 0, 1, 14, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - not rooted'),
(397509, 0, 2, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - phase 0'),
(397509, 0, 3, 42, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - swinging again'),
(397511, 0, 0, 62, 3975, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod - his myrmidons'' event over'),
(397511, 0, 1, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397513, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (1 of 20)'),
(397511, 0, 2, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (2 of 20)'),
(397511, 0, 3, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (3 of 20)'),
(397511, 0, 4, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (4 of 20)'),
(397511, 0, 5, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (5 of 20)'),
(397511, 0, 6, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (6 of 20)'),
(397511, 0, 7, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (7 of 20)'),
(397511, 0, 8, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (8 of 20)'),
(397511, 0, 9, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (9 of 20)'),
(397511, 0, 10, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397514, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (10 of 20)'),
(397511, 0, 11, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (11 of 20)'),
(397511, 0, 12, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (12 of 20)'),
(397511, 0, 13, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (13 of 20)'),
(397511, 0, 14, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (14 of 20)'),
(397511, 0, 15, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (15 of 20)'),
(397511, 0, 16, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (16 of 20)'),
(397511, 0, 17, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (17 of 20)'),
(397511, 0, 18, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (18 of 20)'),
(397511, 0, 19, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (19 of 20)'),
(397511, 0, 20, 10, 6575, 180000, 0, 0, 0, 0, 0, 0, 0, 397519, -1, 1, 1939.18, -431.58, 17.09, 6.22, 0, 'Herod - a Scarlet Trainee (20 of 20)'),
(397511, 0, 21, 80, 0, 0, 0, 0, 32250, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 43001, 'Herod - Herod''s Door open for good'),
(657501, 0, 0, 108, 0, 220, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - at x2.2'),
(657501, 0, 1, 60, 3, 0, 0, 0, 0, 0, 0, 0, 0, 657501, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - down flank 1, into the room'),
(657502, 0, 0, 108, 0, 220, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - at x2.2'),
(657502, 0, 1, 60, 3, 0, 0, 0, 0, 0, 0, 0, 0, 657502, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - down flank 2, into the room'),
(657503, 0, 0, 44, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - phase 3: neither walk counts'),
(1469301, 0, 0, 15, 28873, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scorn - Lich Slap'),
(1469302, 0, 0, 15, 22643, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scorn - Frostbolt Volley'),
(1469303, 0, 0, 15, 17313, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scorn - Mind Flay'),
(1469304, 0, 0, 15, 29849, 0, 0, 0, 0, 0, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scorn - Frost Nova'),
(1469305, 0, 0, 67, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scorn - his round is his default movement'),
(1469305, 0, 1, 60, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scorn - his round begins (the path of his entry, repeated)');

DELETE FROM `generic_scripts` WHERE `id` IN (397510, 397511, 397513, 397514, 397519, 397520, 397521);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397510, 0, 0, 63, 3975, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 397511, 0, 0, 0, 0, 0, 'Scarlet Myrmidon - in Herod''s map event'),
(397511, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1100, 'Scarlet Myrmidon - Herod''s event over, gone if alive and not fighting'),
(397511, 2, 1, 18, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1100, 'Scarlet Myrmidon - Herod''s event over, asked again 2 s on: one whose own evade came after his is gone too (he:144 alive, no victim; SM1 sm-rows-2)'),
(397513, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 397513, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - "The master has fallen! Avenge him my brethren!"'),
(397513, 0, 1, 3, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 1940.25708, -434.454315, 17.094456, 0, 0, 'Scarlet Trainee - to its flank (1)'),
(397513, 0, 2, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - flank 1'),
(397514, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 1940.25708, -434.454315, 17.094456, 0, 0, 'Scarlet Trainee - to its flank (1)'),
(397514, 0, 1, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - flank 1'),
(397519, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 1940.508301, -428.82608, 17.095098, 0, 0, 'Scarlet Trainee - to its flank (2)'),
(397519, 0, 1, 44, 2, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Trainee - flank 2'),
(397520, 0, 0, 80, 0, 0, 0, 0, 32250, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod''s Door - open'),
(397521, 0, 0, 80, 1, 0, 0, 0, 32250, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Herod''s Door - shut');

DELETE FROM `gameobject_scripts` WHERE `id` IN (32260);
INSERT INTO `gameobject_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(32260, 0, 0, 39, 397520, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 189012, 'Herod''s Door - the lever opens it, shut'),
(32260, 0, 1, 39, 397521, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 189013, 'Herod''s Door - the lever shuts it, open');

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 1;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 1, 1946.433594, -435.955109, 16.367277, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 2;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 2, 1952.834717, -447.51413, 13.804327, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 3;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 3, 1965.592041, -451.153778, 11.272284, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 4;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 4, 1982.692749, -441.514343, 11.272284, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 5;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 5, 1978.06189, -428.5495, 11.272232, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 6;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 6, 1971.447144, -419.629272, 8.087179, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 7;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 7, 1964.354004, -418.632904, 6.177466, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657501 AND `point` = 8;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657501, 8, 1965.039795, -431.733856, 6.177539, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 1;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 1, 1940.25708, -434.454315, 17.094456, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 2;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 2, 1953.056763, -416.109863, 13.861217, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 3;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 3, 1965.369629, -412.147949, 11.272387, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 4;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 4, 1980.908081, -421.008026, 11.272387, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 5;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 5, 1979.139038, -434.856934, 11.27237, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 6;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 6, 1972.0448, -442.568573, 8.434578, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 7;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 7, 1964.691162, -444.223022, 6.177622, 0, 0, 0, 0);

DELETE FROM `creature_movement_special` WHERE `id` = 657502 AND `point` = 8;
INSERT INTO `creature_movement_special`
(`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(657502, 8, 1965.039795, -431.733856, 6.177539, 0, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 1, 1797.668335, 1214.438965, 18.158447, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 2, 1798.763306, 1275.821533, 18.488573, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 3, 1800.72644, 1313.862305, 18.725443, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 4, 1805.438354, 1323.63501, 18.919188, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 5, 1799.388916, 1338.318481, 18.887611, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 6, 1797.709351, 1383.367432, 18.765408, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 7;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 7, 1796.630859, 1349.865845, 18.887638, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 8;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 8, 1791.184326, 1326.423096, 18.950106, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 9;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 9, 1793.545776, 1316.592651, 18.793835, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 14693 AND `point` = 10;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(14693, 10, 1796.11084, 1294.494141, 18.594208, 100, 0, 0, 0);

UPDATE `creature` SET `movement_type` = 0 WHERE `guid` = 39850;
