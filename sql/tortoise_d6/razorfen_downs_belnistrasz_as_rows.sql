-- Razorfen Downs (map 129), Belnistrasz' escort and the Idol ritual: its C++ as rows -- EPIC10 tier 2.
-- Written by the trt repo's scripts/tier2/razorfen_downs_belnistrasz.py from d6_world; razorfen_downs_belnistrasz_restore.sql puts
-- back what this replaces. R8: a person applies it, into the world database.
--
-- The C++ keeps its script names: mod-razorfen-downs is the switch (AM1, the port notes).
-- Loaded, the C++ runs as before -- a script found by name comes first. Unloaded
-- (`module unload mod-razorfen-downs`, which gives every creature standing a new AI at once),
-- the names find no script and the creatures run these rows (their ai_name).
--
-- The quest 3525 gets StartScript 3525; the rows run only with the C++ gone (condition 62 reversed on the start and the
-- combat rules); the path, the ritual and the end live with the escort's map event (851601, the starter and the group).
-- The escort is lost as the C++ group test reads it, checked 1 s after the start and every 5 s after, out of combat
-- only (event 851608, a precise held timer, condition 129061: the starter, or in a group every online member, dead,
-- beyond 100 yd or no longer on 3525), and only while the starter is on his map (129060): the C++ finds no starter
-- off the map and reads that as not lost. The map event itself fails when he dies.
-- The group is credited at the finish as the C++'s GroupEventHappens did (QUEST_EXPLORED group 2: members at reward
-- distance, not ghosts). His aggro line comes once per fight, not once ever; the hold keeps that fight to the ritual's end.
-- He does not fight during the ritual: MELEE 0, COMBAT_MOVEMENT 0, phase 1 (Fireball and Frost Nova off) and, once hit,
-- COMBAT_HOLD with no self-evade, so the Idol Shutdown channel runs on and the group check (out of combat only) waits, as
-- in the C++. The idol fires are put out with DESPAWN_GAMEOBJECT, the C++'s JUST_DEACTIVATED, and come back at their own
-- 5400 s respawn in both modes. The ritual summons its wave through a spawner as the C++ did: the mobs stand 2 yd from the
-- spawner at a random angle and hunt the nearest player within 15 yd; Plaguemaw gets no threat.
-- WP25 is the spot he stands on: the end is written on WP25 and, 3 s after the finish, again, guarded by the escort still being on.

UPDATE `creature_template` SET `ai_name` = 'EventAI' WHERE `entry` = 8516;

-- Conditions an earlier version of this migration wrote: gone first, so their unique keys are free.
DELETE FROM `conditions` WHERE `condition_entry` IN (129048, 129049, 10129047, 10129050);
DELETE FROM `conditions` WHERE `condition_entry` IN (129055, 129057, 129060, 129061, 10129053, 10129056, 10129058, 10129059);
INSERT INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(129060, 25, 0, 50000, 0, 0, 1),
(129061, 25, 4, 100, 3525, 0, 0),
(10129058, -1, 999, 129061, 129060, 0, 0),
(10129053, -1, 129042, 509001, 0, 0, 0);

-- Conditions another tier-2 migration writes too, under the same entry: whichever comes first.
INSERT IGNORE INTO `conditions`
(`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`)
VALUES
(230121, 62, 0, 0, 0, 0, 3),
(129042, 36, 851601, 0, 0, 0, 0),
(230130, 25, 1, 0, 0, 0, 0),
(230126, 25, 2, 100, 0, 0, 0),
(129046, 9, 3525, 1, 0, 0, 1),
(509001, 43, 0, 0, 0, 0, 2);

