-- Scarlet Monastery (map 189), the Corrupted Ashbringer event: the stand-down, the kneel and the Commander's redemption: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/scarlet_ashbringer.py from d6_world; scarlet_monastery_ashbringer_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-scarlet-monastery is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-scarlet-monastery`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- Map 189 keeps instance_scarlet_monastery (AM1): loaded, the C++ instance runs the event and these rows (gated by the
-- map's data being the generic store, CONDITION_INSTANCE_SCRIPTED reversed) never fire; unloaded, the rows do.
-- The poll is the map's own clock (every 5 s from the map's creation, the first player carrying the item while slot 2 is 0),
-- so the stand-down comes wherever the bearer stands, as the C++'s. The kneel and the redemption are pulse-driven in the C++
-- too: they wait for the item's own aura (28441, every 5 s) to reach a Scarlet near the bearer, and for slot 2 = 1.
-- The kneel's root is Passive Root (17507): UNIT_STATE cannot set UNIT_STAT_ROOT, and the aura is the root idiom (AC1).
-- The Commander's charmer is the bearer (FIELD_SET with a guid, G14); the Commander dies 80 s later. The Chapel Door is set
-- open for good (SET_GO_STATE), as the C++'s UseDoorOrButton. A kneel line starts a 2 s gap (slot 3, the door's own timer);
-- the gap is checked in the line's script, so of a pulse's Scarlets that roll a line one speaks.
-- Slots 2 and 3 are TRANSIENT, like the C++'s m_ashbringerActive and m_ashbringerSayTimer, which the C++ instance never
-- saves; the factions reload from the template. A Scarlet respawned in a live instance kneels again on the next hit (Q10).
-- The Highlord is summoned with the null AI (SF_SUMMONCREATURE_NULL_AI): boss_highlord_mograineAI, which assumes
-- instance_naxxramas, is never built on map 189; his walk, casts and lines are script commands and need no AI.


