-- Black Morass (map 269) and Neto's show at Kalimdor's Caverns' gate (map 1), Neto the Time Weaver: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/black_morass_neto.py from d6_world; black_morass_neto_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script name (AM1). The world picks the mode, not a switch on a running world: with
-- mod-black-morass loaded Neto runs his C++ -- a script found by name comes first -- and no row below runs: every
-- condition names 230121 (his script name loaded, reversed); without it the name finds no script and he runs these rows.
--
-- Neto: the template gets ai_name EventAI and gossip_menu_id 65130 (the script_name stays: the module is the switch), the gossip
-- menu 65130 (text 91976) and its option 'I will make this right.' only on map 269, the visibility there by two 1 s rules (aura
-- 8149 Super Invis on him unless a sand wall 2010865 is within 50 yd: the d6 wall stands 155 yd off his 269 spawn, so he is
-- unseen there, as under the C++), and on map 1 one 31 s rule starting the show. Every condition names cpp_gone_here: the
-- module's script name is loaded -> no rows run (module on, both spawns run the C++; the switch covers map 1).
-- Spec deviations: (1) condition numbers: the parts 269200-269206 sit below the ANDs 269207-269210 (an AND names parts below
-- its own id); the spec's 269201 is 269207 here. (2) The portal GO lives per guest (travel seconds + 5): the C++ called
-- SummonGameObject(..., 10000), and that argument is seconds (SetRespawnTime), so it stood until the C++ removed it when the guest
-- was gone; the spec's 10 s would remove it before Varian arrives. (3) Delays are whole seconds: the C++'s 15.5, 16.5 and 20.5 s
-- are 16, 17 and 21; the Kobold's facing is a second after its run starts; the guest walks to the 3000205 spot (the C++ walked
-- to the summoned portal and ended within 1 yd of the spot) in distance / speed seconds (walk 1.5, run 8 yd/s) and goes at once.
-- (4) The pick may repeat (no per-creature store on map 1). (5) VISIBILITY_OFF is an invisibility aura here: the same to a
-- player (no type-0 detection), a GM sees both. (6) The guests' summons carry no attack target (dataint3 -1: 0 would be a
-- provided target) and a 40 s timed despawn as a safety.

UPDATE `creature_template` SET `ai_name` = 'EventAI', `gossip_menu_id` = 65130 WHERE `entry` = 65130;

DELETE FROM `conditions` WHERE `condition_entry` IN (269201, 269202, 269203, 269204, 269205, 269206, 269207, 269208, 269209, 269210);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(269201, 33, 269, 0, 0, 0, 2),
(269202, 33, 1, 0, 0, 0, 2),
(269203, 21, 2010865, 50, 0, 0, 2),
(269204, 21, 2010865, 50, 0, 0, 3),
(269205, 1, 8149, 0, 0, 0, 2),
(269206, 1, 8149, 0, 0, 0, 3),
(269207, -1, 230121, 269201, 0, 0, 0),
(269208, -1, 269207, 269203, 269205, 0, 0),
(269209, -1, 269207, 269204, 269206, 0, 0),
(269210, -1, 230121, 269202, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3);