DELETE FROM `broadcast_text` WHERE `entry` IN (851670, 851671, 851672, 851673, 851674, 851675, 851676, 851677);
INSERT INTO `broadcast_text`
(`entry`, `male_text`, `female_text`, `chat_type`, `sound_id`, `language_id`, `emote_id1`, `emote_id2`, `emote_id3`, `emote_delay1`, `emote_delay2`, `emote_delay3`)
VALUES
(851670, 'All right, stay close. These fiends will jump right out of the shadows at you if you let your guard down.', 'All right, stay close. These fiends will jump right out of the shadows at you if you let your guard down.', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(851671, 'Okay, here we go. It''s going to take about five minutes to shut this thing down through the ritual. Once I start, keep the vermin off of me or it will be the end of us all!', 'Okay, here we go. It''s going to take about five minutes to shut this thing down through the ritual. Once I start, keep the vermin off of me or it will be the end of us all!', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(851674, 'Three minutes left -- I can feel the energy starting to build! Keep up the solid defense!', 'Three minutes left -- I can feel the energy starting to build! Keep up the solid defense!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(851675, 'Just two minutes to go! We''re half way there, but don''t let your guard down!', 'Just two minutes to go! We''re half way there, but don''t let your guard down!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(851676, 'One more minute! Hold on now, the ritual is about to take hold!', 'One more minute! Hold on now, the ritual is about to take hold!', 1, 0, 0, 0, 0, 0, 0, 0, 0),
(851677, 'That''s it -- we made it! The ritual is set in motion, and idol fires are about to go out for good! You truly are the heroes I thought you would be!', 'That''s it -- we made it! The ritual is set in motion, and idol fires are about to go out for good! You truly are the heroes I thought you would be!', 1, 0, 0, 4, 0, 0, 0, 0, 0),
(851672, 'You''ll rue the day you crossed me, $N', 'You''ll rue the day you crossed me, $N', 0, 0, 0, 0, 0, 0, 0, 0, 0),
(851673, 'Incoming $N - look sharp, friends!', 'Incoming $N - look sharp, friends!', 0, 0, 0, 0, 0, 0, 0, 0, 0);

DELETE FROM `creature_ai_events` WHERE `id` IN (851601, 851602, 851603, 851604, 851605, 851606, 851607, 851608);
INSERT INTO `creature_ai_events`
(`id`, `creature_id`, `condition_id`, `event_type`, `event_inverse_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action1_script`, `action2_script`, `action3_script`, `comment`)
VALUES
(851601, 8516, 129042, 29, 0, 100, 1, 2, 23, 0, 0, 851601, 0, 0, 'Belnistrasz - waypoint 24 reached: says START_RIT, stops, the ritual begins (trt B252)'),
(851602, 8516, 129042, 29, 0, 100, 1, 2, 24, 0, 0, 851602, 0, 0, 'Belnistrasz - waypoint 25 reached: the end of the escort (trt B252)'),
(851603, 8516, 230121, 0, 2, 100, 1, 1000, 1000, 2000, 3000, 851603, 0, 0, 'Belnistrasz - Fireball every 2-3 s (first after 1 s) (trt B252)'),
(851604, 8516, 230121, 0, 2, 100, 1, 6000, 6000, 10000, 15000, 851604, 0, 0, 'Belnistrasz - Frost Nova every 10-15 s (first after 6 s) (trt B252)'),
(851605, 8516, 230121, 0, 0, 100, 1, 5000, 5000, 5000, 5000, 851605, 0, 0, 'Belnistrasz - +100 health every 5 s (in combat) (trt B252)'),
(851606, 8516, 230121, 1, 0, 100, 1, 5000, 5000, 5000, 5000, 851606, 0, 0, 'Belnistrasz - +100 health every 5 s (out of combat) (trt B252)'),
(851607, 8516, 230121, 4, 1, 100, 0, 0, 0, 0, 0, 851607, 0, 0, 'Belnistrasz - hit during the ritual: one of two lines to the attacker (trt B252)'),
(851608, 8516, 129042, 1, 0, 100, 2176, 5000, 5000, 5000, 5000, 851608, 0, 0, 'Belnistrasz - the escort''s lost check: 1 s after the start, then every 5 s, out of combat only (esc:28, :308-327)');

DELETE FROM `creature_ai_scripts` WHERE `id` IN (851601, 851602, 851603, 851604, 851605, 851606, 851607, 851608);
INSERT INTO `creature_ai_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(851601, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 851671, 0, 0, 0, 0, 0, 0, 0, 0, 'Belnistrasz - "Okay, here we go..." (trt B252)'),
(851601, 0, 1, 20, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'stops (trt B252)'),
(851601, 0, 2, 34, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'home on the spot (an evade comes back here) (trt B252)'),
(851601, 0, 3, 39, 851620, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the ritual (the C++ phases 0-10) (trt B252)'),
(851602, 0, 0, 62, 851601, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the escort ends in success (trt B252)'),
(851602, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'questgiver again (the C++ sets it before DisappearAndDie) (trt B252)'),
(851602, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'disappears (back at his respawn, a week on) (trt B252)'),
(851603, 0, 0, 15, 9053, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Fireball on his victim (trt B252)'),
(851604, 0, 0, 15, 11831, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Frost Nova on his victim (trt B252)'),
(851605, 0, 0, 94, 100, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '+100 health (never past the maximum) (trt B252)'),
(851606, 0, 0, 94, 100, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '+100 health (never past the maximum) (trt B252)'),
(851607, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 851672, 851673, 0, 0, 0, 0, 0, 0, 0, 'Belnistrasz - one of his two aggro lines (trt B252)'),
(851607, 0, 1, 106, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Belnistrasz - held for the ritual: no target, no turning, no evade (esc:91-97, :170-247) (trt B252)'),
(851608, 0, 0, 62, 851601, 0, 0, 0, 851601, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10129058, 'Belnistrasz - the starter or his group lost: the escort fails (esc:311-321)'),
(851608, 0, 1, 115, 851608, 5001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'Belnistrasz - the next lost check in 5 s (esc:323)');

DELETE FROM `generic_scripts` WHERE `id` IN (851620, 851621, 851622, 851623, 851624, 851625, 851626, 851627, 851628, 851629, 851630, 851631);
INSERT INTO `generic_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(851631, 0, 0, 63, 851601, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'a group member joins the escort (trt B252)'),
(851620, 1, 0, 106, 1, 4, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 10129053, 'held if a fight is on already: no target, no turning, no evade until the finish (trt B252)'),
(851620, 1, 1, 42, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'no melee (the C++ refuses AttackStart while it runs) (trt B252)'),
(851620, 1, 2, 43, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'no combat movement (trt B252)'),
(851620, 1, 3, 44, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'phase 1: the ritual (no spells, the aggro line) (trt B252)'),
(851620, 1, 4, 15, 12774, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'Idol Shutdown on himself (trt B252)'),
(851620, 2, 0, 39, 851621, 851622, 851623, 0, 0, 0, 0, 16, 34, 33, 33, 0, 0, 0, 0, 0, 129042, 'a spawner at one of three places, at random (trt B252)'),
(851620, 41, 0, 39, 851621, 851622, 851623, 0, 0, 0, 0, 16, 34, 33, 33, 0, 0, 0, 0, 0, 129042, 'a spawner at one of three places, at random (trt B252)'),
(851620, 81, 0, 39, 851621, 851622, 851623, 0, 0, 0, 0, 16, 34, 33, 33, 0, 0, 0, 0, 0, 129042, 'a spawner at one of three places, at random (trt B252)'),
(851620, 121, 0, 39, 851621, 851622, 851623, 0, 0, 0, 0, 16, 34, 33, 33, 0, 0, 0, 0, 0, 129042, 'a spawner at one of three places, at random (trt B252)'),
(851620, 161, 0, 39, 851621, 851622, 851623, 0, 0, 0, 0, 16, 34, 33, 33, 0, 0, 0, 0, 0, 129042, 'a spawner at one of three places, at random (trt B252)'),
(851620, 221, 0, 39, 851624, 851625, 851626, 0, 0, 0, 0, 16, 34, 33, 33, 0, 0, 0, 0, 0, 129042, 'a spawner at one of three places, at random: Plaguemaw (trt B252)'),
(851620, 61, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 851674, 0, 0, 0, 0, 0, 0, 0, 129042, 'Belnistrasz - "Three minutes left..." (trt B252)'),
(851620, 121, 1, 0, 1, 0, 0, 0, 0, 0, 0, 16, 851675, 0, 0, 0, 0, 0, 0, 0, 129042, 'Belnistrasz - "Just two minutes to go!..." (trt B252)'),
(851620, 181, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 851676, 0, 0, 0, 0, 0, 0, 0, 129042, 'Belnistrasz - "One more minute!..." (trt B252)'),
(851620, 241, 0, 0, 1, 0, 0, 0, 0, 0, 0, 16, 851677, 0, 0, 0, 0, 0, 0, 0, 129042, 'Belnistrasz - "That''s it -- we made it!..." (trt B252)'),
(851620, 244, 0, 7, 3525, 0, 2, 0, 851601, 0, 21, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'Extinguishing the Idol - credit for the group (trt B252)'),
(851620, 244, 1, 14, 12774, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'Idol Shutdown off (trt B252)'),
(851620, 244, 2, 76, 152097, 3600, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 2577.196, 947.0781, 53.16757, 2.356195, 129042, 'the brazier (152097) stands for an hour (trt B252)'),
(851620, 244, 3, 81, 32029, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'the idol fire 151951 (guid 32029) out (back at its own respawn) (trt B252)'),
(851620, 244, 4, 81, 32031, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'the idol fire 151973 (guid 32031) out (back at its own respawn) (trt B252)'),
(851620, 244, 5, 81, 32027, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'the idol fire 151952 (guid 32027) out (back at its own respawn) (trt B252)'),
(851620, 244, 6, 81, 32030, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'the idol fire 151952 (guid 32030) out (back at its own respawn) (trt B252)'),
(851620, 244, 7, 106, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'the hold released (a no-op if none): he fights or evades again (trt B252)'),
(851620, 244, 8, 44, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'phase 0 (trt B252)'),
(851620, 244, 9, 42, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'melee back (trt B252)'),
(851620, 244, 10, 43, 1, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'combat movement back (trt B252)'),
(851620, 244, 11, 60, 2, 24, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'walks on to WP25 (trt B252)'),
(851620, 247, 0, 62, 851601, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'the escort ends in success (if WP25 has not) (trt B252)'),
(851620, 247, 1, 4, 147, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'questgiver again (trt B252)'),
(851620, 247, 2, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 129042, 'disappears (back at his respawn, a week on) (trt B252)'),
(851621, 0, 0, 10, 8611, 10000, 0, 0, 0, 0, 0, 16, 0, 851627, -1, 3, 2582.79, 954.392, 52.4821, 3.78736, 129042, 'the spawner at (2583, 954) for a wave (trt B252)'),
(851624, 0, 0, 10, 8611, 10000, 0, 0, 0, 0, 0, 16, 0, 851628, -1, 3, 2582.79, 954.392, 52.4821, 3.78736, 129042, 'the spawner at (2583, 954) for Plaguemaw (trt B252)'),
(851622, 0, 0, 10, 8611, 10000, 0, 0, 0, 0, 0, 16, 0, 851627, -1, 3, 2569.42, 956.38, 52.2732, 5.42797, 129042, 'the spawner at (2569, 956) for a wave (trt B252)'),
(851625, 0, 0, 10, 8611, 10000, 0, 0, 0, 0, 0, 16, 0, 851628, -1, 3, 2569.42, 956.38, 52.2732, 5.42797, 129042, 'the spawner at (2569, 956) for Plaguemaw (trt B252)'),
(851623, 0, 0, 10, 8611, 10000, 0, 0, 0, 0, 0, 16, 0, 851627, -1, 3, 2570.62, 942.393, 53.7433, 0.71558, 129042, 'the spawner at (2571, 942) for a wave (trt B252)'),
(851626, 0, 0, 10, 8611, 10000, 0, 0, 0, 0, 0, 16, 0, 851628, -1, 3, 2570.62, 942.393, 53.7433, 0.71558, 129042, 'the spawner at (2571, 942) for Plaguemaw (trt B252)'),
(851627, 0, 0, 10, 7333, 60000, 0, 0, 0, 0, 0, 16, 458752, 851629, -1, 4, 2, 0, 0, 0, 0, 'a Withered Battle Boar (trt B252)'),
(851627, 0, 1, 10, 7333, 60000, 0, 0, 0, 0, 0, 16, 458752, 851629, -1, 4, 2, 0, 0, 0, 0, 'a Withered Battle Boar (trt B252)'),
(851627, 0, 2, 10, 7329, 60000, 0, 0, 0, 0, 0, 16, 458752, 851629, -1, 4, 2, 0, 0, 0, 0, 'a Withered Quilguard (trt B252)'),
(851627, 0, 3, 10, 7335, 60000, 0, 0, 0, 0, 0, 16, 458752, 851629, -1, 4, 2, 0, 0, 0, 0, 'a Death''s Head Geomancer (trt B252)'),
(851628, 0, 0, 10, 7356, 60000, 0, 0, 0, 0, 0, 16, 0, 0, -1, 4, 0, 0, 0, 0, 0, 'Plaguemaw the Rotting (where the spawner stands) (trt B252)'),
(851629, 0, 0, 26, 0, 0, 0, 0, 15, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'attacks the nearest hostile player within 15 yd (trt B252)'),
(851629, 0, 1, 75, 100, 0, 0, 0, 15, 0, 24, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, '+100 threat on that player (trt B252)'),
(851630, 0, 0, 70, 3525, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Extinguishing the Idol - failed for the group (trt B252)'),
(851630, 0, 1, 4, 147, 2, 1, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'questgiver again (trt B252)'),
(851630, 0, 2, 14, 12774, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'Idol Shutdown off (trt B252)'),
(851630, 0, 3, 18, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 1000, 'disappears if alive (back at his respawn) (trt B252)');

DELETE FROM `quest_start_scripts` WHERE `id` IN (3525);
INSERT INTO `quest_start_scripts`
(`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `datalong4`, `target_param1`, `target_param2`, `target_type`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `condition_id`, `comments`)
VALUES
(3525, 0, 0, 32, 230121, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if his C++ runs (trt B252)'),
(3525, 0, 1, 32, 129042, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'over if he walks already (trt B252)'),
(3525, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 851670, 0, 0, 0, 0, 0, 0, 0, 0, 'Belnistrasz - "All right, stay close..." to the player (trt B252)'),
(3525, 0, 3, 22, 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'faction 250 (escort, neutral, active) (trt B252)'),
(3525, 0, 4, 4, 147, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'no npc flags while he walks (trt B252)'),
(3525, 0, 5, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (trt B252)'),
(3525, 0, 6, 61, 851601, 1800, 0, 0, 0, 0, 0, 0, 0, 0, 230130, 851630, 0, 0, 0, 0, 0, 'the escort: 30 min, no end by itself, fails when he dies, the lost check is event 851608'),
(3525, 0, 7, 90, 851631, 0, 0, 0, 0, 0, 0, 1, 100, 0, 0, 0, 0, 0, 0, 0, 0, 'the starter and the group joined to the escort (trt B252)'),
(3525, 0, 8, 60, 2, 0, 2500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'walks (the template of his entry, from the start, 2.5 s on) (trt B252)'),
(3525, 0, 9, 115, 851608, 1001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'the first lost check 1 s after the start (esc:28)');

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 1;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 1, 2603.18, 725.259, 54.6927, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 2;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 2, 2587.13, 734.392, 55.231, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 3;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 3, 2570.69, 753.572, 54.5855, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 4;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 4, 2558.51, 747.66, 54.4482, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 5;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 5, 2544.23, 772.924, 47.9255, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 6;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 6, 2530.08, 797.475, 45.97, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 7;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 7, 2521.83, 799.127, 44.3061, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 8;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 8, 2502.61, 789.222, 39.5074, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 9;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 9, 2495.25, 789.406, 39.499, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 10;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 10, 2488.07, 802.455, 42.9834, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 11;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 11, 2486.64, 826.649, 43.6363, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 12;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 12, 2492.64, 835.166, 45.1427, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 13;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 13, 2505.02, 847.564, 47.6487, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 14;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 14, 2538.96, 877.362, 47.6781, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 15;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 15, 2546.07, 885.672, 47.6789, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 16;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 16, 2548.02, 897.584, 47.7277, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 17;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 17, 2544.29, 909.116, 46.2506, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 18;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 18, 2523.6, 920.306, 45.8717, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 19;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 19, 2522.69, 933.546, 47.5769, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 20;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 20, 2531.63, 959.893, 49.4111, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 21;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 21, 2540.23, 973.338, 50.1241, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 22;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 22, 2547.21, 977.489, 49.9759, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 23;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 23, 2558.75, 969.243, 50.7353, 100, 0, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 24;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 24, 2575.6, 950.138, 52.846, 100, 3000, 0, 0);

DELETE FROM `creature_movement_template` WHERE `entry` = 8516 AND `point` = 25;
INSERT INTO `creature_movement_template`
(`entry`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`, `wander_distance`, `script_id`)
VALUES
(8516, 25, 2575.6, 950.138, 52.846, 100, 0, 0, 0);

UPDATE `quest_template` SET `StartScript` = 3525 WHERE `entry` = 3525;