DELETE FROM `conditions` WHERE `condition_entry` IN (189020, 10189023, 10189024);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(189020, 3, 22691, 0, 0, 0, 0),
(10189023, -1, 43001, 189020, 209053, 0, 0),
(10189024, -1, 43001, 309310, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(43001, 63, 0, 0, 0, 0, 1),
(209053, 34, 2, 0, 0, 0, 0),
(309310, 34, 2, 1, 0, 0, 0),
(3600104, 34, 3, 0, 0, 0, 0);

DELETE FROM `broadcast_text` WHERE `entry` IN (397630, 397631, 397632, 397633, 397634, 397635, 397636);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(397630, 'Bow down! Kneel before the Ashbringer! A new dawn approaches, brothers and sisters! Our message will be delivered to the filth of this world through the chosen one!', 'Bow down! Kneel before the Ashbringer! A new dawn approaches, brothers and sisters! Our message will be delivered to the filth of this world through the chosen one!', 6, 0, 0, 0, 0, 0, 0, 0, 0),
(397631, 'You hold my father''s blade. My soldiers are yours to control, my Lord. Take them... Lead them... The impure must be purged. They must be cleansed of their taint.', 'You hold my father''s blade. My soldiers are yours to control, my Lord. Take them... Lead them... The impure must be purged. They must be cleansed of their taint.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(397632, 'Father... But... How?', 'Father... But... How?', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(397633, 'Forgive me, father! Please...', 'Forgive me, father! Please...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(397634, 'Renault...', 'Renault...', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(397635, 'Did you think that your betrayal would be forgotten? Lost in the carefully planned cover up of my death? Blood of my blood, the blade felt your cruelty long after my heart had stopped beating. And in death, I knew what you had done. But now, the chains of Kel''thuzad hold me no more. I come to serve justice. I AM ASHBRINGER.', 'Did you think that your betrayal would be forgotten? Lost in the carefully planned cover up of my death? Blood of my blood, the blade felt your cruelty long after my heart had stopped beating. And in death, I knew what you had done. But now, the chains of Kel''thuzad hold me no more. I come to serve justice. I AM ASHBRINGER.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(397636, 'You are forgiven...', 'You are forgiven...', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (397609, 429402, 429503, 429806, 429907, 430004, 430104, 430204, 430307, 454005);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(429402, 4294, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 429402, 0, 0, 'Scarlet Sorcerer - hit by the Ashbringer pulse (trt B243)'),
(429503, 4295, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 429503, 0, 0, 'Scarlet Myrmidon - hit by the Ashbringer pulse (trt B243)'),
(429806, 4298, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 429806, 0, 0, 'Scarlet Defender - hit by the Ashbringer pulse (trt B243)'),
(429907, 4299, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 429907, 0, 0, 'Scarlet Chaplain - hit by the Ashbringer pulse (trt B243)'),
(430004, 4300, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 430004, 0, 0, 'Scarlet Wizard - hit by the Ashbringer pulse (trt B243)'),
(430104, 4301, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 430104, 0, 0, 'Scarlet Centurion - hit by the Ashbringer pulse (trt B243)'),
(430204, 4302, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 430204, 0, 0, 'Scarlet Champion - hit by the Ashbringer pulse (trt B243)'),
(430307, 4303, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 430307, 0, 0, 'Scarlet Abbot - hit by the Ashbringer pulse (trt B243)'),
(454005, 4540, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 454005, 0, 0, 'Scarlet Monk - hit by the Ashbringer pulse (trt B243)'),
(397609, 3976, 10189024, 8, 0, 100, 0, 28441, 127, 0, 0, 397609, 0, 0, 'Scarlet Commander Mograine - hit by the Ashbringer pulse (trt B243)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (397609, 429402, 429503, 429806, 429907, 430004, 430104, 430204, 430307, 454005);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(429402, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Sorcerer - stops (trt B243)'),
(429402, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Sorcerer - rooted (Passive Root) (trt B243)'),
(429402, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Sorcerer - faces the bearer (trt B243)'),
(429402, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Sorcerer - kneels (trt B243)'),
(429402, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Sorcerer - a kneel line, one time in two (trt B243)'),
(429503, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Myrmidon - stops (trt B243)'),
(429503, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Myrmidon - rooted (Passive Root) (trt B243)'),
(429503, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Myrmidon - faces the bearer (trt B243)'),
(429503, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Myrmidon - kneels (trt B243)'),
(429503, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Myrmidon - a kneel line, one time in two (trt B243)'),
(429806, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Defender - stops (trt B243)'),
(429806, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Defender - rooted (Passive Root) (trt B243)'),
(429806, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Defender - faces the bearer (trt B243)'),
(429806, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Defender - kneels (trt B243)'),
(429806, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Defender - a kneel line, one time in two (trt B243)'),
(429907, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Chaplain - stops (trt B243)'),
(429907, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Chaplain - rooted (Passive Root) (trt B243)'),
(429907, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Chaplain - faces the bearer (trt B243)'),
(429907, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Chaplain - kneels (trt B243)'),
(429907, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Chaplain - a kneel line, one time in two (trt B243)'),
(430004, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Wizard - stops (trt B243)'),
(430004, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Wizard - rooted (Passive Root) (trt B243)'),
(430004, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Wizard - faces the bearer (trt B243)'),
(430004, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Wizard - kneels (trt B243)'),
(430004, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Wizard - a kneel line, one time in two (trt B243)'),
(430104, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Centurion - stops (trt B243)'),
(430104, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Centurion - rooted (Passive Root) (trt B243)'),
(430104, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Centurion - faces the bearer (trt B243)'),
(430104, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Centurion - kneels (trt B243)'),
(430104, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Centurion - a kneel line, one time in two (trt B243)'),
(430204, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Champion - stops (trt B243)'),
(430204, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Champion - rooted (Passive Root) (trt B243)'),
(430204, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Champion - faces the bearer (trt B243)'),
(430204, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Champion - kneels (trt B243)'),
(430204, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Champion - a kneel line, one time in two (trt B243)'),
(430307, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Abbot - stops (trt B243)'),
(430307, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Abbot - rooted (Passive Root) (trt B243)'),
(430307, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Abbot - faces the bearer (trt B243)'),
(430307, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Abbot - kneels (trt B243)'),
(430307, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Abbot - a kneel line, one time in two (trt B243)'),
(454005, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Monk - stops (trt B243)'),
(454005, 0, 1, 74, 17507, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Monk - rooted (Passive Root) (trt B243)'),
(454005, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Monk - faces the bearer (trt B243)'),
(454005, 0, 3, 28, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Monk - kneels (trt B243)'),
(454005, 0, 4, 39, 397622, 397623, 0, 0, 0, 0, 0, 0, 29, 21, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Monk - a kneel line, one time in two (trt B243)'),
(397609, 0, 0, 39, 397625, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - the redemption scene (trt B243)');

DELETE FROM `generic_scripts` WHERE `id` IN (397620, 397621, 397622, 397623, 397624, 397625, 397626);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(397624, 0, 0, 22, 35, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet - friendly to the bearer of the Ashbringer (trt B243)'),
(397620, 0, 0, 37, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ashbringer poll - the event has begun (slot 2) (trt B285)'),
(397620, 0, 1, 68, 397624, 2, 4294, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4294) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 2, 68, 397624, 2, 4295, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4295) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 3, 68, 397624, 2, 4298, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4298) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 4, 68, 397624, 2, 4299, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4299) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 5, 68, 397624, 2, 4300, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4300) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 6, 68, 397624, 2, 4301, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4301) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 7, 68, 397624, 2, 4302, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4302) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 8, 68, 397624, 2, 4303, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4303) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 9, 68, 397624, 2, 4540, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4540) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 10, 68, 397624, 2, 3976, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (3976) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 11, 68, 397624, 2, 4542, 2000, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet (4542) within 2000 yd of the bearer - friendly (trt B243)'),
(397620, 0, 12, 2, 10, 0, 1, 0, 40029, 0, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - charmed by the bearer, as the C++ (trt B285)'),
(397620, 0, 13, 80, 0, 0, 0, 0, 11875, 0, 12, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Chapel Door - open for the bearer, for good (trt B285)'),
(397620, 0, 14, 0, 0, 0, 3976, 0, 0, 0, 0, 16, 397630, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - "Bow down!" over the map (trt B243)'),
(397622, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 12378, 12379, 12380, 12381, 0, 0, 0, 0, 3600104, 'Scarlet - one of four kneel lines (trt B243)'),
(397622, 0, 1, 105, 2000, 397626, 0, 0, 11875, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 3600104, 'Chapel Door - its timer ends the kneel-line gap in 2 s (trt B285)'),
(397622, 0, 2, 37, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3600104, 'the kneel-line gap begins (slot 3) (trt B285)'),
(397623, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 12382, 12383, 12384, 0, 0, 0, 0, 0, 3600104, 'Scarlet - one of three kneel lines (trt B243)'),
(397623, 0, 1, 105, 2000, 397626, 0, 0, 11875, 0, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, 3600104, 'Chapel Door - its timer ends the kneel-line gap in 2 s (trt B285)'),
(397623, 0, 2, 37, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3600104, 'the kneel-line gap begins (slot 3) (trt B285)'),
(397626, 0, 0, 37, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the kneel-line gap is over (slot 3) (trt B285)'),
(397625, 0, 2, 35, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - faces the bearer (trt B243)'),
(397625, 1, 3, 51, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - unarmed (trt B243)'),
(397625, 1, 4, 28, 8, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - kneels (trt B243)'),
(397625, 3, 5, 0, 0, 0, 0, 0, 0, 0, 0, 16, 397631, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - "You hold my father''s blade..." (trt B243)'),
(397625, 13, 6, 10, 16062, 400000, 0, 0, 0, 0, 0, 16, 16, 397621, -1, 3, 1065.130737, 1399.350586, 30.763723, 6.282961, 0, 'Scarlet Commander Mograine - Highlord Mograine arrives (trt B243)'),
(397625, 43, 7, 35, 0, 0, 0, 0, 16062, 100, 8, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - faces the Highlord (trt B243)'),
(397625, 47, 8, 28, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - stands up (trt B243)'),
(397625, 49, 9, 0, 0, 0, 0, 0, 0, 0, 0, 16, 397632, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - "Father... But... How?" (trt B243)'),
(397625, 68, 10, 51, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - unarmed (trt B243)'),
(397625, 68, 11, 1, 20, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - begs (trt B243)'),
(397625, 68, 12, 0, 0, 0, 0, 0, 0, 0, 0, 16, 397633, 0, 0, 0, 0, 0, 0, 0, 0, 'Scarlet Commander Mograine - "Forgive me, father!" (trt B243)'),
(397621, 0, 0, 22, 35, 1, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - friendly (trt B243)'),
(397621, 0, 1, 2, 4, 1073741824, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - twice the size (trt B243)'),
(397621, 0, 2, 15, 28688, 2, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - Mograine Cometh (trt B243)'),
(397621, 0, 3, 3, 0, 30704, 0, 2, 0, 0, 0, 16, 0, 0, 0, 0, 1148.0, 1398.71, 32.0, 0, 0, 'Highlord Mograine - walks to the Chapel (trt B243)'),
(397621, 30, 0, 1, 25, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - points (trt B243)'),
(397621, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, 16, 397634, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - "Renault..." (trt B243)'),
(397621, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 397635, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - "...I AM ASHBRINGER." (trt B243)'),
(397621, 51, 0, 1, 53, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - battle roar (trt B243)'),
(397621, 58, 0, 15, 28697, 0, 0, 0, 40029, 0, 9, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - Forgiveness on the Commander (trt B243)'),
(397621, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 397636, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - "You are forgiven..." (trt B243)'),
(397621, 67, 0, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Highlord Mograine - gone (trt B243)');

DELETE FROM `map_player_script` WHERE `map_id` = 189 AND `event` = 2 AND `script_id` = 397620;
INSERT INTO `map_player_script`
(`map_id`, `event`, `script_id`, `condition_id`, `flags`, `interval`, `comment`)
VALUES
(189, 2, 397620, 10189023, 5, 5000, 'Scarlet Monastery - the Ashbringer poll: the bearer, the event not begun (trt B285)');

-- The generic store's slots (AC7; the table from ac7_instance_data_slot.sql).
DELETE FROM `instance_data_slot` WHERE `map` = 189 AND `slot` = 2;
DELETE FROM `instance_data_slot` WHERE `map` = 189 AND `slot` = 3;
INSERT INTO `instance_data_slot`
(`map`, `slot`, `flags`, `name`)
VALUES
(189, 2, 4, 'ashbringer_active'),
(189, 3, 4, 'kneel_line_gap');