DELETE FROM `broadcast_text` WHERE `entry` IN (6513100, 6513101, 6513102, 6513103, 6513104, 6513105, 6513106, 6513107, 6513108, 6513109, 6513110, 6513111, 6513112, 6513113, 6513114, 6513115, 6513116, 6513117, 6513118, 6513119, 6513120, 6513121, 6513122, 6513123, 6513124, 6513125, 6513126, 6513127);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(6513100, 'Next up ... ', 'Next up ... ', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513101, 'Ah yes. One of those Timbermaw creatures. This one is meant to be the first to resist demonic corruption and lead its tribe to freedom.', 'Ah yes. One of those Timbermaw creatures. This one is meant to be the first to resist demonic corruption and lead its tribe to freedom.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513102, 'My apologies, King Varian. We are protectors of the sacred timelines and are conducting a minor correction in yours. Please step into this portal.', 'My apologies, King Varian. We are protectors of the sacred timelines and are conducting a minor correction in yours. Please step into this portal.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513103, 'Hmmm... I don''t recognize this one. Assistant, I think we summoned the wrong human male.', 'Hmmm... I don''t recognize this one. Assistant, I think we summoned the wrong human male.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513104, 'A simple Kobold. Funny, this particular Kobold is responsible for stealing a powerful lantern from Lady Sylvanas. The theft of this lantern led to many deaths and branched timelines.', 'A simple Kobold. Funny, this particular Kobold is responsible for stealing a powerful lantern from Lady Sylvanas. The theft of this lantern led to many deaths and branched timelines.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513105, 'Welcome young one. This young orc will grow to be the mighty Warchief of the Horde!', 'Welcome young one. This young orc will grow to be the mighty Warchief of the Horde!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513106, 'Greetings honored Tamaala, lifemate of Chieftain Cairne Bloodhoof. We are the the protectors of the sacred timelines. Please, let us guide you home to your ancestral spirits.', 'Greetings honored Tamaala, lifemate of Chieftain Cairne Bloodhoof. We are the the protectors of the sacred timelines. Please, let us guide you home to your ancestral spirits.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513107, 'Let''s get you to your assigned timeline.', 'Let''s get you to your assigned timeline.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513108, 'Come now little Kobold. Your candle is in this portal here.', 'Come now little Kobold. Your candle is in this portal here.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513109, 'Quickly little human! Run into the portal before the terrifying beast gets you!!', 'Quickly little human! Run into the portal before the terrifying beast gets you!!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513110, 'George chuckles.', 'George chuckles.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(6513111, 'Your shamanistic powers are strong even now. Now into the portal, young warchief.', 'Your shamanistic powers are strong even now. Now into the portal, young warchief.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513112, 'Kings can be... difficult.', 'Kings can be... difficult.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513113, 'The Timbermaw sniffs the air.', 'The Timbermaw sniffs the air.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(6513114, 'Where is this...?', 'Where is this...?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513115, 'What is this? I demand to know who you are!', 'What is this? I demand to know who you are!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513116, '..freshly baked... What? What just happened?', '..freshly baked... What? What just happened?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513117, 'The Kobold stares at George.', 'The Kobold stares at George.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(6513118, 'You has candle?', 'You has candle?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513119, 'Aedelas? Where are you? What is this place?', 'Aedelas? Where are you? What is this place?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513120, 'Ancestors watch over me... where am I?', 'Ancestors watch over me... where am I?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513121, 'Although I do not understand, I feel compelled to follow your instructions. Do not let this happen again.', 'Although I do not understand, I feel compelled to follow your instructions. Do not let this happen again.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513122, 'OH MY GOD — IS THAT A DRAGON?? CALL THE GUARDS! HELP!!', 'OH MY GOD — IS THAT A DRAGON?? CALL THE GUARDS! HELP!!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(6513123, 'CANDLE!!!', 'CANDLE!!!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(6513124, 'Go''el laughs to himself.', 'Go''el laughs to himself.', 2, 0, 0, 0, 0, 0, 0, 0, 0),
(6513125, 'You''ve got a funny energy about you, elf.', 'You''ve got a funny energy about you, elf.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513126, 'I shall go where my ancestors command, but beware elf. I sense an evil lurking in this place.', 'I shall go where my ancestors command, but beware elf. I sense an evil lurking in this place.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6513127, 'Good luck with the challenges ahead.', 'Good luck with the challenges ahead.', 4, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (6513002, 6513003, 6513004);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(6513002, 65130, 269208, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 6513002, 0, 0, 'Neto the Time Weaver - a sand wall is near: seen (trt B250)'),
(6513003, 65130, 269209, 1, 0, 100, 1, 1000, 1000, 1000, 1000, 6513003, 0, 0, 'Neto the Time Weaver - no sand wall near: unseen (trt B250)'),
(6513004, 65130, 269210, 1, 0, 100, 1, 1000, 1000, 31000, 31000, 6513004, 0, 0, 'Neto the Time Weaver - the show: a guest every 31 s (trt B250)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (6513002, 6513003, 6513004);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6513002, 0, 0, 14, 8149, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Super Invis off (the sand wall is within 50 yd) (trt B250)'),
(6513003, 0, 0, 74, 8149, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Super Invis on (no sand wall within 50 yd) (trt B250)'),
(6513004, 0, 0, 39, 6513020, 6513021, 0, 0, 0, 0, 0, 0, 50, 50, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - the show: one of two selectors, 50/50 (trt B250)');

DELETE FROM `generic_scripts` WHERE `id` IN (6513020, 6513021, 6513031, 6513032, 6513033, 6513034, 6513035, 6513036, 6513041, 6513042, 6513043, 6513044, 6513045, 6513046);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6513020, 0, 0, 39, 6513031, 6513032, 6513033, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - guest 1, 2 or 3 (trt B250)'),
(6513021, 0, 0, 39, 6513034, 6513035, 6513036, 0, 0, 0, 0, 16, 33, 33, 34, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - guest 4, 5 or 6 (trt B250)'),
(6513031, 0, 0, 15, 23017, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Arcane Channeling (trt B250)'),
(6513031, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513100, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Next up ... " (trt B250)'),
(6513031, 0, 2, 35, 0, 0, 0, 0, 2010853, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the blue portal (2010853, within 10 yd) (trt B250)'),
(6513031, 5, 0, 15, 28398, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Neto the Time Weaver - Arcane Subtlety (trt B250)'),
(6513031, 5, 1, 10, 65132, 40000, 0, 0, 0, 0, 0, 16, 0, 6513041, -1, 3, -8473.43, -4226.01, -214.74, 0.0, 0, 'Gatekeeper Rageroar (65132) - summoned at the blue portal; its own script 6513041 (trt B250)'),
(6513031, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513101, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Ah yes. One of those Timbermaw creatures. This one is meant " (trt B250)'),
(6513031, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513107, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Let''s get you to your assigned timeline." (trt B250)'),
(6513031, 18, 1, 76, 2002582, 11, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8480.77, -4221.29, -215.03, 0.0, 0, 'The portal 2002582 - summoned for 11 s (the C++ removed it when the guest was gone) (trt B250)'),
(6513031, 18, 2, 35, 0, 0, 0, 0, 2002582, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513031, 21, 0, 35, 0, 0, 0, 0, 2002582, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513041, 0, 0, 4, 46, 4194306, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gatekeeper Rageroar - spawning and confused flags (trt B250)'),
(6513041, 0, 1, 35, 0, 0, 0, 0, 65130, 25, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gatekeeper Rageroar - faces Neto (trt B250)'),
(6513041, 0, 2, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gatekeeper Rageroar - Twin Teleport Visual (trt B250)'),
(6513041, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513113, 0, 0, 0, 0, 0, 0, 0, 0, 'Gatekeeper Rageroar - "The Timbermaw sniffs the air." (trt B250)'),
(6513041, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513114, 0, 0, 0, 0, 0, 0, 0, 0, 'Gatekeeper Rageroar - "Where is this...?" (trt B250)'),
(6513041, 17, 0, 3, 0, 5850, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8480.51, -4221.21, -216.7, 0, 0, 'Gatekeeper Rageroar - walks to the portal (5.9 s at 1.5 yd/s) (trt B250)'),
(6513041, 23, 0, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gatekeeper Rageroar - Twin Teleport Visual (gone through the portal) (trt B250)'),
(6513041, 23, 1, 18, 500, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Gatekeeper Rageroar - gone (trt B250)'),
(6513032, 0, 0, 15, 23017, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Arcane Channeling (trt B250)'),
(6513032, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513100, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Next up ... " (trt B250)'),
(6513032, 0, 2, 35, 0, 0, 0, 0, 2010853, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the blue portal (2010853, within 10 yd) (trt B250)'),
(6513032, 5, 0, 15, 28398, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Neto the Time Weaver - Arcane Subtlety (trt B250)'),
(6513032, 5, 1, 10, 65133, 40000, 0, 0, 0, 0, 0, 16, 0, 6513042, -1, 3, -8473.43, -4226.01, -214.74, 0.0, 0, 'Varian Wrynn (65133) - summoned at the blue portal; its own script 6513042 (trt B250)'),
(6513032, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513102, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "My apologies, King Varian. We are protectors of the sacred t" (trt B250)'),
(6513032, 18, 0, 76, 2002585, 12, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8464.56, -4222.97, -214.35, 0.0, 0, 'The portal 2002585 - summoned for 12 s (the C++ removed it when the guest was gone) (trt B250)'),
(6513032, 18, 1, 35, 0, 0, 0, 0, 2002585, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513032, 21, 0, 35, 0, 0, 0, 0, 2002585, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513032, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513112, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Kings can be... difficult." (trt B250)'),
(6513042, 0, 0, 4, 46, 4194306, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - spawning and confused flags (trt B250)'),
(6513042, 0, 1, 35, 0, 0, 0, 0, 65130, 25, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - faces Neto (trt B250)'),
(6513042, 0, 2, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - Twin Teleport Visual (trt B250)'),
(6513042, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513115, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - "What is this? I demand to know who you are!" (trt B250)'),
(6513042, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513121, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - "Although I do not understand, I feel compelled to follow you" (trt B250)'),
(6513042, 13, 1, 1, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - talks (trt B250)'),
(6513042, 17, 0, 3, 0, 6305, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8464.53, -4223.07, -216.0, 0, 0, 'Varian Wrynn - walks to the portal (6.3 s at 1.5 yd/s) (trt B250)'),
(6513042, 24, 0, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - Twin Teleport Visual (gone through the portal) (trt B250)'),
(6513042, 24, 1, 18, 500, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Varian Wrynn - gone (trt B250)'),
(6513033, 0, 0, 15, 23017, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Arcane Channeling (trt B250)'),
(6513033, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513100, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Next up ... " (trt B250)'),
(6513033, 0, 2, 35, 0, 0, 0, 0, 2010853, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the blue portal (2010853, within 10 yd) (trt B250)'),
(6513033, 5, 0, 15, 28398, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Neto the Time Weaver - Arcane Subtlety (trt B250)'),
(6513033, 5, 1, 10, 65134, 40000, 0, 0, 0, 0, 0, 16, 0, 6513043, -1, 3, -8473.43, -4226.01, -214.74, 0.0, 0, 'Thomas Miller (65134) - summoned at the blue portal; its own script 6513043 (trt B250)'),
(6513033, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513103, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Hmmm... I don''t recognize this one. Assistant, I think we su" (trt B250)'),
(6513033, 18, 0, 76, 2002585, 7, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8464.56, -4222.97, -214.35, 0.0, 0, 'The portal 2002585 - summoned for 7 s (the C++ removed it when the guest was gone) (trt B250)'),
(6513033, 18, 1, 35, 0, 0, 0, 0, 2002585, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513033, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513109, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Quickly little human! Run into the portal before the terrify" (trt B250)'),
(6513033, 21, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513110, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "George chuckles." (trt B250)'),
(6513033, 21, 2, 35, 0, 0, 0, 0, 2002585, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513043, 0, 0, 4, 46, 4194306, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - spawning and confused flags (trt B250)'),
(6513043, 0, 1, 35, 0, 0, 0, 0, 65130, 25, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - faces Neto (trt B250)'),
(6513043, 0, 2, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - Twin Teleport Visual (trt B250)'),
(6513043, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513116, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - "..freshly baked... What? What just happened?" (trt B250)'),
(6513043, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513122, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - "OH MY GOD — IS THAT A DRAGON?? CALL THE GUARDS! HELP!!" (trt B250)'),
(6513043, 13, 1, 1, 5, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - exclaims (trt B250)'),
(6513043, 13, 2, 20, 4, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - runs about confused (trt B250)'),
(6513043, 16, 0, 20, 0, 0, 0, 1, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - stands again (Neto: "Quickly little human!") (trt B250)'),
(6513043, 17, 0, 3, 0, 1182, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8464.53, -4223.07, -216.0, 0, 0, 'Thomas Miller - runs to the portal (1.2 s at 8.0 yd/s) (trt B250)'),
(6513043, 19, 0, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - Twin Teleport Visual (gone through the portal) (trt B250)'),
(6513043, 19, 1, 18, 500, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Thomas Miller - gone (trt B250)'),
(6513034, 0, 0, 15, 23017, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Arcane Channeling (trt B250)'),
(6513034, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513100, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Next up ... " (trt B250)'),
(6513034, 0, 2, 35, 0, 0, 0, 0, 2010853, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the blue portal (2010853, within 10 yd) (trt B250)'),
(6513034, 5, 0, 15, 28398, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Neto the Time Weaver - Arcane Subtlety (trt B250)'),
(6513034, 5, 1, 10, 65135, 40000, 0, 0, 0, 0, 0, 16, 0, 6513044, -1, 3, -8473.43, -4226.01, -214.74, 0.0, 0, 'Kobold Digger (65135) - summoned at the blue portal; its own script 6513044 (trt B250)'),
(6513034, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513104, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "A simple Kobold. Funny, this particular Kobold is responsibl" (trt B250)'),
(6513034, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513108, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Come now little Kobold. Your candle is in this portal here." (trt B250)'),
(6513034, 18, 1, 76, 2002588, 6, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8480.77, -4221.29, -215.03, 0.0, 0, 'The portal 2002588 - summoned for 6 s (the C++ removed it when the guest was gone) (trt B250)'),
(6513034, 18, 2, 35, 0, 0, 0, 0, 2002588, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513034, 21, 0, 35, 0, 0, 0, 0, 2002588, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513044, 0, 0, 4, 46, 4194306, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - spawning and confused flags (trt B250)'),
(6513044, 0, 1, 35, 0, 0, 0, 0, 65130, 25, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - faces Neto (trt B250)'),
(6513044, 0, 2, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - Twin Teleport Visual (trt B250)'),
(6513044, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513117, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - "The Kobold stares at George." (trt B250)'),
(6513044, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513118, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - "You has candle?" (trt B250)'),
(6513044, 2, 2, 25, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - runs (trt B250)'),
(6513044, 2, 3, 3, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8472.93, -4221.71, -214.39, 0, 0, 'Kobold Digger - to the candle spot by Neto (trt B250)'),
(6513044, 3, 0, 35, 0, 0, 0, 0, 65130, 25, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - faces Neto (once it stands: a second after the run starts) (trt B250)'),
(6513044, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513123, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - "CANDLE!!!" (trt B250)'),
(6513044, 13, 1, 1, 21, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - applauds (trt B250)'),
(6513044, 17, 0, 3, 0, 992, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8480.51, -4221.21, -216.7, 0, 0, 'Kobold Digger - runs to the portal (1.0 s at 8.0 yd/s) (trt B250)'),
(6513044, 18, 0, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - Twin Teleport Visual (gone through the portal) (trt B250)'),
(6513044, 18, 1, 18, 500, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Kobold Digger - gone (trt B250)'),
(6513035, 0, 0, 15, 23017, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Arcane Channeling (trt B250)'),
(6513035, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513100, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Next up ... " (trt B250)'),
(6513035, 0, 2, 35, 0, 0, 0, 0, 2010853, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the blue portal (2010853, within 10 yd) (trt B250)'),
(6513035, 5, 0, 15, 28398, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Neto the Time Weaver - Arcane Subtlety (trt B250)'),
(6513035, 5, 1, 10, 65131, 40000, 0, 0, 0, 0, 0, 16, 0, 6513045, -1, 3, -8473.43, -4226.01, -214.74, 0.0, 0, 'Go''el (65131) - summoned at the blue portal; its own script 6513045 (trt B250)'),
(6513035, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513105, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Welcome young one. This young orc will grow to be the mighty" (trt B250)'),
(6513035, 18, 0, 76, 2002583, 11, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8480.77, -4221.29, -215.03, 0.0, 0, 'The portal 2002583 - summoned for 11 s (the C++ removed it when the guest was gone) (trt B250)'),
(6513035, 18, 1, 35, 0, 0, 0, 0, 2002583, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513035, 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513111, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Your shamanistic powers are strong even now. Now into the po" (trt B250)'),
(6513035, 21, 1, 35, 0, 0, 0, 0, 2002583, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513045, 0, 0, 4, 46, 4194306, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - spawning and confused flags (trt B250)'),
(6513045, 0, 1, 35, 0, 0, 0, 0, 65130, 25, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - faces Neto (trt B250)'),
(6513045, 0, 2, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - Twin Teleport Visual (trt B250)'),
(6513045, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513119, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - "Aedelas? Where are you? What is this place?" (trt B250)'),
(6513045, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513124, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - "Go''el laughs to himself." (trt B250)'),
(6513045, 13, 1, 1, 11, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - laughs (trt B250)'),
(6513045, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513125, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - "You''ve got a funny energy about you, elf." (trt B250)'),
(6513045, 17, 0, 3, 0, 5850, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8480.51, -4221.21, -216.7, 0, 0, 'Go''el - walks to the portal (5.9 s at 1.5 yd/s) (trt B250)'),
(6513045, 23, 0, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - Twin Teleport Visual (gone through the portal) (trt B250)'),
(6513045, 23, 1, 18, 500, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Go''el - gone (trt B250)'),
(6513036, 0, 0, 15, 23017, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - Arcane Channeling (trt B250)'),
(6513036, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513100, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Next up ... " (trt B250)'),
(6513036, 0, 2, 35, 0, 0, 0, 0, 2010853, 10, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the blue portal (2010853, within 10 yd) (trt B250)'),
(6513036, 5, 0, 15, 28398, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Neto the Time Weaver - Arcane Subtlety (trt B250)'),
(6513036, 5, 1, 10, 65137, 40000, 0, 0, 0, 0, 0, 16, 0, 6513046, -1, 3, -8473.43, -4226.01, -214.74, 0.0, 0, 'Tamaala Bloodhoof (65137) - summoned at the blue portal; its own script 6513046 (trt B250)'),
(6513036, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513106, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Greetings honored Tamaala, lifemate of Chieftain Cairne Bloo" (trt B250)'),
(6513036, 18, 0, 76, 2002587, 12, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8464.56, -4222.97, -214.35, 0.0, 0, 'The portal 2002587 - summoned for 12 s (the C++ removed it when the guest was gone) (trt B250)'),
(6513036, 18, 1, 35, 0, 0, 0, 0, 2002587, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513036, 21, 0, 35, 0, 0, 0, 0, 2002587, 30, 11, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - faces the portal (trt B250)'),
(6513046, 0, 0, 4, 46, 4194306, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tamaala Bloodhoof - spawning and confused flags (trt B250)'),
(6513046, 0, 1, 35, 0, 0, 0, 0, 65130, 25, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tamaala Bloodhoof - faces Neto (trt B250)'),
(6513046, 0, 2, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tamaala Bloodhoof - Twin Teleport Visual (trt B250)'),
(6513046, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513120, 0, 0, 0, 0, 0, 0, 0, 0, 'Tamaala Bloodhoof - "Ancestors watch over me... where am I?" (trt B250)'),
(6513046, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 6513126, 0, 0, 0, 0, 0, 0, 0, 0, 'Tamaala Bloodhoof - "I shall go where my ancestors command, but beware elf. I sen" (trt B250)'),
(6513046, 17, 0, 3, 0, 6305, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, -8464.53, -4223.07, -216.0, 0, 0, 'Tamaala Bloodhoof - walks to the portal (6.3 s at 1.5 yd/s) (trt B250)'),
(6513046, 24, 0, 15, 26638, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tamaala Bloodhoof - Twin Teleport Visual (gone through the portal) (trt B250)'),
(6513046, 24, 1, 18, 500, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Tamaala Bloodhoof - gone (trt B250)');

DELETE FROM `gossip_scripts` WHERE `id` IN (6513001);
INSERT INTO `gossip_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(6513001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6513127, 0, 0, 0, 0, 0, 0, 0, 0, 'Neto the Time Weaver - "Good luck with the challenges ahead." (trt B250)'),
(6513001, 0, 1, 6, 269, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, -1557.8, 7102.3, 23.86, 3.17, 0, 'The player - to the Black Morass (269) (trt B250)');

DELETE FROM `gossip_menu` WHERE `entry` = 65130 AND `text_id` = 91976;
INSERT INTO `gossip_menu`
(`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
(65130, 91976, 0, 269207);

DELETE FROM `gossip_menu_option` WHERE `menu_id` = 65130 AND `id` = 0;
INSERT INTO `gossip_menu_option`
(`menu_id`, `id`, `option_icon`, `option_text`, `option_broadcast_text`, `option_id`, `npc_option_npcflag`, `action_menu_id`, `action_poi_id`, `action_script_id`, `box_coded`, `box_money`, `box_text`, `box_broadcast_text`, `condition_id`)
VALUES
(65130, 0, 4, 'I will make this right.', 0, 1, 1, -1, 0, 6513001, 0, 0, NULL, 0, 269207);

